# 09 - Networking basics

This lab shows you how to inspect IP addresses and listening ports, and understand what they mean.

## Part 1: Discovering Network Interfaces and IP Addresses

Tasks:
* Use ubuntu-01.
* Run `ip address` to see all network interfaces and their IP addresses.
* Save the full output to `/tmp/upskill-09/network.txt`.
* Now examine the output and answer these questions in `/tmp/upskill-09/interfaces.txt`:
  - How many network interfaces do you see? (List them)
  - What is the loopback interface IP address?
  - What is the main interface IP address (not loopback)?

## Part 2: Understanding Network Connections and Listening Ports

Tasks:
* Run `ss -tuln` to see all listening ports and network connections.
* Append this output to `/tmp/upskill-09/network.txt`.
* Examine the output and save to `/tmp/upskill-09/listening-ports.txt`:
  - Which port is the SSH server listening on? (typically port 22)
  - What protocol is SSH using? (TCP or UDP)
  - Are there any other services listening? List them with their port numbers.
* Challenge: Why is it important to know which ports are listening on a system?

## Part 3: Network Analysis

Tasks:
* Compare `ip address` output with `ip link show` - what's the difference?
* Run `netstat -tuln` (alternative to ss) if available - does it show the same information?
* Save your comparison observations to `/tmp/upskill-09/network-comparison.txt`.
