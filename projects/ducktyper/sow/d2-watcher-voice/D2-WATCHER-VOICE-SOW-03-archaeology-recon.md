---
sow: d2-watcher-voice
project: ducktyper
rev: c
n: 3
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: b
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 6d7535a
last_head_work_repo: 6d7535a
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'ASK 2 - dangling citation' projects/ducktyper/sow/d2-watcher-voice/D2-WATCHER-VOICE-SOW-01-gate-fix-and-freshen.md → hit at line 106"
    gate: "none — RECON finding, not a code gate; verified by direct citation re-grep, not make verify"
---

# RECON — d2-watcher-voice (ducktyper) chain archaeology (RULING-241)

**IMPORTANT VARIANT NOTE:** this stream is already board-visible (RESTING, CLOSEOUT at n:2) — it
is NOT dark. This RECON is a read-only archaeology pass filed as this chain's next numbered rev.
It does not change status, does not file a stub, and does not touch SOW-01 or SOW-02.

**Chain read: 2 files, both to EOF this session.** Both schema-era (`schema_rev: 16`), full
frontmatter, no `_legacy` pointer. `git log --diff-filter=A` on both files returns the SAME
commit (`9ea53bc`, the `projects/`-restructure mass-move) for both — a rename event, not a birth
signal; filename order (`SOW-01`, `SOW-02`) plus each file's own `supersedes:` field
(SOW-02 `supersedes: a` = SOW-01's `rev: a`) IS the true and only order here: SOW-01 then SOW-02.

**Inbox / diary.** `zeo --inbox d2-watcher-voice`: 0 open, 0 answered-by-ruling, 0 resolved, 0
by-supersession. This is misleading read literally — see 3e below: a ruling (`RULING-112`) DID
land and DID resolve both of this chain's asks, but it was filed under a *different* stream's
escalation (`d2#1`'s disposition SOW) and never cited back into a new d2-watcher-voice rev, so the
inbox tool (which reads this stream's own chain for `RULING-` citations) correctly reports zero —
the answer exists in the corpus but not in this chain's own text. `learnings/d2-watcher-voice/`
does not exist on disk (checked, absent) — no diary filed here either; nothing extracted below
rises to a new doctrine-candidate beyond what RULING-112 already ruled.

## 3a. DoD as first stated, and what the last rev claims

- First stated, SOW-01's own title (D2-WATCHER-VOICE-SOW-01-gate-fix-and-freshen.md:34): "the
  queue-step-5 gate bounce fixed, branch freshened, READY-FOR-MERGE." Concretized as two ledger
  claims (SOW-01:22-31): `gate-bounce-lint-errors-fixed-correctly` and
  `branch-freshened-onto-merged-trunk`, both `state: SHIPPED` with runnable checks.
- Last rev in this chain, SOW-02, claims the DoD fully discharged: "**DONE and AT REST**...
  every item is discharged and durable. There is no in-flight work, no open block" (SOW-02:32-33),
  closing with "**READY-FOR-MERGE, queue step 5, Master's action**" (SOW-02:88-89). SOW-02's own
  ledger claim `seat-complete-ready-for-merge` (SOW-02:22-26) checks the push state and the
  ahead/behind count, not the merge landing itself — the merge is explicitly Master's, not this
  seat's, to certify (SOW-02:35-36).
- External ground, found this session and outside this chain: `RULING-112` §2
  (projects/ducktyper/ruling/RULING-112-d2-was-reseated-not-abandoned.md:55-61) confirms the merge
  DID land, at `6786a1cc`, and is listed among seven certified merges in `MASTER-SOW-06` ledger 1
  (projects/ducktyper/sow/master/MASTER-SOW-06-seat-pause-handover.md:25, confirmed by grep: the
  merge line lists "d2-watcher-voice 6786a1cc"). Neither SOW-01 nor SOW-02 could state this — both
  predate the merge landing in their own text — but the DoD as stated by SOW-02 (READY-FOR-MERGE)
  is exactly what later lands.

## 3b. Ideas raised then dropped (grepped absent from every later rev)

- **DEP-LINT gate wiring.** SOW-01:92-93: "the DEP-LINT gate (053 s3) is NOT yet wired into this
  repo's `make verify` (grepped: absent)" — a boundary-compliance gap noted as doctrine-binding but
  not machine-enforced. Grepped for the next (and last) rev: `grep -n "DEP-LINT" D2-WATCHER-VOICE-
  SOW-02-closeout.md` → **NO MATCH**. Never revisited, confirmed, fixed, or explicitly dropped in
  this chain.
- **`package-lock.json` in-tree modification, deliberately unstaged.** SOW-01:130-132:
  "`package-lock.json` shows modified in-tree from `npm ci` and was deliberately never staged
  (pathspec discipline)." Grepped: `grep -n "package-lock" D2-WATCHER-VOICE-SOW-02-closeout.md` →
  **NO MATCH**. The state note (and whether that in-tree modification was ever resolved one way or
  the other) does not recur.
- **NOT dropped, flagging so it isn't re-flagged:** the chokidar watcher wrapper and
  `PostizScheduler` port, first named SOW-01:56-57, are carried forward explicitly into SOW-02:75-79
  ("deliberately NOT built... not in scope for this seat") — this is a tracked, restated
  non-scope-item across both revs, not a silent drop. It is later formally ruled **SHELVED** by
  `RULING-112` §3 (RULING-112:73-89), which adopts SOW-02 §F "verbatim as ruled reasoning." See 3e.

## 3c. Claims asserted without a check

- None found in this chain. Both ledgers (SOW-01:21-31, SOW-02:21-26) carry runnable `check:`
  commands for every `state: SHIPPED` claim (exit codes, `git rev-list` counts, gate names). Every
  prose completion claim in the body (e.g. "85 tests green incl the 33 postiz... at unchanged
  counts", SOW-01:25 / SOW-02:46-47) restates a figure that is itself named inside one of those
  checks, not asserted bare.

## 3d. Open questions answered in prose

- None found. `grep -n "?" D2-WATCHER-VOICE-SOW-01-gate-fix-and-freshen.md D2-WATCHER-VOICE-SOW-
  02-closeout.md` → zero hits in both files. This chain poses its two open items (ASK 1, ASK 2 —
  see 3e) as direct asks to Master, not as prose questions later answered inline.

## 3e. Blocked / held / deferred to a ruling, and whether a ruling landed

- **ASK 1 — commit-granularity fusion.** SOW-01 §F (SOW-01:96-105): commit `b8373f80` fuses two
  concerns (an `import type` conversion rode along with assertion removals); the seat's stated lean
  was "amend `b8373f80`'s message" over a `reset --soft` split, "Master rules." Carried forward,
  SOW-02 §D (SOW-02:61-64), noting the unpushed remedy was "no longer cheap" since the branch was
  by then pushed. **A ruling landed:** `RULING-112` §4 (RULING-112:91-101) rules ASK 1 **MOOT** —
  by the time the ruling was written, `b8373f80` was on trunk, and the remedy "would require
  rewriting a shared trunk, which this org does not do at any price." No split, no amendment
  occurred.
- **ASK 2 — dangling `RULING-057` citation.** SOW-01 §F (SOW-01:106-111): `RULING-058` §1 and its
  title cite `ducktyper/RULING-057` for the commit-by-pathspec rule; "No RULING-057 exists on
  disk... The rule actually lives in RULING-045." Carried forward, SOW-02 §D (SOW-02:65-67). **A
  ruling landed, in two parts:** `RULING-058` Amendment A7 first claimed (falsely, per RULING-112)
  that a fresh `RULING-057` had been filed and "the citation resolves there" — measured false by
  `RULING-112` §5 (RULING-112:111-134): "`RULING-057` has never existed." `RULING-112` §5 then
  minted `projects/ducktyper/ruling/RULING-057-tombstone.md` (`status: VOIDED`, read in full this
  session) rather than filling the integer, pointing the rule itself at `RULING-045` §3 and
  `RULING-072` — confirmed on disk, both exist
  (projects/ducktyper/ruling/RULING-045-guide-sweep-relieved.md:43,
  projects/ducktyper/ruling/RULING-072-index-contamination-and-pathspec-gate.md).
- **The reception receipt, SOW-02 §E (SOW-02:69-72):** "When the step-5 merge lands, this stream's
  next filing cites RULING-058 and the merge commit — that citation is the receipt... any future D2
  session or Master may do it." `RULING-112` §6 (RULING-112:150-162) explicitly takes this up
  itself rather than requiring a new d2-watcher-voice filing: "`d2-watcher-voice` is at `n:2`,
  `CLOSEOUT`, and owes nothing... §E assigned the receipt to whoever files next, and that is this
  ruling." This is why no rev between SOW-02 and this RECON exists — the chain's one outstanding
  obligation was discharged by an external document, by SOW-02's own stated permission, not by a
  filing inside this stream's own dir.
- **The unbuilt watcher remainder** (see 3b): explicitly **SHELVED**, not blocked, per `RULING-112`
  §3 (RULING-112:73-89), adopting SOW-02 §F verbatim: "a design nobody built in thirty days is a
  hypothesis about what was wanted, not a debt... If the operator wants a watcher, it is chartered
  fresh against the repo as it is."
- **Note on `RULING-112`'s own scope:** it binds `[d1, d2, d2-watcher-voice]` (RULING-112
  frontmatter `binds:`) and rules that `d2-watcher-voice` **IS** `d2`, re-seated after a gate bounce
  (RULING-112 §2, RULING-112:36-71) — the three commits `857ec556`/`bdccaba2`/`35f5b71b` orphaned in
  `sow/d2/`'s own chain are that re-seat's own branch rewrite, not lost work. That finding lives in
  `d2`'s chain, not this one, and is recorded here only because it is the reason this stream's
  asks were answered by a document this chain never cites.
