#!/bin/bash

# ==========================================================
# Script 2: FOSS Package Inspector (Python Audit)
# Focused on: Python 3 Runtime & Environment Discovery
# Author: Rahul (Reg No: 24BCE10727)
# ==========================================================

# Color Definitions
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

STU_NAME="Rahul"
STU_REG="24BCE10727"

clear
echo -e "${BLUE}==========================================================${NC}"
echo -e "${YELLOW}       PYTHON PACKAGE AUDIT - $STU_REG ${NC}"
echo -e "${BLUE}==========================================================${NC}"

# Logic to find Python binary location
PY_PATH=$(which python3)

if [ -z "$PY_PATH" ]; then
    echo -e "Status: ${YELLOW}Python 3 is NOT found in the system PATH.${NC}"
else
    # Extracting version and package details
    PY_VERSION=$(python3 --version | awk '{print $2}')
    PY_BIN_DETAIL=$(ls -l $PY_PATH)

    echo -e "Target Software  : Python 3"
    echo -e "Installed Version: $PY_VERSION"
    echo -e "Binary Location  : $PY_PATH"
    echo -e "File Permissions : $PY_BIN_DETAIL"
    
    echo -e "\n${BLUE}--- Open Source Metadata ---${NC}"
    # Using 'apt' or 'dpkg' info for Ubuntu/Debian based systems
    if command -v dpkg &> /dev/null; then
        echo "Package Source: $(dpkg -S $PY_PATH | cut -d: -f1)"
        echo "License Type: Python Software Foundation License (PSFL)"
    fi
fi

echo -e "${BLUE}==========================================================${NC}"

# Connecting it to your personal developer story
echo "Developer Insight:"
echo "In my MERN stack workflow, Python often serves as a utility "
echo "language for data processing and automation scripts."
echo "Maintaining $PY_VERSION is key for the stability of RouteX."
echo ""