#!/usr/bin/env bash
set -e

PORT="${1:-8080}"
URL="http://localhost:${PORT}"

echo "=========================================="
echo "  Venezuela en Alto — Servidor Local"
echo "  URL: ${URL}"
echo "  Presiona Ctrl+C para detener"
echo "=========================================="

# Abrir navegador automáticamente si está disponible
if command -v xdg-open >/dev/null 2>&1; then
  (sleep 1 && xdg-open "${URL}") >/dev/null 2>&1 &
elif command -v open >/dev/null 2>&1; then
  (sleep 1 && open "${URL}") >/dev/null 2>&1 &
fi

if command -v python3 >/dev/null 2>&1; then
  python3 -m http.server "${PORT}"
elif command -v python >/dev/null 2>&1; then
  python -m SimpleHTTPServer "${PORT}"
elif command -v npx >/dev/null 2>&1; then
  npx --yes serve -l "${PORT}" .
elif command -v php >/dev/null 2>&1; then
  php -S "localhost:${PORT}"
else
  echo "Error: Se necesita Python 3, Node.js (npx) o PHP para levantar el servidor local."
  exit 1
fi
