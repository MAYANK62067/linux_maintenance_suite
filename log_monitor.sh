#!/usr/bin/env bash
# log_monitor.sh - simple log pattern watcher

LOGFILE="/var/log/syslog"
ALERT_LOG="$HOME/log_alerts.log"
PATTERN="error|failed|critical"

echo "Scanning $LOGFILE for $PATTERN ..."
matches=$(grep -Ei "$PATTERN" "$LOGFILE" | tail -n 10)

if [ -n "$matches" ]; then
  echo "⚠️  Alerts found:" | tee -a "$ALERT_LOG"
  echo "$matches" | tee -a "$ALERT_LOG"
  # optional: send email if mailutils installed
  # echo "$matches" | mail -s "System Log Alerts" you@example.com
else
  echo "✅ No recent errors found." | tee -a "$ALERT_LOG"
fi
