#!/usr/bin/env bash
# Install the two Skydive skills into the local DSH skill root (~/.dsh/skills).
set -euo pipefail
cd "$(dirname "$0")"
DEST="${DSH_SKILLS_DIR:-$HOME/.dsh/skills}"
mkdir -p "$DEST"
for d in skills/*/; do
  name="$(basename "$d")"
  rm -rf "$DEST/$name"
  cp -R "$d" "$DEST/$name"
  echo "installed $DEST/$name"
done
echo "Done. Restart DSH or start a new session — skills are discovered at session start."
