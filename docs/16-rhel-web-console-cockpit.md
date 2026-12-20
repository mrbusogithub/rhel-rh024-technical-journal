# 16. Managing Systems with the RHEL Web Console (Cockpit)

The **RHEL Web Console** (**Cockpit**) is a built-in, browser-based administration dashboard accessible from desktop or mobile browsers. It uses socket activation on TCP port `9090` and respects existing Linux security controls and privileges rather than bypassing them.

## Enabling and Accessing Cockpit

1. **Enable and start the Cockpit socket:**

   ```bash
   sudo systemctl enable --now cockpit.socket
   ```

   Cockpit uses `systemd` socket activation: port `9090` stays listening, and the Cockpit service starts automatically when a browser connects.

2. **Connect in a browser:**

   Open `https://<hostname>:9090` (in the demo, `https://rhel10:9090`). If using the default self-signed certificate, Firefox shows `SEC_ERROR_UNKNOWN_ISSUER` until you configure a trusted certificate.

3. **Authenticate & elevate privileges:**

   Log in with a valid Linux user account (demo user: `rgdacosta`). Click **Administrative access** in the top-right bar to gain elevated privileges (equivalent to running `sudo -i` in the terminal).

## Core Management Areas

- **Overview & Logs:** Monitor system health, memory, and uptime, and filter journal logs (e.g., *Last 7 days*, *Priority: Critical and above*).
- **Storage:** Use the action menu to create software MDRAID devices, LVM2 volume groups, Stratis pools, NFS mounts, and manage iSCSI settings.
- **Networking & Firewall:** Configure NetworkManager interfaces and manage `firewalld` rules in the **Public** zone (e.g., adding `ftp` on port 21 alongside `cockpit` 9090, `ssh` 22, `http` 80, `https` 443, `rdp` 3389, and port 8080).
- **Additional Tools:** Manage Podman containers, virtual machines, accounts, services, Applications, Diagnostic reports, File browser, and the Integrated terminal (useful when SSH is down or firewall rules block SSH).

## Searching & Installing Cockpit Plugins

```bash
dnf search cockpit-*
sudo dnf install -y cockpit-*
```

Notable plugins include `cockpit-files`, `cockpit-image-builder`, `cockpit-machines`, `cockpit-ostree`, `cockpit-packagekit`, `cockpit-podman`, `cockpit-session-recording`, `cockpit-storaged`, `cockpit-system`, and `cockpit-ws`.