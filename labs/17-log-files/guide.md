# 17 - Log files and rotation

This lab shows you how to inspect log files, search and analyze them, compress logs, and configure log rotation.

## Part 1: Inspect log files

Tasks:
* Use ubuntu-01.
* List the files in `/tmp/upskill-17/logs`.
* Count how many `ERROR` lines are in `/tmp/upskill-17/logs/app.log` and save that number to `/tmp/upskill-17/error-count.txt`.
* Find which log files contain the word `CRITICAL` and save the matching file names to `/tmp/upskill-17/critical-logs.txt`.
* Save the first 5 lines of `/tmp/upskill-17/logs/app.log` to `/tmp/upskill-17/app-header.txt`.

## Part 2: Compress old logs

Tasks:
* Compress `/tmp/upskill-17/logs/system.log` and `/tmp/upskill-17/logs/db.log` with `gzip`.
* Verify the compressed files exist and the original `.log` files are removed.
* Save the list of compressed files in `/tmp/upskill-17/compressed-logs.txt`.

## Part 3: Configure log rotation

Tasks:
* Create a logrotate configuration file at `/tmp/upskill-17/logrotate.conf` that rotates `/tmp/upskill-17/logs/app.log` daily, keeps 3 rotations, compresses rotated files, and uses `copytruncate`.
* Run logrotate manually against that config file.
* Save the contents of `/tmp/upskill-17/logs` after rotation to `/tmp/upskill-17/logs-after-rotate.txt`.

## Part 4: Analyze log content with tools

Tasks:
* Use `grep` or `awk` to extract all `WARNING` lines from `/tmp/upskill-17/logs/app.log` and save them to `/tmp/upskill-17/warnings.txt`.
* Use `awk` to count how many log entries of each level appear in `/tmp/upskill-17/logs/app.log` and save the output to `/tmp/upskill-17/level-count.txt`.
* Use `sed` to replace the word `WARN` with `WARNING` in `/tmp/upskill-17/logs/app.log` and save the result to `/tmp/upskill-17/app-sed.log`.
* Save a short note about why log rotation is useful to `/tmp/upskill-17/logrotate-note.txt`.
