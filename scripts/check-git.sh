#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
failed=0
while IFS= read -r -d '' path; do
  case "$path" in
    data/c3po/SOUL.md|data/r2d2/SOUL.md|data/c3po/config.example.yaml|data/r2d2/config.example.yaml|data/c3po/.env.example|data/r2d2/.env.example|.env.example) ;;
    data/*|.env|.env.*|*/.env|*/.env.*|backups/*|*.pem|*.key|*.db|*.sqlite*) printf 'Review forbidden tracked path: %s\n' "$path" >&2; failed=1;;
  esac
done < <(git ls-files -z)
exit "$failed"
