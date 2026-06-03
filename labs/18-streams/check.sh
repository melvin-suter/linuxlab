#!/bin/bash

set -e

check_file() {
  if ! docker exec lab-ubuntu-01 bash -c "test -f $1"; then
    echo "FAIL: $1 missing"
    exit 1
  fi
}

check_file "/tmp/upskill-18/out.txt"
check_file "/tmp/upskill-18/err.txt"
check_file "/tmp/upskill-18/quiet.txt"
check_file "/tmp/upskill-18/warnings.txt"
check_file "/tmp/upskill-18/active-users.txt"
check_file "/tmp/upskill-18/users-waiting.csv"
check_file "/tmp/upskill-18/xargs-gzipped.txt"
check_file "/tmp/upskill-18/doubled.txt"
check_file "/tmp/upskill-18/hello-count.txt"
check_file "/tmp/upskill-18/data-column3.txt"
check_file "/tmp/upskill-18/redirection-note.txt"

if ! docker exec lab-ubuntu-01 bash -c 'test -s /tmp/upskill-18/err.txt'; then
  echo "FAIL: err.txt should contain stderr output"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'grep -iq "warning" /tmp/upskill-18/warnings.txt'; then
  echo "FAIL: warnings.txt should contain warning lines"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'grep -q "alice" /tmp/upskill-18/active-users.txt && grep -q "carol" /tmp/upskill-18/active-users.txt'; then
  echo "FAIL: active-users.txt should list active users"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'grep -q "waiting" /tmp/upskill-18/users-waiting.csv && ! grep -q "pending" /tmp/upskill-18/users-waiting.csv'; then
  echo "FAIL: users-waiting.csv should replace pending with waiting"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-18/logs/application.log.gz && test -f /tmp/upskill-18/logs/other.log.gz'; then
  echo "FAIL: log files should be compressed"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'grep -q "application.log.gz" /tmp/upskill-18/xargs-gzipped.txt'; then
  echo "FAIL: xargs-gzipped.txt should list compressed log names"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'grep -q "2" /tmp/upskill-18/doubled.txt && grep -q "8" /tmp/upskill-18/doubled.txt'; then
  echo "FAIL: doubled.txt should contain doubled numbers"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'grep -qE "^[0-9]+$" /tmp/upskill-18/hello-count.txt'; then
  echo "FAIL: hello-count.txt should contain the number of hello lines"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'grep -q "seattle\|austin\|portland" /tmp/upskill-18/data-column3.txt'; then
  echo "FAIL: data-column3.txt should contain the third column values"
  exit 1
fi

if ! docker exec lab-ubuntu-01 bash -c 'grep -q ">" /tmp/upskill-18/redirection-note.txt || grep -q "dev/null" /tmp/upskill-18/redirection-note.txt'; then
  echo "FAIL: redirection-note.txt should mention > or /dev/null 2>&1"
  exit 1
fi

echo "OK:   stream and redirection tasks completed"
