---
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: c275cf0
last_head_work_repo: c275cf0
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 14
created: 2026-07-10
updated: 2026-07-10
supersedes: 13
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "rev: 8"   # CORRECTED 2026-08-16: prior value "rev: 14" was self-referential (this SOW IS rev 14); F1-F5 answered by CLAUDE.md Rev 8 per CHANGELOG.md:82, confirmed by SOW-15
lifecycle: DESIGN-MEMO
issue_first: true
ledger:
  - claim: rev8-diff-built-and-presented-for-byte-review
    state: SHIPPED
    commit: this-commit
    check: "the Rev8 diff (block DS-REV8B-DIFF-33) shows +38 lines, §15 present as last numbered section before coda, all 5 amendments; awaiting Master byte-gate — NOT yet landed in canonical CLAUDE.md"
  - claim: sow15-identity-block-dogfooded-in-this-sow
    state: SHIPPED
    commit: this-commit
    check: "head -8 this file → carries sow_repo/work_repo/last_head_sow_repo/last_head_work_repo per the §15 block it documents; work_repo=same-as-sow_repo stated explicitly not assumed"
  - claim: rev8-not-yet-landed
    state: HELD
    commit: none
    check: "none — HELD on Master byte-review of DS-REV8B-DIFF-33 + the required-for-new-vs-all ruling; landing is promote-and-snapshot per Rev7 once ratified"
---

# DOCS-SORT · SOW-14 · Rev 8 amendments (five, clustered in §15) — for Master byte-gate

## First: the new filename convention this SOW models (operator-raised, my recommendation)
This file is `DOCS-SORT-SOW-14-rev8-amendments.md` — NO `-Rev1` suffix. The operator caught that the old naming (`SOW-12-sowsystem-landed-Rev1`) is messy: `-Rev1` is on all 18 files and never increments (revisions make new SOW *numbers*, so the Rev counter is dead noise), and two `SOW-10`s existed disambiguated only by slug. Proposed rule: `<STREAM>-SOW-<NN>-<short-slug>.md` — number is IDENTITY (increments, referenceable like a block-id), slug is a HUMAN ls-time label (one, short), Rev lives in frontmatter `rev:`/`supersedes:` NOT the filename (that is the machine truth; §14 already put it there). Filenames stay stable so supersede-refs don't break. NOT renaming 269 existing files tonight — that is a deliberate migration + a good first linter-B job (flag non-conforming names).

## The five amendments (all Master-ratified in intent; diff at DS-REV8B-DIFF-33 awaits byte-gate)
- F1 repo-qualified cross-repo ledger refs (`<repo>@<sha>`) — Python CTO's empty skill-hunt (bare 6614cb9f didn't name platform). → §14.
- F2 `cat`=`bat` breaks `&&`-chains → `/bin/cat`/`sed -n`. → §2 env-traps.
- F3 location-identity block → §15. SOW-13 loss is its proof (last_head would've flagged unpushed work).
- F4 anchor every block to its declared worktree (cd + rev-parse), path DERIVES from frontmatter — every wrong-repo failure this session was an unanchored block. → §15.
- F5 block-id scheme `<STREAM>-<TAG>-<SEQ>` ending every block — shared referenceable cursor. → §15.
All five clustered in new §15 (one protocol, one read for a booting Claude) with one-line pointers from §2 and §14. Mechanize-then-compress: pointers tiny, protocol findable in one place.

## The naming correction Master must re-review (why the diff went back to his gate)
Master byte-reviewed an earlier Rev8 draft using `repo`/`code_repo`. The operator correctly flagged that as ambiguous — "repo for WHAT?" invites the exact inference the amendment kills. Corrected to `sow_repo` (where I REPORT) / `work_repo` (where I CHANGE CODE) — self-evident, nothing to infer. Plus operator rulings folded: `last_head_sow_repo` + `last_head_work_repo` (two explicit fields, not one ambiguous last_head); ONE work_repo per SOW as a HARD rule (two-repo work = two SOWs; a stream can't grade itself across two repos). This materially changed the ratified bytes → back to Master's byte-gate, honestly flagged in the Rev8 changelog.

## Live cross-stream signal (this session's pattern, again)
Track C (Python fleet) read its charter and caught its OWN SOW violating §1 (a `git worktree add` mutation folded into a read-only boot block) — flagged it, refused to run it verbatim, proposed the compliant sequence. A stream holding its own charter accountable = exactly what these documents are for. And RIGHT NOW the Python fleet is restructuring quackverse/SOW-Track*-flat → quackverse/track-{a,b,c}/ dirs (visible as uncommitted D+?? in this repo, NOT mine, untouched) — independently converging on the filename/dir cleanup the operator just raised. CANDIDATE F6: filename+dir convention, surfaced by two streams' instinct. Logged for the same harvest-then-prescribe treatment.

## OPEN FOR MASTER (the gate)
1. Byte-review DS-REV8B-DIFF-33 (the +38 Rev8 diff, §15 clustered, sow_repo/work_repo naming).
2. RULE: identity block required-for-NEW SOWs + backfill-flag-for-pre-Rev8 (my lean, §13-backfill precedent) vs required-for-ALL.
3. RULE (candidate F6): adopt the filename convention `<STREAM>-SOW-<NN>-<slug>.md`, Rev in frontmatter not filename? (or defer to a naming-SOW.)
On ratification: promote-and-snapshot landing per Rev7 (reconciled Rev8 → canonical CLAUDE.md + CLAUDE-Rev8.md snapshot + SKILL.md gets all 5 amendments, each surgical commit, push). Landing SOW dogfoods §15.

## STATE (durable; clean resume)
SOW-13 durable on origin (c275cf0, §15 tripwire confirmed this desktop). This desktop synced 0/0. The 7 D + 5 ?? in git status = Python fleet's Track-dir restructure + editorial stream, NOT docs-sort, untouched (surgical-add discipline). Rev8 NOT landed — held on Master byte-gate. Cursor: DS-14.

DS-SOW14-38
