# 11 - Finding files

This lab shows you how to find files by name, type, and other criteria. With so many files, you'll discover why the `find` command is essential.

## Part 1: Finding by File Extension

Tasks:
* Use ubuntu-01.
* Search under `/tmp/upskill-11` for all files ending in `.conf`.
* Save the matching paths into `/tmp/upskill-11/found-configs.txt`, one path per line, sorted alphabetically.
* How many .conf files did you find?

## Part 2: Finding Different File Types

Tasks:
* Find all `.log` files under `/tmp/upskill-11` and save to `/tmp/upskill-11/found-logs.txt`.
* Find all `.md` (markdown) files and save to `/tmp/upskill-11/found-markdown.txt`.
* Find all shell scripts (`.sh` files) and save to `/tmp/upskill-11/found-scripts.txt`.

## Part 3: Advanced Find Operations

Tasks:
* Find all files modified in the last 10 minutes and save their paths to `/tmp/upskill-11/found-recent.txt`.
* Find all empty files (0 bytes) under `/tmp/upskill-11` and save to `/tmp/upskill-11/found-empty.txt`. (Hint: `find` has a `-empty` option)
* Find the difference between `find /tmp/upskill-11 | wc -l` and `find /tmp/upskill-11 -type f | wc -l` - explain in `/tmp/upskill-11/find-explanation.txt`.

## Part 4: Combining Search Criteria

Tasks:
* Find all `.json` files and save to `/tmp/upskill-11/found-json.txt`.
* Find all files under the `var` directory only (not etc, home, lib, etc.) and save to `/tmp/upskill-11/found-var.txt`.
* Challenge: Can you find a way to exclude certain directories from your search? (e.g., find all files except those under `/tmp/upskill-11/tmp`)
