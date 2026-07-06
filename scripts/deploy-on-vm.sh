#!/usr/bin/env bash
# Despliegue manual en la VM Azure (alternativa al workflow de GitHub Actions).
# Uso en la VM:
#   cd /home/azureuser/sarahmind-webapp
#   ./scripts/deploy-on-vm.sh

set -euo pipefail

REPO_DIR="${DEPLOY_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
cd "${REPO_DIR}"

if [ ! -f .env.production ]; then
  echo "ERROR: Falta .env.production. Copia .env.production.example y completa los valores."
  exit 1
fi

missing=()
for var in SECRET_KEY_BASE POSTGRES_PASSWORD DATABASE_PASSWORD CONTACT_INBOX_EMAIL; do
  if ! grep -qE "^${var}=.+" .env.production; then
    missing+=("${var}")
  fi
done

if [ "${#missing[@]}" -gt 0 ]; then
  echo "ERROR: Variables faltantes o vacías en .env.production: ${missing[*]}"
  echo "Revisa .env.production.example para la lista completa."
  exit 1
fi

if ! grep -qE '^SMTP_ADDRESS=.+' .env.production; then
  echo "AVISO: SMTP_ADDRESS no configurado; el formulario de contacto no enviará correos."
fi

git fetch origin main
git checkout main
git reset --hard origin/main

docker compose -f docker-compose.production.yml --env-file .env.production build
docker compose -f docker-compose.production.yml --env-file .env.production up -d --remove-orphans

docker compose -f docker-compose.production.yml --env-file .env.production ps

docker compose -f docker-compose.production.yml --env-file .env.production \
  exec -T web bin/rails runner "load Rails.root.join('db/seeds/public_content.rb')"

APP_HOST="$(grep -E '^APP_HOST=' .env.production | cut -d= -f2- | tr -d '"' || true)"
APP_HOST="${APP_HOST:-sarahmind.cl}"
curl -fsS "https://${APP_HOST}/up"

echo "Deploy completado. Verifica https://${APP_HOST}/"
