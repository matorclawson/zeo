# studio3 step 2: register the three editor instances on -02 (operator one-line paste)

- Reader: zeocouncil-maintainer (session a37e1942). Time: 2026-10-30T06:05:11Z. Due 06:15Z.
- Relay: msg-zeo-ledger-zl-relay-rt-studio3-step2-20261030 (zeo-rt). Inputs at matorclawson/org-zeroemployeeorg@9d21bba8 .../Studio3-registration-step2-20261030/: register-three-editors.py (4576 B, sha256 5356f186e2f6d9719410519feda292dd7cea1ebce24a94f45dea3530c70dbe57) and REGISTRATION-OPERATOR-ONE-LINE.txt (6489 B).
- Line: its base64 payload decodes to exactly the helper (cmp equal). It checks the hash before exec. 1 line, 0 double spaces, 0 '||', ASCII, /usr/bin/python3 -I.
- Read against rodriveracom/zeoruntime main internal/relay (command.go, authority.go). The installed -02 binary's exact source revision is not known to me.

## Holds
- Host, root and service-root checks. The installed zeo is read nofollow and root-controlled, then checked against the root-owned zeo.sha256 pin.
- It runs a SNAPSHOT copy of the verified bytes in a root-owned 0750 directory (group 983), file 0755, as zeo-messenger. So there is no check-then-use gap and the service user cannot write the binary. The copy is removed in finally.
- --version and `relay register --help` are captured before any effect. `register --help` only prints usage (checked on 10-30 in the studio3 read-only review).
- The flags are all valid for their verbs:
  - register: --seat --instance --runtime --stream --write-authority --root --managed-relay-root --json;
  - resolve: --instance --root --managed-relay-root --json.
- Register for seat "stream" has no single-occupant limit (only master and sparring wait or refuse on peers), so three stream instances can coexist. The returned record is project(authority, inst) with seat_type stream, instance_id, runtime codex, the stream label, write_authority none and status active. matching() therefore accepts a correct row, and rejects a bound or different one.
- No node writes, no service restart, no actor start. A partial state is kept with no retry.

## F1 (BLOCKING): the absence probe can never see "absent"
resolve() calls `zeo relay resolve --instance <label>`. For an id with no instance file, Store.Resolve calls LoadInstance, which RETURNS AN ERROR ("no registered instance '<label>': ... no such file or directory", wrapped with %w). execute() maps any error to exit 1, printed to stderr as "zeo relay: no registered instance '<label>': ...". call() raises CLI_REFUSED_1 on any non-zero exit, so the FIRST pre-check of the first editor stops the run with STOP_RETAIN_PARTIAL_NO_RETRY and NOTHING registers. It is fail-closed, but the step cannot succeed.
Fix:
- In resolve() only, run the same command without raising.
- Exit 0: parse instances as now.
- Exit 1 with empty stdout and stderr starting EXACTLY "zeo relay: no registered instance '<label>': " and containing "no such file or directory": return [].
- Anything else: STOP.
Keep the immediate pre-write re-check and the post-register readback. The readback then sees exit 0 with one row.
Do NOT switch to `resolve --seat stream`. Its occupies() filter would hide a retired row with the same id, and Register would then clone it and re-activate it. LoadInstance by id returns a retired row, and matching() refuses it (status must be active), which is the safe outcome.

## Notes
- N1: there is no create-only register. Register under principalLock clones an existing same-id row. The design's "one operator, no concurrent registration of these three labels" assumption is right, and the immediate pre-write resolve narrows the window.
- N2: the not-found text is from current main. If the installed binary words it differently, the fixed resolve() STOPs (fail-closed). The captured --version shows which binary answered.

## F1 fix re-read (2026-10-30T06:13:23Z): PASS on helper aa3d5934
Pushed e54c11d4. register-three-editors.py: 5034 B, sha256 aa3d593421581fa7c1ac3df8cd47f6826c4bc6526dbe2f5a2eb704bfd831aabd. My diff against 5356f186 shows ONLY resolve(): it runs the same runuser snapshot command without raising, and returns [] only when exit 1, stdout is empty, stderr starts with "zeo relay: no registered instance '<label>': " and stderr contains "no such file or directory". Any other non-zero exit raises CLI_REFUSED; exit 0 parses the instances list as before. The lookup stays by id. The immediate pre-write re-check and the post-register readback are kept; a post-register not-found would return [], and require(len==1) then STOPs. The paste payload decodes to exactly aa3d5934, the hash check uses aa3d5934, and the line is 1 line, 0 double spaces, 0 '||', ASCII. N1 and N2 stand. VERDICT: PASS.
