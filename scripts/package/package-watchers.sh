#!/usr/bin/env bash
# Build a watchers-only package for macOS or Windows (run on the target OS).
# Usage: SERVER_HOST=host [SERVER_PORT=443] [SERVER_PROTOCOL=https] [AUTH_TOKEN=...] ./scripts/package/package-watchers.sh
# For ngrok: SERVER_HOST=your-id.ngrok-free.dev SERVER_PORT=443 SERVER_PROTOCOL=https
# Result: dist/activitywatch-watchers/ (folder + zip); on Windows also .exe installer.

set -e
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT"

SERVER_HOST="${SERVER_HOST:-127.0.0.1}"
SERVER_PORT="${SERVER_PORT:-5600}"
SERVER_PROTOCOL="${SERVER_PROTOCOL:-http}"
# Optional: override token; default uses the one in the template
AUTH_TOKEN="${AUTH_TOKEN:-}"

echo "Building ActivityWatch watchers package (SERVER_HOST=$SERVER_HOST, port=$SERVER_PORT, protocol=$SERVER_PROTOCOL)..."

# Build both watchers (ensure deps then package)
for dir in aw-watcher-afk aw-watcher-window; do
  echo "Building $dir..."
  (cd "$dir" && make build && make package)
done

# Assemble dist/activitywatch-watchers
OUT="dist/activitywatch-watchers"
rm -rf "$OUT"
mkdir -p "$OUT"

cp -r aw-watcher-afk/dist/aw-watcher-afk "$OUT/"
cp -r aw-watcher-window/dist/aw-watcher-window "$OUT/"

# Config from template
sed -e "s/SERVER_HOST/$SERVER_HOST/g" -e "s/SERVER_PORT/$SERVER_PORT/g" -e "s/SERVER_PROTOCOL/$SERVER_PROTOCOL/g" scripts/package/watchers/aw-client.toml.template > "$OUT/aw-client.toml"
if [[ -n "$AUTH_TOKEN" ]]; then
  # Replace auth_token in both [server] and [server-testing] (simple approach: replace the long JWT)
  if [[ "$(uname)" == "Darwin" ]]; then
    sed -i '' "s|auth_token = \"[^\"]*\"|auth_token = \"$AUTH_TOKEN\"|g" "$OUT/aw-client.toml"
  else
    sed -i "s|auth_token = \"[^\"]*\"|auth_token = \"$AUTH_TOKEN\"|g" "$OUT/aw-client.toml"
  fi
fi

# Launchers and README
cp scripts/package/watchers/launch-watchers.sh "$OUT/"
cp scripts/package/watchers/launch-watchers.bat "$OUT/"
cp scripts/package/watchers/README.txt "$OUT/"
chmod +x "$OUT/launch-watchers.sh"

# Platform-specific
if [[ "$(uname)" == "Darwin" ]]; then
  # macOS: .command so user can double-click
  printf '#!/bin/bash\ncd "$(dirname "$0")" && ./launch-watchers.sh\n' > "$OUT/Start ActivityWatch Watchers.command"
  chmod +x "$OUT/Start ActivityWatch Watchers.command"
  # Zip
  (cd dist && zip -r activitywatch-watchers-macos.zip activitywatch-watchers)
  echo "Created dist/activitywatch-watchers-macos.zip"
elif [[ "$(uname)" == "Linux" ]]; then
  (cd dist && zip -r activitywatch-watchers-linux.zip activitywatch-watchers)
  echo "Created dist/activitywatch-watchers-linux.zip"
else
  # Windows (MSYS2/MINGW)
  cp "$OUT/launch-watchers.bat" "$OUT/Start ActivityWatch Watchers.bat"
  # Inno Setup (if available)
  INNO="/c/Program Files (x86)/Inno Setup 6/ISCC.exe"
  if [[ -f "$INNO" ]]; then
    VERSION="${AW_VERSION:-0.2.0}"
    env AW_VERSION="$VERSION" "$INNO" scripts/package/activitywatch-watchers.iss
    echo "Created dist/activitywatch-watchers-setup.exe (or similar)"
  else
    echo "Inno Setup not found; skipping .exe installer. Create dist/activitywatch-watchers/ zip manually."
  fi
  (cd dist && 7z a -r activitywatch-watchers-windows.zip activitywatch-watchers 2>/dev/null || zip -r activitywatch-watchers-windows.zip activitywatch-watchers)
  echo "Created dist/activitywatch-watchers-windows.zip"
fi

echo "Done. Output in dist/activitywatch-watchers/ and dist/*.zip"
