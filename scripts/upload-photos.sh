#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <album>" >&2
  echo "Album is a slug or title, e.g. ceremony or \"Bride & Groom\"." >&2
  exit 1
fi

if [[ ! -f .env.local ]]; then
  echo "Missing .env.local. Run: vercel env pull" >&2
  exit 1
fi

exec node --env-file=.env.local ./node_modules/.bin/tsx scripts/process-photos.ts "$1"
