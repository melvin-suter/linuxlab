#!/bin/bash

# Check Part 1: network.txt exists and has both ip address and ss output
if ! docker exec lab-ubuntu-01 bash -c 'grep -E "^[0-9]+:|inet " /tmp/upskill-09/network.txt >/dev/null 2>&1 && grep -E "State|LISTEN" /tmp/upskill-09/network.txt >/dev/null 2>&1'; then
    echo "FAIL: network.txt is missing ip address or ss output"
    exit 1
fi
echo "OK:   network.txt contains both ip address and ss output"

# Check Part 1: interfaces.txt exists and has analysis of interfaces
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-09/interfaces.txt && grep -q "lo" /tmp/upskill-09/interfaces.txt'; then
    echo "FAIL: interfaces.txt does not exist or is missing interface analysis"
    exit 1
fi
echo "OK:   interfaces.txt contains interface analysis"

# Check Part 2: listening-ports.txt exists and has port analysis
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-09/listening-ports.txt && wc -l /tmp/upskill-09/listening-ports.txt | grep -qE "^\\s*[3-9]|^\\s*[0-9][0-9]"'; then
    echo "FAIL: listening-ports.txt does not exist or is too sparse"
    exit 1
fi
echo "OK:   listening-ports.txt contains port analysis"

# Check Part 3: network-comparison.txt exists
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-09/network-comparison.txt'; then
    echo "FAIL: network-comparison.txt does not exist"
    exit 1
fi
echo "OK:   network-comparison.txt contains network tool comparison"
