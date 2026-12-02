#!/usr/bin/env bash
# macOS / Linux: serves this folder on http://localhost only and opens the ID Card Maker. Needs python3.
cd "$(dirname "$0")"
PORT="${1:-8765}"
URL="http://localhost:$PORT/ID_Card_Maker.html"
( sleep 1; (command -v xdg-open >/dev/null && xdg-open "$URL") || open "$URL" ) >/dev/null 2>&1 &
echo "ID Card Maker is running at $URL (press Ctrl+C to stop)"
exec python3 -c '
import http.server, mimetypes, sys
for ext, t in {".mjs": "text/javascript", ".js": "text/javascript", ".wasm": "application/wasm"}.items(): mimetypes.add_type(t, ext)
http.server.ThreadingHTTPServer(("127.0.0.1", int(sys.argv[1])), http.server.SimpleHTTPRequestHandler).serve_forever()
' "$PORT"
