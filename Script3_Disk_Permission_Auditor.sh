#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software | Chosen Software: Git
# Description: Loops through key system directories and
#              reports permissions, ownership, and disk usage.
#              Also checks for Git's config directory.
# ============================================================
 
# --- List of important system directories to audit ---
# These directories are standard on any Linux system
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/share" "/var/lib")
 
echo "================================================================"
echo "         DISK AND PERMISSION AUDITOR"
echo "================================================================"
printf "%-20s %-25s %-10s\n" "Directory" "Permissions (type user group)" "Size"
echo "----------------------------------------------------------------"
 
# --- Loop through each directory using a for loop ---
for DIR in "${DIRS[@]}"; do
    # Check if directory exists before trying to inspect it
    if [ -d "$DIR" ]; then
        # Extract permissions, owner username, and group name using awk
        # ls -ld gives: drwxr-xr-x  1  root  root  ... /dir
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')
 
        # Get human-readable size; redirect stderr to suppress 'permission denied'
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
 
        # Print formatted row using printf for alignment
        printf "%-20s %-25s %-10s\n" "$DIR" "$PERMS" "$SIZE"
    else
        # Directory doesn't exist on this system
        printf "%-20s %-35s\n" "$DIR" "[Does not exist on this system]"
    fi
done
 
echo "================================================================"
echo ""
 
# --- Check Git's specific directories ---
# This section is tailored to the chosen software: Git
echo "  GIT-SPECIFIC DIRECTORY CHECK"
echo "----------------------------------------------------------------"
 
# Git's binary location
GIT_BIN=$(which git 2>/dev/null)
if [ -n "$GIT_BIN" ]; then
    echo "  Git binary found at : $GIT_BIN"
    GIT_PERMS=$(ls -l "$GIT_BIN" | awk '{print $1, $3, $4}')
    echo "  Permissions         : $GIT_PERMS"
else
    echo "  Git binary NOT found. Install with: sudo dnf install git / sudo apt install git"
fi
 
echo ""
 
# Check for system-wide Git config
GIT_SYS_CONFIG="/etc/gitconfig"
if [ -f "$GIT_SYS_CONFIG" ]; then
    echo "  System-wide git config : $GIT_SYS_CONFIG"
    GCFG_PERMS=$(ls -l "$GIT_SYS_CONFIG" | awk '{print $1, $3, $4}')
    echo "  Permissions            : $GCFG_PERMS"
else
    echo "  System-wide git config : /etc/gitconfig not found (not yet configured)"
fi
 
echo ""
 
# Check for user-level Git config in home directory
USER_GIT_CONFIG="$HOME/.gitconfig"
if [ -f "$USER_GIT_CONFIG" ]; then
    echo "  User git config found  : $USER_GIT_CONFIG"
    UCFG_PERMS=$(ls -l "$USER_GIT_CONFIG" | awk '{print $1, $3, $4}')
    echo "  Permissions            : $UCFG_PERMS"
    echo ""
    echo "  --- Contents of ~/.gitconfig ---"
    cat "$USER_GIT_CONFIG"
else
    echo "  User git config        : ~/.gitconfig not found"
    echo "  (Configure with: git config --global user.name 'Your Name')"
fi
 
echo ""
echo "================================================================"
echo "  WHY PERMISSIONS MATTER IN OPEN SOURCE"
echo "  Git config files store identity & preferences. If writable"
echo "  by others, an attacker could alter commit authorship."
echo "================================================================"