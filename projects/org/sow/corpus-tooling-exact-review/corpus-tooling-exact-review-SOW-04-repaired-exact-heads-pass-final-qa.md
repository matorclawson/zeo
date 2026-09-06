---
sow: corpus-tooling-exact-review
n: 4
schema_rev: 17
project: org
status: FINDING
lifecycle: RECON
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-06
branch: stream/corpus-tooling-exact-review/sow-01
incarnation: b1e2b5db
last_head_sow_repo: 5cd50277afe1f4e9a02a32ebfa8115d967ef3122
last_head_work_repo: 6e0856c45b219279c6793fb47878f901e9cc259c
sow_worktree: /private/tmp/org-corpus-tooling-exact-review-filing
supersedes: 3
work_worktree: /private/tmp/zero-employee-corpus-tooling-final-qa-2
ledger:
  - claim: strict-remote-identity-and-default-branch-repairs-pass
    state: FINDING
    commit: zero-employee@6e0856c45b219279c6793fb47878f901e9cc259c
    check: "UV_OFFLINE=1 uv run pytest -q tests/test_cold_start.py -> 59 passed, including rejected remote bytes absent at the survey boundary, born no-origin UNKNOWN/CANNOT-COMPLETE, proven unborn initial branch, remote-helper nonexecution, and evidence-kind labels"
    gate: "SOW-03 P0 and P1 repaired"
  - claim: full-runtime-and-corpus-gates-pass
    state: FINDING
    commit: zero-employee@6e0856c45b219279c6793fb47878f901e9cc259c
    check: "UV_OFFLINE=1 make verify -> 1123 passed and 1 documented skip plus isolated wheel/sdist and every Go package green; org make verify at 2956d6c1 -> 88 passed plus all configured corpus gates"
    gate: "project gate contract"
  - claim: exact-heads-and-cold-start-skills-are-immutable-and-synchronized
    state: FINDING
    commit: 2956d6c1d86dfa37db8a650482c072bcb43dcace
    check: "fresh git ls-remote reads equal both assigned full SHAs; cmp and SHA-256 22a5a4bcd9352eb15df25822bad9e115b1d151216cacfe25b2cddf8b64c31b44 match the runtime packaged skill and both org mirrors"
    gate: "remote equality and mirror identity"
---

# Corpus tooling exact-head review — SOW-04

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `FINDING`

## 1. Verdict

**PASS.** Runtime PR `rodriveracom/zero-employee#75` at exact remote head
`6e0856c45b219279c6793fb47878f901e9cc259c` and org PR
`rodriveracom/org-zeroemployeeorg#544` at exact remote head
`2956d6c1d86dfa37db8a650482c072bcb43dcace` satisfy this independent final
functional QA. This verdict is evidence for Principal/Master; it is not a merge,
ruling, or production effect.

## 2. SOW-03 blockers are repaired

Remote identity admission is now fail-closed at the survey-dictionary boundary
(`src/zero_employee/cold_start.py:79-137`). Only bounded ordinary
`http`/`https`/`ssh`/`git` URLs and userinfo-free SCP-like `host:path` values can
produce a host/repository identity. Custom/helper syntax, malformed or unknown
schemes, userinfo, query, fragment, whitespace/control, shell syntax, traversal,
percent-encoded paths, and overlong identities return no value. The survey records
only `UNKNOWN`, a generic refusal, and `CANNOT-COMPLETE`; rejected raw input never
enters its dictionary.

Default-branch discovery remains inert and local. `refs/remotes/origin/HEAD` is
authoritative when present. Without origin, `git rev-parse --verify HEAD` proves the
one narrow exception: a genuinely unborn repository may use symbolic `HEAD` as its
initial default. A born repository instead records `UNKNOWN/CANNOT-COMPLETE`, never
the currently checked-out branch (`cold_start.py:159-201`). No remote resolution or
transport-helper dispatch was reintroduced.

## 3. Focused and carried-forward controls

The existing focused suite passed all 59 tests. Besides the two repairs above, it
retains coverage for HTTPS credential/query/fragment rejection, remote-helper
nonexecution, honest `EXECUTED` versus `DISCOVERED, NOT EXECUTED` versus
`DISCOVERY MECHANISM` labels, complete RULING-278 checklist fields, explicit
containment `CANNOT-COMPLETE`, no-chain SOW-01, partial-tail digest/path/ordinal
successor, full-tail and compatibility no-ops, duplicate/concurrent collision
refusal, corpus-inside-target refusal, and packaged-skill assertions.

Runtime `UV_OFFLINE=1 make verify` passed format, lint, release-fragment, 1,123
Python tests with one documented sibling-org digest-hook skip, isolated wheel/sdist
installation, and every configured Go package. Org `make verify` passed 88 tests,
message-envelope and mirror self-tests, brief/corpus identity, doctrine identity,
and changed-document checks; format, lint, and typecheck honestly remain
`NOT CONFIGURED`.

The runtime packaged skill and both org mirrors are byte-identical at SHA-256
`22a5a4bcd9352eb15df25822bad9e115b1d151216cacfe25b2cddf8b64c31b44`.

## 4. Residual boundary

The remaining limitation is explicit and safe: legitimate unusual remote transports
and repositories without a locally materialized remote default produce
`CANNOT-COMPLETE`. Target-owned gates likewise remain unexecuted without an approved
external containment provider. Neither case is guessed, executed, or silently passed.

## 5. Handoff and channel audit

Principal/Master may use this PASS as the independent exact-head acceptance input.
Integration, merge ordering, and any production lifecycle action remain outside this
stream.

All decisions, ruling requests, and findings from this review session are filed in
this SOW chain: yes. There is no ruling request. No implementation branch was modified
and no merge was performed.
