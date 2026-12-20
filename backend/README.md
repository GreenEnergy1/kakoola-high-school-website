# Kakoola local Flask API

This is the development adapter for the Ashlit static website. The versioned /api/v1 contract is designed to be reimplemented by a Cloudflare Worker backed by D1 later, without changing the website's data model.

## Run locally

Use Python 3.10+ and keep the development SQLite database at the repository root.

From the repository root:

    python -m venv .venv
    # Linux/macOS: source .venv/bin/activate
    # Windows PowerShell: .venv\Scripts\Activate.ps1
    pip install -r backend/requirements.txt
    python backend/app.py

Open http://127.0.0.1:5000. Health check: http://127.0.0.1:5000/api/v1/health

Set KAKOOLA_DB_PATH to use a different SQLite file.

## API contract

| Method | Endpoint | Access |
|---|---|---|
| GET | /api/v1/health | Local |
| GET | /api/v1/events | Public |
| GET | /api/v1/blog | Public |
| GET | /api/v1/blog/<slug> | Public |
| GET | /api/v1/gallery | Public |
| GET | /api/v1/downloads | Public |
| GET | /api/v1/staff | Public, limited fields |
| POST | /api/v1/applications | Public submission |

Applicant records, administrator accounts, password hashes, staff contact details and role permissions are never exposed through public GET routes.

## Safety

This is a local development server, not a production deployment. It binds to 127.0.0.1. Do not expose it to the internet. If the committed SQLite file contains real applicant data or password hashes, remove it from the public repository and Git history, keep the production copy private, and use a scrubbed local development database. The application submission route is an initial integration and still needs production-grade abuse protection before public deployment. File uploads are not implemented yet.

## Cloudflare migration

Keep the /api/v1 request and response contract stable. Reimplement these handlers as Worker routes using D1. The Ashlit pages should only need the API base URL changed. Use private R2 objects and authorised/signed access for applicant reports and protected media.


## Local demo staff data

To bring the local directory to 50 records for layout testing, run this from the repository root:

    py database/seeds/seed_demo_staff.py

The script is idempotent and only adds clearly labelled `Demo Staff NN` rows until the table reaches 50 records. Demo rows have no portrait, phone number or email. They are test data, not real Kakoola staff; replace/remove them before production.
