#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software | Chosen Software: Git
# Description: Displays a welcome screen with system info
#              and license details of the running OS.
# ============================================================

# --- Student details ---
STUDENT_NAME="[Devesh Gautam]"
ROLL_NUMBER="[24BCE10331]"
SOFTWARE_CHOICE="Git"

# --- Gather system information using command substitution ---
KERNEL=$(uname -r)                        # Linux kernel version
DISTRO=$(cat /etc/os-release | grep "^PRETTY_NAME" | cut -d= -f2 | tr -d '"')  # Distro name
USER_NAME=$(whoami)                       # Current logged-in user
HOME_DIR=$HOME                            # Home directory of current user
UPTIME=$(uptime -p)                       # Human-readable uptime
CURRENT_DATE=$(date '+%A, %d %B %Y')     # Formatted current date
CURRENT_TIME=$(date '+%H:%M:%S %Z')      # Current time with timezone
HOSTNAME=$(hostname)                       # Machine hostname

# --- Display the report with formatted output ---
echo "================================================================"
echo "         OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT"
echo "================================================================"
echo ""
echo "  Student  : $STUDENT_NAME ($ROLL_NUMBER)"
echo "  Software : $SOFTWARE_CHOICE"
echo "================================================================"
echo ""
echo "  SYSTEM INFORMATION"
echo "  ------------------"
echo "  Hostname     : $HOSTNAME"
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  Logged In As : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo "  Uptime       : $UPTIME"
echo ""
echo "  DATE & TIME"
echo "  -----------"
echo "  Date         : $CURRENT_DATE"
echo "  Time         : $CURRENT_TIME"
echo ""
echo "  LICENSE INFORMATION"
echo "  -------------------"
# Note: Most Linux distros use GPL v2 for the kernel
echo "  Linux Kernel License : GNU General Public License v2 (GPL v2)"
echo "  This OS runs on a kernel that gives users the freedom to"
echo "  run, study, modify, and redistribute the software."
echo ""
echo "================================================================"
echo "  'Free software is a matter of liberty, not price.' — RMS"
echo "================================================================"
