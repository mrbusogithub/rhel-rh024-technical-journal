# Lab 12: Deploying an Application Runtime with Systemd

## Objective

Verify Node.js runtime tooling, check the `myapp` `systemd` service state, and test HTTP availability on port `8080`.

## Execution

```bash
chmod +x app_service_check.sh
bash app_service_check.sh myapp 8080
```

## Key Commands & Checks Practiced

- `dnf install -y nodejs`, `git clone https://gitlab.com/rgdacosta/nodejs_rhel10.git`, and `npm install` — Installing Node.js, cloning the sample app, and installing dependencies.
- `sudo cp myapp.service /etc/systemd/system/`, `sudo chmod 644 /etc/systemd/system/myapp.service`, `sudo systemctl daemon-reload`, `sudo systemctl enable --now myapp`, and `systemctl status myapp` — Installing, validating permissions, reloading, enabling/starting, and checking the service.
- `sudo firewall-cmd --add-port=8080/tcp --permanent` and `sudo firewall-cmd --reload` — Persistently opening TCP port 8080 in `firewalld`.
- `curl -I http://localhost:8080` — Verifying HTTP headers from the running application.