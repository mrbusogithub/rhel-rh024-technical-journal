# 13. Using Image Mode with `bootc` on RHEL 10

**Image mode** with `bootc` treats the entire RHEL 10 operating system, runtime, and configuration as a single OCI/container image blueprint rather than mutating packages piece by piece over time. Updates are staged atomically, applied on reboot, and reversible via rollback.

## Inspecting a `bootc` Host (`bootchost`)

1. **Connect and elevate to root:**

   ```bash
   ssh bootchost
   sudo -i
   ```

2. **Check image state, service status, and RPM version:**

   ```bash
   bootc status
   systemctl status httpd
   rpm -q httpd
   ```

   In the reference demo, `bootc status` reports `quay.io/rdacosta/bootc_httpd:1` (RHEL 10.0) with `httpd-2.4.63-1.el10.x86_64`, serving `http://bootchost.zero-effort.net` (OS and App Version: 1, red hat with white band).

## Atomic Switch, Reboot & Rollback

1. **Stage a new OS/app image and reboot:**

   ```bash
   bootc switch quay.io/rdacosta/bootc_httpd:2
   reboot
   ```

   `bootc switch` reuses existing layers, fetches only missing deltas, queues the target digest for the next boot, and closes the SSH session on reboot.

2. **Verify the upgrade and recover if needed:**

    - Re-open `http://bootchost.zero-effort.net` to confirm OS and App Version: 2 (red hat with black band).
    - Re-run `bootc status` after SSH reconnects.
    - If a deployment regresses, roll back to the previous image with `bootc rollback` (and reboot if required).