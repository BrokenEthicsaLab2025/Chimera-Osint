#!/bin/bash
# CHIMERA-OSINT System Status

echo "CHIMERA-OSINT System Status"
echo "==========================="
echo
echo "Essential Tools:"
echo "----------------"
for tool in msfvenom python3 git whiptail; do
    if command -v $tool >/dev/null 2>&1; then
        echo "✅ $tool"
    else
        echo "❌ $tool"
    fi
done

echo
echo "Project Structure:"
echo "------------------"
for dir in menu builder dropper dashboard audit logs payloads; do
    if [ -d "/opt/chimera-osint/$dir" ]; then
        echo "✅ /$dir"
    else
        echo "❌ /$dir"
    fi
done

echo
echo "Virtual Environment:"
if [ -d "/opt/chimera-osint/chimera-env" ]; then
    echo "✅ Active"
else
    echo "❌ Not setup"
fi

read -p "Press Enter to continue..."
