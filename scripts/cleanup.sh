#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-soft}"

if [[ "$MODE" == "hard" ]]; then
  echo "[!] HARD cleanup: removing containers + networks + volumes (DB data deleted)"
  docker compose down -v
else
  echo "[+] SOFT cleanup: removing containers + networks (DB volume preserved)"
  docker compose down
fi

echo "[+] Done."