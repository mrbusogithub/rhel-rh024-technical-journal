# Lab 14: Insights Image Builder

## Objective
Document the cloud-hosted Red Hat Insights Image Builder workflow for building a RHEL 10 golden image (`rhel10-openjdk`) in `.qcow2` format, and audit optional local image-inspection tooling.

## Execution
```bash
chmod +x blueprint_audit.sh
bash blueprint_audit.sh
# Or inspect a downloaded .qcow2 image:
bash blueprint_audit.sh ~/Downloads/rhel10-openjdk.qcow2