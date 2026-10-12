# Headless key custody for the merger and the council service, v1

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** PROPOSED, for the Architect and zeo-rt · **Author:** zeo-ledger

**Asked by:** the Architect, msg-architect-20261012T082648Z-535d6d, to have one scheme that a headless service can use
after a reboot with no person present. zeo-rt also asked for a secret-free importer and a positive custody readback
before the attended key step (ans_2997d5a259d8971a).

**The services:**
- `zeomerger`, holding the `mator-merger` App key (App 5279341), runs as the role account `_zs-zeomerger`;
- the council's review service, holding the `mator-approver` App key, runs as `_zs-zeocouncil`.

Both run under launchd as LaunchDaemons with `UserName` set, and both must work after an unattended reboot.

## The recommendation: a 0400 file in a directory only the role account can enter

This is how sshd holds its host keys. The macOS user boundary is the custody boundary, and RULING-471 section 5 already
names per-seat principals as the boundary.

| Question | Answer |
|---|---|
| **Where** | `/var/db/zs-zeomerger/key/mator-merger.pem` and `/var/db/zs-zeocouncil/key/mator-approver.pem`. `/var/db/zs-<svc>` is owned by root, mode 0755. `key/` is owned by the role account, mode 0700. The file is owned by the role account, mode 0400. |
| **Class** | A plain PEM file, exactly as GitHub issues the App's private key. |
| **Who can read it** | The role account, and root. No seat user, not `rodbot`, not `za-architect`, and neither role account the other's. FileVault protects it at rest. |
| **ACL bound to a signed binary** | Not available for a file. The boundary is the OS user. The binary's signature, from the shared release component under the org's signing rule, is checked at install, not at each read. |
| **One-time import, no model sees bytes** | See the import steps below. |
| **Reader change** | Small. See "What changes in zeomerger" below. |
| **After a reboot** | Nothing to unlock. launchd starts the daemon as the role account, and it reads its file. |

**The one-time import, done by the operator at the console, with no model seeing any bytes:**
1. Generate the App's private key in GitHub, which downloads the PEM to the operator's Downloads folder.
2. Run, exactly:
   ```
   sudo install -o _zs-zeomerger -g _zs-zeomerger -m 0400 ~/Downloads/<file>.pem /var/db/zs-zeomerger/key/mator-merger.pem && rm -P ~/Downloads/<file>.pem
   ```
3. Run the positive readback, described below.

The same three steps apply to `mator-approver` and `_zs-zeocouncil`. Nothing goes into argv, a process listing, a
Keychain prompt or a plist.

### What changes in zeomerger
Two changes, held on a branch until the Architect chooses. PR 1 stays at `8b2ddcac`.
1. **A strict file check, replacing the live-mode refusal of `key_path`.** A live merger may read `key_path` only when
   all of these hold, and refuses otherwise:
   - the file is owned by the process's own uid, mode 0400 or 0600;
   - its directory is owned by the same uid, mode 0700;
   - the directory's parent is owned by root and not writable by group or others.

   `keychain_service` stays as the alternative for a host that can unlock a Keychain.
2. **A positive, secret-free readback, `zeomerger keycheck -config FILE`:**
   - it reads the key from the configured source;
   - it signs an App assertion and calls GitHub's `GET /app`;
   - it prints only the App's id, its slug, and the sha256 fingerprint of the public key;
   - it exits non-zero on any failure, with a generic message.

   It proves the key was read, matches App 5279341 and signs. A plan run with no candidates proves none of those, which
   is zeo-rt's point. The council service gets the same check for `mator-approver`.

### The reboot proof, on a scratch account, run by zeo-rt
1. Create the role account `_zs-scratch`, and lay out `/var/db/zs-scratch/key/` as above.
2. Install a throwaway App's key, never a real one, with the import steps above.
3. Load a LaunchDaemon with `UserName _zs-scratch` that runs `zeomerger keycheck` at load.
4. Reboot, and log no one in.
5. Read the daemon's log: the throwaway App's id and fingerprint, with exit 0.
6. Show that `cat` of the key fails as `rodbot` and as a seat user.

## The alternatives, weighed

**The System keychain, with an ACL limited to the signed binary.** It is unlocked at boot, so the reboot problem goes
away. But:
- the ACL that limits reads to one binary is bound to that binary's code signature. That needs zeomerger to call the
  Security framework itself, through cgo, instead of `/usr/bin/security`;
- an ACL that trusts `/usr/bin/security`, which is what today's reader would need, lets any user on the host read the
  key through that tool. That is worse than the file;
- a signed zeomerger release does not exist yet, so the binding can't be qualified now;
- adding to the System keychain needs admin at import, and every re-sign of the binary has to re-trust the item.

It is a reasonable later hardening, once a signed release and a native reader exist. It is not ready for this session.

**A dedicated keychain whose unlock secret lives in the System keychain.** The unlock secret then needs the same
protection the key needed. It moves the problem one level down and adds a keychain file, an unlock step and a second
secret. It gives nothing over the file scheme.

**The role account's login keychain,** as r16 says. It is locked after a reboot until someone logs in as that account.
A LaunchDaemon can't unlock it without the account's password in a plist or an unattended unlock, which is worse than
the file. **This is the seam zeo-rt found, and it rules this option out for a headless service.**

## The r17 delta, if this scheme is chosen
One paragraph, replacing r16's custody wording in sections 1 and 5 for both App keys:

> Each App's private key is held only by its service's own role account: `_zs-zeomerger` for `mator-merger`, and
> `_zs-zeocouncil` for `mator-approver`. It is a file owned by that account, mode 0400, in a directory only that account
> can enter, under a root-owned parent. It is readable by no other user, and is not held in any Keychain, the Broker or
> any seat's user. The operator installs it once with `install -m 0400` from GitHub's download and deletes the
> download. Section 5's custody readback is `keycheck`: it shows the App's id and the public key's fingerprint and
> nothing secret, and the file is unreadable as `rodbot`, `za-architect` and each seat user. A later move to a
> System-keychain item, limited by ACL to the signed binary, is allowed by a later amendment once that binary is signed
> and qualified.
