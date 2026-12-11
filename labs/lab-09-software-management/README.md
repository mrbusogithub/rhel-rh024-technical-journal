# Lab 09: Managing Software and Updates

## Objective
Verify subscription and `dnf` tooling availability, inspect registration status (`subscription-manager identity`), and review read-only advisory (`dnf updateinfo`) and reboot (`dnf needs-restarting -r`) workflows.

## Execution

```bash
chmod +x dnf_audit.sh
bash dnf_audit.sh