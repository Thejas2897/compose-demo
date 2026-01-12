# Architecture — Compose Demo (Flask + Postgres)

## Components
- **web**: Flask app (custom image built locally)
- **db**: Postgres (custom image built locally, based on official postgres:14)

## Networking
- Docker Compose creates a **project-scoped default network**.
- Service name DNS:
  - `db` is resolvable from `web` (e.g., hostname `db`).

## Config management
- `.env` injects `APP_MODE` into Compose
- Web container receives it as `MODE=${APP_MODE}`

## Storage
- DB uses **named volume** `db_data` mounted to:
  - `/var/lib/postgresql/data`
- Web logs use **bind mount**:
  - `./logs:/var/log/app`

## Dependency ordering
- `depends_on` ensures db container starts **before** web container starts.
- It does **NOT** guarantee DB readiness.

## Boundaries (what this is NOT)
- Not production orchestration
- No readiness checks / healthchecks
- No secrets manager
- No load balancer for scaled replicas

## Why this project matters
It proves you understand how real apps are structured (web tier + data tier) before Kubernetes.