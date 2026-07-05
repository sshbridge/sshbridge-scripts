#!/bin/sh
set -eu

echo "Removing SSH Bridge Network from Linux..."

if command -v systemctl >/dev/null 2>&1; then
  sudo systemctl stop sshbridge-daemon 2>/dev/null || true
  sudo systemctl disable sshbridge-daemon 2>/dev/null || true
  sudo rm -f /etc/systemd/system/sshbridge-daemon.service
  sudo systemctl daemon-reload
  sudo systemctl reset-failed sshbridge-daemon 2>/dev/null || true
fi

sudo rm -f /usr/local/bin/sshbridge-daemon
sudo rm -f /usr/local/bin/sshbridge
sudo rm -f /var/run/sshbridge.sock
sudo rm -rf /var/run/sshbridge
sudo rm -rf /var/lib/sshbridge

echo "SSH Bridge Network removed."

