```bash
#!/bin/bash

# ====================================================
# Basic Web Server Vulnerability Scanner using Nikto
# ====================================================

clear

echo "===================================================="
echo "          Basic Nikto Web Scanner                   "
echo "===================================================="
echo ""

# Prompt the user for the target URL
read -p "Enter the target URL (e.g., http://192.168.1.10 or https://example.com): " url

# Check if the user entered a URL
if [ -z "$url" ]; then
    echo "[-] Error: URL cannot be empty."
    exit 1
fi

# Create a safe filename based on the URL by stripping out http:// or https://
clean_name=$(echo "$url" | sed 's|https\?://||' | sed 's|/|_|g')

echo ""
echo "[*] Starting web vulnerability scan on $url..."
echo "[*] Nikto can be noisy and may take a while..."
echo ""

# Run Nikto:
# -h specifies the host/URL
# -output saves the results to a file
nikto -h "$url" -output "nikto_results_${clean_name}.txt"

echo ""
echo "[+] Scan complete!"
echo "[+] The results have been saved to: nikto_results_${clean_name}.txt"
```
