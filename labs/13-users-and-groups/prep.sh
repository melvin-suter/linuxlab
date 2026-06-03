#!/bin/bash

docker exec lab-ubuntu-01 bash -c '
userdel -r developer1 2>/dev/null || true
groupdel devteam 2>/dev/null || true
'
