#!/usr/bin/env bash
# Freefall 一键安装 + 体检（macOS 14+）。不抓 key、不自动 --live。
set -euo pipefail
IFS=$'\n\t'

if [[ "$(uname -s)" != "Darwin" ]]; then echo "Freefall only supports macOS 14+"; exit 1; fi
major=$(sw_vers -productVersion | cut -d. -f1)
if [[ "${major:-0}" -lt 14 ]]; then echo "macOS 14+ required (found $(sw_vers -productVersion))"; exit 1; fi
command -v git >/dev/null || { echo "git missing"; exit 1; }
if ! xcode-select -p >/dev/null 2>&1; then echo "Run: xcode-select --install"; exit 1; fi

DIR="${FREEFALL_DIR:-$HOME/freefall}"
if [[ ! -d "$DIR/.git" ]]; then
  git clone https://github.com/walidboulanouar/freefall "$DIR"
fi
cd "$DIR"
make app
echo
echo "== doctor =="
make doctor || true
echo
echo "Next: make demo (dry-run, no key needed)"
echo "Then: freefall run --dry-run --text \"...\" --provider ... (see SKILL.md)"
