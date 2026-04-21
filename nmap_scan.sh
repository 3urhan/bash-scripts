```bash
#!/bin/bash

# ====================================================
# Basic Network Vulnerability Scanner using Nmap
# ====================================================

# Clear the screen for a clean output
clear

echo "===================================================="
echo "        Basic Nmap Vulnerability Scanner            "
echo "===================================================="
echo ""

# Prompt the user for the target IP or hostname
read -p "Enter the target IP address or hostname (e.g., 192.168.1.10): " target

# Check if the user entered a target
if [ -z "$target" ]; then
    echo "[-] Error: Target cannot be empty."
    exit 1
fi

echo ""
echo "[*] Starting vulnerability scan on $target..."
echo "[*] Please be patient, vulnerability scans can take several minutes..."
echo ""

# Run Nmap:
# -sV probes open ports to determine service/version info
# --script vuln runs the vulnerability checking scripts
# -oN saves the output in normal text format
nmap -sV --script vuln "$target" -oN "nmap_vuln_results_${target}.txt"

echo ""
echo "[+] Scan complete!"
echo "[+] The results have been saved to: nmap_vuln_results_${target}.txt"
```


#how to run:
#1. Save the script to a file, e.g., nmap_scan.sh
#2. Make the script executable: chmod +x nmap_scan.sh
#3. Run the script: ./nmap_scan.sh