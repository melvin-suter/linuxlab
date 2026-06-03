#!/bin/bash

if docker exec lab-ubuntu-01 bash -c 'test -f /etc/cron.d/upskill-heartbeat && grep -E "^\* \* \* \* \* root .*heartbeat.*>> */tmp/upskill-10/heartbeat.log" /etc/cron.d/upskill-heartbeat >/dev/null'; then
    echo "OK:   cron heartbeat job created"
else
    echo "FAIL: /etc/cron.d/upskill-heartbeat is missing or has the wrong schedule/command"
fi
