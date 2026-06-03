#!/bin/bash

if docker exec lab-ubuntu-01 bash -c 'id developer1 >/dev/null 2>&1 && test -d /home/developer1 && id -nG developer1 | grep -w devteam >/dev/null'; then
    echo "OK:   user developer1 created and added to devteam"
else
    echo "FAIL: developer1 or devteam membership is missing"
fi
