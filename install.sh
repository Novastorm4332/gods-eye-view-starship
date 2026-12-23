#!/usr/bin/env bash
# Add live Starship flights to a God's Eye View checkout.
#   ./install.sh /path/to/gods-eye-view
# Applies starship.patch (code, translations, docs) and copies the models.
# Undo with ./uninstall.sh /path/to/gods-eye-view.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
target="${1:-.}"
cd "$target"
if ! grep -q '"name": "gods-eye-view"' package.json 2>/dev/null; then
  echo "Not a God's Eye View checkout: $target" >&2
  exit 1
fi
if [ -f src/starship/live.js ]; then
  echo "Already installed (src/starship/live.js exists)." >&2
  exit 1
fi
if git apply --check "$here/starship.patch" 2>/dev/null; then
  git apply "$here/starship.patch"
elif git apply --3way --check "$here/starship.patch" 2>/dev/null; then
  git apply --3way "$here/starship.patch"
  echo "Applied with a 3-way merge; check 'git status' for conflicts."
else
  echo "The patch does not apply to this version of God's Eye View." >&2
  echo "It was made against bilawalsidhu/gods-eye-view main of 2026-12-22;" >&2
  echo "see the add-on's README for the version it was tested with." >&2
  exit 1
fi
mkdir -p public/models/starship
cp "$here"/models/*.glb public/models/starship/
cat <<'MSG'
Installed. The layer is off until the server is told where the feed is:
add these to .env (or the environment) and restart:

  STARSHIP_FEED_URL=default
  STARSHIP_WEBCAST_URL=default

stardash.live is one person's unofficial tracker with no published terms:
please be gentle with it (the relay polls only while a browser is open).
MSG
