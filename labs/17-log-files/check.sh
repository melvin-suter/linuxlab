#!/bin/bash

set -e

check_file() {
  if ! docker exec lab-ubuntu-01 bash -c "test -f $1"; then
    echo "FAIL: $1 missing"
    exit 1
  fi
}

check_file "/tmp/upskill-17/error-count.txt"
check_file "/tmp/upskill-17/critical-logs.txt"
check_file "/tmp/upskill-17/app-header.txt"
check_file "/tmp/upskill-17/compressed-logs.txt"
check_file "/tmp/upskill-17/logrotate.conf"
check_file "/tmp/upskill-17/logs-after-rotate.txt"
check_file "/tmp/upskill-17/warnings.txt"
check_file "/tmp/upskill-17/level-count.txt"
check_file "/tmp/upskill-17/app-sed.log"
check_file "/tmp/upskill-17/logrotate-note.txt"

if ! docker exec lab-ubuntu-01 bash -c 'grep -qE "^[0-9]+$" /tmp/upskill-17/error-count.txt && grep -q "2" /tmp/upskill-17/error-count.txt'; then
  echo "FAIL: error-count.txt should contain the number of ERROR lines"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'grep -q "system.log\|db.log" /tmp/upskill-17/critical-logs.txt'; then
  echo "FAIL: critical-logs.txt should list logs with CRITICAL entries"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-17/logs/system.log.gz && test -f /tmp/upskill-17/logs/db.log.gz'; then
  echo "FAIL: system.log.gz and db.log.gz must exist"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'grep -q "app.log.1.gz" /tmp/upskill-17/logs-after-rotate.txt'; then
  echo "FAIL: logs-after-rotate.txt should show rotated app log"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'grep -q "WARNING" /tmp/upskill-17/warnings.txt'; then
  echo "FAIL: warnings.txt should contain WARNING lines"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'grep -q "ERROR" /tmp/upskill-17/level-count.txt && grep -q "WARN" /tmp/upskill-17/level-count.txt'; then
  echo "FAIL: level-count.txt should include log level counts"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'grep -q "WARNING" /tmp/upskill-17/app-sed.log'; then
  echo "FAIL: app-sed.log should contain replaced WARNING values"
  exit 1
fi

echo "OK:   log file analysis and rotation tasks completed"
