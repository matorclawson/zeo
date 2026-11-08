# The Messenger SERVICE deploy literal (lift and shift): proposal for Root's owned review

sow: ZEOMESSENGER-SOW-31 / zeo-rt-SOW-736 (rev2). 2026-10-21 ~15:50Z. PROPOSAL ONLY: no source of the entry exists yet; nothing is installed; an additional literal is not installed by this proposal. The existing literals on -02: readback-v1, runtime-initial-install-v1 (Root), messenger-shadow-install-v1 (mine, merged in PR 72, argument install | reinstall | uninstall).

## The literal and its entry
- Dispatcher literal: **messenger-service-install-v1**, one argument from a closed list: `install | reinstall | uninstall`. No path, digest, environment or argv from the caller.
- Root-owned entry: /usr/local/libexec/zeo-cd/zmsg-service-entry.sh (`#!/bin/bash -p`, the same protected_file/protected_dir walk, constant PATH, `env -i`, exit 2 = refused before any effect, last line RESULT: PASS|FAIL), a SECOND file beside the shadow entry; the shadow entry is not edited.
- Policy: /etc/zeo-cd/messenger-service-policy.json, schema `zeo.messenger-service-policy/v1`, keys exactly {schema, source_commit, zmsgd_sha256, zmsg_sha256, zmsg_remote_sha256, zeo_sha256, unit_sha256, installer_sha256}; strict parse (isolated python, duplicate keys rejected, exact types and lengths, at most 4 KiB). `zeo_sha256` is the pin of the adopted Linux relay binary (Root's, from BUILD0): the entry refuses while it is absent.
- Payload dir: /usr/local/libexec/zeo-cd/messenger-service-payload/{zmsgd, zmsg, zmsg-remote, zeo, zmsgd.service, install-service.sh}, every file protected and hashed against the policy before anything runs. Produced by an extended `make payload` (zmsgd cross-built GOOS=linux GOARCH=arm64, reproducible; the zmsg and zmsg-remote bytes are the merged commit's).

## What install-service.sh does (and nothing else)
- creates the system user `zeo-messenger` (nologin, no shell, home /var/lib/zeo-messenger) only if absent, marker file recording that THIS script made it;
- installs binaries under /opt/zeo-messenger/{bin,client} root-owned 0755; the store root /var/lib/zeo-messenger/org and logs under /var/lib/zeo-messenger owned by the service user 0700; /etc/zeo-messenger/ holds the nodes file and is NEVER written by the installer (the operator owns zeomessenger nodes; the unit refuses to start while it is missing, naming it);
- installs /etc/systemd/system/zmsgd.service: User=zeo-messenger, NoNewPrivileges, PrivateTmp, PrivateDevices, ProtectSystem=strict, ProtectHome, ReadWritePaths=/var/lib/zeo-messenger, RestrictSUIDSGID, RestrictAddressFamilies=AF_UNIX AF_INET AF_INET6 (the listener is TCP on the tailnet address), no capabilities; it listens only on -02's tailnet address (never 0.0.0.0);
- transactional: stages beside, checks every hash, `systemctl daemon-reload`, starts, requires a readback through /v1/health on the listener and `zmsg whoami` through the CLI for a probe seat; any failure stops and disables the unit and restores the previous files; reinstall keeps the data; uninstall keeps the data unless told otherwise (not in this literal: data is never deleted by it).
- it never touches sshd, the firewall, keys, tailscale, DNS, other units, Runtime, or any mail bytes: the store arrives by the fenced copy, a separate act.

## Prerequisites that are NOT the installer's (stated so they are not discovered later)
1. The service user must be allowed to query tailscaled for `whois` (the Tailscale LocalAPI is root-only by default): `tailscale set --operator=zeo-messenger` or an equivalent grant. That is a host/tailnet change owned by Root and the operator; the installer refuses with that exact message if `tailscale whois` fails as the service user.
2. The adopted Linux `zeo` relay pin (BUILD0 output), as above.
3. -02's tailnet node name in the nodes file (the operator-owned file).

## Tests and mutants I will write with it
Hermetic suite on the Mac with stubs for systemctl, useradd, tailscale, id, chown (same style as deploy-entry-v1.sh and its 32-mutant runner): wrong host, not root, symlink anywhere on the path, group-writable ancestor, wrong hash per file, wrong schema, extra key, duplicate key, oversize policy, absent `zeo_sha256`, unit write failure and rollback, probe failure and rollback, nodes file missing (refusal, no start), user already present (marker not created), uninstall keeps data. Meaningful mutants for each check, killed by a named assertion.

## Hours (my writing, not review): payload target and installer 3 h, entry 1.5 h, unit 0.5 h, tests and mutants 3 h: 8 h. Root's allowance for the owned review: 2 h (from Root's 15:12Z message).
