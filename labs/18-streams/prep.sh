#!/bin/bash

docker exec lab-ubuntu-01 bash -c '
rm -rf /tmp/upskill-18
mkdir -p /tmp/upskill-18/logs
cat > /tmp/upskill-18/messages.txt <<EOF
hello world
this is a test
hello again
goodbye
HELLO upper
EOF
cat > /tmp/upskill-18/data.txt <<EOF
name age city
alice 30 seattle
bob 25 austin
carol 28 portland
EOF
cat > /tmp/upskill-18/users.csv <<EOF
alice,active,admin
bob,pending,user
carol,active,guest
dave,disabled,user
EOF
cat > /tmp/upskill-18/numbers.txt <<EOF
1
2
3
4
EOF
cat > /tmp/upskill-18/logs/application.log <<EOF
2026-06-01 10:00:00 INFO Starting app
2026-06-01 10:01:00 WARNING Low memory
2026-06-01 10:02:00 error Disk full
2026-06-01 10:03:00 WARNING High CPU
EOF
cat > /tmp/upskill-18/logs/other.log <<EOF
2026-06-01 11:00:00 INFO Another event
EOF
rm -f /tmp/upskill-18/out.txt
rm -f /tmp/upskill-18/err.txt
rm -f /tmp/upskill-18/quiet.txt
rm -f /tmp/upskill-18/warnings.txt
rm -f /tmp/upskill-18/active-users.txt
rm -f /tmp/upskill-18/users-waiting.csv
rm -f /tmp/upskill-18/xargs-gzipped.txt
rm -f /tmp/upskill-18/doubled.txt
rm -f /tmp/upskill-18/hello-count.txt
rm -f /tmp/upskill-18/data-column3.txt
rm -f /tmp/upskill-18/redirection-note.txt
rm -f /tmp/upskill-18/*.gz
'
