#!/usr/bin/env bash
# Lab 13: RHEL 10 Image Mode (bootc) Read-Only Audit

set -euo pipefail

TARGET_URL="${1:-http://bootchost.zero-effort.net}"

echo "=== 1. Image Mode & Host Tooling Check ==="
for tool in bootc rpm systemctl curl ssh; do
    if command -v "$tool" &> /dev/null; then
        echo "[AVAILABLE] $tool ($(command -v "$tool"))"
    else
        echo "[MISSING]   $tool"
    fi
done

echo ""
echo "=== 2. Bootc Image Status ==="
if command -v bootc &> /dev/null; then
    bootc status 2>/dev/null || echo "[Notice] Run as root (sudo -i) to inspect full bootc status."
else
    echo "[Notice] 'bootc' not installed (expected outside RHEL 10 image-mode hosts / WSL)."
fi

echo ""
echo "=== 3. Web Server Package & Service Check (httpd) ==="
if command -v rpm &> /dev/null; then
    rpm -q httpd 2>/dev/null || echo "[Notice] 'httpd' RPM is not installed."
fi
if command -v systemctl &> /dev/null; then
    systemctl is-active httpd 2>/dev/null || echo "[Notice] 'httpd' service is not active or not present."
fi

echo ""
echo "=== 4. HTTP Reachability Check ($TARGET_URL) ==="
if command -v curl &> /dev/null; then
    curl -fsSI --max-time 5 "$TARGET_URL" | head -n 5 || echo "[Notice] Endpoint '$TARGET_URL' unreachable in this environment."
else
    echo "[Notice] curl not installed."
fi