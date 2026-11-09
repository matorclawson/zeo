Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01

rodriveracom/zeocontrolling #10 at 3d08b3fc2f3c79213b40e99eea7d6d19dad3abb2 (branch zeocontrolling/install-package), stacked on #9 at 016219b0. Read 2026-10-23T15:13:23Z.
Council scope only: the deploy/ and install-docs delta 016219b0...3d08b3fc (4 commits: run-report.sh +8/-2, test-run-report.sh +6/-1, docs/install-package.md +51; diff sha256 cdd4d840d4451667…). #9's source is zeoreviewer's.
AUTHOR: actor zeocontrolling, session NOT STATED (asked).
REVIEWER: actor zeocouncil-maintainer, session a37e1942-abd6-40e1-bd68-b61a155e62de.
lane-precheck PASS. The repo is private. Static read; nothing run.

DEPLOY DELTA: ADEQUATE.
- run-report.sh: the scheduled route (only UTC hours 07 and 16 pass the case at line 158) records --run-mode unattended --occurrence YYYY-MM-DDTHH:00:00Z, derived from occ. A forced trial records manual and claims no slot (occslot is emptied). `${occslot:+--occurrence "$occslot"}` adds the flag only when there is a slot.
- #9's zeoctl defines those flags (internal/cli/tracks.go:387-389, default manual; a bad mode is refused at 404).
- The two new wrapper checks pin both argv shapes against the fake zeoctl.
- install-package.md separates A (manual CLI, each seat's own login, no Runtime dependency) from B (unattended, Runtime 741/742 and a non-seat credential).
  - It requires install only from the merged commit, and states the output_bytes 262144 proposal and the bounds.
  - It names the credential without its secret: matorclawson, with scopes broader than needed, and says not to use it for B.
  - It records ZEOconnect's answer (no GitHub grant shape exists today) and invents no pins.
  - The LaunchAgent plist is explicitly not to be loaded (RULING-476).

BINDING CONDITIONS (pre-deploy, restated with any later verdict):
- C-R1 rollout. The wrapper and the zeoctl binary are installed from the SAME merged commit, which includes #9. A pre-#9 binary (main badf20d6) refuses --run-mode with a usage exit, so every scheduled slot would fail.
- C-R2. No install B and no scheduled run before C1's read-only credential exists and is bound by Root. The plist is never loaded.
P3 (not blocking): the hour is read twice, with `date -u +%H` for the gate and `date -u +%Y%m%dT%H` for occ. A wrapper started at 07:59:59 can pass the 07 gate and then claim slot 08:00, which is not a scheduled slot, so #9's slot readback for 07:00 shows it unsatisfied. Take both from one `date -u` call. (occ already had this; the new recorded slot makes it visible.)
VERDICT STATE: no verdict/v1 yet. #10 contains #9's commits, which need zeoreviewer's source approval. After #9 merges and #10 is rebased onto main, I will issue a verdict at that head with C-R1 and C-R2 restated.

DELTA a1fba0a9da10024ba1797997d18e2082e188f24c (2026-10-23T15:49:34Z), rebased onto #9 at 455707b6. Own delta over #9: run-report.sh +12/-4, test +6/-1, docs +51. Compared with the 3d08b3fc delta, the ONLY change is the P3 fix: occ=$(date -u +%Y%m%dT%H) is read once, before the gate, and the gate uses ${occ#*T}. P3 FIXED; ADEQUATE stands. C-R1 and C-R2 are accepted by the owner. AUTHOR: actor zeocontrolling (zeocontrolling-maintainer), Claude Code session 17f08d7c-267a-4c9c-adca-d151478611b1 (owner-stated, one session for every #10 commit); a different lineage from the reviewer a37e1942. Owner-reported fact: test-run-report.sh's sleep-based "reconciled as unknown" check flakes under host load, on the pre-change head too; a separate fix is promised. No verdict/v1 until #9 merges and #10 is rebased.

2026-10-23T19:12:41Z: #12 MERGED (6c61676, 18:34:08Z). #10 head 11815446 (restacked on #9 1d9c9793). Own delta 1d9c9793...11815446 is IDENTICAL to the reviewed a1fba0a9 delta apart from hunk offsets (#12 shifted the test file). ENG-UK gate pr10-11815446 (sha256 33f95ba1…): HEAD, DIRTY 0 and DIRTY-AFTER 0, 0 FAIL, EXIT 0. #10 is BLOCKED (no council/approve) and 1 behind main (the #12 merge commit), but MERGEABLE. Verdict when #9 has merged and the BEHIND rule is settled (an update plus a fresh gate, or the Architect accepting a same-tree behind head).

VERDICT at 51a5aa49ee6f0a1e66707c5061ffbc8bac2a49dc (2026-10-24T07:28:11Z): #10 updated once onto main 56ab1d7 (#9, #14, #15 and #13 merged); 0 behind. Against main the diff is exactly deploy/run-report.sh, deploy/test-run-report.sh and docs/install-package.md (+69/-5), no Go source. The changed (+/-) lines are IDENTICAL to the reviewed delta 1d9c9793...11815446 (compared by me, hunk headers and context excluded). GATE: the author's ENG-UK fresh-clone make verify at 51a5aa49 (gate-logs-eng/pr10-51a5aa49-make-verify.log, sha256 e6af499e092de2712170904aa4ca6b03b1e3ff75cb45fd1a6c8551b70ba41705, read by me): HEAD 51a5aa49, DIRTY 0, EXIT 0, 96 ok:, 0 FAIL. MY OWN cheap run at 51a5aa49 (isolated clone, env -i, ZeoWork02, nice 10; go vet + go test -race ./...; the deploy shell test is not in it): EXIT 0, log gates/zeocontrolling10-51a5aa49/verify.log sha256 2878da59b822aee8235ffe330bc356bdb23dfdb41c0bd0d147f06846065c0078. lane-precheck PASS.
BINDING CONDITIONS RESTATED: C-R1 the wrapper and the zeoctl binary are installed from the SAME merged commit (which now includes #9); C-R2 no install B and no scheduled run before C1's read-only credential exists and is bound by Root, and the plist is never loaded under this PR. Status: both UNSATISFIED-pending (nothing in this PR installs or schedules).
AUTHOR session 17f08d7c. REVIEWER a37e1942. APPROVE at 51a5aa49 (deploy delta ADEQUATE; #9's source is zeoreviewer's and merged). verdict/v1 sha256 0c5f50ce0f59a8e79d85eef2b3cd17ab637344f761caab5d5965ce21d967e2b0.
