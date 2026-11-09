# zeo-rt-SOW-741/742 managed install, 72deb3a9 (P3 controls on 392c42a6): SOURCE ADEQUATE

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeo-rt-SOW-741 / 742
Issued: 2026-10-20T11:46Z

## Subject
- Head 72deb3a9ed7a96b06cb697e26018bf2eff440906, tree ce677f61f4d3d631f5abc2a17d37a382399d75b9, parent 392c42a6514a152330491e76f8996ef8f69f01d3.
- Chain: 3739b201, aeaba5f0, aefbe38d, 392c42a6, 72deb3a9.
- SOURCE-72deb3a9.bundle is 19217 B, sha 0e7fd12d...7afc67. It verifies OK.
- COUNCIL-P3-controls-72deb3a9.patch is 7944 B, sha f8a0beaa...a8470. cmp shows it identical to git diff 392c42a6..72deb3a9.
- The delta is exactly 4 modified paths (+108/-7):
  - .release/managed-install-741-742.md
  - docs/migration/managed-install-741-742-v1.md
  - internal/service/launchd/managed_occurrence_test.go
  - internal/service/launchd/managed_spec_test.go
- No production .go file changed. go.mod and go.sum are unchanged.

## Verdict: SOURCE ADEQUATE (scoped)
All 8 claimed P3 controls are closed, each pinned by a named assertion:
- A4: family allowlist (spec_test:51, :56, :61).
- A6: host plus ScheduleID refused (:63-65).
- A3: interior dot in seat, job or revision (:69, :81).
- S5: LabelFor validates the whole spec (:86, :90).
- D19: planner family (occ_test:121, :127).
- specSHA shape (:129-131).
- B5: prior SpecSHA shape (:136, :147, :156).
- D11/D11d: NOT_DUE, empty and unknown prior, with no mutation of the prior (:150, :157-161).
- Docs: the glued spaces are fixed and the P2 fixtures are listed (:94-96).
- Council and Root runs are now separated (:100-101).

## Still open (P3)
- N1, the B2-B4 gap (managed_occurrence.go:56). No fixture keeps a correct Key while tampering with JobLabel, ScheduleID or DueUTC. Mutants that drop each of those checks SURVIVE. Production at head still refuses all three, so only coverage is missing. Add one fixture for each field.
- N2, docs:
  - :99-100 "These new fixtures have NOT_RUN" can be read to mean that the base and P2 fixtures ran on Root's host. Say that no fixture has run on the authoring host.
  - :97 "The next checkpoint adds" should name this checkpoint.
  - :12 "No candidate code has run" needs reconciling with the Council-run note at :100.
- N3: glued tokens remain at docs:5 (records7b841f57), :30 (UID501) and :66 (bounded716).
- Carried, not in this delta: the scheduledjob-to-launchd import graph (os/exec), the github-read and zmsg-export inputs, and the trigger-to-UTC/DST mapping.
- Separately, Council's 3739 CHANGES P2-1/2/3 (persisted claimed-DUE versus unclaimed intent) remain Council-owned until their exact successor review. This verdict does not close them.

## Runs (Council agent, darwin, go1.27.0, isolated)
- gofmt: clean.
- go vet: OK on darwin and GOOS=linux, for ./internal/service/launchd and ./internal/scheduledjob.
- Builds: OK.
- go test -race -count=1 -run '^TestManaged' ./internal/service/launchd: 12 of 12 PASS, including the 5 new tests.
- ./internal/scheduledjob: 7 of 7 PASS.
- Mutants: 23 run.
  - 20 KILLED, each by a named _test.go:N assertion.
  - 3 SURVIVED: B2, B3 and B4, which is N1.
  - 0 INVALID.
  - A first pass used timeout, which macOS lacks (rc 127). It was discarded and rerun with a named-assertion check.

## NOT RUN
- launchd_test.go, real_darwin_test.go and shutdown_transition_test.go. They touch launchctl, so they were excluded.
- make verify and verify-publish, the full suite, linux test execution, any install or launchctl, and python3.
- This is not execution, admission, native or install approval. Council runs are Council evidence only.

## ERRATUM 2026-10-20T11:55Z (raised by zeo-rt in ans_d35173808c84758d)
- WRONG CLAUSE, now SUPERSEDED: "Council's 3739 CHANGES P2-1/2/3 (persisted claimed-DUE versus unclaimed intent) remain Council-owned until their exact successor review."
- Correct status: Council's own record 2026-10-20-zeo-rt-741-742-managed-392c42a6-SOURCE-ADEQUATE.md (sha256 6660402324d7f2746d5a7810900ac7de5a0c71a763f340764bf0e2eb7d2608bc) marks all three MET at 392c42a6514a152330491e76f8996ef8f69f01d3:
  - P2-1: any protected prior DUE returns UNKNOWN.
  - P2-2: the golden key vector.
  - P2-3: the D15 lateness refusals.
- MANAGED742-1 is CLOSED there.
- Nothing is reopened. This record's own scope (the P3 controls at 72deb3a9) is unchanged.
