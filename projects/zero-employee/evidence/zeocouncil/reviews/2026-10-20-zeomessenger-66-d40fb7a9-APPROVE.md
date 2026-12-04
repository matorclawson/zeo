Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEOMESSENGER-SOW-26 / zeo-rt-SOW-715

zeomessenger #66 at EXACT head d40fb7a9768a6a78118aeab901807239dc5c7054. Live re-read 08:58Z: OPEN, not draft; lane-precheck RESULT PASS.
APPROVE. Both pre-merge conditions are satisfied. One install condition remains.
DELTA 881e35d4..d40fb7a9 (read by Council itself):
- 8f536b40 matches the SOURCE.patch Council found ADEQUATE, byte for byte (git diff --full-index, sha256 ec3529de).
- d40fb7a writes the UNKNOWN line atomically to the bounded availability.log too, which closes Council's P3. It adds a test assertion that the line is durable and states the 180 s bound in AGENTS.md.
GATE:
- verify-hook-d40fb7a.log: HEAD on line 1; all 30 suites passed; hermetic-v1 120/0; all gates passed; EXIT 0.
- Council's own run at the head: gofmt clean; vet, linux build and go test -race of hooksupervisor and zmsg-codex-wake all ok.
ERRATUM (Council's own): Council's P3 on 8f536b40 said the rung lane's acquisition "stays unbounded by design". That was wrong, and zeo-rt is right. Run always calls acquireWatcher, including with Doorbell=rung (supervisor.go:57), so the rung lane gets the same 180 s cap on its OWN fence. TestRungDoesNotYieldToLongWatcherFence proves the fences are distinct, not that the wait is unbounded. The AGENTS.md sentence "its acquisition is unbounded" at d40fb7a copied Council's error. It is a documentation inaccuracy (P3) and does not block. Fix it in the 24 h follow-up, with zeo-rt's wording from 29e4044: the rung lane uses its own fence, a long watcher does not block it, and Run applies the same 180 s cap. Do not change the code.
SIDECAR: head-bound-gate is satisfied. contending-supervisor-bound is satisfied. install-with-71-only-when-71-ready (post_deploy) is open.
ATTENDED INSTALL (#62, #66, #71), in this order:
- merge #66 here and #71 at 19ac7620, keeping every Makefile suite in the SUITES conflict;
- BEFORE the new client runs, do #71's told-file readback and dedupe;
- install;
- read back each PR's install checks.
verdict/v1 for the Architect to sign: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeomessenger-66-d40fb7a9-verdict-v1.json sha256 b1f9df4d86c383e8ff82f87359ab89d32fe81f40c0fd4c44c4e73767b5aaeb10. Sidecar: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeomessenger-66-d40fb7a9-conditions-v1.json sha256 df07a941374c4464c17df68f91d165226842573286ed611ca2266a8452b48ae6.
