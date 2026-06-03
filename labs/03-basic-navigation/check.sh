#!/bin/bash

# This lab is primarily manual. We verify the navigation environment exists.

set -e

if docker compose exec ubuntu-01 bash -lc 'test -d /tmp/upskill-03/projects/logs/notes'; then
    echo "OK:   navigation directory exists. Use cd, pwd, and history as described in the guide."
else
    echo "FAIL: /tmp/upskill-03/projects/logs/notes does not exist"
    exit 1
fi
