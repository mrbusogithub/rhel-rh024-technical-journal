# 09. Managing Software & Updates on RHEL 10

Keeping Red Hat Enterprise Linux 10 secure and up to date requires active system registration, package management via `dnf`, and targeted advisory filtering using errata and severity levels.

## Registration & Red Hat Satellite

* **Subscription Identity & Registration:** Run `subscription-manager identity` to verify whether a system is registered and `subscription-manager register` to register with Red Hat's Content Delivery Network (CDN).
* **Red Hat Satellite:** Acts as a local proxy/mirror for Red Hat CDN content inside an internal network. Instead of multiple servers (such as Servers A, B, C, and D) repeatedly fetching identical packages and updates over the internet, Satellite caches content once for controlled, faster internal distribution.

---

## Package Management with `dnf`

* `dnf search nodejs`: Searches repositories for matching packages (such as `nodejs` and related runtime/development subpackages).
* `dnf install nodejs`: Resolves dependencies automatically and prompts (`[y/N]`) for confirmation before downloading and installing packages.
* `dnf install -y nodejs`: Automatically answers "yes" to prompts; convenient in scripts, though interactive review helps verify exact package changes before modifying a system.
* `dnf update`: Updates packages across the system.
* `dnf update --security`: Restricts updates to security advisories.
* `dnf update --sec-severity=Important --sec-severity=Critical`: Filters security updates to high-priority (`Important` and `Critical`) advisories.
* `dnf needs-restarting -r`: Checks whether a reboot is required after applying updates (e.g., kernel updates); if no reboot action is reported, no restart is needed, whereas a message indicates scheduling a `reboot`.

---

## Errata, CVEs & Severity

Red Hat categorizes updates into three primary **errata** types:

| Errata Code | Advisory Category | Purpose |
| :--- | :--- | :--- |
| **RHBA** | Red Hat Bug Advisory | Bug fixes for existing software packages |
| **RHEA** | Red Hat Enhancement Advisory | Improvements and feature enhancements to existing packages |
| **RHSA** | Red Hat Security Advisory | Security patches addressing vulnerabilities |

* **CVEs & CVSS:** Security advisories map to **Common Vulnerabilities and Exposures (CVEs)**—vendor-neutral vulnerability identifiers shared across the security ecosystem—alongside severity ratings and Common Vulnerability Scoring System (CVSS) scores indicating risk level.
* **Inspecting Advisories:** Use `dnf updateinfo list` to list available advisory updates and `dnf updateinfo info <ADVISORY-ID>` (such as `dnf updateinfo info RHSA-2025:10854`) to inspect advisory metadata and affected CVEs.