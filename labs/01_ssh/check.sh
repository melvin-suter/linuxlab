#!/bin/bash

docker exec lab-ubuntu-02 grep "Accepted password for user1 from " /var/log/sshd.log > /dev/null
if [[ "$?" -eq "0" ]] ; then
    echo "OK:   SSH login with user1"
else
    echo "FAIL: SSH login with user1"
fi
