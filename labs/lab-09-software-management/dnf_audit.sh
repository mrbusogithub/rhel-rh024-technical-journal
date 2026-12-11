#!/usr/bin/env bash
# Lab 09: Subscription, DNF Package & Advisory Tooling Audit
set -euo pipefail

echo "=== 1. Checking Package & Subscription CLI Availability ==="
for cmd in dnf subscription-manager rpm; do
    if command -v "$cmd" &> /dev/null; then
        echo "[AVAILABLE] $cmd ($(command -v "$cmd"))"
    else
        echo "[MISSING]   $cmd (expected in non-RHEL/Git Bash environments)"
    fi
done
echo ""

echo "=== 2. Subscription Status Check ==="
if command -v subscription-manager &> /dev/null; then
    subscription-manager identity || echo "[Notice] System is not currently registered or requires root privileges."
else
    echo "[Notice] Skipping subscription-manager identity outside RHEL."
fi
echo ""

echo "=== 3. DNF Advisory & Reboot Check Commands (Read-Only) ==="
if command -v dnf &> /dev/null; then
    echo "Checking available security advisories (sample)..."
    dnf --quiet updateinfo list --security 2>/dev/null | head -n 10 || true
    echo ""
    echo "Checking if a system reboot is needed (dnf needs-restarting -r)..."
    dnf needs-restarting -r 2>/dev/null || true
else
    echo "[Notice] Run inside a RHEL 10 system to query live DNF advisories and reboot status."
fi