#!/usr/bin/env bash
# Development server: backend (dev mode) + ng serve on :4200, both in the foreground.
# Ctrl+C stops both. Run it with `npm run dev`.
cd "$(dirname "$0")/.." || exit 1
node src/postbuild.mjs >/dev/null || true # generates the i18n json files
(cd backend && YTDL_MODE=dev exec node app.js) &
backend=$!
trap 'kill "$backend" 2>/dev/null' EXIT
NODE_OPTIONS=--max-old-space-size=2048 npx ng serve --host 0.0.0.0 --port 4200 --disable-host-check
