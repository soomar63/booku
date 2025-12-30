#!/bin/bash

# Buku + Rofi bookmark launcher with browser chooser
# Dependencies: buku, rofi, sed, awk, proxychains

# ----------------------------
# Step 1: Select bookmark
# ----------------------------

BOOKMARK_LINE=$(buku -p -f 4 \
| sed 's/^[0-9]\+\. *//' \
| rofi -theme arthur -dmenu -i -p 'Bookmarks:')

# Exit if nothing selected
[ -z "$BOOKMARK_LINE" ] && exit 0

# Extract URL (buku output is tab-separated)
BOOKMARK_URL=$(echo "$BOOKMARK_LINE" | awk -F'\t' '{print $2}')

# Safety check
[ -z "$BOOKMARK_URL" ] && exit 1

# ----------------------------
# Step 2: Select browser (display names only)
# ----------------------------

BROWSER_CHOICE=$(printf "%s\n" \
"Epiphany" \
"Epiphany (Proxy)" \
"Falkon" \
"Firefox" \
"Chromium" \
| rofi -theme arthur -dmenu -i -p 'Open with:')

# Exit if nothing selected
[ -z "$BROWSER_CHOICE" ] && exit 0

# ----------------------------
# Step 3: Execute mapped command
# ----------------------------

case "$BROWSER_CHOICE" in
    "Epiphany")
        epiphany-browser "$BOOKMARK_URL" >/dev/null 2>&1 &
        ;;
    "Epiphany (Proxy)")
        proxychains -q epiphany-browser "$BOOKMARK_URL" >/dev/null 2>&1 &
        ;;
    "Falkon")
        falkon "$BOOKMARK_URL" >/dev/null 2>&1 &
        ;;
    "Firefox")
        firefox "$BOOKMARK_URL" >/dev/null 2>&1 &
        ;;
    "Chromium")
        chromium "$BOOKMARK_URL" >/dev/null 2>&1 &
        ;;
esac
