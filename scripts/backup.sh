#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
umask 077
if [[ -n $(docker compose ps -q --status running) ]]; then
  echo 'Stop all project containers and exit temporary chat sessions first.' >&2
  exit 1
fi
mkdir -p backups
out="backups/hermes-$(date -u +%Y%m%dT%H%M%SZ).tar.gz.enc"
[[ ! -e "$out" ]] || exit 1
tmp=$(mktemp backups/.partial.XXXXXX)
trap 'rm -f -- "$tmp"' EXIT
tar -czf - data | openssl enc -aes-256-cbc -salt -pbkdf2 -iter 600000 -out "$tmp"
mv -- "$tmp" "$out"
printf 'Encrypted backup: %s\n' "$out"
