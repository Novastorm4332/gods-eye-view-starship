#!/usr/bin/env bash
# Remove the Starship add-on from a God's Eye View checkout.
#   ./uninstall.sh /path/to/gods-eye-view
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
cd "${1:-.}"
git apply -R "$here/starship.patch"
rm -rf public/models/starship
echo "Removed."
