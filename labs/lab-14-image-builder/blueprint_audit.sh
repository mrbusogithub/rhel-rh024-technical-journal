#!/usr/bin/env bash
# Lab 14: RHEL 10 Image Builder & Local Image Tooling Audit

set -euo pipefail

IMAGE_PATH="${1:-}"

echo "=== 1. Local Image Builder & Virtualization CLI Check ==="
for tool in composer-cli qemu-img virsh curl jq; do
    if command -v "$tool" &> /dev/null; then
        echo "[AVAILABLE] $tool ($(command -v "$tool"))"
    else
        echo "[MISSING]   $tool (optional; Insights Image Builder runs in console.redhat.com)"
    fi
done

echo ""
echo "=== 2. Local QCOW2 Artifact Inspection (Optional) ==="
if [[ -n "$IMAGE_PATH" ]]; then
    if [[ -f "$IMAGE_PATH" ]]; then
        ls -lh "$IMAGE_PATH"
        if command -v qemu-img &> /dev/null; then
            qemu-img info "$IMAGE_PATH"
        else
            echo "[Notice] Install 'qemu-img' to inspect QCOW2 virtual size and format."
        fi
    else
        echo "[Notice] File not found: $IMAGE_PATH"
    fi
else
    echo "[Notice] Pass a downloaded .qcow2 file path to inspect it, e.g.:"
    echo "         bash blueprint_audit.sh ~/Downloads/rhel10-openjdk.qcow2"
fi

echo ""
echo "=== 3. Reference Blueprint Summary (rhel10-openjdk) ==="
echo "Release:      Red Hat Enterprise Linux (RHEL) 10"
echo "Architecture: x86_64"
echo "Target:       Virtualization - Guest image (.qcow2)"
echo "Package:      java-21-openjdk (21.0.0.0)"
echo "Console Path: https://console.redhat.com -> Insights for RHEL -> Inventory -> Images"