#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
command -v node >/dev/null || { echo 'Instale o Node.js 24 com npm.'; exit 1; }
case "${1:-iniciar}" in
  iniciar) exec node src/server.js ;;
  testar)
    npm ci
    if [[ -z "${CHROMIUM_PATH:-}" ]]; then
      npx playwright install chromium || {
        CHROMIUM_PATH=$(command -v chromium || command -v google-chrome || command -v chromium-browser) || { echo 'Defina CHROMIUM_PATH com o caminho do navegador instalado.'; exit 1; }
        export CHROMIUM_PATH
      }
    fi
    npm run verificar ;;
  *) echo "Uso: bash executar.sh [iniciar|testar]"; exit 2 ;;
esac
