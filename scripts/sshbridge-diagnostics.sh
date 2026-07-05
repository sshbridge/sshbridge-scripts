#!/bin/sh
set -eu

echo "SSH Bridge diagnostics"
echo "======================"
echo
echo "Date: $(date)"
echo "OS: $(uname -a)"
echo

echo "Binaries:"
command -v sshbridge || true
command -v sshbridge-daemon || true
echo

echo "Daemon:"
if command -v systemctl >/dev/null 2>&1; then
  systemctl status sshbridge-daemon --no-pager || true
else
  echo "systemctl not found"
fi
echo

echo "Network status:"
if command -v sshbridge >/dev/null 2>&1; then
  sshbridge --socket=/var/run/sshbridge.sock status || true
  sshbridge --socket=/var/run/sshbridge.sock ip -4 || true
else
  echo "sshbridge CLI not found"
fi
echo

echo "Recent daemon logs:"
if command -v journalctl >/dev/null 2>&1; then
  journalctl -u sshbridge-daemon -n 80 --no-pager || true
else
  echo "journalctl not found"
fi

