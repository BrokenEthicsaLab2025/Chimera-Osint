#!/bin/bash
# CHIMERA-OSINT Main Menu

show_menu() {
    while true; do
        choice=$(whiptail --title "CHIMERA-OSINT" --menu "Select Option" 20 60 10 \
        "1" "BUILD payload (cross-platform)" \
        "2" "DROP / INJECT on target" \
        "3" "LIVE dashboard & session manager" \
        "4" "Post-exploitation modules" \
        "5" "Audit & export last 30 days" \
        "6" "Emergency kill-switch (wipe sessions)" \
        "7" "System status" \
        "8" "Exit" \
        3>&1 1>&2 2>&3)

        case $choice in
            1)
                echo "Launching payload builder..."
                /opt/chimera-osint/builder/payload_builder.sh
                ;;
            2)
                echo "Launching injector..."
                /opt/chimera-osint/dropper/injector.sh
                ;;
            3)
                echo "Launching dashboard..."
                python3 /opt/chimera-osint/dashboard/chimera_hud.py
                ;;
            4)
                echo "Launching post-exploitation..."
                /opt/chimera-osint/menu/post_exploit.sh
                ;;
            5)
                echo "Launching audit export..."
                /opt/chimera-osint/audit/export_audit.sh
                ;;
            6)
                echo "Launching kill-switch..."
                /opt/chimera-osint/menu/kill_switch.sh
                ;;
            7)
                /opt/chimera-osint/menu/system_status.sh
                ;;
            8)
                echo "Exiting CHIMERA-OSINT..."
                exit 0
                ;;
            *)
                exit 0
                ;;
        esac
    done
}

# Check if whiptail is available
if command -v whiptail >/dev/null 2>&1; then
    show_menu
else
    echo "Text menu (whiptail not available):"
    select choice in "BUILD payload" "DROP/INJECT" "LIVE dashboard" "Post-exploitation" "Audit" "Kill-switch" "System status" "Exit"; do
        case $choice in
            "BUILD payload") /opt/chimera-osint/builder/payload_builder.sh ;;
            "DROP/INJECT") /opt/chimera-osint/dropper/injector.sh ;;
            "LIVE dashboard") python3 /opt/chimera-osint/dashboard/chimera_hud.py ;;
            "Post-exploitation") /opt/chimera-osint/menu/post_exploit.sh ;;
            "Audit") /opt/chimera-osint/audit/export_audit.sh ;;
            "Kill-switch") /opt/chimera-osint/menu/kill_switch.sh ;;
            "System status") /opt/chimera-osint/menu/system_status.sh ;;
            "Exit") exit 0 ;;
        esac
    done
fi
