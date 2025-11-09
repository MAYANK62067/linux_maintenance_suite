#!/usr/bin/env bash
# maintenance_menu.sh - combine all scripts into a simple menu

while true; do
  clear
  echo "========= System Maintenance Menu ========="
  echo "1) Run Backup"
  echo "2) Run System Update & Cleanup"
  echo "3) Run Log Monitor"
  echo "4) Exit"
  echo "==========================================="
  read -rp "Enter your choice: " choice

  case $choice in
    1) ./backup.sh ;;
    2) sudo ./update_cleanup.sh ;;
    3) sudo ./log_monitor.sh ;;
    4) echo "Goodbye!"; exit 0 ;;
    *) echo "Invalid choice";;
  esac
  echo "Press Enter to continue..."
  read
done
