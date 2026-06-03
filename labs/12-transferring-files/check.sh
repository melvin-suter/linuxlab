#!/bin/bash

if docker exec lab-ubuntu-01 bash -c 'grep -qx "copied from ubuntu-02" /tmp/upskill-12/copied-from-ubuntu-02.txt 2>/dev/null'; then
    echo "OK:   file copied from ubuntu-02 to ubuntu-01"
else
    echo "FAIL: copied-from-ubuntu-02.txt missing or incorrect"
fi
