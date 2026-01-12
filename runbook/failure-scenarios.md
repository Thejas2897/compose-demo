````md
# Failure Scenarios — What Breaks First, How I Detect, How I Fix

This document captures realistic failure modes, first checks, root causes, and interview-safe fixes for this project.

---

## 1) Port Not Reachable (curl fails)

### Symptom
`curl http://localhost:8080` fails with `connection refused` or times out.

### First Checks
```bash
docker compose ps
docker compose logs web --tail=50
````

### Likely Causes

* Web container is not running
* Port mapping is wrong (e.g., `8080:5000`)
* Flask is not listening on `0.0.0.0`

### Fix

Ensure Flask binds to all interfaces:

```python
app.run(host="0.0.0.0", port=5000)
```

Rebuild and restart:

```bash
docker compose up --build -d
```

---

## 2) Web Starts Before DB Is Ready

### Symptom

Web app throws DB connection errors on startup.

### Root Cause

`depends_on` controls start order, not service readiness.

### Fix (Interview-Safe)

* Add retry + backoff logic in the application
* Optionally add healthcheck in Compose and gate startup (advanced; not required for this lab)

---

## 3) DB Data Lost After Restart

### Symptom

Database resets after container recreation.

### First Checks

```bash
docker volume ls | grep db_data
docker compose down -v
```

If you ran `down -v`, the volume is deleted.

### Fix

Use a named volume:

```yaml
db_data:/var/lib/postgresql/data
```

Never use:

```bash
docker compose down -v
```

unless you intentionally want to delete data.

---

## 4) “It Works on Windows but Not on Linux”

### Symptom

Different networking behavior across OS.

### Root Truth

* Docker Compose DNS works only inside the Compose network
* Host access works only via port mapping

### Fix

Validate using correct paths:

```bash
curl http://localhost:8080
docker compose ps
```

---