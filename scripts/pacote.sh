#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
raiz=$PWD
mkdir -p dist
tmp=$(mktemp -d)
pid=''
limpar() {
  if [[ -n "$pid" ]]; then kill "$pid" 2>/dev/null || true; wait "$pid" 2>/dev/null || true; fi
  rm -rf -- "$tmp"
}
trap limpar EXIT
tar -czf "$tmp/imc-web.tar.gz" package.json package-lock.json public src
tar -xzf "$tmp/imc-web.tar.gz" -C "$tmp"
cd "$tmp"
npm ci --omit=dev --no-audit --no-fund
export HOST=127.0.0.1 PORT="${PORT_PACOTE:-3001}" NODE_ENV=production
node src/server.js &
pid=$!
node "$raiz/scripts/conferir.mjs" "http://127.0.0.1:$PORT"
kill -0 "$pid"
cd - >/dev/null
mv "$tmp/imc-web.tar.gz" dist/
echo "Pacote testado em $PORT e salvo em dist/imc-web.tar.gz"
