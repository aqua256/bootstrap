#!/usr/bin/env bash

# Configure Google Chrome policies and set Chrome as the default browser
# Restart Chrome (or click "Reload policies" in chrome://policy) to apply changes

set -eu

# Disable built-in generative AI features
defaults write com.google.Chrome GenAiDefaultSettings -int 2
defaults write com.google.Chrome AIModeSettings -int 1
defaults write com.google.Chrome GeminiSettings -int 1

# Hide the bookmarks bar and toolbar Home button
defaults write com.google.Chrome BookmarkBarEnabled -bool false
defaults write com.google.Chrome ShowHomeButton -bool false

# Set Google Chrome as the default browser (macOS may show a confirmation dialog)
if command -v defaultbrowser > /dev/null 2>&1; then
    if defaultbrowser | grep -qx '\* chrome'; then
        echo "Google Chrome is already the default browser"
    else
        echo "Setting Google Chrome as the default browser (confirm the macOS prompt if shown)"
        if ! defaultbrowser chrome; then
            echo "WARNING: could not set Google Chrome as the default browser, set it manually once Chrome is installed" >&2
        fi
    fi
else
    echo "WARNING: defaultbrowser is not installed, skipping default browser setup" >&2
fi
