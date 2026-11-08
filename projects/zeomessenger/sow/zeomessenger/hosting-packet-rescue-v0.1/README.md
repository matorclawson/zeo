# Step 5 fallback: read -03's host key through Hetzner's RESCUE mode, web Console only (v0.1, DRAFT for the council)

**sow:** ZEOMESSENGER-SOW-26 / ZEO-RT-SOW-707. Use ONLY if step 5's cloud-init fingerprint block is missing from -03's Console boot log. Council YES (ans_175b691a489c472c) under four conditions; each is a step below. Architect decision msg-architect-msg-architect-rescuelines-0502-20261019. **Nothing here has been run.** UNVERIFIED = not stated by Hetzner's documentation and not confirmed on this server; if an UNVERIFIED control or behaviour is not as written, STOP and tell the Architect (step 5 then waits).

Sources read 2026-10-19: docs.hetzner.com "Using Rescue" (rescue-system) and "Changing the SSH key" (how-to-rescue/change-ssh-key). What they say, and do not say: rescue is enabled under `Rescue` in the server menu with `Enable rescue` (no automatic restart; you restart yourself) or `Enable rescue & power cycle`; rescue OS `linux64`; an SSH key is optional; "Once you select Enable rescue, you will be given a root password directly on your Hetzner Console"; "The only way to end Rescue is to restart the server once again"; rescue lasts 60 minutes, and a restart after that boots the local disk. To mount: "Run `lsblk` and identify the name of the root partition (e.g. `sda1`)" then `mount /dev/sda1 /mnt`. NOT stated: logging in at the web Console while in rescue; whether the password is shown once; the disk device name for a CAX11 Ubuntu 26.04 image; the menu name of the disable-rescue control.

## The lines (all typed or pasted at the web Console of -03, never over SSH)
1. Hetzner Console > **zeo-internal-production-03** > **Rescue** (upper server menu) > **Enable rescue** (NOT "& power cycle") > rescue OS **linux64** (on an Arm64 type: UNVERIFIED that this is the right choice) > **SSH keys: tick NONE** (condition 1: no key is injected into the rescue system). A root password appears. Use it ONLY at the web Console in step 4; do not copy it anywhere else or store it (condition 2).
2. Restart the server yourself (the Console's power control; name UNVERIFIED): `Enable rescue` does not restart it.
3. Open the server's **Console** (web). At the login prompt log in as `root` with the rescue password (web Console login in rescue: UNVERIFIED; if you cannot reach a rescue login at the Console, STOP: do NOT use SSH, whose host key would be unverified).
4. In the Console, type these lines one at a time (short on purpose; pasting into the Console may not work, UNVERIFIED):
       lsblk -f
   Read the output and find the ROOT partition: the large ext4 partition (Hetzner's example is `sda1`; the name for this image is NOT stated, so READ it, do not assume). Call it `ROOTPART`.
       mount -o ro,noload /dev/ROOTPART /mnt
   (type the real name instead of `ROOTPART`). `ro` mounts read-only; `noload` stops the filesystem replaying its journal, which would otherwise WRITE to the installed system (condition 3: nothing on the installed system is written). If the filesystem is not ext4 the mount refuses: STOP.
       ssh-keygen -lf /mnt/etc/ssh/ssh_host_ed25519_key.pub
       date -u
   Compare the FULL `SHA256:...` string the first command prints with the fingerprint in ROUTE0's RESULT line: it must be IDENTICAL. Write down the result and the time `date -u` printed. Run NOTHING else.
5. Leave: `umount /mnt`, then restart the server from the Console (power control, UNVERIFIED name). Hetzner: a restart ends rescue ("the only way to end Rescue is to restart"), and the restart boots the installed system. If the Console offers **Disable rescue**, use it BEFORE restarting (name UNVERIFIED). Within 60 minutes the rescue also expires by itself (condition 4: unmount, disable or confirm it turns off, reboot).
6. Send the Architect: the identical-or-not answer, the time, and a screenshot of the Rescue tab showing rescue disabled. Then continue at K2 (it pins the same fingerprint ROUTE0 gave; a rescue boot does not change the installed system's host key).

## Why this keeps ruling 3
It creates no login path into the INSTALLED system, sets no root password there (the rescue password belongs to the rescue OS), writes nothing to the installed disk (`ro,noload`), and V's census on the installed system sees no extra login because rescue is a separate OS. The one addition of mine to the council's wording is `noload`: a plain read-only ext4 mount can replay a dirty journal onto the disk; if the council prefers plain `-o ro`, it says so.
