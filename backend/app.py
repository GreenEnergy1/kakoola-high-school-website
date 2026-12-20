"""Local Flask adapter for the Kakoola website; API contract is Worker-ready."""
import os
import sqlite3
import uuid
from datetime import date
from pathlib import Path
from contextlib import contextmanager
from flask import Flask, jsonify, request, send_from_directory

ROOT = Path(__file__).resolve().parent.parent
DB_PATH = Path(os.environ.get("KAKOOLA_DB_PATH", ROOT / "kakoola.db"))
API = "/api/v1"
app = Flask(__name__)
app.config["MAX_CONTENT_LENGTH"] = 2 * 1024 * 1024

EXPECTED = {
 "event_table": {"event_id","event_title","event_description","event_date","posted_on","posted_by","card_image_url","event_tag"},
 "application_table": {"application_id","a_first_name","a_last_name","a_gender","a_dob","a_nationality","a_nationality2","a_section","a_class","a_guardian","a_guardian_contact","a_guardian_contact2","a_report","a_ple_results","a_uce_results","application_year"},
 "blog_table": {"blog_id","slug","blog_title","blog_description","blog_content","posted_on","posted_by","main_image_url","slider_images_urls","blog_tag"},
 "downloads_table": {"file_id","file_url","publication_type","date_posted","file_title","file_description","file_size","file_type","uploaded_by","updated_at"},
 "gallery_table": {"img_id","img_caption","img_url","in_slider","uploaded_by","updated_at"},
 "staff_table": {"staff_id","s_name","is_administrator","s_phone","s_email","s_photo_url"},
 "role_table": {"Role","post_event","post_blog","post_gallery","edit_staff","edit_site"},
 "admin_table": {"staff_id","role","user_name","pw_hash"},
}

@contextmanager
def db_connect():
    if not DB_PATH.is_file():
        raise FileNotFoundError(f"Database not found: {DB_PATH}")
    db = sqlite3.connect(DB_PATH)
    db.row_factory = sqlite3.Row
    db.execute("PRAGMA foreign_keys = ON")
    try:
        yield db
        db.commit()
    except Exception:
        db.rollback()
        raise
    finally:
        db.close()

def schema_errors():
    errors = []
    with db_connect() as db:
        for table, required in EXPECTED.items():
            found = db.execute("SELECT 1 FROM sqlite_master WHERE type='table' AND name=?", (table,)).fetchone()
            if not found:
                errors.append(f"Missing table: {table}")
                continue
            columns = {r["name"] for r in db.execute(f'PRAGMA table_info("{table}")')}
            missing = sorted(required - columns)
            if missing:
                errors.append(f"{table}: missing columns {', '.join(missing)}")
    return errors

def query_all(sql, params=()):
    with db_connect() as db:
        return [dict(r) for r in db.execute(sql, params).fetchall()]

def error(message, status):
    return jsonify({"ok": False, "error": message}), status

@app.after_request
def headers(response):
    response.headers["X-Content-Type-Options"] = "nosniff"
    response.headers["Referrer-Policy"] = "strict-origin-when-cross-origin"
    response.headers["Cache-Control"] = "no-store" if request.path.startswith(API) else "public, max-age=300"
    return response

@app.get(API + "/health")
def health():
    try:
        problems = schema_errors()
    except (sqlite3.Error, OSError) as exc:
        return jsonify({"ok": False, "database": "unavailable", "detail": str(exc)}), 503
    return jsonify({"ok": not problems, "database": "connected" if not problems else "schema_mismatch", "schema_errors": problems})

@app.get(API + "/events")
def events():
    try:
        data = query_all("""SELECT event_id,event_title,event_description,event_date,posted_on,card_image_url,event_tag
                            FROM event_table ORDER BY event_date DESC""")
        return jsonify({"ok": True, "data": data})
    except sqlite3.Error:
        app.logger.exception("Events query failed")
        return error("Events are temporarily unavailable.", 503)

@app.get(API + "/blog")
def blog():
    try:
        data = query_all("""SELECT blog_id,slug,blog_title,blog_description,posted_on,main_image_url,slider_images_urls,blog_tag
                            FROM blog_table ORDER BY posted_on DESC, blog_id DESC""")
        return jsonify({"ok": True, "data": data})
    except sqlite3.Error:
        app.logger.exception("Blog query failed")
        return error("Blog posts are temporarily unavailable.", 503)

@app.get(API + "/blog/<slug>")
def blog_post(slug):
    try:
        with db_connect() as db:
            row = db.execute("""SELECT b.blog_id,b.slug,b.blog_title,b.blog_description,b.blog_content,b.posted_on,
                                b.posted_by,b.main_image_url,b.slider_images_urls,b.blog_tag,
                                s.s_name AS author_name,s.s_photo_url AS author_photo_url,
                                a.user_name AS author_username,a.role AS author_role
                                FROM blog_table b
                                LEFT JOIN staff_table s ON s.staff_id=b.posted_by
                                LEFT JOIN admin_table a ON a.staff_id=b.posted_by
                                WHERE b.slug=? LIMIT 1""",
                             (slug,)).fetchone()
        return (jsonify({"ok": True, "data": dict(row)}), 200) if row else error("Article not found.", 404)
    except sqlite3.Error:
        app.logger.exception("Blog post query failed")
        return error("This article is temporarily unavailable.", 503)

@app.get(API + "/gallery")
def gallery():
    try:
        return jsonify({"ok": True, "data": query_all("""SELECT img_id,img_caption,img_url,in_slider,updated_at
            FROM gallery_table ORDER BY updated_at DESC,img_id DESC""")})
    except sqlite3.Error:
        app.logger.exception("Gallery query failed")
        return error("The gallery is temporarily unavailable.", 503)

@app.get(API + "/downloads")
def downloads():
    try:
        return jsonify({"ok": True, "data": query_all("""SELECT file_id,file_url,publication_type,date_posted,file_title,
            file_description,file_size,file_type,updated_at FROM downloads_table ORDER BY date_posted DESC""")})
    except sqlite3.Error:
        app.logger.exception("Downloads query failed")
        return error("Downloads are temporarily unavailable.", 503)

@app.get(API + "/staff")
def staff():
    # Public directory fields only. Never expose contact details or account credentials.
    try:
        return jsonify({"ok": True, "data": query_all("""SELECT s.staff_id,s.s_name,s.s_photo_url,
            COALESCE(s.is_administrator,0) AS is_administrator,
            CASE WHEN COALESCE(s.is_administrator,0)=1
                 THEN COALESCE(a.role,'School Administration')
                 ELSE 'Teaching Staff' END AS staff_role
            FROM staff_table s
            LEFT JOIN admin_table a ON a.staff_id=s.staff_id
            ORDER BY COALESCE(s.is_administrator,0) DESC,s.s_name COLLATE NOCASE""")})
    except sqlite3.Error:
        app.logger.exception("Staff query failed")
        return error("The staff directory is temporarily unavailable.", 503)

@app.post(API + "/applications")
def apply():
    if not request.is_json:
        return error("Send the application as JSON.", 415)
    p = request.get_json(silent=True) or {}
    if p.get("_website"):
        return jsonify({"ok": True, "message": "Application received."}), 201

    required = ["a_first_name","a_last_name","a_gender","a_dob","a_nationality","a_section",
                "a_class","a_guardian","a_guardian_contact"]
    optional = ["a_nationality2","a_guardian_contact2","a_ple_results","a_uce_results"]
    limits = {"a_first_name":100,"a_last_name":100,"a_gender":20,"a_nationality":100,
              "a_nationality2":100,"a_section":50,"a_class":50,"a_guardian":150,
              "a_guardian_contact":20,"a_guardian_contact2":20,"a_ple_results":100,"a_uce_results":100}
    values = {}
    for field in required:
        value = p.get(field)
        if not isinstance(value, str) or not value.strip():
            return error(field + " is required.", 422)
        value = value.strip()
        if len(value) > limits[field]:
            return error(field + " is too long.", 422)
        values[field] = value
    for field in optional:
        value = p.get(field)
        if value is not None and not isinstance(value, str):
            return error(field + " must be text.", 422)
        value = value.strip() if value else None
        if value and len(value) > limits[field]:
            return error(field + " is too long.", 422)
        values[field] = value
    try:
        date.fromisoformat(values["a_dob"])
    except ValueError:
        return error("a_dob must use YYYY-MM-DD format.", 422)

    app_id = str(uuid.uuid4())
    try:
        with db_connect() as db:
            db.execute("""INSERT INTO application_table
                (application_id,a_first_name,a_last_name,a_gender,a_dob,a_nationality,a_nationality2,
                 a_section,a_class,a_guardian,a_guardian_contact,a_guardian_contact2,a_report,
                 a_ple_results,a_uce_results,application_year)
                VALUES (?,?,?,?,?,?,?,?,?,?,?,?,NULL,?,?,?)""",
                (app_id,values["a_first_name"],values["a_last_name"],values["a_gender"],values["a_dob"],
                 values["a_nationality"],values["a_nationality2"],values["a_section"],values["a_class"],
                 values["a_guardian"],values["a_guardian_contact"],values["a_guardian_contact2"],
                 values["a_ple_results"],values["a_uce_results"],date.today().year))
        return jsonify({"ok": True, "message": "Application received.", "application_id": app_id}), 201
    except sqlite3.Error:
        app.logger.exception("Application insert failed")
        return error("We could not save your application. Please try again later.", 503)

@app.get("/")
def home():
    return send_from_directory(ROOT, "index.html")

@app.get("/<path:filename>")
def static_file(filename):
    target = (ROOT / filename).resolve()
    if ROOT not in target.parents or not target.is_file():
        return error("Not found.", 404)
    return send_from_directory(ROOT, filename)

if __name__ == "__main__":
    problems = schema_errors()
    if problems:
        raise SystemExit("Database schema check failed:\n- " + "\n- ".join(problems))
    print("Kakoola local API database:", DB_PATH)
    app.run(host="127.0.0.1", port=int(os.environ.get("PORT", "5000")), debug=True)
