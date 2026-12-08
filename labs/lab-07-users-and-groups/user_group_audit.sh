#!/usr/bin/env bash
# Lab 07: Local User, Group & Privilege Inspection
set -euo pipefail

echo "=== 1. Current Identity & Group Membership ==="
id
groups
echo ""

echo "=== 2. Local Account & Group Database Inspection ==="
if [ -r /etc/passwd ]; then
    echo "Sample human/service entries from /etc/passwd (last 5 lines):"
    tail -n 5 /etc/passwd
else
    echo "[Notice] /etc/passwd not readable in this environment (e.g., Windows Git Bash)."
fi
echo ""

if [ -r /etc/group ]; then
    echo "Checking 'wheel' administrative group entry in /etc/group:"
    grep -E '^wheel:' /etc/group || echo "No 'wheel' group entry found."
else
    echo "[Notice] /etc/group not readable in this environment."
fi
echo ""

echo "=== 3. Privilege Escalation Tooling Check ==="
for tool in sudo su id groups useradd usermod userdel groupadd groupmod groupdel; do
    if command -v "$tool" &> /dev/null; then
        echo "[AVAILABLE] $tool ($(command -v "$tool"))"
    else
        echo "[MISSING]   $tool"
    fi
done