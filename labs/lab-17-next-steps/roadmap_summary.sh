#!/usr/bin/env bash
# Lab 17: RH024 Completion Check & Next-Steps Learning Roadmap

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

echo "=== 1. RH024 Repository Completion Check ==="
doc_count=$(find "$REPO_ROOT/docs" -maxdepth 1 -name '*.md' 2>/dev/null | wc -l | tr -d ' ')
lab_count=$(find "$REPO_ROOT/labs" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | wc -l | tr -d ' ')
echo "Documentation modules found: $doc_count"
echo "Lab directories found:       $lab_count"

echo ""
echo "=== 2. Recommended Next Courses ==="
echo "- New to Linux:          RH124 + RH134 (System Administration I & II)"
echo "- Experienced Linux:     RH199 (RHCSA Rapid Track - 5 days)"
echo "- Existing RHEL Admins:  RH304 (New Features in RHEL 10)"

echo ""
echo "=== 3. No-Cost RHEL Developer Subscriptions ==="
echo "- Individual Developer:  Up to 16 physical/VMs (+ Ansible, OpenShift; no Satellite)"
echo "- Business Developers:   Up to 25 machines (no Ansible, OpenShift, or Satellite)"

echo ""
echo "=== 4. Hands-On Resources ==="
echo "- Interactive labs for RHEL (browser-based ~10-min scenarios)"
echo "- Red Hat Learning Subscription (full catalog + cloud-based hands-on labs)"