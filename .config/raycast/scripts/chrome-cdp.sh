#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Chrome CDP
# @raycast.mode silent
# @raycast.packageName Browser
# @raycast.argument1 { "type": "dropdown", "placeholder": "Profile", "data": [{"title": "Work (9222)", "value": "work"}, {"title": "Personal (9223)", "value": "personal"}] }

# Optional parameters:
# @raycast.icon /Applications/Google Chrome.app/Contents/Resources/app.icns
# @raycast.needsConfirmation false

# Documentation:
# @raycast.description Launch Chrome with remote debugging (CDP) for agent-browser
# @raycast.author carlo

# Thin wrapper: the logic lives in the `chrome-cdp` CLI (dotfiles .local/bin, on PATH).
# Absolute path because launchers don't load ~/.zshrc's PATH.
exec "$HOME/dotfiles/.local/bin/chrome-cdp" "${1:-work}"
