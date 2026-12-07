#!/usr/bin/env bash
set -euo pipefail

TARGET_HOST="${PLUGIN_TARGET_HOST:-$(hostname)}"
DISK_WARN_THRESHOLD="${PLUGIN_DISK_WARN_THRESHOLD:-85}"

echo "=== Drone CI Server Checks ==="
echo "Target Host:     ${TARGET_HOST}"
echo "Timestamp (UTC): $(date -u '+%Y-%m-%d %H:%M:%S UTC')"
echo "Uptime:          $(uptime -p 2>/dev/null || uptime)"
if [[ -r /proc/loadavg ]]; then
  echo "Load Average:    $(cut -d' ' -f1-3 /proc/loadavg)"
fi

echo "--- Memory ---"
free -h 2>/dev/null || true

echo "--- Disk Usage (warn >= ${DISK_WARN_THRESHOLD}%) ---"
df -h -x tmpfs -x devtmpfs 2>/dev/null || df -h
