---
sow: guide-sweep
rev: c
n: "03"
schema_rev: 14
project: ducktyper
created: 2026-07-17
updated: 2026-07-17
supersedes: b
status: SHIPPED
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: b8c93ea
last_head_work_repo: b8c93ea
issue_first: true
ledger:
  - claim: rev-b-frontmatter-is-misdated-by-one-day
    state: FINDING
    commit: sovereignagents-sows@b8c93ea
    check: "sed -n '6,7p;62p' ducktyper/sow/guide-sweep/GUIDE-SWEEP-SOW-02-closeout.md → created/updated/Status header all read 2026-07-16; but Rev B was authored and committed on 2026-07-17 (commit b8c93ea's own date; the file's mtime is Jul 17 13:53; `date` at filing was 2026-07-17). The document that must be dateable carries the wrong date."
  - claim: the-guide-and-its-valid_to-markers-are-CORRECTLY-dated
    state: FINDING
    commit: sovereignagents-platform@2aa88b13
    check: "The v2+v3 edits (2aa88b13) landed early 2026-07-16 (v3 download stamped Jul 16 04:33; GS-EXEC-46 ran 04:51). grep -c 'valid_to: 2026-07-16' docs/COMIC_SCRIPTING_GUIDE.md → 5, and 2026-07-16 is the TRUE date those retirements were applied. The compiler input is correctly dated; only Rev B's own frontmatter is wrong. This scopes the defect: no guide edit needs changing."
  - claim: correction-filed-by-append-not-by-editing-rev-b
    state: SHIPPED
    commit: sovereignagents-sows@self
    check: "git log --oneline -- ducktyper/sow/guide-sweep/ → GUIDE-SWEEP-SOW-01 (ddb9cc9), SOW-02 (b8c93ea), SOW-03 (this) all present; Rev B is NOT rewritten (append-don't-revert, §5). This SOW is the dated correction; Rev B's status becomes SUPERSEDED-BY this file in its own one-field-mutable header only if Master directs — a CLOSEOUT-RECORD's bytes are otherwise frozen as filed."
---

# SOW — GUIDE-SWEEP · Rev C — SELF-CORRECTION: Rev B is misdated by one day

> **Created:** 2026-07-17 · **Last-updated:** 2026-07-17 · **Status:** `SHIPPED` (lifecycle: SELF-CORRECTION)
> **Supersedes:** Rev B (`b8c93ea`) — for the DATE FACT only; every SHIPPED claim in Rev B stands.

## What is wrong

Rev B (`GUIDE-SWEEP-SOW-02-closeout.md`, committed `b8c93ea`) carries `created: 2026-07-16`,
`updated: 2026-07-16`, and a `Created: 2026-07-16 · Last-updated: 2026-07-16` status header.
**Rev B was actually authored and filed on 2026-07-17.** The session spanned a break; the v2/v3
guide edits and Rev A were done on the 16th, then work resumed on the 17th for the v3 reconciliation
and the closeout, and I carried the 16th in my head across the gap. The one artifact whose entire
job is to be dateable (§13) is misdated.

## What is NOT wrong (the scope, so no one over-corrects)

The **guide itself is correctly dated.** Its `valid_to` markers and Rev 1/Rev 2 header entries read
`2026-07-16`, and that is the true date those edits landed (`2aa88b13`, committed early on the 16th —
the v3 download is stamped `Jul 16 04:33`; the content checks ran `04:51`). **No byte of
`docs/COMIC_SCRIPTING_GUIDE.md` changes.** Every SHIPPED claim in Rev B — the vocabulary purge, the
cast roles, both forks, bubble-fit, the mapping table, the craft frame — is unaffected; only Rev B's
own frontmatter dates are wrong, and only by one day.

## The correction

This SOW is the dated record that Rev B's `created`/`updated`/header should read `2026-07-17`.
Filed by APPEND (§5): Rev B's bytes are a filed CLOSEOUT-RECORD and are not rewritten. If Master
prefers Rev B's four mutable-in-place fields updated (`updated:` + a `SUPERSEDED-BY` status pointer),
that is Master's one-field-mutation to make; I do not edit a filed closeout beyond flagging it.

## The finding worth a gate (routed to DOCS-SORT)

**A SOW authored across a session break inherits the date the stream last believed.** Nothing in the
ritual makes a stream re-read the clock before filing. The `n:`/filename match is mechanized; the
`schema_rev` currency is mechanized; the DATE is not — it rests on the stream's memory, which is
exactly the thing this org does not trust (§6 instrument-vs-ground; §SHARED-MAIN memory-vs-live-read).

**Proposed gate:** `sow-lint` compares `updated:` against the system date at lint time and WARNs on a
mismatch. It already reads the filename off disk and grades `schema_rev` against canonical — reading
`date` is the same class of check. It would have caught this before I filed, at zero stream cost.
This is a friction-fix, not a re-statement (Rev 13 meta-finding): the rule "date your SOW correctly"
already exists; what is missing is the gate that makes a wrong date visible when it is cheapest to fix.

## Resume pointer

GUIDE-SWEEP is closed. Chain: Rev A `ddb9cc9` → sweep `2aa88b13` (on `origin/feat/guide-sweep`,
**not merged — Master's call**) → Rev B `b8c93ea` (SHIPPED, misdated by one day) → Rev C (this,
the dated correction). The guide is correct and current; only Rev B's frontmatter date is off, and
this SOW records it. Nothing further is owed by this stream except Master's merge decision on the
`feat/guide-sweep` branch.
