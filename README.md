# Red Hat Enterprise Linux Technical Overview (RH024) - Learning Journal

[![RHEL 10](https://img.shields.io/badge/OS-Red%20Hat%20Enterprise%20Linux%2010-red)](https://www.redhat.com)
[![Course Status](https://img.shields.io/badge/Status-Complete%20(100%25)-brightgreen)](https://rhtapps.redhat.com/promo/course/rh024?segment=0)
[![License-GPLv3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)

This repository documents my practical execution of the **Red Hat Enterprise Linux Technical Overview (RH024)**. Beyond theoretical notes, it contains automated setup scripts, cross-platform environment verifications, and hands-on system administration labs targeting enterprise readiness for the Atos/Red Hat training programme.

---

## Lab Environment & Specs

- **Operating System:** Red Hat Enterprise Linux 10 / Git Bash (Windows Cross-Platform)
- **Shell Environment:** GNU Bash, version 5.2+

---

## 📊 Course Progress Dashboard

| Module | Topic Focus | Status | Documentation | Hands-On Lab |
| :--- | :--- | :---: | :--- | :--- |
| **01** | Linux Distributions | ✅ **Complete** | [`docs/01-linux-architecture-and-shell.md`](docs/01-linux-architecture-and-shell.md) | N/A (Conceptual) |
| **02** | Introduction to the Shell | ✅ **Complete** | [`docs/01-linux-architecture-and-shell.md`](docs/01-linux-architecture-and-shell.md) | [`labs/lab-01-shell-navigation/`](labs/lab-01-shell-navigation/) |
| **03** | Documentation (Man Pages) | ✅ **Complete** | [`docs/02-linux-documentation.md`](docs/02-linux-documentation.md) | [`labs/lab-02-documentation/`](labs/lab-02-documentation/) |
| **04** | Command Line Assistant (RHEL Lightspeed) | ✅ **Complete** | [`docs/03-rhel-lightspeed.md`](docs/03-rhel-lightspeed.md) | [`labs/lab-03-lightspeed/`](labs/lab-03-lightspeed/) |
| **05** | Linux Directories Explained (FHS) | ✅ **Complete** | [`docs/04-filesystem-hierarchy.md`](docs/04-filesystem-hierarchy.md) | [`labs/lab-04-filesystem-hierarchy/`](labs/lab-04-filesystem-hierarchy/) |
| **06** | Basic File Management | ✅ **Complete** | [`docs/05-basic-file-management.md`](docs/05-basic-file-management.md) | [`labs/lab-05-file-management/`](labs/lab-05-file-management/) |
| **07** | Editing Files with Vim | ✅ **Complete** | [`docs/06-vim-text-editing.md`](docs/06-vim-text-editing.md) | [`labs/lab-06-vim-editing/`](labs/lab-06-vim-editing/) |
| **08** | Organizing Local Users and Groups | ✅ **Complete** | [`docs/07-users-and-groups.md`](docs/07-users-and-groups.md) | [`labs/lab-07-users-and-groups/`](labs/lab-07-users-and-groups/) |
| **09** | File Permissions | ✅ **Complete** | [`docs/08-file-permissions.md`](docs/08-file-permissions.md) | [`labs/lab-08-file-permissions/`](labs/lab-08-file-permissions/) || Coming Soon |
| **10** | Managing Software and Updates | ✅ **Complete** | [`docs/09-software-and-updates.md`](docs/09-software-and-updates.md) | [`labs/lab-09-software-management/`](labs/lab-09-software-management/) |
| **11** | Managing Networking | ✅ **Complete** | [`docs/10-managing-networking.md`](docs/10-managing-networking.md) | [`labs/lab-10-networking/`](labs/lab-10-networking/) |
| **12** | Managing System Startup Services with Systemd | ✅ **Complete** | [`docs/11-systemd-and-firewalld.md`](docs/11-systemd-and-firewalld.md) | [`labs/lab-11-systemd-firewalld/`](labs/lab-11-systemd-firewalld/) |
| **13** | Deploying an application runtime to host a simple application | ✅ **Complete** | [`docs/12-deploying-application-runtime.md`](docs/12-deploying-application-runtime.md) | [`labs/lab-12-nodejs-systemd/`](labs/lab-12-nodejs-systemd/) |
| **14** | Using Image Mode with Bootc | ✅ **Complete** | [`docs/13-image-mode-bootc.md`](docs/13-image-mode-bootc.md) | [`labs/lab-13-bootc-image-mode/`](labs/lab-13-bootc-image-mode/) |
| **15** | Insights Image Builder | ✅ **Complete** | [`docs/14-insights-image-builder.md`](docs/14-insights-image-builder.md) | [`labs/lab-14-image-builder/`](labs/lab-14-image-builder/) |
| **16** | Insights Vulnerability Management | ✅ **Complete** | [`docs/15-insights-vulnerability-management.md`](docs/15-insights-vulnerability-management.md) | [`labs/lab-15-insights-vulnerability/`](labs/lab-15-insights-vulnerability/) |
| **17** | Managing Systems with the RHEL Web Console (Cockpit) | ✅ **Complete** | [`docs/16-rhel-web-console-cockpit.md`](docs/16-rhel-web-console-cockpit.md) | [`labs/lab-16-cockpit-web-console/`](labs/lab-16-cockpit-web-console/) |
| **18** | Next Steps | ✅ **Complete** | [`docs/17-next-steps-and-learning-path.md`](docs/17-next-steps-and-learning-path.md) | [`labs/lab-17-next-steps/`](labs/lab-17-next-steps/) |

---

## How to Run Verification Scripts

Clone the repository and test individual lab scripts locally:

```bash
git clone [https://github.com/](https://github.com/)<your-username>/rhel-rh024-technical-journal.git
cd rhel-rh024-technical-journal/labs/lab-01-shell-navigation
bash shell_basics.sh