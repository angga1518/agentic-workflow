#!/usr/bin/env bash
# Install agentic-workflow skills by symlinking skills/<name> into a target dir.
# Dry-run by default. Usage:
#   scripts/install.sh [--dry-run] [--apply] [--target=<dir>]
# Default target: ${HOME}/.agents/skills
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
TARGET="${HOME}/.agents/skills"
APPLY=0
STAMP="$(date +%Y%m%d)"

usage() {
  cat <<'EOF'
Usage: install.sh [options]

Symlink every skills/<name> directory into <target>/<name>.

Options:
  --dry-run            Show planned actions only (default).
  --apply              Perform the changes.
  --target=<dir>       Target skills directory (default: ~/.agents/skills).
  -h, --help           Show this help.

Existing entries are never overwritten: a real file/dir or a symlink pointing
elsewhere is moved to <target>/<name>.bak-<YYYYMMDD> (with a numeric suffix if
that backup already exists), then replaced by the symlink.
EOF
}

for arg in "$@"; do
  case "$arg" in
    --dry-run) APPLY=0 ;;
    --apply) APPLY=1 ;;
    --target=*) TARGET="${arg#--target=}" ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown argument: $arg" >&2; usage >&2; exit 2 ;;
  esac
done

if [[ -z "$TARGET" ]]; then
  echo "Target must not be empty." >&2
  exit 2
fi

# Normalize target: expand a leading ~ and make it absolute where possible.
case "$TARGET" in
  "~") TARGET="$HOME" ;;
  "~/"*) TARGET="$HOME/${TARGET#\~/}" ;;
esac
if [[ "$TARGET" != /* ]]; then
  TARGET="$(pwd -P)/$TARGET"
fi

shopt -s nullglob
skill_dirs=("$REPO_ROOT"/skills/*/)
if (( ${#skill_dirs[@]} == 0 )); then
  echo "No skills found under $REPO_ROOT/skills" >&2
  exit 1
fi

mode="DRY-RUN"
(( APPLY )) && mode="APPLY"
echo "[$mode] repo=$REPO_ROOT target=$TARGET"

if (( APPLY )); then
  mkdir -p "$TARGET"
fi

backup_path() {
  local base="$1" candidate="${1}.bak-${STAMP}" n=1
  while [[ -e "$candidate" || -L "$candidate" ]]; do
    candidate="${base}.bak-${STAMP}.${n}"
    n=$((n + 1))
  done
  printf '%s\n' "$candidate"
}

linked=0; unchanged=0; replaced=0
for dir in "${skill_dirs[@]}"; do
  src="${dir%/}"
  name="$(basename "$src")"
  dest="$TARGET/$name"

  if [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]; then
    echo "  ok        $name (already linked)"
    unchanged=$((unchanged + 1))
    continue
  fi

  if [[ -e "$dest" || -L "$dest" ]]; then
    backup="$(backup_path "$dest")"
    if (( APPLY )); then
      mv "$dest" "$backup"
      ln -s "$src" "$dest"
      echo "  backup    $name -> $(basename "$backup")"
      echo "  linked    $name -> $src"
    else
      echo "  would mv  $name -> $(basename "$backup")"
      echo "  would ln  $name -> $src"
    fi
    replaced=$((replaced + 1))
  else
    if (( APPLY )); then
      ln -s "$src" "$dest"
      echo "  linked    $name -> $src"
    else
      echo "  would ln  $name -> $src"
    fi
    linked=$((linked + 1))
  fi
done

echo "[$mode] summary: new=$linked replaced=$replaced unchanged=$unchanged total=${#skill_dirs[@]}"
if (( ! APPLY )); then
  echo "Dry-run only. Re-run with --apply to make these changes."
fi
