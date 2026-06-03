#!/bin/bash

docker exec lab-ubuntu-01 bash -c '
rm -rf /tmp/upskill-09
mkdir -p /tmp/upskill-09
rm -f /tmp/upskill-09/network.txt
rm -f /tmp/upskill-09/interfaces.txt
rm -f /tmp/upskill-09/listening-ports.txt
rm -f /tmp/upskill-09/network-comparison.txt
'
