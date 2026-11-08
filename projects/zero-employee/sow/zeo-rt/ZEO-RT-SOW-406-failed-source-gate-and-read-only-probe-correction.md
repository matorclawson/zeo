---
sow: zeo-rt
project: zero-employee
n: 406
rev: 1
supersedes: 405
schema_rev: 17
created: 2026-10-13
updated: 2026-10-13
requested_by: "operator directive 2026-10-13"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
last_host: matormini
last_head_sow_repo: a5604dcdd106befd9958d5a345039c6f523f008d
status: HELD
lifecycle: HANDOVER
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/worktrees/rt-ax-discovery-20261012
branch: zeo-rt/job-placement-planner-20261013
last_head_work_repo: a8f1ff4ab8274ade738088a0dac5c11a6ed75c51
restaufwand: 3
restaufwand_unit: steps
done_when: "Exact owner replies filed; interim trusted SSH runner validated on ENG and source reviewed -> release and receiving qualification"
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Exacta8f native publication gate failed test-host-safety; two observational test commands replaced with read-only ps; successor unqualified"
next_three_acts:
  - "Replace observational signal checks with read-only exact child start observations"
  - "Native-format and qualify a new committed source; preserve failed original9551"
  - "Publish only passing exact successor and request source review; PR249/broadcast held"
---

# Failed gate preserved and observational probes corrected

Created: 2026-10-13. Exacta8f1ff4ab8274ade738088a0dac5c11a6ed75c51 ordinary ENG qualifier original9551 admitted after10m, ran99s and released normally exit2. Changed-package races passed, but required make verify-publish stopped at check-test-host-safety with two critical findings: script_native_test.go lines152/159 invoked /bin/kill -0 to observe whether the owned fixture child existed. No signal was sent by signal0, and no foreign process was targeted, but this violates the repository's blanket host-verb test rule. Sourcea8f is NOT qualified or published and no completion receipt was manufactured. Exact failed script/logs/source patch/exit/manifest retained in evidence/zeo-rt/sow406-20261013. Old538d fork head/receipt remain current, not transferred.

Fix the test itself: observe /bin/ps -p owned_fixture_pid -o lstart= and compare the exact original birth identity. After the wrong-identity cleanup refusal, that original child must still be present; after valid owned-group cleanup, that original identity must be gone. This is a stronger read-only observation than existence of a potentially reused PID and introduces no host signal. The product's original-bound cleanup code remains unchanged. Do not disable/skip/weaken the static checker, tests or publication gate, nor hide banned argv behind a helper. Native-format and exercise the changed fixture, commit a successor, then run a fresh exact-head full required gate before any fork publication.

Architect msg-architect-20261013T145659Z-b5975e now makes remote timeout cleanup required before broadcast and confirms all four LOWs must be in the PR after249 merges. It was answered ans_6f0413f66d23c9b7 accepting that condition. Best-effort original-bound signal success is not descendant-quiescence/complete accounting; mismatches/transport loss remain UNKNOWN and never authorize replay. Retention preserves unknown/unfinished/unique work and refuses pressure rather than deleting it. First slice is trusted none-slice1, not isolated provider2. Actual caller receiving/deployment and exact peer review remain later gates; no seat broadcast now.

Guidev4 publication/provenance and records54f candidate carry stay as SOW405; they are not revoked by this source test failure and do not approve later records tips. Source PR249 remains open9feb/base539 at last actual API read, one product PR rule retained. No root/controller/proof executed by Runtime, and no foreign owner release/priority/admission override/Mat candidate execution occurred.
