#!/bin/bash

if docker exec lab-ubuntu-01 bash -c 'test "$(wc -l < /tmp/upskill-08/errors.txt 2>/dev/null)" = "3" && grep -v "ERROR" /tmp/upskill-08/errors.txt >/dev/null 2>&1; test "$?" = "1"'    && [[ "$(docker exec lab-ubuntu-01 bash -c 'cat /tmp/upskill-08/error-count.txt 2>/dev/null' | tr -d ' 
')" == "3" ]]; then
    echo "OK:   log filtered and counted"
else
    echo "FAIL: errors.txt or error-count.txt is incorrect"
fi
