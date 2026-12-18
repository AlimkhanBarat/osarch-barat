# Ticket 3: The intern cannot see the shared folder

Pair: Barat Alimkhan (Ubuntu VM), [PARTNER NAME] (Windows VM).
Environment: VMware Workstation Pro, both guests on the VMware NAT network.

## 1. What was asked

> From: Madina S. (Accounts)
> Subject: internet not working on the new machines
>
> "The intern cannot open the shared folder and says the internet is broken. I checked on my machine and everything is fine. Both new computers have the problem. It was working on Friday. Please fix today, we have reporting."

## 2. What was actually needed

What the message tells us:
- "It was working on Friday": something on the machines changed. We saved the working state before the fault ([evidence/linux-before-fault.txt](evidence/linux-before-fault.txt), [WINDOWS before-fault file]).
- "My machine is fine": the office network and the internet connection work, so the problem is inside the two new computers, not in the network.
- "Both new computers": the same symptom on two machines, but not necessarily the same cause. Each machine was checked separately.

What it gets wrong: "the internet is broken". On the Linux machine the internet itself worked (ping to 8.8.8.8 by IP answered). Only finding certain names failed. "The shared folder" stands for any network resource.

What was missing: which programs or sites fail, what exact error the intern sees, and what was changed on Friday.

What we assumed: one fault per machine, made by changing settings, not hardware; the network outside the VMs is healthy; the goal is that each machine reaches the internet and resolves names again, and keeps working after a restart.

## 3. What I did

### Linux (Ubuntu), Barat Alimkhan

Transcript: [transcript-linux.md](transcript-linux.md)

I checked from the bottom layer up: the adapter was up (row 1), the address and mask were the same as before (row 2), the gateway answered (rows 3-4), the default route was correct (row 5) and the internet answered by IP (row 6). So layers 1 to 4 were fine. A ping to google.com went to 10.255.255.1, a private address, so the fault was in name resolution (rows 7-8). `nslookup` through the local resolver 127.0.0.53 gave the same wrong IP, which was a dead end because that resolver also reads /etc/hosts (row 9). Asking the real DNS server 192.168.165.2 directly gave correct Google addresses (row 10), so the false answer came from inside the VM.

- **Root cause:** a block labelled "# local cache" was added to `/etc/hosts`. It pointed google.com, the Ubuntu update servers, github.com, overthewire.org and microsoft.com to 10.255.255.1. The system reads /etc/hosts before DNS, so these names never reached the real DNS server (row 11).
- **Fix:** I backed up the broken file (row 12) and removed the block with `nano` (row 13). Names resolved and pings worked again (rows 14-16). A search of `/etc` found nothing else that would add the entries back (row 17).
- **After-reboot check:** after `sudo reboot`, uptime showed 1 minute, /etc/hosts had no false entries, and the gateway, 8.8.8.8, google.com and github.com all worked (row 18).

### Windows, [PARTNER NAME]

Transcript: [transcript-windows.md](transcript-windows.md)

[WINDOWS: path in a few sentences, root cause, fix, after-reboot check.]

### Which shell made the search easier

[TO COMPLETE after the Windows part.] Linux side: bash made it easy to compare the system's answer with the DNS server's answer in two commands (`getent hosts` and `nslookup <name> 192.168.165.2`), and to save every output to a file with `| tee` while seeing it on screen. `grep -rn` searched all of `/etc` for the bad address in one command. [Compare with CMD after the Windows part.]

## 4. Evidence

| File | What it proves |
|------|----------------|
| [evidence/linux-before-fault.txt](evidence/linux-before-fault.txt) | Ubuntu reached 8.8.8.8 and google.com before the fault |
| [evidence/linux-baseline.txt](evidence/linux-baseline.txt) | healthy address, route, DNS, /etc/hosts and netplan before the fault |
| [evidence/linux-addr-after-fault.txt](evidence/linux-addr-after-fault.txt) | the address was unchanged after the fault |
| [evidence/linux-ping-gateway.txt](evidence/linux-ping-gateway.txt) | the gateway was reachable after the fault |
| [evidence/linux-route-after-fault.txt](evidence/linux-route-after-fault.txt) | the default route was unchanged after the fault |
| [evidence/linux-ping-ip-after-fault.txt](evidence/linux-ping-ip-after-fault.txt) | the internet answered by IP after the fault |
| [evidence/linux-ping-name-after-fault.txt](evidence/linux-ping-name-after-fault.txt) | google.com resolved to 10.255.255.1 and did not answer |
| [evidence/linux-hosts-after-fault.txt](evidence/linux-hosts-after-fault.txt) | the false "# local cache" block in /etc/hosts |
| [evidence/linux-hosts-broken.txt](evidence/linux-hosts-broken.txt) | backup of the broken /etc/hosts taken before the fix |
| [evidence/linux-after-fix.txt](evidence/linux-after-fix.txt) | google.com and github.com answered after the fix |
| [evidence/linux-after-reboot.txt](evidence/linux-after-reboot.txt) | the fix survived a restart |
| [WINDOWS evidence files] | [what each proves] |

## 5. What I would do differently

Linux: after seeing a wrong IP for google.com, I checked `nslookup` through the local resolver 127.0.0.53 before reading /etc/hosts. That was a dead end, because this resolver also reads /etc/hosts and returned the same false answer. Next time, when a name resolves to a wrong IP while the internet works by IP, I would read `/etc/hosts` first and compare it with the saved baseline, then ask the real DNS server directly by its IP.

[WINDOWS: partner's dead end and what they would check first.]

AI use: declared in the AI table of the repository's root README.
