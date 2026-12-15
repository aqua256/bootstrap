#!/usr/bin/env bash

# Configure Google Chrome policies and set Chrome as the default browser
# Restart Chrome (or click "Reload policies" in chrome://policy) to apply changes

set -eu

# Disable built-in generative AI features and local model downloads
defaults write com.google.Chrome GenAiDefaultSettings -int 2
defaults write com.google.Chrome AIModeSettings -int 1
defaults write com.google.Chrome GeminiSettings -int 1
defaults write com.google.Chrome GenAILocalFoundationalModelSettings -int 1

# Hide the toolbar Home button
defaults write com.google.Chrome ShowHomeButton -bool false

# Set Google Chrome as the default browser (macOS may show a confirmation dialog)
# Query NSWorkspace directly because defaultbrowser compares bundle IDs
# case-sensitively and fails to match com.google.Chrome on newer macOS versions
is_chrome_default_browser() {
    local current
    current="$(osascript -l JavaScript -e '
        ObjC.import("AppKit");
        var ws = $.NSWorkspace.sharedWorkspace;
        ["http://example.com", "https://example.com"].every(function(u) {
            var appUrl = ws.URLForApplicationToOpenURL($.NSURL.URLWithString(u));
            if (!appUrl || appUrl.isNil()) return false;
            var bundle = $.NSBundle.bundleWithURL(appUrl);
            if (!bundle || bundle.isNil()) return false;
            var id = ObjC.unwrap(bundle.bundleIdentifier);
            return typeof id === "string" && id.toLowerCase() === "com.google.chrome";
        });
    ' 2> /dev/null || true)"
    [ "$current" = "true" ]
}

if is_chrome_default_browser; then
    echo "Google Chrome is already the default browser"
elif command -v defaultbrowser > /dev/null 2>&1; then
    echo "Setting Google Chrome as the default browser (confirm the macOS prompt if shown)"
    if ! defaultbrowser chrome; then
        echo "WARNING: could not set Google Chrome as the default browser, set it manually once Chrome is installed" >&2
    fi
else
    echo "WARNING: defaultbrowser is not installed, skipping default browser setup" >&2
fi
