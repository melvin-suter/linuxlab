# 18 - Streams, redirection, and text processing

This lab shows how stdin, stdout, and stderr work, how to redirect output, and how to use tools like `grep`, `awk`, `sed`, `xargs`, and `while read`.

## Part 1: stdout, stderr, and redirection

Tasks:
* Use ubuntu-01.
* Run a command that writes text to stdout and saves it in `/tmp/upskill-18/out.txt`.
* Run a command that writes an error message to stderr and saves it in `/tmp/upskill-18/err.txt`.
* Run a command that normally prints both stdout and stderr, but redirect both to `/dev/null`.
* Save the word `quiet` to `/tmp/upskill-18/quiet.txt` after using the clean redirection.

## Part 2: grep, awk, and sed

Tasks:
* Search `/tmp/upskill-18/logs/application.log` for the word `warning` (case-insensitive) and save matching lines to `/tmp/upskill-18/warnings.txt`.
* Use `awk` to print the first field from `/tmp/upskill-18/users.csv` for every record whose status is `active` and save it to `/tmp/upskill-18/active-users.txt`.
* Use `sed` to replace `pending` with `waiting` in `/tmp/upskill-18/users.csv` and save the modified copy to `/tmp/upskill-18/users-waiting.csv`.

## Part 3: xargs and while read

Tasks:
* Use `find` and `xargs` to compress all `.log` files under `/tmp/upskill-18/logs` and save the compressed file names to `/tmp/upskill-18/xargs-gzipped.txt`.
* Use a `while read` loop to read `/tmp/upskill-18/numbers.txt`, double each number, and write the output to `/tmp/upskill-18/doubled.txt`.
* Use stdin redirection (`<`) to read from `/tmp/upskill-18/numbers.txt` inside your loop.

## Part 4: Practical stream usage

Tasks:
* Use `grep` on `/tmp/upskill-18/messages.txt` and save the number of lines containing `hello` to `/tmp/upskill-18/hello-count.txt`.
* Use `awk` to print only the third column from `/tmp/upskill-18/data.txt` and save it to `/tmp/upskill-18/data-column3.txt`.
* Explain in `/tmp/upskill-18/redirection-note.txt` the difference between `>` and `>>`, and what `>/dev/null 2>&1` does.
