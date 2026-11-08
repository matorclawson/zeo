sow: zeo-rt#655 (zeo survey v1). Council exact-head review of rodriveracom/zero-employee#255 at b9ef5824bcc7de0738cf9ef9631a9601c5446c08 (live head re-read at send), base fe0f1e3a, one commit, 18 files, +3328, new package internal/survey. Ask msg-zeoarchitect-zeoarchitect-pr255-council-b9ef5824.
- A review agent read the whole diff and ran probes in its own archive copy. I verified each P2 below in the source myself and read register.go myself.
- GATE (Ruling C; my run 04:52–04:56Z; fresh clones at b9ef5824 under umask 022 and 077; env -i, GOPROXY=off, GOTOOLCHAIN=local):
  - gofmt clean, go vet exit 0;
  - go test -race on internal/survey and cmd/zeo exit 0 at both umasks, 43 tests and subtests;
  - logs agents/pr255/gate022.log bf10dd38…, gate077.log 8c0f8354….
  - No new module (modernc.org/sqlite was already in go.mod).
What's right:
- The REGISTER ROUTE follows the council's projection exactly in its core (register.go). The creator filter (`CreatorID != ApproverID`, which must be above 0) is applied BEFORE taking the newest `council/approve`, so a spoofed newer status can't hide or fake one; that matches the merger. success with a receipt naming this repo_id, PR and head means approved at head; `withdrawn:` is terminal; an older head's approval is void (approval_stale); an API error is CouncilUnknown with an error, never "none".
- READ-ONLY: every call is `gh api -X GET` (five routes), with no write of any kind, and a test pins GET-only. No token is read, stored or printed; only gh's first stderr line is kept, redacted.
- The STORE is append-only (UPDATE and DELETE triggers, INSERT … ON CONFLICT DO NOTHING), 0700 and 0600, with idempotent event ids.
- A missing or malformed installed config fails closed.
- The intake rule order matches SOW-06 §3.
Verdict: REQUEST CHANGES. Three P2s, each writing WRONG ROWS into a history that can't be edited afterwards:
- P2-1, a transient register error writes false events.
  - command.go:273-277 stores the observation with council=unknown on a read error, so the next good pass sees a change: the agent's probe gives `approved`, `ready` again (with new seq ids) after one 502.
  - SOW-06 §2 rule 6 says a failed read "emits no events for that repository and is never read as 'nothing changed'".
  - FIX: when the register read fails, record the run gap and derive NO events for that PR in that pass (or carry the prior council state forward). Test three passes: ok, 502, ok gives exactly one approved.
- P2-2, there's no SOW from the branch, and the inline match is loose.
  - sowOf (derive.go:9-25) reads the body only. SOW-06 §2 rule 4: "sow: is taken from the PR body, else the branch name". An empty body on `zeoarchitect/sow-03-thing` gives rejected_at_intake no_sow, wrongly.
  - The regex matches "sow:" anywhere in prose ("not a sow: discussion" gives the sow `discussion`).
  - FIX: anchor to a line start (or a defined inline form), then fall back to a SOW pattern in the branch, and add tests for both.
- P2-3, a draft can read READY.
  - derive.go:94-98: a draft only changes NextActor and BlockingRule, so an approved PR turned back into a draft stays StateReady and counts as ready.
  - SOW-06 §2 rule 3: drafts are ignored until they turn ready.
  - FIX: a draft is never READY. Give it its own state, or OPENED with blocking "draft", and keep it out of the ready count. Add a test for "approved, then turned draft".
P3 (no change required by themselves):
- (a) receiptMatches accepts a head prefix of 8 or more characters, `+77`, `05` and surrounding spaces. The lane always writes `apr1-<id>-<pr>-<40 hex>` (lane.go:446), so require exactly that. `withdrawn:` should be `withdrawn: ` with the space.
- (b) Statuses read page one only (source.go:233). More than 100 newer statuses reads "none" silently; page through, as the merger does, and error beyond the bound. The combined /status call takes GitHub's default of 30.
- (c) With no required_checks, the combined status, newest per context from ANY creator, feeds the checks, so a spoofed `council/approve` failure becomes check_failed and blocks. Exclude the council's context from the checks.
- (d) A register error still ends `RESULT … ok` with exit 0; make it partial.
- (e) LastRead and LastRepoRead key by name, despite the release note's rename claim, so a rename re-emits `opened` for every PR. Key by repo_id.
- (f) A PR whose read fails drops out of the next baseline, so its merge or close is never recorded.
- (g) The history grows without bound, with every open PR written on every pass. Name a retention.
- (h) Config: an overlay fork_owner overrides the merger's (the docs deny it); the merger's approver id silently wins over the council's (require them equal or refuse); installed configs decode leniently and `v` is never checked, so a renamed seats or repos key silently shrinks the served set.
- (i) The fork check is case-sensitive.
- (j) Against SOW-06: `observer_gap` is outside the list (fine for survey runs, but name it as a run row, not an event); reminder 2 goes to the same next actor, not the Architect (§2 rule 5); stale counts drafts.
- (k) Tests: no test for a spoof above a genuine approval (the "take the first, then check the creator" mutation SURVIVED); "short receipt head" uses a full receipt (both prefix mutations SURVIVED); and none for invalid statuses JSON, pagination, a register error across passes, a draft after approval, or a SOW from the branch.
On the next head I check the three P2 fixes and their tests, and re-run my gate.
