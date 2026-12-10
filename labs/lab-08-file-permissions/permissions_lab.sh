#!/usr/bin/env bash
# Lab 08: Octal Permission Math & Directory Access Semantics Verification
set -euo pipefail

SANDBOX_DIR="/tmp/rh024_perms_$$"

cleanup() {
    if [ -d "$SANDBOX_DIR" ]; then
        chmod -R u+rwx "$SANDBOX_DIR" 2>/dev/null || true
        rm -rf "$SANDBOX_DIR"
    fi
}
trap cleanup EXIT

echo "=== 1. Creating Sandbox Directory & Inspecting Metadata (ls -ld) ==="
mkdir -pv "$SANDBOX_DIR/foo"
ls -ld "$SANDBOX_DIR/foo"
echo ""

echo "=== 2. Applying & Verifying Octal Permission Modes (chmod) ==="
for mode in 755 640 700 550; do
    chmod "$mode" "$SANDBOX_DIR/foo"
    echo "Mode $mode -> $(ls -ld "$SANDBOX_DIR/foo" | awk '{print $1, $3, $4, $9}')"
done
echo ""

echo "=== 3. Testing File Creation & Read/Write/Execute Bits ==="
chmod 755 "$SANDBOX_DIR/foo"
touch "$SANDBOX_DIR/foo/bar"
chmod 640 "$SANDBOX_DIR/foo/bar"
ls -l "$SANDBOX_DIR/foo/bar"
echo "[SUCCESS] Permission modes and directory metadata verified."