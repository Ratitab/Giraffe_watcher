#!/bin/bash
# Run once from repo root to finish flattening: submodules are now normal folders.
# Then commit and push so GitHub has all the code, not links.
set -e
cd "$(dirname "$0")/.."
git rm --cached aw-client aw-core aw-server aw-watcher-afk aw-watcher-window aw-qt aw-server-rust aw-watcher-input aw-tauri awatcher aw-notify 2>/dev/null || true
git add aw-client aw-core aw-server aw-watcher-afk aw-watcher-window aw-qt aw-server-rust aw-watcher-input aw-tauri awatcher aw-notify
git add -A
git status
echo ""
echo "Run: git commit -m 'Flatten submodules: all code in repo' && git push origin master"
