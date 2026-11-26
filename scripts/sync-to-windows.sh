#!/usr/bin/env bash
# Copies the shared hackathon content from this demo repo into the Windows
# attendee repo, so the two cannot drift. Windows-only files (README.md,
# .vscode/settings.json, progress.md) live in the Windows repo and are not
# touched. Demo-only files (.devcontainer, .github/workflows, scripts/) are
# not copied.
#
# Usage: scripts/sync-to-windows.sh [path-to-windows-repo]
#        default: ../tf-agentic-hackathon-windows
set -euo pipefail

SRC="$(cd "$(dirname "$0")/.." && pwd)"
DEST="${1:-$SRC/../tf-agentic-hackathon-windows}"
mkdir -p "$DEST"

rsync -a --delete \
  --exclude '/.git' \
  --exclude '/.devcontainer/' \
  --exclude '/.github/workflows/' \
  --exclude '/scripts/' \
  --exclude '/README.md' \
  --exclude '/progress.md' \
  --exclude '/.vscode/settings.json' \
  --exclude '.terraform/' \
  --exclude '.terraform.lock.hcl' \
  --exclude '/specs/' \
  --exclude '/modules/' \
  "$SRC/" "$DEST/"

echo "Synced shared content from $SRC to $DEST"
