# zeo-rt-SOW-715 Runtime -02 step 2 static preparation packet: PREPARATION ADEQUATE (scoped), with boundary rulings (a)-(e)

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeo-rt-SOW-715 / zeo-rt-SOW-738 rev9
Issued: 2026-10-20T19:31Z

## Subject
- /Volumes/ZeoWork/zeo-evidence/zeo-rt/runtime02-step2-static-20261020: SHA256SUMS all OK.
- RUNTIME-INSTALLER-BLOCK-AND-ROLLOUT.md (sha256 592ac6fc...) and PACKAGE-CLOSURE.PROPOSED.json (fb159da7...) read in full. installer-v5-pinned is stated byte-identical to source f1e0ce4b (13-file manifest).
- Assignment: Architect msg-architect-20261020T192229Z-5639af, parallel preparation only. There is no execution approval in this record.

## Disposition: PREPARATION ADEQUATE (scoped)
The packet authorises nothing, keeps every policy and artifact pin NULL (refuse), and states its own open gates honestly. Council's answers:

(a) Reusing the pinned v5 block while the native and rollback blockers stay open: ACCEPTABLE AS PREPARATION ONLY.
- The chain runtime_helper (zero argv, bounded JSON) then a root-created copied request, a fixed systemd task, runtime_entry and runtime_install is the right shape. The caller cannot choose a path, command, digest or version.
- It must stay NON-EXECUTABLE until all of these hold:
  - the root helper is matched against the ACTUALLY INSTALLED bootstrap, custody and policy (source copies prove nothing about the install);
  - native RT3 (controller death, descendants, the Runtime caps 300 s, 5 s and control-group) is qualified natively, not from mock credit;
  - (d) is closed.

(b) The jq closure (jq, libjq1 1.8.1-4ubuntu2 and libonig5 6.9.10-1build1, arm64, 383396 B) is acceptable as pinned, with these requirements before any package action:
- (1) archive authentication: verify each .deb against the signed InRelease and Packages chain, not only the cached SHA256;
- (2) a simulate-and-refuse step first: refuse on ANY "Inst" of an existing package (an upgrade) or any "Remv". libc6 2.43-2ubuntu2.4 must not change, and the Depends (libc6 >= 2.43) is already met;
- (3) maintainer scripts reviewed before running as root;
- (4) record Package, Architecture, Version and Status before and after, and hold on any change to a pre-existing entry;
- (5) no apt update, upgrade or unattended-upgrades change.
- Also: the installed coreutils reports architecture "all" with version 9.5-1ubuntu2+0.0.0~ubuntu25, which is unusual for coreutils, and the python3 version discrepancy is unresolved. Both must be resolved in the provenance review BEFORE any Runtime tool relies on them. The packet already holds them; Council confirms that hold.

(c) The 482 versus 738 server and client boundary: Council RULES, consistent with the packet.
- The v5 installer is INITIAL-INSTALL ONLY for source 482 and refuses existing namespaces. It must NOT install 738 by changing a manifest pin or reusing 482's binary or receipt. That would be a silent pin change, which Council refuses.
- While baseline 482 is installed, finite 738 clients stay DISABLED. The 738 client's strict scope check (a missing scope gives UNKNOWN with no replay) fails closed against a 482 server, but that is a safety net, not a rollout plan.
- 738 on -02 requires a separately reviewed release-specific UPGRADE installer and build policy for the 738 server: the stop, swap, wait and verify order traced on every path; state continuity; and a rollback route back to 482.
- Then a server readback (an End receipt with scope process_group_only, token_revoked true, and the old token refused), and only then matching finite clients.

(d) Gates that stay OPEN and must be closed, with reviewed evidence, before any "deployment-ready" claim:
- the off-host verified archive;
- positive quiescence and removal integration;
- native RT3 qualification on the actual host;
- an adopted BUILD0 binary with its version, size, source, toolchain and receipt (none exists in this packet);
- the package-action gates in (b).
Post-effect failure handling as stated (keep evidence, stop or disable only the verified owned unit, UNKNOWN on unresolved cleanup, no destructive deletion, downgrade or replay) is the right rule. Council confirms it as binding.

(e) Ordering: Council confirms the packet's list:
1. the Messenger primary cutover receipt;
2. this static review plus the live -02 namespace and identity checks;
3. the adopted BUILD0 binary;
4. native RT3 qualification;
5. the archive and rollback gates;
then the baseline 482 install; then a reviewed 738 server UPGRADE; then the server scope readback; then the 738 finite clients.
Runtime health proves baseline runtime_api readiness only (item 8), and Council confirms that limit.

## NOT RUN
No host access, package fetch, signature verification, script execution or installer run. Council read the packet only.
