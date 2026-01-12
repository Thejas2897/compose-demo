#!/usr/bin/env bash
set -euo pipefail

echo "[+] Starting Compose demo (build + up)"
docker compose up --build -d

echo "[+] Running status checks"
docker compose ps

echo "[+] Done. Try: curl http://localhost:8080"
