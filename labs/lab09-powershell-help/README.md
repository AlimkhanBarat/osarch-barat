# Lab 9 — The help-system scavenger hunt

PowerShell 7.7.1 on a Windows guest VM. Only the built-in help was used (Get-Command, Get-Help, Get-Member, Get-Alias, CMD help).

Evidence:
- [evidence/help-session.txt](evidence/help-session.txt) — transcript of the PowerShell session
- [evidence/cmd-equivalents.txt](evidence/cmd-equivalents.txt) — CMD help output for Q1, Q2, Q3

## The fifteen questions

### Q1 — stop a service
**Answer:** Stop-Service. The parameter -Force stops a service even if other services depend on it.

**Path:** Get-Command -Verb Stop → Get-Help Stop-Service -Examples → Get-Help Stop-Service -Parameter Force

### Q2 — list a folder, go into every subfolder
**Answer:** Get-ChildItem. The parameter -Recurse makes it go into every subfolder.

**Path:** Get-Command -Verb Get -Noun \*Item\* → Get-Help GetItemPropertyValue (typo, not found) → Get-Help Get-ItemPropertyValue (dead end: it reads property values) → Get-Help \*child\* → Get-Help Get-ChildItem -Examples → Get-Help Get-ChildItem -Parameter Recurse

**Note (optional):** In the examples I first found -Depth, but it only goes a set number of levels. The example text mentioned "recursion", which led me to -Recurse.

### Q3 — show hidden files
**Answer:** Yes, there is more than one way. -Force shows hidden items together with normal ones. -Hidden and -Attributes Hidden show only hidden items. I ran: Get-ChildItem ~ -Hidden, Get-ChildItem ~ -Attributes Hidden, Get-ChildItem ~ -Force.

**Path:** Get-Help Get-ChildItem -Noun "hiiden" (error: Get-Help has no -Noun) → Get-Help Get-ChildItemd -Parameter \* (typo) → Get-Help Get-ChildItem -Parameter \* (description of -Hidden names -Hidden, -Attributes Hidden and -Force) → Get-ChildItem ~ -Hidden → Get-ChildItem ~ -Attributes Hidden → Get-ChildItem ~ -Force

**Note (optional):** I compared the Mode column: "h" means hidden. Only -Force also listed normal folders such as Desktop.

### Q4 — 20 newest System events
**Answer:** Get-WinEvent -LogName System -MaxEvents 20 (I ran it: 20 events, newest first)

**Path:** Get-Help Get-WinEvent -Examples (Example 13: -MaxEvents, "from newest to oldest", but it uses -Path for an archived .evtx file) → Get-Help Get-WinEvent -Examples (Example 16: -LogName) → Get-Help Get-WinEvent -Parameter LogName → Get-WinEvent -LogName System -MaxEvents 20

**Note (optional):** -Path in Example 13 opens a saved log file, not a live log, so I needed -LogName instead.

### Q5 — wildcards in Get-Process -Name
**Answer:** Yes. The help says: "Accept wildcard characters?  true". The description also says: "You can specify multiple process names separated by commas and use wildcard characters." I tested it: Get-Process -Name svc\* returned all svchost processes.

**Path:** Get-Help Get-Process -Parameter Name → Get-Process -Name svc\*

### Q6 — what is gci
**Answer:** gci is an alias of Get-ChildItem. The other aliases of the same command on my machine are dir and ls.

**Path:** Get-Help Get-Alias (DESCRIPTION: -Definition takes a command name and returns its aliases) → Get-Alias gci → Get-Alias (full list, too long to read) → Get-Alias -Definition Get-ChildItem

**Note (optional):** dir comes from CMD and ls comes from Linux. Both work in PowerShell only because they are aliases. 

### Q7 — cmdlets with the noun Item
**Answer:** 9 cmdlets: Clear-Item, Copy-Item, Get-Item, Invoke-Item, Move-Item, New-Item, Remove-Item, Rename-Item, Set-Item.

**Path:** Get-Command -Noun Item (counted the rows; all 9 have CommandType Cmdlet)

**Note (optional):** In Q2 I used -Noun \*Item\*, which also finds ChildItem and ItemProperty. Without the asterisks, -Noun Item matches only the exact noun.

### Q8 — Create or New
**Answer:** New. Get-Verb shows the list of approved verbs. Get-Verb -Verb New returns "New ... Common ... Creates a resource". Get-Verb -Verb Create returns nothing, so Create is not approved.

**Path:** Get-Command \*verb\* → Get-Help Get-Verb (SYNOPSIS: "Gets approved PowerShell verbs") → Get-Verb -Verb Create (empty) → Get-Verb -Verb New

**Note (optional):** Q7 already hinted at this: the cmdlet that creates an item is New-Item, not Create-Item.

### Q9 — memory properties of a process
**Answer:** A process object (type System.Diagnostics.Process) has these memory properties: WorkingSet64, PrivateMemorySize64, VirtualMemorySize64, PagedMemorySize64, NonpagedSystemMemorySize64, PeakWorkingSet64. Each also has an older version without "64" (for example WorkingSet).

**Path:** Get-Process | Get-Member -Name \*Memory\* → v (typo, error) → Get-Process | Get-Member -Name \*WorkingSet\*

**Note (optional):** Get-Member shows two versions of each property: int (without 64) and long (with 64). long holds bigger numbers, so the 64 versions are the correct ones for large processes. Memory is also called "WorkingSet", so searching only for "Memory" misses it.

### Q10 — type of Get-Service objects
**Answer:** System.ServiceProcess.ServiceController. Get-Member shows "TypeName: System.ServiceProcess.ServiceController#StartupType"; the part after # is a PowerShell 7 label for extra NoteProperty members it adds (StartupType, BinaryPathName, Description, UserName, DelayedAutoStart). The real .NET type is the part before #, confirmed with GetType().

**Path:** Get-Service | Get-Member (TypeName line) → (Get-Service)[0].GetType().FullName

**Note (optional):** At first the "#StartupType" ending confused me, because it does not look like a normal type name. GetType() is listed by Get-Member as a method, so I used it to check the real type.

### Q11 — comparison operators
**Answer:** The topic is about_Comparison_Operators. The case-sensitive equality operator is -ceq. Help, section "Common features": "To make a comparison operator case-sensitive, add a c after the -. For example, -ceq is the case-sensitive version of -eq." Test: "abc" -eq "ABC" returns True, "abc" -ceq "ABC" returns False.

**Path:** Get-Help about_comparison\* (only one topic matched, so it opened about_Comparison_Operators directly; section "Common features") → "abc" -eq "ABC" → "abc" -ceq "ABC"

**Note (optional):** By default string comparison ignores case, so -eq says "abc" and "ABC" are equal. There is also -ieq, which makes the case-insensitive behaviour explicit.

### Q12 — test TCP port 443
**Answer:** Test-Connection with the -TCPPort parameter. Command: Test-Connection example.com -TCPPort 443 -Count 4. It returned True, so example.com answers on TCP port 443.

**Path:** Get-Command \*connection\* → Get-Command Test-Connection → Get-Help Test-Connection -Examples (Example 7: "Get detailed output for a TCP connection test", Test-Connection bing.com -TCPPort 443 -Detailed -Count 4) → Test-Connection example.com -TCPPort 443 -Count 4

**Note (optional):** The SYNOPSIS says Test-Connection "sends ICMP echo request packets, or pings", so at first I thought it can only ping. Only Example 7 showed that it can also test a TCP port. Get-Command \*connection\* also showed Test-NetConnection (module NetTCPIP), a second candidate that I did not use.

### Q13 — what -WhatIf does
**Answer:** -WhatIf shows what the command would do, but does not run it. Get-Help Stop-Service -Parameter WhatIf: "Shows what would happen if the cmdlet runs. The cmdlet is not run." The topic that explains it once for every command is about_CommonParameters, section "Risk management parameters": "Displays a message that describes the effect of the command, instead of executing the command." Example from the help: Remove-Item Date.csv -WhatIf.

**Path:** Get-Help -Whatif -Examples (error: Get-Help has no WhatIf parameter) → Get-Help Stop-Service -Parameter WhatIf → Get-Command -ParameterName WhatIf → Get-Help Get-Command -Parameter \* → Get-Help Stop-Service -Parameter WhatIf → Get-Help about_\*parameter\* → Get-Help about_CommonParameters | more (did not find it while scrolling) → Get-Help about_CommonParameters | Out-String -Stream | Select-String WhatIf (printed the whole topic, the filter did not help) → Get-Help about_CommonParameters (section "Risk management parameters")

**Note (optional):** WhatIf is not in the main list of common parameters. The topic lists it separately as a "risk mitigation parameter", together with -Confirm, at the very end of the page. Get-Command -ParameterName WhatIf showed a long list of commands, which confirms that many commands share this parameter.

### Q14 — export to CSV without overwriting
**Answer:** Export-Csv writes objects to a CSV file. The parameter -NoClobber stops it from overwriting an existing file. Help: "Use this parameter so that Export-Csv does not overwrite an existing file. By default, if the file exists in the specified path, Export-Csv overwrites the file without warning."

**Path:** Get-Command \*csv\* → Get-Help Export-Csv (SYNTAX shows [-NoClobber]) → Get-Help Export-Csv -Examples (Example 6 uses -Append, dead end) → Get-Help Export-Csv -Parameter NoClobber

**Note (optional):** At first I thought -Append was the answer, but -Append still changes the file: it adds rows to the end. -NoClobber is not used in any of the 13 examples, so I could only find it in SYNTAX and read it with -Parameter. Get-Command \*csv\* also showed Pcsv... functions, which have nothing to do with CSV.

### Q15 — execution policy
**Answer:** The current execution policy is RemoteSigned (from Get-ExecutionPolicy). Set-ExecutionPolicy changes it. The value CurrentUser of the -Scope parameter changes it only for my user, for example: Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser. Help, Example 4: "The CurrentUser scope only affects the user who sets this scope."

**Path:** Get-Command \*executionpolicy\* → Get-ExecutionPolicy → Set-ExecutionPolicy -Examples (error: -Examples belongs to Get-Help, not to Set-ExecutionPolicy) → Get-Help Set-ExecutionPolicy -Examples (Example 4: "Set the scope for an execution policy")

**Note (optional):** I made the same mistake as in Q13: I put -Examples on the command itself instead of on Get-Help. Example 6 shows another scope, Process, which only affects the current PowerShell session and is deleted when the window closes.

## CMD comparison (Step 4)

All help output is saved in [evidence/cmd-equivalents.txt](evidence/cmd-equivalents.txt).

### CMD Q1 — stop a service
**CMD command:** sc stop &lt;service name&gt;  (or: net stop &lt;service name&gt;)

**Help I read:** help (SC: "Displays or configures services") → sc stop /? (failed: "[SC] OpenService FAILED 123", sc took /? as a service name) → net help stop → sc (no arguments, full command list: "stop - Sends a STOP request to a service") → sc stop (no arguments, usage of stop)

**What I could not find:** No equivalent of -Force. sc stop only has &lt;reason&gt; and &lt;comment&gt; options. net help stop only says "some services are dependent on others. Stopping one service can stop others", but has no switch to control this. Also, /? does not work for sc stop; its help appears only when you run it without arguments.

### CMD Q2 — list a folder and every subfolder
**CMD command:** dir /S

**Help I read:** help (DIR: "Displays a list of files and subdirectories in a directory") → help dir → dir /? (same text as help dir)

**What I could not find:** Nothing missing for this question. /S: "Displays files in specified directory and all subdirectories." There is no limit like -Depth in PowerShell, and no examples in the help.

### CMD Q3 — show hidden files
**CMD command:** dir /A:H (only hidden files). dir /A without letters seems to show all files, but the help does not say this directly.

**Help I read:** help dir → dir /? (attributes: "H  Hidden files") → dir /A:H %USERPROFILE% (test: it showed only hidden items such as AppData, NTUSER.DAT and ntuser.ini)

**What I could not find:** The help only says "/A Displays files with specified attributes" and lists the letters. It does not explain what /A alone does, and has no examples. In PowerShell, -Force, -Hidden and -Attributes Hidden each have their own description with -Parameter.

## Which help system was harder

CMD's help was harder to use. In PowerShell I could find a command without knowing its name: Get-Command \*csv\* found Export-Csv, and Get-Command \*connection\* found Test-Connection. In CMD the only search tool is the help list, which shows about 80 built-in commands with one line each, and there is no way to search inside it by keyword. The help in CMD is also not consistent: dir /? worked, but sc stop /? failed with "[SC] OpenService FAILED 123", because sc took /? as a service name, and its help only appeared when I ran sc stop with no arguments. PowerShell help had numbered examples for every command I checked, for example Example 7 of Test-Connection showed the -TCPPort parameter, while dir /? and net help stop had no examples at all. In PowerShell, Get-Member showed me that Get-Service returns System.ServiceProcess.ServiceController objects with properties like Status, but CMD only gives text, so I could not see what a command returns. Finally, for Q1 PowerShell has -Force, while neither sc stop nor net stop has any switch for dependent services, so CMD's help could not answer that part at all.
