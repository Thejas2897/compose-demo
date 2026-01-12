#!/usr/bin/env bash
set -euo pipefail

echo "[+] Checking containers"
docker compose ps

echo "[+] Checking web endpoint"
curl -fsS http://localhost:8080 >/dev/null
echo "✅ Web endpoint reachable: http://localhost:8080"

echo "[+] Checking volume exists"
docker volume ls | grep -E "db_data|compose-demo_db_data" >/dev/null
echo "✅ DB volume present"

echo "[+] Tail web logs"
docker compose logs web --tail=20
