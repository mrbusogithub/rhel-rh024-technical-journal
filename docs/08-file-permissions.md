# 08. Linux File Permissions & Ownership

Linux enforces access control on files and directories using three permission bits—**read**, **write**, and **execute**—assigned across three ownership scopes: **owning user**, **owning group**, and **other**.

## Permission Bits & Octal Values

| Permission | Symbol | Octal Value | Effect on Files | Effect on Directories |
| :--- | :---: | :---: | :--- | :--- |
| **Read** | `r` | `4` | View/read file contents | List directory contents (paired with `x`) |
| **Write** | `w` | `2` | Modify/overwrite file contents | Create or delete entries inside the directory (paired with `x`) |
| **Execute** | `x` | `1` | Run executable code/scripts (paired with `r`) | Traverse/enter (`cd`) into the directory |

Octal digits are sums of these values—for example, `6` (`4+2`) grants read and write, `5` (`4+1`) grants read and execute, and `7` (`4+2+1`) grants full read, write, and execute access.

---

## Ownership Scopes & Precedence

* **Owning User:** The user account that owns the file or directory (changed via `chown <user> <target>` or recursively with `chown -R`).
* **Owning Group:** The group associated with the file or directory (changed via `chown :<group> <target>`).
* **Other:** Anyone who is **neither** the owning user **nor** a member of the owning group. Linux evaluates permissions in order (user first, then group, then other)—so becoming the owning user on a `007` directory with `0` user permissions locks out access if user bits are `---`.

---

## Inspection & Modification Commands

* `ls -l <file>`: Shows detailed permissions, links, owner, group, size, and timestamp for a file.
* `ls -ld <dir>`: Shows permissions and ownership for the **directory itself** rather than listing its contents.
* `chmod <octal> <target>`: Sets permissions numerically (e.g., `chmod 001 /foo`, `chmod 640 foo`, or `chmod -R 755 /bar`).
* `tmux`: Terminal multiplexer useful for splitting panes to test root vs. standard user (`sudo -i -u <user>`) access side by side.