#!/bin/bash

# Check Part 1: Hidden files
if ! docker exec lab-ubuntu-01 bash -c 'grep "hidden files matter" /tmp/upskill-05/note-copy.txt >/dev/null 2>&1 && grep "done" /tmp/upskill-05/note-copy.txt >/dev/null 2>&1'; then
    echo "FAIL: note-copy.txt is missing content from .server-note or the done line"
    exit 1
fi
echo "OK:   hidden file copied and updated"

# Check Part 2: Shell history tasks
# Task 1: Check history-line-10.txt exists and contains output from history
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-05/history-line-10.txt'; then
    echo "FAIL: history-line-10.txt does not exist"
    exit 1
fi
echo "OK:   history-line-10.txt exists"

# Task 2: Check recent-ls-command.txt exists and contains an ls command
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-05/recent-ls-command.txt && grep -q "ls" /tmp/upskill-05/recent-ls-command.txt'; then
    echo "FAIL: recent-ls-command.txt does not exist or does not contain an ls command"
    exit 1
fi
echo "OK:   recent-ls-command.txt contains an ls command"

