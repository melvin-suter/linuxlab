#!/bin/bash

docker exec lab-ubuntu-01 bash -c '
rm -rf /tmp/upskill-19
mkdir -p /tmp/upskill-19
echo "version=1" > /tmp/upskill-19/config-v1.txt
rm -f /tmp/upskill-19/current-config /tmp/upskill-19/config-hardlink.txt
'
