# Flask + Postgres — Docker Compose Multi-Service Stack

A containerized Flask and Postgres application built to validate the multi-service networking, dependency ordering, volume management, and horizontal scaling patterns that appear in every real Docker Compose deployment.

Built because the gap between "docker run" and a properly wired multi-service stack — shared networks, DNS-based service discovery, persistent volumes, environment injection — is where most Docker knowledge breaks down in practice. This project works through each of those mechanics explicitly.

---

## What this stack does

- **Flask web service** serves HTTP on port 8080, connects to Postgres via Compose DNS (`db:5432`)
- **Postgres** persists data via a named volume; survives container restarts
- **Shared Compose network** enables service-to-service communication by service name — no hardcoded IPs
- **Environment injection** via `.env` file keeps credentials out of the image
- **Host bind mount** for logs makes web service output inspectable without exec-ing into the container
- **Horizontal scaling** via `--scale web=3` demonstrates stateless web tier replication

---

## Architecture

```
[ Browser / curl ]
       ↓ :8080
  [ Flask (web) ]  ←── Compose DNS: "db"
       ↓ :5432
  [ Postgres (db) ]
       ↓
  [ Named Volume: postgres_data ]
```

---

## Quick start

```bash
# Start the stack
docker compose up --build -d

# Validate web is reachable
curl http://localhost:8080

# Scale the web tier
docker compose up --scale web=3 -d

# Inspect running services
docker compose ps

# Tail web logs
docker compose logs -f web

# Tear down (volumes preserved)
docker compose down

# Tear down including volumes
docker compose down -v
```

---

## Prereqs

- Docker and Docker Compose (Linux, WSL2, or macOS)
- Port 8080 free on your machine

---

## Tradeoffs and design decisions

**Why depends_on and not a healthcheck wait loop?**
`depends_on` controls start order, not readiness — Postgres may not be accepting connections when Flask starts. In production you handle this with a healthcheck condition (`depends_on: condition: service_healthy`) or an entrypoint retry loop. This repo documents both patterns in the runbook; the default uses order-only for simplicity.

**Why a named volume for Postgres and a bind mount for logs?**
Named volumes are managed by Docker and survive `docker compose down` — correct for database data you want to persist. Bind mounts map directly to a host path — correct for logs you want to inspect or ship without exec-ing into the container. Using the wrong type for each purpose is a common source of data loss or inaccessible logs in early Compose setups.

**Why --scale and not a load balancer?**
`--scale web=3` creates three Flask replicas on the shared network but does not distribute traffic between them — all requests still hit whichever container is bound to port 8080. Real load balancing requires an Nginx or Traefik reverse proxy in front of the web tier. That extension is documented in the runbook.

**Why Flask and not a real application?**
The focus here is Compose wiring, not application logic. Flask is the smallest web service that demonstrates a real DB connection, environment-driven config, and meaningful HTTP responses without obscuring the infrastructure patterns.

---

## What I'd add at production scale

- Healthcheck-based `depends_on` so Flask waits for Postgres readiness before starting
- Nginx reverse proxy for actual load balancing across scaled web replicas
- Secrets management via Docker secrets instead of `.env` file
- Resource limits (`mem_limit`, `cpus`) per service to prevent noisy-neighbour problems
- Structured logging with a log driver (json-file or fluentd) instead of stdout bind mount
