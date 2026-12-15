# 11. Managing System Startup Services with `systemd` and `firewalld`

On Red Hat Enterprise Linux 10, `systemd` controls what starts, when it starts, and in what dependency order across boot and runtime. It organizes system behavior into **units**—such as `service` units (daemons and applications), `socket` units (on-demand activation), `timer` units (scheduled tasks), `path` units (filesystem/directory watching), and `target` units (logical groups of units).

## Service Lifecycle with `systemctl`

* `systemctl start httpd`: Starts the `httpd` service unit immediately (the `.service` suffix is optional).
* `systemctl enable httpd`: Enables `httpd` at boot by creating a symlink under `/etc/systemd/system/multi-user.target.wants/httpd.service`.
* `systemctl enable --now httpd`: Enables the unit for boot and starts it immediately in one step.
* `systemctl status httpd`: Shows active/inactive state, enabled/disabled boot status, main PID, control group details, and recent journal logs.
* `systemctl restart httpd`: Reloads/restarts the service after configuration changes (such as editing `/etc/httpd/conf/httpd.conf`) without rebooting the host.
* `systemctl stop httpd`: Stops a running service for maintenance or troubleshooting.
* `systemctl disable httpd`: Removes the boot startup symlink so the unit will not start automatically on subsequent boots.

---

## Firewall Management with `firewalld`

`firewalld` filters inbound and outbound traffic using zones (with `public` typically active as the default) and predefined service names such as `http` (TCP port 80).

| Command | Purpose                                                                 |
| :--- |:------------------------------------------------------------------------|
| `firewall-cmd --add-service http` | Allows `http` traffic in the active runtime configuration (in memory).  |
| `firewall-cmd --add-service http --permanent` | Persists the `http` service rule across reloads and reboots.            |
| `firewall-cmd --list-all` | Displays active zone settings, interfaces, enabled services, and ports. |

### Time-Saving Bash History Shortcuts
* `!! --permanent`: Repeats the last command with `--permanent` appended.
* `^restart^stop` / `^stop^disable`: Re-runs the previous command replacing `restart` with `stop`, or `stop` with `disable`.