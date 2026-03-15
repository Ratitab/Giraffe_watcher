# Building watchers-only installers (macOS & Windows)

You build **once** on your side. You get **files** (zips / setup.exe). You give those files to employees. **Employees never build anything** – they only install/unzip and run.

## What employees get (no build, no Python)

- **Windows**: `activitywatch-watchers-setup.exe` → they run it, then use “Start ActivityWatch Watchers” from the Start Menu.
- **macOS**: `activitywatch-watchers-macos.zip` → they unzip and double‑click “Start ActivityWatch Watchers.command”.
- **Linux**: `activitywatch-watchers-linux.zip` → they unzip and run `./launch-watchers.sh`.

No Python, no repo, no `make` on their machines.

---

## Where you build (your machine or CI)

You need to **produce** those files somewhere:

- **macOS .zip**: Build on a **Mac** (PyInstaller + optional Swift for aw-watcher-window).
- **Windows .exe / .zip**: Build on **Windows** (PyInstaller + Inno Setup 6).
- **Linux .zip**: Build on Linux (or WSL).

So: one Mac build → one macOS zip. One Windows build → one Windows installer.

**No Mac or Windows machine?** Use CI: run the **“Package watchers”** workflow (Actions → Package watchers → Run workflow). Optionally set **Server host** (e.g. `activitywatch.yourcompany.com`). When it finishes, download the **activitywatch-watchers-macos** and **activitywatch-watchers-windows** artifacts. Those are the files you give to employees.

## Prerequisites (on the machine that runs the build)

- **Full project build once** (from repo root):  
  `make build`
- **macOS**: Xcode Command Line Tools.
- **Windows**: [Inno Setup 6](https://jrsoftware.org/isinfo.php) for the .exe installer.

## Build the package (on that machine)

From the **repository root**:

```bash
export SERVER_HOST=activitywatch.yourcompany.com
# optional: export AUTH_TOKEN=...
make package-watchers
```

Or:

```bash
SERVER_HOST=192.168.1.10 bash scripts/package/package-watchers.sh
```

## Output (the files you give to employees)

- **All**: `dist/activitywatch-watchers/` (folder you can zip yourself if needed).
- **macOS**: `dist/activitywatch-watchers-macos.zip`.
- **Linux**: `dist/activitywatch-watchers-linux.zip`.
- **Windows**: `dist/activitywatch-watchers-windows.zip` and `dist/activitywatch-watchers-setup.exe` (if Inno Setup is installed).

## What employees do (again: no build)

1. **Install**: run the setup (Windows) or unzip the .zip (macOS/Linux).
2. **Start**: run **Start ActivityWatch Watchers** (shortcut or .bat / .command / .sh). Config (server + token) is already in the package.
3. Leave the watchers running; open the dashboard URL you gave them.
