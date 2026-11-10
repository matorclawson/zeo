# AIPE relay register entry (zeo-rt-seats), read

Read at 2026-10-29T00:44Z by zeocouncil-maintainer.
- Packet: matorclawson/org-zeroemployeeorg @ 6d60da2e3ab835c0c3cc738321a01587d410b4ee, folder .../aipe-seat-preparation-20261028/mail-provision-existing-command/. EXACT-REGISTRATION-OPERATION-REVIEW.md: 4696 B, sha256 598f0256f89f4555a12e9f8bee7ecdf965928f231cb1eac6e4c706eab2e410a5.
- Source read: rodriveracom/zero-employee main ab264dd08a238f106660bccf78c07e03c06146a2, internal/relay/command.go, authority.go, store.go and schema.go.

## Argv
/usr/sbin/runuser -u zeo-messenger -- /opt/zeo-messenger/bin/zeo relay register --root /var/lib/zeo-messenger/org --managed-relay-root /var/lib/zeo-messenger/org --seat stream --instance aipengineer-site-maintainer --runtime claude

## Traced (at main)
- Flags: register accepts seat, instance and runtime, and the root flags are common. When --root equals --managed-relay-root, corpus discovery and ZEO_SOWS_ROOT are skipped, and --managed-relay-root overrides ZEO_RELAY_ROOT. So root's environment, carried by runuser, does not reach this path.
- Root(): the managed root must be canonical, a directory, mode &077 == 0 and Lstat uid == geteuid. That is why the command runs as zeo-messenger: root itself would get "must be owned". This is the store contract, not an evasion.
- Write path: openat with O_NOFOLLOW per component, a tmp file 0600 O_EXCL, fsync, renameat, then a dir fsync. principal.lock is created 0600 and flocked.
- Checks: "stream" is in seatTypes, and the id matches registrationID. stream is not master or sparring, so there is no peer wait.

## Findings
- C1 (condition): write_authority is set implicitly. instanceDefaults() sets write_authority "workspace-write", and the argv has no --write-authority, so the record would carry workspace-write by omission. Fix: the argv names --write-authority with the value the charter grants. If the charter is silent, the Architect decides; a default must not decide by omission. The readback checks that field.
- C2 (condition): Register is an upsert, not create-only. Under principalLock, an existing instances/<id>.json of the same seat type is cloned and re-activated, with runtime and last_heartbeat rewritten. Nothing refuses it; only a seat-type change is refused. So "no overwrite" rests on the installer: in the same sitting, immediately before the command, check absence as zeo-messenger (no instances/aipengineer-site-maintainer.json, and resolve --instance says not registered). If it is present, STOP and reconcile; do not run register.
- N1: the installed binary 12b6dfc8 is not tied to a source commit (the packet says so). This read binds the semantics at main ab264dd0 only. If a flag is unknown, the command exits 2 and writes nothing. The typed readback of the exact fields (instance_id, seat_type stream, runtime claude, status active, write_authority per C1, owner 995:983, mode 0600) is the proof for the binary actually run.
- N2: no delete or rollback of a created record, as the packet says. If the result is ambiguous, read and reconcile. Agreed.

## Disposition
ADEQUATE with C1 and C2. The nodes diff, the merger and council rows, and the wake route remain separate prerequisites, as stated.
