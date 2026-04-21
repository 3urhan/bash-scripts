#!/bin/bash

# Define colors to make output easier to read
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check that the user provided a target URL or IP
if [ -z "$1" ]; then
    echo -e "${RED}Usage: $0 <URL>${NC}"
    echo "Example: $0 http://192.168.1.5"
    echo "Example: $0 http://target.local"
    exit 1
fi

TARGET=$1
OUTPUT_FILE="web_vuln_$(date +%Y%m%d_%H%M%S).txt"

echo -e "${YELLOW}[+] Starting Nikto web scan on $TARGET...${NC}"
echo -e "${YELLOW}[+] Press Ctrl+C to cancel if needed...${NC}"

# Run Nikto and use 'tee' to show results on screen AND save to file
nikto -h "$TARGET" | tee "$OUTPUT_FILE"

# PIPESTATUS[0] captures Nikto's exit code even though we piped to tee
if [ ${PIPESTATUS[0]} -eq 0 ]; then
    echo -e "\n${GREEN}[+] Web scan completed!${NC}"
    echo -e "${GREEN}[+] Full report saved to: $OUTPUT_FILE${NC}"
    
    # Print a mini-summary of findings (lines starting with +)
    echo -e "\n${YELLOW}[+] Quick Summary — Key Findings:${NC}"
    grep -E "^\+ " "$OUTPUT_FILE" | grep -iv "nikto" | head -n 15
else
    echo -e "${RED}[!] Scan may have failed. Check the URL and your network connection.${NC}"
fi