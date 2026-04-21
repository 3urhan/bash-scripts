#!/bin/bash

# Define colors to make output easier to read
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check that the user provided a target IP
if [ -z "$1" ]; then
    echo -e "${RED}Usage: $0 <TARGET_IP>${NC}"
    echo "Example: $0 192.168.1.5"
    exit 1
fi

TARGET=$1
OUTPUT_FILE="network_vuln_$(date +%Y%m%d_%H%M%S).txt"

echo -e "${YELLOW}[+] Starting Nmap vulnerability scan on $TARGET...${NC}"
echo -e "${YELLOW}[+] This usually takes 2–5 minutes...${NC}"

# -sV      : Detect service versions (helps vuln scripts be accurate)
# --script vuln : Run all NSE scripts in the 'vuln' category (safe checks only)
# -oN      : Save human-readable output to a file
nmap -sV --script vuln -oN "$OUTPUT_FILE" "$TARGET"

# $? holds the exit status of the last command (0 = success)
if [ $? -eq 0 ]; then
    echo -e "\n${GREEN}[+] Scan finished successfully!${NC}"
    echo -e "${GREEN}[+] Full report saved to: $OUTPUT_FILE${NC}"
    
    # Show a quick summary by grepping for confirmed vulnerabilities
    echo -e "\n${YELLOW}[+] Quick Summary — Confirmed Vulnerabilities:${NC}"
    grep -E "State: VULNERABLE|VULNERABLE:" "$OUTPUT_FILE" || echo -e "${GREEN}None flagged by safe scripts.${NC}"
else
    echo -e "${RED}[!] Scan failed. Check that the target is online.${NC}"
fi