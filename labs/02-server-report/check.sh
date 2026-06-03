#!/bin/bash

# This lab is manual review only.
# Verify the ubuntu-01 container is reachable and the core commands are available.

set -e

docker compose exec ubuntu-01 bash -lc 'command -v cat >/dev/null && command -v uname >/dev/null && command -v uptime >/dev/null && command -v df >/dev/null'

echo "OK:   manual lab - commands available. Read the guide and inspect output on ubuntu-01."
