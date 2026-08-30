#!/usr/bin/env sh
# Serve the app on http://localhost:8000 (override with: ./serve.sh 3000)
set -e
PORT="${1:-8000}"
DIR="$(cd "$(dirname "$0")" && pwd)"

echo "EZ Fleet Inspection  ->  http://localhost:$PORT"
echo "Press Ctrl+C to stop."

if command -v python3 >/dev/null 2>&1; then
  exec python3 -m http.server "$PORT" --directory "$DIR"
elif command -v python >/dev/null 2>&1; then
  cd "$DIR" && exec python -m SimpleHTTPServer "$PORT"
elif command -v npx >/dev/null 2>&1; then
  exec npx --yes serve -l "$PORT" "$DIR"
else
  echo "Need python3, python, or npx to serve. You can also just open index.html directly in a browser." >&2
  exit 1
fi
