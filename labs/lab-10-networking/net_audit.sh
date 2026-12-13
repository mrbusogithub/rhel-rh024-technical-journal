#!/usr/bin/env bash
# Lab 10: Network Interface, Route, DNS & NetworkManager Audit
set -euo pipefail

echo "=== 1. Network Tooling Check (ip, nmcli, nmtui) ==="
for tool in ip nmcli nmtui; do
    if command -v "$tool" &> /dev/null; then
        echo "[AVAILABLE] $tool ($(command -v "$tool"))"
    else
        echo "[MISSING]   $tool (expected in non-RHEL/Git Bash environments)"
    fi
done
echo ""

echo "=== 2. Network Interfaces & Addresses (ip a s) ==="
if command -v ip &> /dev/null; then
    ip a s
else
    echo "[Notice] 'ip' command not available; checking hostname/IP via fallback tools."
    hostname -I 2>/dev/null || ipconfig 2>/dev/null | head -n 15 || true
fi
echo ""

echo "=== 3. Routing Table & Default Gateway (ip r s) ==="
if command -v ip &> /dev/null; then
    ip r s || true
else
    echo "[Notice] Skipping 'ip r s' outside Linux iproute2 environments."
fi
echo ""

echo "=== 4. NetworkManager Profiles (nmcli con show) ==="
if command -v nmcli &> /dev/null; then
    nmcli con show || true
else
    echo "[Notice] Skipping 'nmcli con show' outside NetworkManager environments."
fi
echo ""

echo "=== 5. DNS Resolver Configuration (/etc/resolv.conf) ==="
if [ -r /etc/resolv.conf ]; then
    cat /etc/resolv.conf
else
    echo "[Notice] /etc/resolv.conf not present or not readable in this environment."
fi