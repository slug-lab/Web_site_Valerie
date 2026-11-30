#!/usr/bin/env bash
# Déploiement de dist/ sur l'hébergement Infomaniak (Starter) par FTP.
#
# Usage : npm run deploy          (construit le site puis l'envoie)
#         npm run deploy -- --no-build   (envoie dist/ tel quel)
#
# Identifiants lus dans .env (jamais versionné) :
#   FTP_HOST, FTP_USER, FTP_PASSWORD, FTP_DIR (racine du site, « / » sur le Starter)
#
# Remarques :
# - Le serveur FTP du Starter n'accepte pas le chiffrement (AUTH TLS refusé) : FTP simple.
# - Le mode passif étendu (EPSV) bloque les transferts : on le désactive.
# - Environ une connexion de données passive sur deux n'aboutit pas (port
#   proposé par le serveur injoignable) : délai de connexion court et
#   nouvelles tentatives automatiques.
# - Les fichiers sont ajoutés ou remplacés ; les fichiers supprimés du site
#   ne sont PAS effacés du serveur (à faire à la main si besoin).
set -euo pipefail

cd "$(dirname "$0")/.."

if [[ ! -f .env ]]; then
  echo "Fichier .env introuvable à la racine du projet." >&2
  exit 1
fi
set -a; . ./.env; set +a
: "${FTP_HOST:?FTP_HOST manquant dans .env}"
: "${FTP_USER:?FTP_USER manquant dans .env}"
: "${FTP_PASSWORD:?FTP_PASSWORD manquant dans .env}"
FTP_DIR="${FTP_DIR:-/}"
FTP_DIR="/${FTP_DIR#/}"; FTP_DIR="${FTP_DIR%/}/"

if [[ "${1:-}" != "--no-build" ]]; then
  npx astro build
fi

if [[ ! -f dist/index.html ]]; then
  echo "dist/index.html absent : le build a échoué ?" >&2
  exit 1
fi

count=$(find dist -type f | wc -l)
echo "Envoi de $count fichiers vers ftp://$FTP_HOST$FTP_DIR …"

# Configuration curl envoyée sur l'entrée standard : le mot de passe
# n'apparaît ni dans la ligne de commande ni dans un fichier.
{
  printf 'user = "%s:%s"\n' "$FTP_USER" "$FTP_PASSWORD"
  # Les pages HTML en dernier : les ressources (CSS, JS, images) qu'elles
  # référencent sont déjà en ligne quand elles sont remplacées.
  (cd dist && find . -type f ! -name '*.html' | sort && find . -type f -name '*.html' | sort) \
    | sed 's|^\./||' | while IFS= read -r f; do
        printf 'upload-file = "dist/%s"\n' "$f"
        printf 'url = "ftp://%s%s%s"\n' "$FTP_HOST" "$FTP_DIR" "$f"
      done
} | curl -sS --fail --disable-epsv --ftp-create-dirs \
    --connect-timeout 8 --retry 8 --retry-delay 1 --retry-all-errors -K -

echo "Terminé : https://maisonclovali.fr/"
