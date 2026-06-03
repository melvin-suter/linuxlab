#!/bin/bash

docker exec lab-ubuntu-01 bash -c '
rm -rf /tmp/upskill-07
mkdir -p /tmp/upskill-07
rm -f /tmp/upskill-07/sshd-full-output.txt
rm -f /tmp/upskill-07/sshd-pid.txt
rm -f /tmp/upskill-07/sshd-user.txt
rm -f /tmp/upskill-07/high-usage-process.txt
rm -f /tmp/upskill-07/high-usage-pid.txt
'
