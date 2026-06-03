#!/bin/bash

if docker exec lab-ubuntu-01 bash -c 'test "$(readlink /tmp/upskill-19/current-config)" = "/tmp/upskill-19/config-v1.txt" && test "$(stat -c %i /tmp/upskill-19/config-v1.txt)" = "$(stat -c %i /tmp/upskill-19/config-hardlink.txt)"'; then
    echo "OK:   symbolic link and hard link created"
else
    echo "FAIL: links are missing or point to the wrong target/inode"
fi
