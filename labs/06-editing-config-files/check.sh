#!/bin/bash

# Check app.conf was modified correctly
if ! docker exec lab-ubuntu-01 bash -c 'grep -qx "enabled=true" /tmp/upskill-06/app.conf && grep -qx "owner=linux-lab" /tmp/upskill-06/app.conf'; then
    echo "FAIL: app.conf was not updated correctly"
    exit 1
fi
echo "OK:   app.conf edited and saved"

# Check test.conf was NOT modified (student should have discarded changes)
if docker exec lab-ubuntu-01 bash -c 'grep -q "test=true" /tmp/upskill-06/test.conf'; then
    echo "FAIL: test.conf was saved when it should have been discarded"
    exit 1
fi
echo "OK:   test.conf changes were properly discarded"

# Check db.conf was modified
if ! docker exec lab-ubuntu-01 bash -c 'grep -qx "database=active" /tmp/upskill-06/db.conf'; then
    echo "FAIL: db.conf was not updated with database=active"
    exit 1
fi
echo "OK:   db.conf was edited and saved"

# Check cache.conf was modified
if ! docker exec lab-ubuntu-01 bash -c 'grep -qx "cache_enabled=yes" /tmp/upskill-06/cache.conf'; then
    echo "FAIL: cache.conf was not updated with cache_enabled=yes"
    exit 1
fi
echo "OK:   cache.conf was edited and saved"
