@'
# API Notes

Single source of truth: `contracts/openapi.yaml`.

## Conventions

- Base path: `/api/v1`
- Auth: `Authorization: Bearer <JWT>`
- Errors: `{ "error": { "code": "...", "message": "..." } }`
- Pagination: `?limit=&cursor=`

## Planned Endpoints (draft)

| Method | Path | Module |
|---|---|---|
| POST | /auth/register | Auth |
| POST | /auth/login | Auth |
| GET | /me | Auth |
| POST | /killswitch | Module 1 |
| GET | /killswitch/status | Module 1 |
| GET | /alerts | Module 1 |
| POST | /alerts/{id}/ack | Module 1 |
| POST | /complaints | Module 1 |
| GET | /complaints/{id} | Module 1 |
| GET | /prices/search | Module 2 |
| GET | /prices/compare | Module 2 |
| POST | /price-alerts | Module 2 |
'@ | Set-Content -Path "docs\API.md" -Encoding UTF8