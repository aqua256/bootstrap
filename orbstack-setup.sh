#!/usr/bin/env bash

# Configure and start OrbStack so Docker and Linux machines work out of the box

set -eu

if ! command -v orbctl &> /dev/null; then
    echo "OrbStack is not installed, skipping"
    exit 0
fi

orbctl config set app.start_at_login true
orbctl config set setup.use_admin true

if [ "$(orbctl status 2> /dev/null || true)" = "Running" ]; then
    echo "All good"
else
    orbctl start
fi

if command -v docker &> /dev/null \
    && docker context inspect orbstack &> /dev/null \
    && [ "$(docker context show 2> /dev/null || true)" != "orbstack" ]; then
    docker context use orbstack > /dev/null
fi
