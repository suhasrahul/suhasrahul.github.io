#!/bin/bash
# Schedule automation/run_daily.sh on this Mac: every day at 13:00 (1 PM), and at login /
# wake if that time was missed. Log: ~/Library/Logs/portfolio-sync.log
#
#   automation/install_mac_schedule.sh             # install or update
#   automation/install_mac_schedule.sh --uninstall # remove
set -euo pipefail

LABEL="com.portfolio-sync"
PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"
SCRIPT="$HOME/.portfolio-sync/run_daily.sh"
LOG="$HOME/Library/Logs/portfolio-sync.log"

launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null || true
if [ "${1:-}" = "--uninstall" ]; then
  rm -f "$PLIST" "$SCRIPT"
  echo "removed"
  exit 0
fi

# launchd starts with a bare PATH: give it the folders where gh, claude, python3 and git live.
path=""
for tool in gh claude python3 git; do
  bin=$(command -v "$tool") || { echo "missing: $tool"; exit 1; }
  dir=$(dirname "$bin")
  case ":$path:" in *":$dir:"*) ;; *) path="${path:+$path:}$dir" ;; esac
done
path="$path:/usr/bin:/bin"

# A copy outside the repo, so the job keeps working wherever the repo lives.
mkdir -p "$(dirname "$SCRIPT")" "$(dirname "$PLIST")"
cp "$(dirname "$0")/run_daily.sh" "$SCRIPT"
chmod +x "$SCRIPT"

cat > "$PLIST" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>$LABEL</string>
  <key>ProgramArguments</key><array><string>$SCRIPT</string></array>
  <key>EnvironmentVariables</key><dict><key>PATH</key><string>$path</string></dict>
  <key>StartCalendarInterval</key><dict><key>Hour</key><integer>13</integer><key>Minute</key><integer>0</integer></dict>
  <key>RunAtLoad</key><true/>
  <key>StandardOutPath</key><string>$LOG</string>
  <key>StandardErrorPath</key><string>$LOG</string>
</dict>
</plist>
EOF

launchctl bootstrap "gui/$(id -u)" "$PLIST"
echo "installed: runs daily at 1 PM (or at next login/wake if missed). Log: $LOG"
