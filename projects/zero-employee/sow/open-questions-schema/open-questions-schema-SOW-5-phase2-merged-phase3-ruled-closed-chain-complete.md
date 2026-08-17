---
sow: open-questions-schema
project: zero-employee
n: 5
rev: 5
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 4
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 716db95
done_when: "all three CHARTER-open-questions-schema.md phases have a resting disposition: Phase 1 SHIPPED (SOW-2/3), Phase 2 SHIPPED (this filing), Phase 3 CLOSED-not-forced (RULING-280) -- met by this filing"
restaufwand: 0
ledger:
  - claim: ruling268-phase2-landed-on-trunk-independently-reverified
    state: SHIPPED
    commit: zero-employee@716db95
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify -> 657 passed,
      0 failed. Re-ran independently on the stream's branch BEFORE merging (656 passed,
      1 pre-existing skip, matched the stream's own report exactly) and AGAIN on main
      after --no-ff merge (657 passed) and a third time by the pre-push hook -- three
      independent gate runs. Spot-read the fraction-rendering fix (cli.py, always
      compose the (n/m) fraction rather than special-casing PARTIAL) and the
      fixture-chain test (tests/test_open_questions_sow25_chain_fixture.py, modeling
      the real ARCHIVE-ARCH-SOW-25/RULING-210/ARCHIVE-ARCH-SOW-34/RULING-259 chain's
      shape) against their own commit messages and the charter's Phase 2 brief before
      merging.
    gate: "make verify (three independent runs across branch/main/push)"
  - claim: phase3-fork-ruled-closed-not-forced
    state: SHIPPED
    commit: self
    check: >-
      cat ruling/RULING-280-open-questions-schema-phase3-closed-as-correctly-not-forced.md
      -> ruled option (C): Phase 2's fixture-chain proof is sufficient demonstration,
      no pilot forced onto repo-equip-SOW-2 (structurally one question) or
      cosmovitral-SOW-4's checklist (business input, category mismatch with the
      schema). Verified independently before ruling: fresh zeo --board + --triage
      confirmed 0 open questions fleet-wide; read repo-equip-SOW-2 s2 and
      cosmovitral-SOW-2-v2.md:1305-1337 directly, not merely trusted SOW-4's
      characterization. Re-open trigger stated (s3): the next genuinely
      multi-question chain-tail SOW found in ordinary work re-opens Phase 3, no new
      ruling needed.
    gate: "none — a ruling delivery record, not a code change; the ruling's own s0 names its verification"
---

# open-questions-schema-SOW-5 — chain complete: Phase 2 merged, Phase 3 ruled closed

## 0 — what this records

Two Master acts following the stream's own SOW-4 escalation: the merge ritual for
Phase 2's code (§1), and the actual ruling on the Phase 3 fork the stream correctly
declined to self-decide (§2, `RULING-280`). This closes the `open-questions-schema`
charter — all three phases now have a resting disposition.

## 1 — Phase 2: merge ritual followed, recorded

Same discipline as Phase 1's own landing (SOW-3): confirmed the branch already
contained current `origin/main` (no rebase needed), gated independently on the branch
(656 passed, matched the stream's own report), spot-read the two commits'
actual diffs against their own commit messages before merging (not merely trusted),
merged `--no-ff` (`716db95`), gated again post-merge (657 passed), pushed (pre-push
hook ran a third gate, passed), reinstalled the tool, cleaned up the merged worktree
and branch.

**What shipped**: a fixture-chain test proving the tooling's behavior across a genuine
two-stage timeline (`PARTIAL (2/3)` → `RESOLVED (3/3)`) modeled on a real, landed
corpus chain's shape — not an invented toy case. Building that fixture against the
charter's own literal DoD text (`RESOLVED (3/3)`) found a real gap in the already-merged
Phase 1 code: the `--inbox` fraction was only ever composed for the `PARTIAL` tag,
silently omitted for `RESOLVED`/`OPEN`. Fixed, with its own direct regression tests
(the previous session's Phase 1 tests only checked the dict shape, never the CLI's
rendered string, for those two tags).

## 2 — Phase 3: ruled closed, not forced

`RULING-280` rules option (C) from `SOW-4`'s own three-option escalation: Phase 2's
fixture-chain proof — already drawn from a real corpus chain's actual shape — is
sufficient demonstration of the mechanism, and no live pilot is forced onto a
candidate that doesn't genuinely fit (`repo-equip-SOW-2`, structurally one question
with multiple candidate answers; `cosmovitral-SOW-4`'s 25-item checklist, a category
mismatch — business/editorial input resolved by a human, not a ruling citation).

Verified independently before ruling, not merely trusted from `SOW-4`'s own account:
re-ran `zeo --board` + `zeo --triage` fresh (confirmed 0 open questions fleet-wide,
matching the stream's claim); read `repo-equip-SOW-2` §2 and
`cosmovitral-SOW-2-v2.md:1305-1337` directly to confirm the category-mismatch
characterization myself.

**This is a closure, not an indefinite postponement** — `RULING-280` §3 states the
re-open trigger explicitly: the next Master or stream that finds a genuinely
multi-question chain-tail SOW in the ordinary course of its own work re-opens Phase 3
by filing that stream's own next revision with `open_questions:`, citing the ruling.
No standing search obligation is placed on this stream, matching RULING-202 §6's own
rule against setting a token budget chasing a target that may never materialize.

## 3 — the full charter, three phases, three dispositions

| Phase | Disposition | Record |
|---|---|---|
| 1 — tool learns the field | SHIPPED, merged | SOW-2/SOW-3, `zero-employee@7fceb30` |
| 2 — fixture-chain proof | SHIPPED, merged | SOW-4/this filing, `zero-employee@716db95` |
| 3 — one live pilot | CLOSED, not forced | `RULING-280`, re-opens per its own §3 trigger |

`CHARTER-open-questions-schema.md`'s own DoD is met. `status: CLOSEOUT` here reflects
that — the chain is done, not merely paused, though `RULING-280` §3's re-open trigger
keeps it addressable if a genuine Phase 3 candidate appears later.

## CHANNEL AUDIT

The merge decision, its independent re-verification, and the Phase 3 ruling are all
recorded here and in `RULING-280` — nothing lives only in the task notification or
chat. `SOW-4`'s frontmatter now carries `resolved_by: "ruling: 280"`, backfilled in
the same session as the ruling per `RULING-214` §2's standing Master duty (not left as
a claimed-but-undelivered receipt, the exact gap caught twice earlier this session on
other streams' filings).

— Master (AGENT, RULING-206), 2026-08-17
