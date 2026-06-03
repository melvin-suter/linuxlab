# 07 - Processes and services

This lab shows you how to inspect running processes and understand the process table.

## Part 1: Finding Processes

Tasks:
* Use ubuntu-01.
* Use the `ps` command to find all running processes. Try `ps aux` to see verbose output.
* Search for processes related to SSH (you're looking for either `sshd` or `ssh-server`).
* Save the full output line for the SSH server process to `/tmp/upskill-07/sshd-full-output.txt` (this should include the PID, CPU usage, memory, and command name).
* Compare the output of `ps aux` with `pgrep -l sshd` - what's similar? What's different?

## Part 2: Extracting Process Information

Tasks:
* Using the SSH process information you found, identify its **exact PID number** (the numeric ID in the first or second column depending on the command you use).
* Save just the PID number (nothing else, just the number) to `/tmp/upskill-07/sshd-pid.txt`.
* Bonus: Can you find what user is running the SSH server? Add that to `/tmp/upskill-07/sshd-user.txt`.

## Part 3: Monitoring Other Processes

Tasks:
* Find a process that uses a lot of memory or CPU (use `ps aux` sorted by memory or CPU).
* Save the full output line to `/tmp/upskill-07/high-usage-process.txt`.
* Extract just the PID and save it to `/tmp/upskill-07/high-usage-pid.txt`.
