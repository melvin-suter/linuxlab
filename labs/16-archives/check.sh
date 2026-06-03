#!/bin/bash

if docker exec lab-ubuntu-01 bash -c 'tar -tzf /tmp/upskill-16/project-backup.tar.gz 2>/dev/null | grep -E "(^|/)project/docs/readme.txt$" >/dev/null && tar -tzf /tmp/upskill-16/project-backup.tar.gz 2>/dev/null | grep -E "(^|/)project/logs/app.log$" >/dev/null'; then
    echo "OK:   compressed project archive created"
else
    echo "FAIL: project-backup.tar.gz missing expected files"
fi
