#!/bin/bash
set -e

# Folder this script lives in (repo root)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

TEMPLATE="$SCRIPT_DIR/adobe.desktop.template"
DESKTOP_DIR="${XDG_DESKTOP_DIR:-$HOME/Desktop}"
[ -d "$DESKTOP_DIR" ] || DESKTOP_DIR="$HOME/Escritorio"

OUT_FILE="$DESKTOP_DIR/adobe.desktop"

if [ ! -f "$TEMPLATE" ]; then
    echo "Template not found: $TEMPLATE"
    exit 1
fi

mkdir -p "$DESKTOP_DIR"
sed "s|__REPO_DIR__|$SCRIPT_DIR|g" "$TEMPLATE" > "$OUT_FILE"
chmod +x "$OUT_FILE"

# Also install it in the applications menu
APPS_DIR="$HOME/.local/share/applications"
mkdir -p "$APPS_DIR"
cp "$OUT_FILE" "$APPS_DIR/adobe.desktop"

# Some desktop environments (GNOME/Nautilus) mark desktop .desktop files
# as "untrusted" until manually authorized
if command -v gio >/dev/null 2>&1; then
    gio set "$OUT_FILE" metadata::trusted true 2>/dev/null || true
fi

echo "Launcher installed at: $OUT_FILE"
echo "If the icon doesn't run on double-click, right-click it -> 'Allow Launching' (depends on your desktop environment)."
