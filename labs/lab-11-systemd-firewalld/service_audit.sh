#!/usr/bin/env bash
# Lab 11: Systemd Service & Firewalld Configuration Audit
set -euo pipefail

echo "=== 1. Systemd & Firewall CLI Tooling Check ==="
for tool in systemctl firewall-cmd dnf; do
    if command -v "$tool" &> /dev/null; then
        echo "[AVAILABLE] $tool ($(command -v "$tool"))"
    else
        echo "[MISSING]   $tool (expected in non-RHEL/Git Bash environments)"
    fi
done
echo ""

echo "=== 2. Checking httpd Service Status (systemctl status httpd) ==="
if command -v systemctl &> /dev/null; then
    systemctl status httpd --no-pager 2>/dev/null || echo "[Notice] 'httpd' service is not installed or currently inactive."
else
    echo "[Notice] Skipping systemctl check outside systemd environments."
fi
echo ""

echo "=== 3. Inspecting Active Firewall Rules (firewall-cmd --list-all) ==="
if command -v firewall-cmd &> /dev/null; then
    firewall-cmd --list-all 2>/dev/null || echo "[Notice] firewalld daemon is not running or requires root privileges."
else
    echo "[Notice] Skipping firewall-cmd check outside firewalld environments."
fi