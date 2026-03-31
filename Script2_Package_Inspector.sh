#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software | Chosen Software: Git
# Description: Checks if a given open-source package is
#              installed, shows its version/license, and
#              uses a case statement to print its philosophy.
# Usage: ./script2_package_inspector.sh [package_name]
#        If no argument is given, defaults to 'git'.
# ============================================================
 
# --- Set package name from argument or default to 'git' ---
PACKAGE=${1:-"git"}
 
echo "================================================================"
echo "         FOSS PACKAGE INSPECTOR"
echo "================================================================"
echo "  Inspecting package: $PACKAGE"
echo "================================================================"
echo ""
 
# --- Detect the package manager available on this system ---
# Different distros use different package managers
if command -v rpm &>/dev/null; then
    PKG_MANAGER="rpm"
elif command -v dpkg &>/dev/null; then
    PKG_MANAGER="dpkg"
else
    # If neither is found, we cannot proceed
    echo "ERROR: No supported package manager (rpm/dpkg) found."
    exit 1
fi
 
echo "  Package Manager Detected: $PKG_MANAGER"
echo ""
 
# --- Check if package is installed using the correct manager ---
if [ "$PKG_MANAGER" = "rpm" ]; then
    # RPM-based systems (Fedora, RHEL, CentOS, openSUSE)
    if rpm -q "$PACKAGE" &>/dev/null; then
        echo "  STATUS: $PACKAGE is INSTALLED."
        echo ""
        echo "  --- Package Details ---"
        # Use grep with -E for extended regex to filter key fields
        rpm -qi "$PACKAGE" | grep -E "^(Version|License|Summary|URL)"
    else
        echo "  STATUS: $PACKAGE is NOT installed on this RPM-based system."
        echo "  To install, run: sudo dnf install $PACKAGE"
    fi
 
elif [ "$PKG_MANAGER" = "dpkg" ]; then
    # DEB-based systems (Ubuntu, Debian, Mint)
    if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
        echo "  STATUS: $PACKAGE is INSTALLED."
        echo ""
        echo "  --- Package Details ---"
        # apt-cache show gives richer info including version and license
        apt-cache show "$PACKAGE" 2>/dev/null | grep -E "^(Version|Homepage|Section)" | head -5
    else
        echo "  STATUS: $PACKAGE is NOT installed on this DEB-based system."
        echo "  To install, run: sudo apt install $PACKAGE"
    fi
fi
 
echo ""
echo "----------------------------------------------------------------"
echo "  OPEN SOURCE PHILOSOPHY NOTE"
echo "----------------------------------------------------------------"
 
# --- Case statement: print a philosophy note for each known package ---
# This demonstrates the 'case' control structure in shell scripting
case "$PACKAGE" in
    git)
        echo "  Git: Born out of necessity when Linus Torvalds needed a"
        echo "  version control system that proprietary tools couldn't provide."
        echo "  GPL v2 — community-driven, transparent, and free forever."
        ;;
    httpd | apache2)
        echo "  Apache: The web server that built the open internet."
        echo "  Its permissive Apache 2.0 license enables commercial use"
        echo "  while still keeping the core code open to all."
        ;;
    mysql | mariadb)
        echo "  MySQL/MariaDB: Open source at the heart of millions of apps."
        echo "  A fascinating dual-license model — GPL for open use,"
        echo "  commercial license for proprietary products."
        ;;
    firefox)
        echo "  Firefox: A nonprofit's fight for an open, user-respecting web."
        echo "  MPL 2.0 means anyone can audit the code that handles your data."
        ;;
    vlc)
        echo "  VLC: Built by students in Paris who just wanted to watch videos."
        echo "  LGPL/GPL licensed — proving that student projects can change the world."
        ;;
    python3 | python)
        echo "  Python: A language shaped entirely by community consensus."
        echo "  The PSF license is permissive, fueling both open and commercial use."
        ;;
    libreoffice)
        echo "  LibreOffice: Born from a community fork of OpenOffice,"
        echo "  proving that when a community is locked out, it can always fork and rebuild."
        ;;
    linux | kernel)
        echo "  Linux Kernel: The foundation everything else runs on."
        echo "  GPL v2 ensures the kernel remains perpetually open — a gift to humanity."
        ;;
    *)
        # Default case for any unknown package
        echo "  '$PACKAGE' is an open-source tool. Its license and community"
        echo "  model reflect the broader FOSS philosophy: freedom to use,"
        echo "  study, modify, and redistribute software."
        ;;
esac
 
echo ""
echo "================================================================"