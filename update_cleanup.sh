#!/usr/bin/env bash
# update_cleanup.sh - Update and clean Ubuntu system

set -euo pipefail

LOGFILE="$HOME/update_cleanup.log"

echo "$(date '+%F %T') Starting system update" | tee -a "$LOGFILE"
sudo apt update -y | tee -a "$LOGFILE"
sudo apt upgrade -y | tee -a "$LOGFILE"
sudo apt autoremove -y | tee -a "$LOGFILE"
sudo apt autoclean -y | tee -a "$LOGFILE"
echo "$(date '+%F %T') Update finished" | tee -a "$LOGFILE"
