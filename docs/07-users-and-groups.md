# 07. Organizing Local Users and Groups

Local user and group databases reside under `/etc`—specifically `/etc/passwd` for account metadata and `/etc/group` for group definitions, while hashed passwords are stored securely in `/etc/shadow`. Local accounts are well suited to standalone servers, test systems, or small environments, whereas larger enterprise fleets rely on centralized identity providers such as **Red Hat Identity Management (IdM)** (included with RHEL subscriptions) or **Active Directory**.

## User & Group Management Commands

| Command / Syntax | Purpose |
| :--- | :--- |
| `cat /etc/passwd` | Displays local user accounts, UIDs/GIDs, home directories, and login shells. |
| `sudo -i` / `su -` | Starts a root login shell (`sudo -i` uses sudo privileges and logs activity; `su -` switches user and prompts for target password). |
| `useradd <user>` | Creates a new local user account. |
| `passwd <user>` | Sets or updates a user's password. |
| `usermod -s <shell> <user>` | Modifies a user's default login shell (e.g., `/bin/zsh`). |
| `passwd -l <user>` / `passwd -u <user>` | Locks (`-l`) or unlocks (`-u`) a user account. |
| `userdel <user>` / `userdel -r <user>` | Deletes a user account while preserving (`userdel`) or removing (`userdel -r`) their home directory. |
| `groupadd <group>` | Creates a new local group. |
| `groupmod -n <new> <old>` | Renames an existing group. |
| `groupdel <group>` | Removes an existing group. |
| `usermod -aG wheel <user>` | Appends (`-aG`) a user to the `wheel` group, granting `sudo` administrative privileges on RHEL. |
| `id <user>` / `groups <user>` | Displays a user's UID, GID, and supplementary group memberships. |

---

## UID Reuse & Account Lifecycle Best Practices

* **Prefer Locking Over Deletion:** Deleting a user frees their User ID (UID). If a new user is later assigned that same UID, they can inherit ownership of leftover files from the previous account, creating data exposure risks. Locking accounts with `passwd -l` is often safer.
* **Audit Orphaned UIDs:** Before or after removing an account, locate files owned by a specific UID and discard permission noise using `find / -uid <UID> 2>/dev/null`.