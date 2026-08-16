---
sow: ls-notation
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 1
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 6d7535a
last_head_work_repo: 6d7535a
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'LS-12c visual-intent' projects/ducktyper/sow/ls-notation/LS-NOTATION-SOW-01-held-disposition.md → hit at lines 28,59; grep -rn 'LS-12c' projects/ducktyper/sow/notation-reconcile/ projects/ducktyper/ruling/RULING-080-notation-lane-disposed.md → no hit, confirming Gate 2 was never carried into the reconciliation/ruling record"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — ls-notation (LS notation-narrator: LaTeX→speech table + deriveMoments held-disposition)

RULING-241 chain-archaeology program, RECON-ONLY variant: this stream is already board-visible
(`zeo --locate ls-notation` → `n:1 rev:a status:HELD`), not dark. 1 file on disk, read to EOF this
session — count matches disk (`ls projects/ducktyper/sow/ls-notation/` → 1 entry,
`LS-NOTATION-SOW-01-held-disposition.md`). `zeo --inbox ls-notation` → "1 documents, all readable;
0 truly open · 0 answered-by-ruling · 0 resolved · 0 by-supersession". No `learnings/ls-notation/`
dir exists (checked via `find`/`ls`).

Because the in-chain record is a single file, this recon reads outward to the two documents that
actually adjudicate SOW-01's claims — `sow/notation-reconcile/` (2 files) and
`ruling/RULING-080-notation-lane-disposed.md` — since `zeo --inbox` reports 0 answered-by-ruling
for this stream despite a ruling (`RULING-080`) explicitly `binds: [... ls-notation ...]` and
explicitly correcting SOW-01 by name. That gap between the inbox tool's accounting and the ruling's
own text is recorded in 3e, not resolved.

## 3a. DoD as first stated, and what the (only, hence "last") rev claims

**First-stated DoD** (`LS-NOTATION-SOW-01-held-disposition.md:75-83`, section D "Disposition
(ruled)"): PRESERVE + rename `feat/ls-notation` → `held/ls-notation` (local and origin), do NOT
delete because it is "the sole custodian" (`:31` ledger claim), record the hold reason, and on
resume trigger (MS lane picks up notation-narrator wiring, OR Master charters a revival stream)
re-integrate onto current main. `status: HELD` (`:10`), never amended within this chain.

**What the only/last rev claims** is identical to the first-stated DoD — this chain has no second
rev of its own. But the DoD's central premise is FALSIFIED by an external, cited ruling:
`RULING-080-notation-lane-disposed.md:23-24` — "`held/ls-notation` holds NOTHING unique. The
notation engine reached origin/main via the squash `sovereignagents-platform@aaffb5cd`... the
three-file diff against main is EMPTY" — and `:32-34` — "THE CORRECTION THIS SEAT OWED, RECORDED:
ls-notation SOW-01 §C asserted 'aaffb5cd unreachable, the work survives ONLY on this branch.'
FALSIFIED." Master's ruling states the correction is recorded **by statement in the ruling text**,
not by a new ls-notation rev: `RULING-080:102-103` — "ls-notation: SOW-01 §C is corrected here by
statement; nothing owed." So the chain's own last (only) word is the falsified premise; the
correction lives one hop away, in a ruling that names but does not amend this chain.

## 3b. Ideas raised in some rev, absent from every later rev — the dropped set

**LS-12c visual-intent render (Gate 2 of the hold) — dropped without disposition.**
`LS-NOTATION-SOW-01-held-disposition.md:59-60`: "LS-12c visual-intent render - gated on the
scene-engine returning its stage-able vocabulary; then LS designs the visual-intent staging on the
deriveMoments lowering." This gate is inherited from `llmals/SOW-phase-ls-llm-language-server-rev-ag.md:25`
(same wording, same trigger, part of a 3-row gated-task table at `:22-26`). Grep for the key phrase
across every document that subsequently adjudicated this stream: `grep -rn "LS-12c"
projects/ducktyper/sow/notation-reconcile/ → no hit`; `grep -n "LS-12c"
projects/ducktyper/ruling/RULING-080-notation-lane-disposed.md → no hit`. RULING-080 §2 maps
"THREE surfaces" of notation-narration (voice, full-frame, speech-bubble — `:42-61`) and explicitly
states the notation-reconcile findings "unchanged by this ruling" at `:57-61`, but neither §2's
three-surface map nor any other section names LS-12c, the scene-engine vocabulary, or visual-intent
staging. The gate is not resolved, not re-gated, not carried forward — it is simply absent from
every document downstream of `llmals rev-ag`. Whether it is still real (the scene-engine recon it
was gated on may itself have shipped or stalled) is unestablished by this chain; it is a genuine
orphan, not a resolved thread.

**Notation-narrator wiring (Gate 1 of the hold) — carried forward, then reduced in scope, not
completed.** `LS-NOTATION-SOW-01-held-disposition.md:56-58` states the gate as "the wiring into
materialize/compile (materializer 05.4 + compiler audioSource)... HELD on: the MS lane picking up
the wiring." `notation-reconcile/NOTATION-RECONCILE-SOW-02-two-lanes-reconciled.md:165-170` greps
for the wiring and finds none: "speakMath/narrateNotation... has NO pipeline consumer found —
`grep` of `notation-speech`/those symbols across `episode-materializer`, `episode-compiler`, `core`
returns nothing outside `narrative-author`'s own src/tests. So the literal 'wire the table into
materializer 05.4 + compiler audioSource' task is technically un-done." Cross-check: the
materializer-split stream (the MS lane) already closed out
(`zeo --locate materializer-split` → `n:2 status:CLOSEOUT`) and `grep -rln "notation"
projects/ducktyper/sow/materializer-split/` → no hit — the MS lane never picked this task up.
`RULING-080:57-61` records it as "STANDING from notation-reconcile §E, unchanged by this ruling"
and "Not chartered here" — the gate is acknowledged as unresolved but explicitly deferred rather
than assigned to anyone.

## 3c. Claims asserted without a check

Within this chain's own ledger, the one claim (`LS-NOTATION-SOW-01-held-disposition.md:31-35`) DOES
carry a runnable check (`git branch -a --contains 376d05de`, etc.) — not a bare assertion. The
unchecked claim is the disposition itself, one hop downstream: `RULING-080:28-31` authorizes
"the local `held/ls-notation` ref and `origin/feat/ls-notation` may be retired at will... retirement
is an operator-paced act, not urgent" — a SHIPPED-shaped action (retire the branch) with no ledger
claim, no commit, and no check anywhere in this stream's chain, `notation-reconcile`'s chain, or
`RULING-080` confirming whether the retirement was ever executed. `zeo --locate ls-notation` still
reports `status:HELD` (not retired, not closed) as of this session, so either the retirement was
never done or was done without being recorded against this stream — either way, "retired" is an
authorized-but-unverified state, not a checked one.

## 3d. Open questions answered in prose

`notation-reconcile/NOTATION-RECONCILE-SOW-01-make-sense-of-two-lanes.md:94-96` (question, §D item
4): "Whether the 'notation-narrator wiring gated on the MS lane' (held/ls-notation SOW-01 §B) is
STILL a real open thread or was resolved by phase-sp's merge (the 05.55 guard suggests phase-sp
handled the Rime-TTS-raw-notation problem - confirm)." Answered in prose at
`NOTATION-RECONCILE-SOW-02-two-lanes-reconciled.md:159-173` (§E): "Partly, but not as a blocker...
the LaTeX→speech table... is present + exported... but has NO pipeline consumer found... But the
problem that task targeted — raw notation reaching Rime TTS — is already solved on main by
phase-sp's verbalizer + `05.55` guard... So the *user-facing gate is closed*, by a different
implementation." No runnable gate/check accompanies this prose answer beyond the grep already cited
in 3b; it is a design-question answer, not a ledgered claim.

## 3e. Blocked/held/deferred items, and whether a ruling landed

- **The branch custody question** (is `held/ls-notation` the sole custodian, per SOW-01 §D) was
  deferred to `notation-reconcile` (charter at `NOTATION-RECONCILE-SOW-01:20-31`) and answered by
  `NOTATION-RECONCILE-SOW-02` (FINDING, `:182-197`, recommendation RETIRE-REDUNDANT). **A ruling
  landed:** `RULING-080-notation-lane-disposed.md:23-24`, "RETIRE-REDUNDANT, GRANTED (owed since
  2026-07-14)." `RULING-080` is dated 2026-07-23 — nine days after the FINDING it grants, per its
  own title line (`:3`, "disposed after nine days").
- **The SOW-01 §C correction** ("feat/54-arxiv is GONE... aaffb5cd unreachable") was flagged as
  owed by `notation-reconcile/NOTATION-RECONCILE-SOW-01-make-sense-of-two-lanes.md:101-103` ("Corrects
  held/ls-notation SOW-01's stale ref if found... flag it for the Rev2 correction Master owns").
  **A ruling landed and recorded the correction directly**, in place of a Rev2 to this chain:
  `RULING-080:32-40` and `:102-103` ("nothing owed").
- **The MS-lane wiring gate** (Gate 1, 3b above) — deferred, never picked up by the MS lane
  (materializer-split closed without touching notation), and `RULING-080:57-61` explicitly leaves it
  "Not chartered here," reducing it to an optional design question against main's existing code
  rather than a blocking gate.
- **LS-12c / visual-intent (Gate 2, 3b above)** — no ruling addresses it at all; it is not merely
  unresolved, it is undiscussed past `llmals rev-ag`. Not answered, not deferred-with-a-name, just
  absent.
- **The board-visibility gap.** `zeo --inbox ls-notation` reports "0 answered-by-ruling" even though
  `RULING-080` names this stream in its `binds:` frontmatter field (`RULING-080-notation-lane-disposed.md:13`,
  `binds: [notation-reconcile, ls-notation, sb, ep01, master]`) and corrects it by name in the body.
  Likewise `zeo --inbox notation-reconcile` reports "0 answered-by-ruling" despite being the
  ruling's own `requested_by:` (`RULING-080:8`). This is a fact about the tooling's cross-index, not
  about the doctrine content — recorded here, not diagnosed or fixed (out of this recon's scope).

LS-NOTATION-SOW-2-archaeology-recon
