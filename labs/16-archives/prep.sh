#!/bin/bash

docker exec lab-ubuntu-01 bash -c '
rm -rf /tmp/upskill-16
mkdir -p /tmp/upskill-16/project/docs /tmp/upskill-16/project/logs
echo alpha > /tmp/upskill-16/project/docs/readme.txt
echo beta > /tmp/upskill-16/project/logs/app.log
rm -f /tmp/upskill-16/project-backup.tar.gz
'
