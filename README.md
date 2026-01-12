# Compose Demo — Flask + Postgres (Docker Compose)

## Resume Intent (Interview-Safe)
**Docker & Multi-Service Compose Orchestration | Docker, Docker Compose**  
Standardized multi-service application workflows using Docker Compose, enabling shared networking, environment configuration, service dependency management, scaling, and persistent volumes.

✅ This is **Compose fundamentals + systems thinking**.  
❌ Not Kubernetes. ❌ Not production orchestration.

---

## What this project demonstrates
- Multi-container application design (web + db)
- Service-to-service networking (web → db via Compose DNS)
- Dependency ordering (`depends_on`) *(order only; not readiness)*
- Environment injection (`.env`)
- Persistent volumes (Postgres data via named volume)
- Host bind mounts (logs)
- Horizontal scaling (`--scale`) *(replication, not load balancing)*

---

## Prerequisites (Windows + WSL)
- Docker Desktop installed on Windows
- WSL Integration enabled for Ubuntu
- In WSL: `docker ps` should work

---

## Quickstart (the only commands you need)
```bash
# 1) from repo root
docker compose up --build -d

# 2) validate web is reachable
curl http://localhost:8080

# 3) scale web
docker compose up --scale web=3 -d

# 4) see what’s running
docker compose ps
