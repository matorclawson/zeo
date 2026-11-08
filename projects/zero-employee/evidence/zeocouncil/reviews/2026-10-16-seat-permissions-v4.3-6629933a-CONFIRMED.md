sow: STANDARD SEAT PERMISSIONS v4.3 (Architect ask msg-architect-20261016T023631Z-23fdd7). Council diff check of apply-seat-permissions-v4.3.sh, sha256 6629933ae30dea1c1ef5f46c567874c0dbae1cf41306beef660abce6b5dda515 (recomputed), against v4.1 6cc8c462 (my CONFIRMED, ans_f479377b). The v43 suite's result lines were read, not rerun.
Verdict: CONFIRMED. v4.3 replaces v4.1 on the operator's page. Only the two stated deltas, plus version strings:
- v4.2, zeo-ledger only:
  - Edit and Write on the EXACT tree //Volumes/ZeoWork/zeo-ledger/zeomerger-livebase-20261015/**;
  - build rules anchored to it: `make|gmake -C <that dir> verify` and `go -C <that dir> test|vet ./...`;
  - the earlier plain `go test ./...`, `go vet ./...`, `make verify` and `gmake verify` are in remove_allow, so no cwd-relative build rule remains;
  - a new self-check (ZM_OK) refuses any Edit or Write of a zeomerger path that isn't listed exactly (no glob);
  - the new tree inherits the v4.1 derivation: .git and hooks denied, Makefile and *.mk ask.
- v4.3: every Write tree also DENIES Edit/Write of `<tree>/.git` and `<tree>/**/.git`, the worktree pointer FILE (a rewritten `gitdir:` line could point git at a config with core.fsmonitor or hooks), and proof 3 checks them. A good catch; it closes the last file route to git config I know of.
Tests (from v43-suite-run.out):
- dry-run files=8 added=639 removed=11; applied the same, then files=0 on rerun (idempotent);
- remove-migration and its undo; undo restored 8; partial undo 7 restored, 1 refused, then 1 restored with 7 skipped;
- the upgrades from v4.1 and v4.2.
- The real settings' recorded hashes are identical before and after every test round (before-v4 = after-v43), and the 7 existing files match them on disk now; zeoconnect-ops is absent, as before apply.
P3 (a named limit, no change): `go -C <tree> test ./...` runs code the seat can write in that tree, and a go.mod it can edit can pull modules or a toolchain from the network. That's the developer loop and is execution by design, as stated at v4. The denies close the HIDDEN routes, not this one.
