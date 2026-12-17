#!/usr/bin/env bash
# Lab 12: Node.js Runtime & Systemd Service Verification

set -euo pipefail

SERVICE_NAME="${1:-myapp}"
APP_PORT="${2:-8080}"

echo "=== 1. Runtime & System Tooling Check ==="
for bin in node npm git systemctl curl; do
    if command -v "$bin" &> /dev/null; then
        echo "[AVAILABLE] $bin ($(command -v "$bin"))"
    else
        echo "[MISSING]   $bin"
    fi
done

if command -v node &> /dev/null; then
    echo "Node version: $(node -v)"
fi

echo ""
echo "=== 2. Systemd Service Status ($SERVICE_NAME) ==="
if command -v systemctl &> /dev/null; then
    systemctl status "$SERVICE_NAME" --no-pager 2>/dev/null || echo "[Notice] Service '$SERVICE_NAME' is not active or not found."
else
    echo "[Notice] systemctl not available in this environment."
fi

echo ""
echo "=== 3. HTTP Endpoint Check (http://localhost:$APP_PORT) ==="
if command -v curl &> /dev/null; then
    curl -sI "http://localhost:$APP_PORT" | head -n 5 || echo "[Notice] No HTTP response on port $APP_PORT."
else
    echo "[Notice] curl not installed."
fi

echo ""
echo "=== 4. Firewalld Tooling Check ==="
if command -v firewall-cmd &> /dev/null; then
    echo "[AVAILABLE] firewall-cmd ($(command -v firewall-cmd))"
    firewall-cmd --list-ports 2>/dev/null || echo "[Notice] Run with sufficient privileges or ensure firewalld is running to list ports."
else
    echo "[Notice] firewall-cmd not present (expected outside RHEL/firewalld environments)."
fi
3. labs/lab-12-nodejs-systemd/README.md
Markdown
# Lab 12: Deploying an Application Runtime with Systemd

## Objective
Verify Node.js runtime tooling, check the `myapp` `systemd` service state, and test HTTP availability on port `8080`.

## Execution
```bash
chmod +x app_service_check.sh
bash app_service_check.sh myapp 8080