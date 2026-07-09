#!/usr/bin/env bash
#
# Bootstraps a new project from this template:
#   - renames the project in package.json, the READMEs and docker-compose.yml
#   - wipes the template's git history and starts a fresh repo at v0.1.0
#   - deletes itself
#
# Usage: ./bootstrap.sh "My New Project"
set -euo pipefail

main() {
  local raw="${1:-}"
  if [ -z "$raw" ]; then
    echo "Usage: ./bootstrap.sh \"My New Project\"" >&2
    exit 1
  fi

  # Run from the script's own directory (repo root).
  cd "$(cd "$(dirname "$0")" && pwd)"
  local self
  self="$(basename "$0")"

  # Display title = what you typed; slug = kebab-case for package/container names.
  local title="$raw"
  local slug
  slug="$(printf '%s' "$raw" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//')"
  if [ -z "$slug" ]; then
    echo "❌ Invalid name: \"$raw\" produced an empty slug." >&2
    exit 1
  fi

  echo "→ Project name : $title"
  echo "→ Package slug : $slug"

  # package.json "name" + reset version to 0.1.0 (the template itself may be higher)
  npm pkg set name="$slug" version="0.1.0" >/dev/null

  # README titles (replace the first line / H1)
  local f
  for f in README.md README.pt-br.md; do
    [ -f "$f" ] || continue
    { printf '# %s\n' "$title"; tail -n +2 "$f"; } >"$f.tmp" && mv "$f.tmp" "$f"
  done

  # docker-compose container names (nodejs-template-app/-db → <slug>-app/-db)
  if [ -f docker-compose.yml ]; then
    sed "s/nodejs-template/$slug/g" docker-compose.yml >docker-compose.yml.tmp &&
      mv docker-compose.yml.tmp docker-compose.yml
  fi

  # Fresh git history at v0.1.0
  rm -rf .git
  rm -f -- "$self" # remove this script before the initial commit
  git init -q
  git add -A
  git commit -qm "chore: initial commit"
  git branch -M main
  git tag v0.1.0

  echo "✅ Fresh repo initialized at v0.1.0 (branch: main)."
  echo "   Next: pnpm install → tweak src/config/env.ts + .env.example → git remote add origin … → git push -u origin main --follow-tags"
}

main "$@"
