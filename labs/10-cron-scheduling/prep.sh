#!/bin/bash

docker exec lab-ubuntu-01 bash -c '
rm -rf /tmp/upskill-10
mkdir -p /tmp/upskill-10
rm -f /etc/cron.d/upskill-heartbeat /tmp/upskill-10/heartbeat.log
'
