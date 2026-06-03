#!/bin/bash

# Part 1: Check all .conf files were found
if ! docker exec lab-ubuntu-01 bash -c 'grep -q "/tmp/upskill-11/etc/web.conf" /tmp/upskill-11/found-configs.txt && grep -q "/tmp/upskill-11/var/app/app.conf" /tmp/upskill-11/found-configs.txt && ! grep -q "readme.txt" /tmp/upskill-11/found-configs.txt'; then
    echo "FAIL: found-configs.txt does not contain the expected .conf files"
    exit 1
fi
echo "OK:   .conf files found correctly"

# Part 2: Check .log files
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-11/found-logs.txt && grep -q ".log" /tmp/upskill-11/found-logs.txt'; then
    echo "FAIL: found-logs.txt missing or incomplete"
    exit 1
fi
echo "OK:   .log files found"

# Part 2: Check .md files
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-11/found-markdown.txt && grep -q ".md" /tmp/upskill-11/found-markdown.txt'; then
    echo "FAIL: found-markdown.txt missing or incomplete"
    exit 1
fi
echo "OK:   .md files found"

# Part 2: Check .sh scripts
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-11/found-scripts.txt && grep -q ".sh" /tmp/upskill-11/found-scripts.txt'; then
    echo "FAIL: found-scripts.txt missing or incomplete"
    exit 1
fi
echo "OK:   .sh scripts found"

# Part 3: Check recent files
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-11/found-recent.txt'; then
    echo "FAIL: found-recent.txt does not exist"
    exit 1
fi
echo "OK:   recent files found"

# Part 3: Check empty files
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-11/found-empty.txt && [ $(wc -l < /tmp/upskill-11/found-empty.txt) -gt 5 ]'; then
    echo "FAIL: found-empty.txt missing or has too few files"
    exit 1
fi
echo "OK:   empty files found"

# Part 3: Check find explanation
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-11/find-explanation.txt'; then
    echo "FAIL: find-explanation.txt does not exist"
    exit 1
fi
echo "OK:   find explanation provided"

# Part 4: Check .json files
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-11/found-json.txt && grep -q ".json" /tmp/upskill-11/found-json.txt'; then
    echo "FAIL: found-json.txt missing or incomplete"
    exit 1
fi
echo "OK:   .json files found"

# Part 4: Check var directory files
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-11/found-var.txt && grep -q "var" /tmp/upskill-11/found-var.txt && ! grep -q "home" /tmp/upskill-11/found-var.txt'; then
    echo "FAIL: found-var.txt missing or contains non-var files"
    exit 1
fi
echo "OK:   var directory files found"
