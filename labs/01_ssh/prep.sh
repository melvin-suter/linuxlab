#!/bin/bash

docker exec lab-ubuntu-02 bash -c '
userdel user1 2>/dev/null
useradd -G sudo -m user1 2> /dev/null
echo "user1:userpw" | chpasswd 
'