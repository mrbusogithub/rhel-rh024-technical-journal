#!/usr/bin/env bash
# Lab 16: RHEL Web Console (Cockpit) Socket, Firewall & Plugin Audit

set -euo pipefail

COCKPIT_PORT="${1:-9090}"

echo "=== 1. Tooling Check ==="
for tool in systemctl dnf firewall-cmd curl ss; do
    if command -v "$tool" &> /dev/null; then
        echo "[AVAILABLE] $tool ($(command -v "$tool"))"
    else
        echo "[MISSING]   $tool (expected outside RHEL environments)"
    fi
done

echo ""
echo "=== 2. Cockpit Socket Status (cockpit.socket) ==="
if command -v systemctl &> /dev/null; then
    systemctl status cockpit.socket --no-pager 2>/dev/null || echo "[Notice] 'cockpit.socket' is not installed or inactive."
else
    echo "[Notice] Skipping systemctl check outside systemd environments."
fi

echo ""
echo "=== 3. Port $COCKPIT_PORT & Firewall Check ==="
if command -v ss &> /dev/null; then
    ss -tlnp 2>/dev/null | grep ":$COCKPIT_PORT" || echo "[Notice] Nothing listening on port $COCKPIT_PORT."
fi
if command -v firewall-cmd &> /dev/null; then
    firewall-cmd --list-services 2>/dev/null || echo "[Notice] Run with sufficient privileges or ensure firewalld is running."
fi

echo ""
echo "=== 4. Installed Cockpit Packages ==="
if command -v rpm &> /dev/null; then
    rpm -qa 'cockpit*' | sort || echo "[Notice] No cockpit RPM packages found."
else
    echo "[Notice] 'rpm' not available in this environment."
fi