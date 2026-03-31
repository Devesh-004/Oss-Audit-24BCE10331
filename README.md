# OSS Audit — Git
**oss-audit-24BCE10331**

| Field | Details |
|---|---|
| Student Name | Devesh Gautam |
| Roll Number | 24BCE10331 |
| Course | Open Source Software (NGMC) |
| Chosen Software | **Git** — Distributed Version Control System |
| License | GNU General Public License v2 (GPL v2) |

---

## About This Project

This repository contains the shell scripts and supporting files for **The Open Source Audit** capstone project. The chosen software is **Git**, the distributed version control system originally created by Linus Torvalds in 2005. The full written report (covering origin story, license analysis, ethical reflection, Linux footprint, FOSS ecosystem, and a comparison with proprietary alternatives) is submitted separately as a PDF on the VITyarthi portal.

---

## Repository Structure

```
oss-audit-[rollnumber]/
├── script1_system_identity.sh      # System info & OS license display
├── script2_package_inspector.sh    # Package install check + philosophy
├── script3_disk_permission_auditor.sh  # Directory permissions & disk usage
├── script4_log_analyzer.sh         # Log file keyword counter
├── script5_manifesto_generator.sh  # Interactive FOSS manifesto creator
└── README.md                       # This file
```

---

## Script Descriptions

### Script 1 — System Identity Report
**File:** `Script1_System_Identity.sh`

Displays a welcome screen showing the Linux distribution name, kernel version, current user and home directory, system uptime, current date/time, and the open-source license that covers the operating system kernel.

**Shell concepts used:** Variables, `echo`, command substitution `$()`, `uname`, `whoami`, `uptime`, `hostname`, `date`, basic output formatting with `printf`.

---

### Script 2 — FOSS Package Inspector
**File:** `Script2_Package_Inspector.sh`

Checks whether a given package is installed on the system. Detects whether the system uses RPM or DEB package management, queries accordingly, and prints version/license/summary details. Uses a `case` statement to print a tailored philosophy note for each known FOSS package.

**Shell concepts used:** `if-then-else`, `case` statement, `rpm -qi`, `dpkg -l`, `apt-cache show`, pipe with `grep`, `command -v`, command-line arguments (`$1`).

---

### Script 3 — Disk and Permission Auditor
**File:** `Script3_Disk_Permission_Auditor.sh`

Loops through a list of important system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, etc.) and reports each directory's permissions, owner/group, and disk usage. Additionally checks Git-specific paths: the Git binary location and git config files (`/etc/gitconfig`, `~/.gitconfig`).

**Shell concepts used:** `for` loop, arrays, `ls -ld`, `du -sh`, `awk`, `cut`, `which`, `if [ -d ]`, `if [ -f ]`, formatted output with `printf`.

---

### Script 4 — Log File Analyzer
**File:** `Script4_Log_Analyzer.sh`

Accepts a log file path and an optional keyword (defaults to `error`) as command-line arguments. Reads the file line by line using a `while read` loop, counts how many lines contain the keyword (case-insensitive), and prints the last 5 matching lines. Includes a do-while style retry loop if the file is empty.

**Shell concepts used:** `while IFS= read -r` loop, `if-then`, counter variables (`COUNT=$((COUNT + 1))`), command-line arguments (`$1`, `$2`), `grep -iq`, `tail`, `mktemp`, `rm`, input validation.

---

### Script 5 — Open Source Manifesto Generator
**File:** `Script5_Manifesto_Generator.sh`

Asks the user three interactive questions, then composes a personalised open source philosophy paragraph using their answers. Saves the manifesto to a file named `manifesto_<username>.txt` and displays it on screen. Demonstrates alias usage via comments.

**Shell concepts used:** `read -p` for interactive input, string concatenation, `echo` with `>` and `>>` for file writing, `date` command, `cat` to display output, alias demonstration (commented).

---

## How to Run the Scripts

### Prerequisites
- A Linux system (physical machine, virtual machine, or WSL2 on Windows)
- Bash shell (version 4.0+): verify with `bash --version`
- Git installed: `sudo dnf install git` (Fedora/RHEL) or `sudo apt install git` (Ubuntu/Debian)

### Setup

Clone this repository and make all scripts executable:

```bash
git clone https://github.com/Devesh-004/oss-audit-24BCE10331.git
cd oss-audit-24BCE10331
chmod +x *.sh
```

### Running Each Script

**Script 1 — System Identity Report**
```bash
./Script1_System_Identity.sh
```

**Script 2 — FOSS Package Inspector**
```bash
# Inspect git (default)
./Script2_Package_Inspector.sh git

**Script 3 — Disk and Permission Auditor**
```bash
./script3_disk_permission_auditor.sh
```
> Note: Some directories (like `/var/log`) may require root privileges to get accurate sizes. Run with `sudo` if needed.

**Script 4 — Log File Analyzer**
```bash
# Analyze syslog for 'error' (default keyword)
./script4_log_analyzer.sh /var/log/syslog

# Analyze with a custom keyword
./script4_log_analyzer.sh /var/log/syslog warning

# On Fedora/RHEL systems
./script4_Log_Analyzer.sh /var/log/messages error
```

**Script 5 — Open Source Manifesto Generator**
```bash
./Script5_Manifesto_Generator.sh
# Follow the interactive prompts
# Output saved to: manifesto_<yourusername>.txt
```

---

## Dependencies

| Script | Dependencies |
|---|---|
| Script 1 | `uname`, `whoami`, `uptime`, `hostname`, `date` — all standard on any Linux system |
| Script 2 | `rpm` (RPM-based systems) OR `dpkg` + `apt-cache` (DEB-based systems) |
| Script 3 | `ls`, `du`, `awk`, `cut`, `which` — all standard |
| Script 4 | `grep`, `tail`, `mktemp` — all standard |
| Script 5 | `date`, `cat` — all standard |

All dependencies are part of the standard GNU coreutils package and are available on any mainstream Linux distribution without additional installation.

---

## Chosen Software: Git

Git is a **distributed version control system** released under the **GNU General Public License v2**. It was created by Linus Torvalds in April 2005 after the Linux kernel community lost access to the proprietary BitKeeper tool. Torvalds designed Git with speed, data integrity, and support for distributed, non-linear workflows as core goals.

Key facts:
- **First release:** April 7, 2005
- **License:** GPL v2
- **Written in:** C, Shell, Perl
- **Maintained by:** The Git community, coordinated by Junio C Hamano since 2005
- **Official site:** https://git-scm.com

---

*Submitted as part of the Open Source Software (OSS NGMC) Capstone Project.*
