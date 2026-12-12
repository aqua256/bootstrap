#!/usr/bin/env bash

# Open Internet Accounts so Gmail can be signed in through the browser (OAuth)
# Re-trigger the prompt with: ./mail-setup.sh --reset

ACCOUNTS_SETTINGS="x-apple.systempreferences:com.apple.Internet-Accounts-Settings.extension"
PREF_DOMAIN="com.aqua256.bootstrap"
PREF_KEY="mail-configured"

set -eu

if [ "${1:-}" = "--reset" ]; then
    defaults delete "$PREF_DOMAIN" "$PREF_KEY" 2> /dev/null || true
fi

if [ "$(defaults read "$PREF_DOMAIN" "$PREF_KEY" 2> /dev/null || true)" = "1" ]; then
    echo "All good"
    exit 0
fi

echo "Add your Gmail account: click 'Add Account...', choose Google,"
echo "sign in through the browser and keep Mail enabled"
open "$ACCOUNTS_SETTINGS"
read -r -p "Press enter once it's added (or type 's' to skip for now)... " reply < /dev/tty

if [ "${reply:-}" != "s" ] && [ "${reply:-}" != "S" ]; then
    defaults write "$PREF_DOMAIN" "$PREF_KEY" -bool true
fi
