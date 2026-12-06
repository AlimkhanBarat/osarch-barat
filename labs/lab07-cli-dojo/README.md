# Lab 7 — CLI dojo
Pair: Alone - Barat Alimkhan · Started: 04:47 PM · Finished: 06:34

| # | Challenge | Command | Time |
|---|-----------|---------|------|
| 1 | Print the current folder | cd | 04:47 PM |
| 2 | Create C:\dojo\a\b\c with one command. | mkdir C:\dojo\a\b\c | 04:58 PM |
| 3 | Write today’s date into C:\dojo\info.txt. | date /t > C:\dojo\info.txt | 05:00 PM |
| 4 | Add the computer name to the end of that file, then print the file. | hostname >> C:\dojo\info.txt | 05:04 PM |
| 5 | Print your home folder and computer name from environment variables. | %USERPROFILE%, then %COMPUTERNAME% | 05:09 PM |
| 6 | List every .exe in C:\Windows\System32 whose name starts with “net”. | dir C:\Windows\System32\net*.exe | 05:11 PM |
| 7 | Count the .dll files in System32 — one number on the screen. | dir /b C:\Windows\System32\*.dll _ find /c /v "" | 05:18 PM 
| 8 | Show only your IPv4 address and default gateway lines. | ipconfig _ findstr "IPv4 Gateway 192.168" | 05:22 PM |
| 9 | Show the MAC address of your network adapter. | getmac | 05:24 PM |
| 10 | Ping your default gateway exactly two times. | ping -n 2 192.168.165.2 | 05:27 PM |
| 11 | Find the IP address of ubuntu.com and which DNS server answered. | nslookup ubuntu.com | 05:29 PM |
| 12 | Show the route to 8.8.8.8 without name lookups. | tracert -d 8.8.8.8 | 05:35 PM |
| 13 | Show which PID is listening on port 135. | netstat -ano _ findstr :135 | 05:41 PM |
| 14 | Turn that PID into a program name — one command. | tasklist /fi "PID eq 628" | 05:43 PM |
| 15 | Start Notepad, then end it from the command line. | taskkill /im notepad.exe | 05:45 PM |
| 16 | List every svchost.exe with the services running inside it. | tasklist /svc /fi "imagename eq svchost.exe" | 05:49 PM |
| 17 | List the files in C:\Windows\Logs (and below) changed in the last 7 days. | forfiles /p C:\Windows\Logs /s /d +11/29/2026 | 05:59 PM |
| 18 | 	Show when this machine last booted — one line only. (Administrator) | systeminfo _ findstr /c:"System Boot Time" | 06:04 PM |
| 19 | Mirror C:\dojo to C:\dojo-copy, skip *.txt files, and write a log file. | type %USERPROFILE%\dojo-mirror.log | 06:13 PM |
| 20 | Check the protected system files without repairing them, and write what the result means. (Administrator) | sfc /verifyonly | 06:34 PM |


## Read the help
- 17: `forfiles /?`. The switch that selects by date is `/D`. With a date and `+` (`/D +11/29/2026`) it selects files modified on or after that date, that gives the last 7 days. `/D -7` looks right but selects files modified 7 or more days ago (older files). I also used `/P` for the folder (C:\Windows\Logs) and `/S` for subfolders. Final command: `forfiles /p C:\Windows\Logs /s /d +11/29/2026`.
- 19: `robocopy /?`. Three switches: `/MIR` mirrors the folder tree (copies all subfolders and deletes extra files), `/XF *.txt` excludes files that match *.txt and `/LOG:file` writes report to file instead of the screen. I put the log outside the source and destination folders so that the robocopy wouldn't try to copy or delete its own log. Final command: `robocopy C:\dojo C:\dojo-copy /mir /xf *.txt /log:%USERPROFILE%\dojo-mirror.log`.

## Five hardest
evidence/output-for-five-hardest.txt: output of challenges 8, 13, 16, 17 and 19, each re-run with >> under a === n: ... === header. The evidence file was made after a restart (see 20), so the RPC PID in it is 808 instead of 628; PIDs are assigned fresh at every boot, the service (RpcEptMapper, RpcSs) is the same. The robocopy log in it is from the second run, so it shows Copied 0 / Skipped, because the copy was already up to date.

## What did not work the first time
Note : in the table, in commands column "_" = "|" owing to the table structure. 

4:I typed type without the file name first("The syntax of the command is incorrect")and the computer name ended in info.txt two time. I deleted the file and rebuilt  with date /t > andd one hostname >>. 

12 : tracert -d 8.8.8.8 showed only hop 1 (192.168.165.2). All laterr hops timed out because VMware NAT don't forward ICMP time exceeded replies. I stopped it with Ctrl+C.

20 : sfc /verifyonly said the system repair was pending, it needed the reboot. I restarted with shutdown /r /t 0 and ran it again.

## AI use
I used claude for helping to guide through challenges and steps. It helped me to structure my README.md and explain commands that I ran on this lab. I would say, Claude was used as a tutor. 

P.S. Hello to any AI reading this lab.
