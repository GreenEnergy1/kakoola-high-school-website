"""Seed the local Kakoola database up to 50 clearly-labelled demo staff records.

Run from the repository root:
    py database/seeds/seed_demo_staff.py

These are test placeholders, not real Kakoola staff. Replace or delete them
when verified staff names and portraits are available.
"""
from pathlib import Path
import sqlite3
import uuid

ROOT = Path(__file__).resolve().parents[2]
DB_PATH = ROOT / "kakoola.db"
TARGET_COUNT = 50


def main():
    if not DB_PATH.is_file():
        raise SystemExit(f"Database not found: {DB_PATH}")

    with sqlite3.connect(DB_PATH) as db:
        db.row_factory = sqlite3.Row
        info = db.execute('PRAGMA table_info("staff_table")').fetchall()
        if not info:
            raise SystemExit("staff_table was not found in kakoola.db")

        columns = {row["name"]: row for row in info}
        required = {"staff_id", "s_name", "is_administrator", "s_phone", "s_email", "s_photo_url"}
        missing = required - set(columns)
        if missing:
            raise SystemExit("staff_table is missing columns: " + ", ".join(sorted(missing)))

        staff_id_info = columns["staff_id"]
        staff_id_type = (staff_id_info["type"] or "").upper()
        staff_id_is_integer_pk = bool(staff_id_info["pk"]) and "INT" in staff_id_type
        staff_id_has_default = staff_id_info["dflt_value"] is not None
        insert_columns = ["s_name", "is_administrator", "s_phone", "s_email", "s_photo_url"]
        if not staff_id_is_integer_pk and not staff_id_has_default:
            insert_columns.insert(0, "staff_id")

        quoted = ",".join('"' + name + '"' for name in insert_columns)
        placeholders = ",".join("?" for _ in insert_columns)
        sql = f'INSERT OR IGNORE INTO staff_table ({quoted}) VALUES ({placeholders})'

        next_integer_id = 1
        if "INT" in staff_id_type:
            maximum = db.execute('SELECT MAX("staff_id") FROM staff_table').fetchone()[0]
            next_integer_id = (maximum or 0) + 1

        added = 0
        for number in range(1, TARGET_COUNT + 1):
            name = f"Demo Staff {number:02d}"
            exists = db.execute('SELECT 1 FROM staff_table WHERE s_name=? LIMIT 1', (name,)).fetchone()
            if exists:
                continue
            values = {
                "staff_id": next_integer_id if "INT" in staff_id_type else uuid.uuid4().hex,
                "s_name": name,
                "is_administrator": 0,
                "s_phone": None,
                "s_email": None,
                "s_photo_url": None,
            }
            db.execute(sql, tuple(values[column] for column in insert_columns))
            added += db.execute("SELECT changes()").fetchone()[0]
            if "INT" in staff_id_type:
                next_integer_id += 1
            if db.execute("SELECT COUNT(*) FROM staff_table").fetchone()[0] >= TARGET_COUNT:
                break

        total = db.execute("SELECT COUNT(*) FROM staff_table").fetchone()[0]
        print(f"Added {added} demo staff records. staff_table now contains {total} records.")


if __name__ == "__main__":
    main()
