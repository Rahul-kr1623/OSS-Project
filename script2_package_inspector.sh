#!/bin/bash

# ==========================================================
# Script 2: FOSS Package Inspector (Environment Audit)
# Scope: Python 3 ecosystem and FOSS classification
# Author: Rahul (Reg No: 24BCE10727)
# ==========================================================

# Design Elements
BOLD='\033[1m'
MAGENTA='\033[0;35m'
RESET='\033[0m'

TARGET_PKG="python3"
STU_REG="24BCE10727"

clear
echo -e "${MAGENTA}${BOLD}----------------------------------------------------------${RESET}"
echo -e "${BOLD}       FOSS ECOSYSTEM INSPECTOR | ID: $STU_REG ${RESET}"
echo -e "${MAGENTA}${BOLD}----------------------------------------------------------${RESET}"

echo -e "Auditing Package Instance: ${BOLD}$TARGET_PKG${RESET}"

# Functional Check: Verifying installation via dpkg
if dpkg -l | grep -q "^ii  $TARGET_PKG "; then
    echo -e "Status: [${BOLD} INSTALLED ${RESET}]"
    
    # Extracting exact version string
    CURRENT_VER=$(python3 --version 2>&1 | awk '{print $2}')
    echo -e "Active Version: $CURRENT_VER"
else
    echo -e "Status: [${BOLD} NOT FOUND ${RESET}]"
    echo "Warning: Critical dependency for MERN/Data scripts is missing."
fi

echo -e "${MAGENTA}----------------------------------------------------------${RESET}"
echo -e "${BOLD}FOSS Category & Usage Profile:${RESET}"

# Case statement rewritten to sound like a developer's technical notes
case $TARGET_PKG in
    python3)
        echo "Classification: High-level Interpreted Language."
        echo "Role: Essential for backend automation and my Computer Vision research."
        echo "License: PSFL (GPL-compatible, allowing for commercial SaaS development)."
        ;;
    git)
        echo "Classification: Distributed Version Control (DVCS)."
        echo "Role: Core tool for managing my GitHub repositories and team collaboration."
        ;;
    node|nodejs)
        echo "Classification: JavaScript Runtime."
        echo "Role: Foundation for my MERN stack apps like the Night Canteen system."
        ;;
    *)
        echo "Classification: Generic Open Source Utility."
        echo "Note: Currently outside the primary audit scope for this session."
        ;;
esac

echo -e "${MAGENTA}${BOLD}----------------------------------------------------------${RESET}"

# Personal Reflection on Stewardship
echo "Audit Reflection:"
echo "As learned in the LibreOffice case study, tracking packages like $TARGET_PKG" [cite: 140]
echo "is about more than code—it's about ensuring our stack remains under"
echo "community-driven stewardship rather than restrictive corporate control." [cite: 94, 101]