#!/usr/bin/env python3
# CHIMERA-OSINT Live Dashboard

import os
import time
import subprocess
from datetime import datetime

class ChimeraDashboard:
    def __init__(self):
        self.update_interval = 5
        
    def display_dashboard(self):
        while True:
            os.system('clear')
            print("┌─ CHIMERA-OSINT Live Dashboard ─────────────────────────┐")
            print("│                                                        │")
            print("│  Sessions: (Run 'msfconsole' for detailed info)        │")
            print("│                                                        │")
            print("│  Virtual Environment: ACTIVE                           │")
            print("│                                                        │")
            print("│  Press Ctrl+C to return to main menu                   │")
            print("│                                                        │")
            print("└────────────────────────────────────────────────────────┘")
            print(f"Last update: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
            
            # Show system status
            print("\nSystem Status:")
            tools = {
                'Metasploit': 'msfvenom',
                'Python': 'python3',
                'Git': 'git'
            }
            
            for name, cmd in tools.items():
                status = "✅" if os.system(f"which {cmd} > /dev/null 2>&1") == 0 else "❌"
                print(f"  {status} {name}")
            
            print(f"\nRefreshing in {self.update_interval} seconds...")
            time.sleep(self.update_interval)

if __name__ == "__main__":
    dashboard = ChimeraDashboard()
    try:
        dashboard.display_dashboard()
    except KeyboardInterrupt:
        print("\nReturning to main menu...")
