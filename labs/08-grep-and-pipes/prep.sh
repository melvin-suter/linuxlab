#!/bin/bash

docker exec lab-ubuntu-01 bash -c '
rm -rf /tmp/upskill-08
mkdir -p /tmp/upskill-08
cat > /tmp/upskill-08/access.log <<EOF
INFO user=anna action=login
ERROR user=bob action=login_failed
INFO user=carla action=upload
ERROR user=dan action=permission_denied
ERROR user=erin action=timeout
EOF
rm -f /tmp/upskill-08/errors.txt /tmp/upskill-08/error-count.txt
'
