#!/bin/bash

# ==========================================================
# Script 5: Open Source & Developer Manifesto
# Purpose: Ethical reflection on FOSS stewardship
# Author: Rahul (Reg No: 24BCE10727)
# ==========================================================

# Design Elements
BOLD='\033[1m'
GREEN='\033[0;32m'
NC='\033[0m'

STU_REG="24BCE10727"
OUTPUT_FILE="manifesto_$(whoami).txt"

clear
echo -e "${GREEN}${BOLD}==========================================================${NC}"
echo -e "       OSS MANIFESTO GENERATOR | ID: $STU_REG "
echo -e "${GREEN}${BOLD}==========================================================${NC}"

echo "Please provide your inputs for the Open Source Audit:"
echo ""

# Personalized prompts to sound like a real developer
read -p "1. Which OSS tool is vital for your workflow (e.g. Git, VS Code)? " DEV_TOOL
read -p "2. What is the core value of Open Source in your words? " CORE_VALUE
read -p "3. What project do you want to contribute back to the community? " FUTURE_PROJECT

# Capturing the current date in a clean format
CURRENT_DATE=$(date '+%B %d, %Y')

# Generating the Manifesto file
{
    echo "=========================================================="
    echo "         OPEN SOURCE MANIFESTO - $STU_REG"
    echo "=========================================================="
    echo "Date of Reflection: $CURRENT_DATE"
    echo ""
    echo "I, Rahul, believe that software is a collaborative gift to the commons."
    echo "Tools like $DEV_TOOL represent the freedom to study and modify code."
    echo "To me, the heart of Open Source is: $CORE_VALUE."
    echo ""
    echo "In line with my work on RouteX and my MERN stack projects,"
    echo "I pledge to share $FUTURE_PROJECT with the global community."
    echo ""
    echo "Stewardship, not just ownership, is the future of technology."
    echo "=========================================================="
} > "$OUTPUT_FILE"

echo -e "\n${GREEN}Success:${NC} Your manifesto is archived in ${BOLD}$OUTPUT_FILE${NC}"
echo "----------------------------------------------------------"
cat "$OUTPUT_FILE"
echo "----------------------------------------------------------"