#!/bin/bash

answer=$(docker exec lab-ubuntu-01 bash -c 'cat /tmp/upskill-04/answer.txt 2>/dev/null' | tr -d '
 ')
if [[ "$answer" == "-a" || "$answer" == "--all" ]]; then
    echo "OK:   found the ls option for hidden files"
else
    echo "FAIL: answer.txt does not contain -a or --all"
fi
