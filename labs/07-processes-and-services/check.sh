#!/bin/bash

# Check Part 1: sshd-full-output.txt exists and contains sshd
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-07/sshd-full-output.txt && grep -i "sshd" /tmp/upskill-07/sshd-full-output.txt >/dev/null 2>&1'; then
    echo "FAIL: sshd-full-output.txt does not contain sshd process information"
    exit 1
fi
echo "OK:   sshd full process output saved"

# Check Part 2: sshd-pid.txt exists and contains a number (PID)
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-07/sshd-pid.txt && grep -qE "^[0-9]+$" /tmp/upskill-07/sshd-pid.txt'; then
    echo "FAIL: sshd-pid.txt does not contain a valid PID number"
    exit 1
fi
echo "OK:   sshd PID extracted"

# Check Part 3: high-usage-process.txt exists
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-07/high-usage-process.txt'; then
    echo "FAIL: high-usage-process.txt does not exist"
    exit 1
fi
echo "OK:   high-usage process saved"

# Check Part 3: high-usage-pid.txt contains a number (PID)
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-07/high-usage-pid.txt && grep -qE "^[0-9]+$" /tmp/upskill-07/high-usage-pid.txt'; then
    echo "FAIL: high-usage-pid.txt does not contain a valid PID number"
    exit 1
fi
echo "OK:   high-usage PID extracted"
