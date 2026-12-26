#!/usr/bin/env bash
# Public hygiene scan. Exits 1 when a private or secret-looking string is found.
set -euo pipefail
cd "$(dirname "$0")/.."
pattern='(clerraesg|/Users/[a-z]+|ghp_|gho_|github_pat_|AKIA|sk-[A-Za-z0-9]{8,}|[A-Za-z0-9-]\.local\b|192\.168\.|10\.[0-9]+\.[0-9]+\.[0-9]+|172\.(1[6-9]|2[0-9]|3[01])\.)'
if hits=$(grep -RInE "$pattern" . --exclude-dir=.git --exclude='hygiene-scan.sh' 2>/dev/null); then
  echo "$hits"
  echo "HYGIENE FAIL: remove or genericize the lines above." >&2
  exit 1
fi
echo "HYGIENE OK: no private paths, tokens, internal hosts, or client names."
