#!/bin/bash

# ==========================================================
# Script 3: Filesystem & Permission Security Auditor
# Target: Critical Linux Directories & Python Binaries
# Lead Auditor: Rahul (Reg No: 24BCE10727)
# ==========================================================

# Formatting variables
BOLD='\033[1m'
CYAN='\033[0;36m'
RED='\033[0;31m'
NC='\033[0m'

# Directories relevant to a CSE student's environment
# /etc (configs), /var/log (debug), /home (user files), /usr/bin (binaries)
CHECK_LIST=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")
STU_REG="24BCE10727"

clear
echo -e "${CYAN}${BOLD}==========================================================${NC}"
echo -e "${BOLD}       SYSTEM DISK & PERMISSION AUDIT | $STU_REG ${NC}"
echo -e "${CYAN}${BOLD}==========================================================${NC}"

# Loop through defined directories
for TARGET in "${CHECK_LIST[@]}"
do
    if [ -d "$TARGET" ]; then
        # Getting permissions, owner, and group in one pass
        # Using 2>/dev/null to hide errors if a sub-folder is restricted
        META=$(ls -ld "$TARGET" | awk '{print "Perms: "$1" | Owner: "$3":"$4}')
        
        # 'du -sh' can be slow on large /home dirs, using -s for speed
        DISK_USAGE=$(du -sh "$TARGET" 2>/dev/null | awk '{print $1}')
        
        # Fallback if du is completely restricted
        if [ -z "$DISK_USAGE" ]; then DISK_USAGE="Access Denied"; fi

        echo -e "${BOLD}Directory:${NC} $TARGET"
        echo -e "  └─ $META"
        echo -e "  └─ Storage Used: $DISK_USAGE"
        echo "----------------------------------------------------------"
    else
        echo -e "${RED}Warning:${NC} Path $TARGET not found on this distribution."
    fi
done

echo -e "\n${CYAN}${BOLD}Python Environment Path Check:${NC}"

# Using 'command -v' as it is more robust than 'which' in scripts
PY_LOC=$(command -v python3)

if [ -x "$PY_LOC" ]; then
    echo -e "Binary Found  : $PY_LOC"
    # Showing detailed attributes of the python binary
    ls -lh "$PY_LOC"
else
    echo -e "${RED}Error:${NC} Python 3 binary is missing from system PATH."
fi

echo -e "${CYAN}${BOLD}==========================================================${NC}"

# Custom Footer
echo "Security Note:"
echo "Auditing /var/log is essential for debugging my RouteX backend,"
echo "while /usr/bin permissions ensure my Python environment is secure."