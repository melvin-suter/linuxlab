#!/bin/bash

docker exec lab-ubuntu-01 bash -c '
rm -rf /tmp/upskill-17
mkdir -p /tmp/upskill-17/logs
cat > /tmp/upskill-17/logs/app.log <<EOF
2026-06-01 10:00:00 INFO Application started
2026-06-01 10:00:01 WARN Low disk space
2026-06-01 10:00:02 ERROR Unable to open file
2026-06-01 10:00:03 CRITICAL System failure
2026-06-01 10:00:04 INFO User login
2026-06-01 10:00:05 WARN Configuration deprecated
2026-06-01 10:00:06 ERROR Database connection lost
EOF
cat > /tmp/upskill-17/logs/system.log <<EOF
2026-06-01 09:59:00 INFO System startup
2026-06-01 10:05:00 WARN High memory usage
2026-06-01 10:10:00 CRITICAL Kernel panic
EOF
cat > /tmp/upskill-17/logs/db.log <<EOF
2026-06-01 10:15:00 INFO DB connection opened
2026-06-01 10:16:00 ERROR Query timeout
2026-06-01 10:17:00 INFO DB connection closed
EOF
rm -f /tmp/upskill-17/error-count.txt
rm -f /tmp/upskill-17/critical-logs.txt
rm -f /tmp/upskill-17/app-header.txt
rm -f /tmp/upskill-17/compressed-logs.txt
rm -f /tmp/upskill-17/logrotate.conf
rm -f /tmp/upskill-17/logs-after-rotate.txt
rm -f /tmp/upskill-17/warnings.txt
rm -f /tmp/upskill-17/level-count.txt
rm -f /tmp/upskill-17/app-sed.log
rm -f /tmp/upskill-17/logrotate-note.txt
'
