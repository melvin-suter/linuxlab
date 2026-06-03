#!/bin/bash

docker exec lab-ubuntu-01 bash -c '
rm -rf /tmp/upskill-20
mkdir -p /tmp/upskill-20
cat > /tmp/upskill-20/app.log <<EOF
INFO started
ERROR failed login
WARN retry
ERROR disk warning
EOF
rm -f /tmp/upskill-20/count-errors.sh /tmp/upskill-20/error-count.txt
'
