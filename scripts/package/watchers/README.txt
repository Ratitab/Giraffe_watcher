ActivityWatch Watchers (client package)
========================================

This package contains only the watchers that send your activity to a central
ActivityWatch server. It does not include the server or the desktop app.

WHAT'S INCLUDED
- aw-watcher-window: tracks active window title
- aw-watcher-afk: tracks AFK (away from keyboard) state
- aw-client.toml: config (server URL and auth token) – already set for your organization

HOW TO START (after installation)

  Windows: Double-click "Start ActivityWatch Watchers.bat"
           Or run it from the Start Menu shortcut.

  macOS:   Double-click "Start ActivityWatch Watchers.command"
           Or in Terminal: open the folder and run ./launch-watchers.sh

  Linux:   Run ./launch-watchers.sh from this folder

The watchers run in the background. Leave them running so your activity is
sent to the server. To view your data, open the dashboard URL your admin
provided (e.g. https://activitywatch.yourcompany.com).

TROUBLESHOOTING
- "Another instance is already running": You already have the watchers running.
  Close the other instance or run: pkill -f aw-watcher-window; pkill -f aw-watcher-afk
- No data in dashboard: Check that your machine can reach the server (ping or
  open the dashboard URL in a browser). Ensure the config aw-client.toml has
  the correct hostname and auth_token.
