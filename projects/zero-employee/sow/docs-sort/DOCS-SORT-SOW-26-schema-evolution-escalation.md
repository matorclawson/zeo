---
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 26
created: 2026-07-11
updated: 2026-07-11
supersedes: 25
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "rev: 11"
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: fe5ed07
last_head_work_repo: fe5ed07
issue_first: true
ledger:
  - claim: shared-main-reproduced-first-party
    state: FINDING
    commit: fe5ed07
    check: "grep last_head_sow_repo sow/docs-sort/DOCS-SORT-SOW-25-skill-sync.md -> records 56c3006; file-sow25-v1.sh run-log step [0] showed the actual base was fd8371f and SOW-25 landed at 318a62d. The recorded head was memory-hardcoded, not content-addressed -> a first-party reproduction of Track-A's §SHARED-MAIN. Observation only; SOW-25 not overwritten (append-don't-revert)."
---

# DOCS-SORT · SOW-26 · SOW schema evolution — RULING REQUESTED (ESCALATION)

**Created:** 2026-07-11 · **Last-updated:** 2026-07-11 · **Status:** `RULING-REQUESTED` (no code changed; this SOW poses the fork and states my lean — implementation waits on the ruling)

> **The ask.** The operator observed that little Claudes are not consistently respecting SOW filename discipline — the identity counter is not always incremented, and `-RevXX` suffixes creep into filenames against doctrine. He raised two questions: (1) should a `filename:` field be added so the linter can enforce naming, and (2) does the schema need an ID / version so we can tell whether a SOW was authored under "doctrine version 10" vs "version 3"? Both are schema-contract changes that bind every stream, so they are Master's ruling (and the operator's), not a unilateral stream edit. I have implemented nothing. Below is the design and my lean, for the gate.

## Q1 — filename / counter enforcement
**Options.** (A) add a `filename:` field storing the full filename; (B) add an `n:` counter field (the `<NN>` identity number as first-class data) and have the linter read the real filename off disk to enforce the pattern; (C) no field, linter enforces purely from disk enumeration.

**My lean: B.**
- (A) duplicates data already carried by `sow:` (the stream prefix) and creates a second source of truth that can drift — a Claude then fails lint for mis-copying a string rather than for a real fault.
- Worse, (A) does not fix the observed bug. The failure is *the counter is not incrementing* and *`-RevN` creeps in*; a filename string in the frontmatter enforces neither — only enumerating the `sow/<stream>/` directory and checking the next number does.
- (B) makes the number the one new fact (checkable), everything else derives. The linter reads the actual filename off disk and asserts three things: it matches `<sow>-SOW-<n>-<slug>.md`; `n` is a correct fresh increment for that stream's dir; and there is no `-RevN` suffix (rev lives in `rev:`/`supersedes:`, never the name).
- This already has a home: filename enforcement is a planned sow-lint **v1** item (SOW-24 §OWED #7). Q1 sharpens that scope; it is not net-new machinery.

## Q2 — schema ID / version
**Options.** (A) an opaque ID / uuid per SOW; (B) a `schema_rev:` field stamping the CLAUDE.md Rev a SOW was authored against; (C) nothing.

**My lean: reject the opaque ID, adopt `schema_rev:`.**
- Identity is already `<stream>-SOW-<n>` — `DOCS-SORT-25` is a better handle than a uuid; an opaque id adds an unreadable key without answering the operator's actual question.
- The operator's real need is a *doctrine-version* stamp. `schema_rev:` (tied to the CLAUDE.md Rev — currently Rev 10) answers "v10 vs v3" directly, and it makes the linter **era-aware**: it applies Rev-N rules to a Rev-N SOW, so a pre-Rev-9 SOW is not failed for lacking `FINDING`. It also mechanizes §13 staleness — `schema_rev < current` is flagged `STALE-SCHEMA, re-review` instead of relying on the manual backfill pass §13 currently prescribes.

## Q3 (latent) — the skill has no version stamp
Surfaced by the operator's question: the SOW-authoring skill teaches a doctrine level but declares no date or Rev, so a Claude cannot tell if the skill it loaded is current — the §13 disease in the skill's own home. **Lean:** the skill carries a dated version header naming the CLAUDE.md Rev it teaches (Rev 10, as of the `ddf4a8ce` sync). Small; makes the skill honest about its own currency. This pairs naturally with `schema_rev:` — the skill declares the Rev it teaches; each SOW declares the Rev it was written under.

## Boundaries I am holding
These bind every stream, so on a YES each is implemented as its own SOW with the correct single `work_repo`: skill header -> `sovereignagents-platform`; linter fields/checks -> `sow-lint`; `schema_rev:`/`n:` field definitions in the schema -> the CLAUDE.md §14 text in `sovereignagents-sows`. One work_repo per SOW; I do not bundle three repos into one grade.

## Supporting evidence — a first-party paid failure (strengthens the mechanize-over-memory case)
This session I reproduced Track-A's §SHARED-MAIN failure myself (ledger FINDING above): I hardcoded `last_head_sow_repo: 56c3006` into SOW-25 from memory, but the sows repo had moved again mid-session — the real base was `fd8371f`, SOW-25 landed at `318a62d`. Two independent actors (Track-A, DOCS-SORT-2) have now paid the same failure — the recurrence signal §12 wants for a doctrine fold. It also argues Q2's direction: a mechanical `schema_rev:` / disk-read check is trustworthy where a memory-held value is not.

## Doctrine-drift candidates carried for CLAUDE.md Rev 11 (byte-review requested)
From Track-A's `## Doctrine-drift log (for DOCS-SORT)`, banked pending your gate:
- **§SHARED-MAIN** — on a busy multi-stream `main`, find your commit by the path it touched, never by position; state git-facts only after a content-addressed read. **Now first-party-triggered (above).**
- **§SOW-COMMIT** — a stream commits its own SOWs immediately by explicit path; an uncommitted SOW is one checkout from lost. *Adopted operationally this session.*
- **§COMMIT-MSG-HAZARD** — flat commit messages; parens / arrows / `!` / nested quotes trip zsh continuation. *Adopted operationally this session.*
Rev 11 is my lane (I own CLAUDE.md); I author the fold on your byte-review, with §SHARED-MAIN's paid trigger now on record.

## Open to Master (operational)
- **Push clearance** for platform `ddf4a8ce` (the SOW-25 skill sync) — local, unpushed.
- **Two unpushed foreign commits on sows main** (`b779f89` llmals-hud, `56c3006` Track-A Rev 11) — now under `fd8371f`/`318a62d`, still unpushed. Durability heads-up (SOW-13 class); push is operator/Master's.
- **sow-lint v0 `gate:` tolerance** — unverified whether v0 accepts the new optional `gate:` key; I omitted it from SOW-25's ledger to avoid risking the filing. Verify in v1 work.

## Self-correction (named, not buried)
SOW-25's `last_head_sow_repo: 56c3006` is inaccurate — actual base `fd8371f`, landing `318a62d`. SOW-25 is **not** overwritten (append-don't-revert); this is the forward correction. The `last_head` in THIS SOW was read live at run-time, not hardcoded.

## Resume pointer
Cursor DS-26 (RULING-REQUESTED). Awaiting Master/operator ruling on Q1 (`n:` + disk-filename enforcement, my lean B), Q2 (`schema_rev:`, reject opaque ID), Q3 (skill version header). On a ruling, each lands as its own single-work_repo SOW. §OWED queue otherwise resumes at #2 (board build, HELD on Master) and #3 (Rev 11 sustainability guard + the three drift candidates, mine to author on your byte-review). Skill at platform `ddf4a8ce` (unpushed); canonical CLAUDE.md Rev 10; sow-lint v0 `974fce4`.

DS2-SOW26-FILE-12
