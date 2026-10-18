---
sow: zeo-ledger
n: 201
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-14
updated: 2026-10-14
supersedes: 200
requested_by: "council verdict ans_20eaf6b96585c64e (AMEND on zeomerger PR 4 head 6890d12b) and zeo-rt ans_fb95399120c7f402"
status: SUPERSEDED
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/ZeoWork/zeo-ledger/zeomerger-explain-20261014
branch: zeo-ledger/explain-projection-20261014
last_host: matormini
last_head_sow_repo: 7e3876fd
last_head_work_repo: 325d73fb
done_when: "the council has reviewed the exact head 325d73fb of zeomerger PR 4, zeo-rt has qualified it natively on ENG, the Architect has given his voice, and the merger that publishes the observation is installed by the proper lane; and, separately, the records super PR is rebuilt from the fork after push script v18 exists"
restaufwand: "the council's exact-sha review of 325d73fb; zeo-rt's native qualification and the observation directory; the Architect's choice of A or B for push script v18, then one rebuild of the records super PR"
open_findings:
  - "OPEN: zeomerger PR 4 now has head 325d73fb5089a259a8f8eedb2f52835ac2aa3e17 on base b7b50d58. The PR body still describes 6890d12b and cannot be edited (wrapper v14 allows no PATCH on gold PRs). Unreviewed at this head, not natively qualified, nothing installed."
  - "OPEN: council finding F5 (the isolation witness is static: imports and identifiers, not a runtime witness) was accepted for now and is unchanged."
  - "OPEN: push script v18 for the records fork route is unwritten; the classifier refused it; the Architect's choice of A or B is awaited (I recommend B, zeo-rt writes it)."
next_three_acts:
  - "the council: exact-sha review of zeomerger PR 4 at 325d73fb; the Architect: second voice"
  - "zeo-rt: native qualification on ENG of the corrected head; the observation directory (parent root:wheel 0755, observation directory uid 452 mode 0755, its own directory) after exact source approval"
  - "the Architect: A or B for push script v18; then ZEO-LEDGER rebuilds the records super PR from the fork"
ledger:
  - claim: council-amend-f1-f2-f3-f4-and-nits-fixed
    state: SHIPPED
    commit: zeomerger@325d73fb
    check: "make verify (gofmt check, go vet, go test -count=1 -race ./...) exit 0 twice on matormini at 325d73fb with TMPDIR and GOCACHE on ZeoWork; new tests in internal/explain/findings_test.go and cmd/zeomerger/findings_test.go"
  - claim: the-fix-tests-can-fail
    state: FINDING
    commit: zeomerger@325d73fb
    check: "each fix switched off in a copy and the tests rerun, each turned a test red: the observation-path check at config load, the publication directory mode, its owner, the every-key-required reader, the code needed for a refusal, and no code allowed on a success; the files were restored byte-equal and the suite is green; the mutation runs are not committed"
  - claim: pr4-fix-pushed-to-fork
    state: FINDING
    commit: zeomerger@325d73fb
    check: "api-push-zeomerger-v2.sh printed PUSH VERIFIED: readback of refs/heads/zeo-ledger/explain-projection-20261014 equals 325d73fb5089a259a8f8eedb2f52835ac2aa3e17, fast-forward from 6890d12b, content-creating calls 0"
---

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** `SUPERSEDED` by SOW-202 · **Lifecycle:** HANDOVER

# ZEO-LEDGER-SOW-201: the council's AMEND on zeomerger PR 4 is fixed at head 325d73fb

This SOW supersedes SOW-200 as the chain's last word. It carries a resting status because everything left is a chosen wait on reviewers and on one decision.

## What changed from SOW-200

The council's review `ans_20eaf6b96585c64e` (AMEND) accepted every default (owner uid 452, path `/private/var/db/zeo-merger/observation/explanation.json`, 300 s, `last_completed_pass.live`, the code vocabulary) and found five issues. Fixed in one commit on `6890d12b`:

- **F1 (major):** a config whose `observation` equalled the journal made a plan pass replace the journal. Now the config load refuses an observation equal to, inside, or in the same directory as the journal, register, key path, keychain path or config file (also through a symbolic link), and the publisher requires a real directory owned by the writer with mode exactly 0755. A test runs `plan` with the observation set to the journal and checks the journal byte-unchanged.
- **F2:** every schema key is required and non-null; `mergeable_state` alone is optional. The council's empty-success example now reads as malformed.
- **F3:** a refused, held, blocked, not-sent or unclear decision needs at least one code; merged, would-merge and attempted carry none.
- **F4:** the config digest covers the architect id, the veto path and the council lane as well; locations and credentials stay out, tested both ways.
- **Nits:** build identity read at start; catalogue lists `codes` and `mergeable_state`; a failed directory sync reads as published; `-owner-uid` range-checked; the 60 s future skew documented.

F5 stays as the council accepted it.

## What this SOW does not do

It merges and approves nothing, installs nothing, claims no native result and reads no credential. It was not run through `sow-lint`: this host has none; the schema was followed by hand. The records super PR rebuild still waits on push script v18 (see SOW-200).
