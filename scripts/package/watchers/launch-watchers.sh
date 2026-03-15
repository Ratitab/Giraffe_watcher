#!/usr/bin/env bash
# Start ActivityWatch watchers (window + afk). Copies bundled config on first run.
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SOURCE="${SCRIPT_DIR}/aw-client.toml"

# platformdirs: Linux ~/.config/activitywatch, macOS ~/Library/Application Support/activitywatch
if [[ "$(uname)" == "Darwin" ]]; then
  CONFIG_DIR="${HOME}/Library/Application Support/activitywatch/aw-client"
else
  CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/activitywatch/aw-client"
fi
CONFIG_FILE="${CONFIG_DIR}/aw-client.toml"

mkdir -p "$CONFIG_DIR"
if [[ -f "$CONFIG_SOURCE" ]]; then
  cp "$CONFIG_SOURCE" "$CONFIG_FILE"
fi

cd "$SCRIPT_DIR"
./aw-watcher-window/aw-watcher-window &
./aw-watcher-afk/aw-watcher-afk &
echo "ActivityWatch watchers started. Leave this window open or run them in the background."
