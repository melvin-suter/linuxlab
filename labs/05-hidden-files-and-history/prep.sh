#!/bin/bash

docker exec lab-ubuntu-01 bash -c '
rm -rf /tmp/upskill-05
mkdir -p /tmp/upskill-05
echo "hidden files matter" > /tmp/upskill-05/.server-note
rm -f /tmp/upskill-05/note-copy.txt
rm -f /tmp/upskill-05/history-line-10.txt
rm -f /tmp/upskill-05/recent-ls-command.txt
'
