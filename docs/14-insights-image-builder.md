# 14. Building Golden Images with Insights Image Builder

A **golden image** is a standardized, ready-to-deploy operating system template used as a consistent starting point across data centers, VMs, public clouds, and edge environments. Both **Insights Image Builder** (hosted in the Red Hat Hybrid Cloud Console) and **RHEL Image Builder** (on-premise CLI and Web Console tool) are included with a RHEL subscription.

## Insights Image Builder vs. RHEL Image Builder

| Feature | Insights Image Builder | RHEL Image Builder |
| :--- | :--- | :--- |
| **Hosting Model** | Cloud-hosted SaaS in `console.redhat.com` | Installed directly on your RHEL system |
| **Infrastructure Needed** | None (browser-based workflow) | Local build infrastructure on-premise |
| **Interface** | Web UI (`Inventory` → `Images`) | CLI and RHEL Web Console GUI |
| **Best For** | Rapid builds, Insights integration, centralized management | On-premise control and air-gapped/custom workflows |

## Creating a RHEL 10 Blueprint (`rhel10-openjdk`)

1. **Open Image Builder in Red Hat Hybrid Cloud Console:**
   Navigate to `console.redhat.com`, select **Insights for RHEL** under **Red Hat Enterprise Linux**, expand **Inventory**, and open **Images** → **Create image blueprint**.

2. **Configure Image Output:**
    - **Release:** `Red Hat Enterprise Linux (RHEL) 10`
    - **Architecture:** `x86_64`
    - **Target environment:** `Virtualization - Guest image (.qcow2)` *(also supports AWS, GCP, Azure, OCI, VMware `.ova`/`.vmdk`, bare-metal `.iso`, and WSL `.tar.gz`)*

3. **Set Optional Blueprint Steps:**
    - **Register:** Automatic registration with advanced capabilities (or activation key)
    - **OpenSCAP:** None selected for this demo
    - **File system configuration:** Recommended partitioning
    - **Repeatable build:** Disabled
    - **Custom repositories:** None
    - **Additional packages:** Search `java` and select `java-21-openjdk` (Application stream `21.0.0.0`)
    - **Users / Hostname / Kernel / Firewall:** Add user account, generate hostname, keep standard kernel, open port `8080`

4. **Name, Build, and Download:**
    - **Blueprint name:** `rhel10-openjdk`
    - Create the blueprint, click **Build images** to start the build, and once status completes, select **Download (.qcow2)** to deploy on virtualization platforms.