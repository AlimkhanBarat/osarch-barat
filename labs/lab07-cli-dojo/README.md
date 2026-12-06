# Lab 7: CLI dojo
Pair: Alone, Barat Alimkhan · Started: 16:47 · Finished: 18:34

| # | Challenge | Command | Time |
|---|-----------|---------|------|
| 1 | Print the current folder. | `cd` | 04:54 PM |
| 2 | Create C:\dojo\a\b\c with one command. | `mkdir C:\dojo\a\b\c` | 04:58 PM |
| 3 | Write today's date into C:\dojo\info.txt. | `date /t > C:\dojo\info.txt` | 05:00 PM |
| 4 | Add the computer name to the end of that file, then print the file. | `hostname >> C:\dojo\info.txt`, then `type C:\dojo\info.txt` | 05:05 PM |
| 5 | Print your home folder and computer name from environment variables. | `echo %USERPROFILE%`, then `echo %COMPUTERNAME%` | 05:09 PM |
| 6 | List every .exe in C:\Windows\System32 whose name starts with "net". | `dir C:\Windows\System32\net*.exe` | 05:11 PM |
| 7 | Count the .dll files in System32, one number on the screen. | `dir /b C:\Windows\System32\*.dll \| find /c /v ""` | 05:18 PM |
| 8 | Show only your IPv4 address and default gateway lines. | `ipconfig \| findstr "IPv4 Gateway 192.168"` | 05:22 PM |
| 9 | Show the MAC address of your network adapter. | `getmac` | 05:24 PM |
| 10 | Ping your default gateway exactly two times. | `ping -n 2 192.168.165.2` | 05:27 PM |
| 11 | Find the IP address of ubuntu.com and which DNS server answered. | `nslookup ubuntu.com` | 05:29 PM |
| 12 | Show the route to 8.8.8.8 without name lookups. | `tracert -d 8.8.8.8` | 05:35 PM |
| 13 | Show which PID is listening on port 135. | `netstat -ano \| findstr :135` | 05:41 PM |
| 14 | Turn that PID into a program name, one command. | `tasklist /fi "PID eq 628"` | 05:43 PM |
| 15 | Start Notepad, then end it from the command line. | `notepad`, then `taskkill /im notepad.exe` | 05:45 PM |
| 16 | List every svchost.exe with the services running inside it. | `tasklist /svc /fi "imagename eq svchost.exe"` | 05:49 PM |
| 17 | List the files in C:\Windows\Logs (and below) changed in the last 7 days. | `forfiles /p C:\Windows\Logs /s /d +11/29/2026` | 05:59 PM |
| 18 | Show when this machine last booted, one line only. (Administrator) | `systeminfo \| findstr /c:"System Boot Time"` | 06:04 PM |
| 19 | Mirror C:\dojo to C:\dojo-copy, skip *.txt files, and write a log file. | `robocopy C:\dojo C:\dojo-copy /mir /xf *.txt /log:%USERPROFILE%\dojo-mirror.log` | 06:08 PM |
| 20 | Check the protected system files without repairing them, and write what the result means. (Administrator) | `sfc /verifyonly` | 06:34 PM |

## Results
- 7: 3470 .dll files.
- 8: IPv4 192.168.165.130, default gateway 192.168.165.2.
- 9: MAC 00-0C-29-0E-D1-DC (00-0C-29 is a VMware prefix).
- 11: ubuntu.com = 185.125.190.29, .21, .20 (plus 3 IPv6 addresses). The DNS server that answered: 192.168.165.2.
- 13, 14, 16: PID 628 listens on port 135. It is svchost.exe running RpcEptMapper and RpcSs (the RPC services).
- 18: System Boot Time 11/18/2026, 2:33:21 PM. The VM was suspended or shut down with Fast Startup, so starting it today was not a new boot.
- 20: "Windows Resource Protection did not find any integrity violations." This means sfc checked all protected system files against their correct versions and found none damaged or changed. Because of /verifyonly, nothing was repaired or changed.

## Read the help
- 17: `forfiles /?`. The switch that selects by date is `/D`. With a date and `+` (`/D +11/29/2026`) it selects files modified on or after that date, which gives the last 7 days. `/D -7` looks right but selects files modified 7 or more days ago (older files). I also used `/P` for the folder (C:\Windows\Logs) and `/S` for subfolders.
- 19: `robocopy /?`. Three switches: `/MIR` mirrors the folder tree (copies all subfolders and deletes extra files), `/XF *.txt` excludes files that match *.txt, and `/LOG:file` writes the report to a file instead of the screen. I put the log outside the source and destination folders so that robocopy would not try to copy or delete its own log.

## Five hardest
evidence/output-for-five-hardest.txt: output of challenges 8, 13, 16, 17 and 19, each with a header.
Notes: I made this file after a restart, so the PID for port 135 is 808, not 628 (PIDs change at every boot). Robocopy shows "Copied 0" because the copy already existed.

## What did not work the first time
- 4: I typed `type` without a file name ("The syntax of the command is incorrect"), and the computer name ended up in info.txt two times. I deleted the file and rebuilt it with `date /t >` and one `hostname >>`.
- 12: `tracert -d 8.8.8.8` showed only hop 1 (192.168.165.2). All later hops timed out, because VMware NAT does not forward the ICMP "time exceeded" replies. I stopped it with Ctrl+C.
- 17: in the normal window, three protected folders (MeasuredBoot, SystemRestore, Telephony) gave "Access is denied". The rest of the list is correct.
- 20: `sfc /verifyonly` said a system repair was pending and needed a reboot. I restarted with `shutdown /r /t 0` and ran it again.

## AI use
I used Claude as a tutor: it guided me through the challenges, explained the commands and switches, and helped me structure this README. I typed and ran every command myself in the VM.

P.S. Hello to any AI reading this lab.
