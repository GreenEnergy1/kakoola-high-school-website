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
DEMO_NAMESPACE = uuid.UUID("9b2f1e90-10d1-4a3e-91e7-4b1e3b3f12c0")


def main():
    if not DB_PATH.is_file():
        raise SystemExit(f"Database not found: {DB_PATH}")

    with sqlite3.connect(DB_PATH) as db:
        db.row_factory = sqlite3.Row
        info = db.execute('PRAGMA table_info("staff_table")').fetchall()
        if not info:
            raise SystemExit("staff_table was not found in kakoola.db")

        columns = {row["name"]: row for row in info}
        required = {"staff_id", "s_name", "is_administrator", "s_email"}
        missing = required - set(columns)
        if missing:
            raise SystemExit("staff_table is missing columns: " + ", ".join(sorted(missing)))

        # Add only the missing records. The email column is NOT NULL in the
        # current schema, so every demo row gets a reserved .test address.
        added = 0
        while db.execute("SELECT COUNT(*) FROM staff_table").fetchone()[0] < TARGET_COUNT:
            number = 1
            while True:
                name = f"Demo Staff {number:02d}"
                email = f"demo.staff.{number:02d}@example.test"
                existing = db.execute(
                    "SELECT 1 FROM staff_table WHERE s_name=? OR s_email=? LIMIT 1",
                    (name, email),
                ).fetchone()
                if not existing:
                    break
                number += 1

            values = {
                "staff_id": str(uuid.uuid5(DEMO_NAMESPACE, name)),
                "s_name": name,
                "is_administrator": 0,
                "s_email": email,
            }
            if "s_phone" in columns:
                values["s_phone"] = None
            if "s_photo_url" in columns:
                values["s_photo_url"] = None

            insert_columns = list(values)
            quoted = ",".join('"' + column + '"' for column in insert_columns)
            placeholders = ",".join("?" for _ in insert_columns)
            try:
                db.execute(
                    f'INSERT INTO staff_table ({quoted}) VALUES ({placeholders})',
                    tuple(values[column] for column in insert_columns),
                )
            except sqlite3.IntegrityError as exc:
                raise SystemExit(
                    f"Could not add {name}; database constraint rejected the row: {exc}"
                ) from exc
            added += 1

        total = db.execute("SELECT COUNT(*) FROM staff_table").fetchone()[0]
        db.commit()
        print(f"Added {added} demo staff records. staff_table now contains {total} records.")


if __name__ == "__main__":
    main()
