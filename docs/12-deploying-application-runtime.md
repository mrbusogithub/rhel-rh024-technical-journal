# 12. Deploying an Application Runtime with `systemd` on RHEL 10

Running an application as a `systemd` service on Red Hat Enterprise Linux 10 lets the process start automatically at boot, recover from crashes, and integrate with standard service management and logging instead of relying on manual sessions like `tmux` or `screen`.

## Deploying a Node.js Application (`nodejs_rhel10`)

1. **Install Node.js and clone the repository:**

   ```bash
   sudo dnf install -y nodejs
   git clone https://gitlab.com/rgdacosta/nodejs_rhel10.git
   cd nodejs_rhel10/
   ls
   cat package.json
   npm install
   ```

2. **Install and enable the `systemd` unit file (`myapp.service`):**

   Custom system services live under `/etc/systemd/system/`. From the root of the application directory containing `myapp.service`:

   ```bash
   sudo cp myapp.service /etc/systemd/system/
   sudo chmod 644 /etc/systemd/system/myapp.service
   sudo systemctl daemon-reload
   sudo systemctl enable --now myapp
   systemctl status myapp
   ```

3. **Allow inbound traffic on port 8080 (`firewalld`):**

   ```bash
   sudo firewall-cmd --add-port=8080/tcp --permanent
   sudo firewall-cmd --reload
   ```

   > **Tip:** `!!` in Bash repeats the previous command, so `!! --permanent` reruns the last command with `--permanent` appended.

4. **Verify the service:**

   Open a browser (such as Firefox) to `http://localhost:8080`, or test from the command line:

   ```bash
   curl -I http://localhost:8080
   ```