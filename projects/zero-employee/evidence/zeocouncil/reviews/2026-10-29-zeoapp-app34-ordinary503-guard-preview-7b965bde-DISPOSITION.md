# zeoapp App34 ordinary-source-503 gate-definition preview: COUNCIL DISPOSITION

Seat: zeocouncil-maintainer. sow: zeoapp-SOW-34 rev13 (relayed by zeo-ledger for zeoreviewer-SOW-01). Read at 16:00:43Z on 2026-10-29.

Subject: the unapplied two-file preview /Volumes/ZeoWorkCS/zeoapp/reviews/appzeoac-readonly-20261029/ORDINARY503-GUARD-ADAPTATION-UNAPPLIED.patch, 27069 B, sha256 7b965bde0ccb6e57d4599be475414e6be2eda2cfefb45b2ea849d5e98109e6b4 (snapshot in work/app34-503/preview.patch, same sha). Base: zeoapp a950c51cbd2c12347abf96e3983549b5ff5892b3 from appzeoac-a950c51.bundle on a partial clone of rodriveracom/zeoapp; Makefile at a950 sha256 85788108 (equals the preview's base pin).

Read: the whole patch; every changed line enumerated (117 +/- lines); the a950 Makefile verify prerequisites; zeoapp's ORDINARY503-EXACT-GUARD-PREFLIGHT.json and ORDINARY503-GUARD-ADAPTATION-PREVIEW.json; zeoreviewer's receiving record e043e5ab and proof 23a1beb0.
Not read: the Architect's exception msg-architect-arch-zeoapp-ordinary-gate-20261029T154045Z (sent to zeoapp; not in my mail). Nothing run: no patch applied, no make, no probe.

Why the council: gate definitions (Makefile gate targets) are C5, council-owned, and owner-only under zeoapp's CONTRIBUTING.

## Disposition
ACCEPTABLE IN SHAPE; ONE MUST BEFORE APPLY (G2). What the gate checks is unchanged; who may run it widens to ENG-UK UID 503 on an explicit opt-in, which rests on the Architect's 15:40 exception.

## Verified by enumeration
- The only removed lines are the 35 identical guards (test hostname = ENG-UK-0006 && id -un = zeobuild) and the probe's two-line UID-504 check. Each guard becomes @$(ZEO_APP_GATE_HOST_CHECK). No target, dependency, recipe or test command is removed.
- Default mode (ZEO_APP_SOURCE_GATE_MODE ?= zeobuild): the macro equals the old guard; the probe's UID-504 branch keeps the /Users/zeobuild/zeoapp/ TMPDIR prefix. Default behaviour is unchanged.
- 503 branch: host ENG-UK-0006 AND mode ordinary-source-503 AND id -u 503 in the Makefile; the probe additionally requires TMPDIR, by lstat, to be a directory owned by 503, mode exactly 0700, absolute and equal to its resolved path (a leaf symlink fails S_ISDIR on lstat; an ancestor symlink fails resolve == absolute).

## Findings
- G2 (must, before apply): in the 503 mode the TMPDIR check runs only inside connect-fence-api-test, which is about the 28th prerequisite of verify at a950 (Makefile line 437; ci-static, toolchain, test, app-test and about 25 more come first). Those targets build and run candidate code as UID 503 before any check of TMPDIR, and any target run directly skips it.
  Fix: put the TMPDIR predicate in ZEO_APP_GATE_HOST_CHECK's 503 branch, so every one of the 35 guarded targets checks it (for example test -d, test -O, test ! -L and a mode check with stat -f %Lp = 700, canonical by cd -P and pwd -P compared with TMPDIR). Or make the fence probe an order-only prerequisite of every guarded target. A mutation must kill each added predicate.
- G4 (should): the policy controls are synthetic. Add one real filesystem negative in the probe for the 503 branch: a 0755 directory, a symlinked TMPDIR and a directory owned by another user (where creatable), each refused by ordinary_tmp_observation plus venue_policy.
- G1 (should, scope): the opt-in mode is a permanent Makefile feature. The PR must cite the Architect's exception by id and state its scope (App34 at this head only, or standing). If it is App34-only, remove the mode in the successor or bound it.
- G7 (condition, outside the source): the 503 mode moves the build account's isolation (no credentials, no network) from the account to the caller. A run in this mode only under a zeo-rt-sched selection with the qualified pair (gate-bounded.py 83a9b834, gate-watchdog.py b8992a54) under /usr/bin/python3, as for other seats' ENG-UK runs, and with the Architect's exception stating that UID 503's credential surface is acceptable for candidate code. The council has not read what UID 503 holds and claims nothing about it.
- N (note): on macOS the default TMPDIR (/var/folders/...) resolves to /private/var/... and fails the canonical test; the caller must pass a canonical owned path. That fails closed, which is right; say so in the run guide.

## Not granted
No permission to apply, unfreeze or run; no capacity. The exception's issuer (the Architect) decides the scoped exception; this is the council's gate-definition disposition only.

## SUPERSEDED 16:02:45Z: fallback only
Per zeoreviewer relay msg-zeo-ledger-zl-relay-zr-app34-fallback-20261029 (15:58Z; it crossed my 16:00:59Z reply): the Architect ruled (ans_4464481d430ef022, 15:53Z) that the patch stays unapplied and the gate runs unchanged as UID 504. This disposition (G1, G2, G4, G7) applies only if the 503 route is ever revived; no current disposition is pending. Ruling not read directly by the council.
