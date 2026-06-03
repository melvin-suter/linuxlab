# 05 - Hidden files and shell history

This lab shows you how dotfiles work and how shell history can be inspected.

## Part 1: Working with Hidden Files

Tasks:
* Use ubuntu-01.
* List all files in `/tmp/upskill-05`, including hidden files. (Hint: Look for a `ls` flag that shows all files)
* Copy the hidden file `/tmp/upskill-05/.server-note` to `/tmp/upskill-05/note-copy.txt`.
* Append one line to `/tmp/upskill-05/note-copy.txt` containing the word `done`.

## Part 2: Understanding Shell History

Tasks:
* View your shell command history by typing `history` or looking at `~/.bash_history`
* Find out which command is at position 10 in your history (output format: `<line_number> <command>`)
* Save this to `/tmp/upskill-05/history-line-10.txt`
* Also find the most recent `ls` command in your history and save its full text (the command itself without line number) to `/tmp/upskill-05/recent-ls-command.txt`
* *Challenge*: Try to understand why shell history is useful. What commands did you run? When did you run them?
