---
sow: notation-reconcile
project: ducktyper
rev: c
n: 3
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 2
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: bb1c6f0
last_head_work_repo: bb1c6f0
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'RETIRE-REDUNDANT' projects/ducktyper/sow/notation-reconcile/NOTATION-RECONCILE-SOW-02-two-lanes-reconciled.md → hit at line 184; grep -n 'RULING-080' projects/ducktyper/sow/notation-reconcile/*.md → NO hit in either chain file, confirming the ruling that granted this chain's own recommendation was never cited back into this chain"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — notation-reconcile (make sense of the two notation-narration lanes, and their disposition)

RULING-241 chain-archaeology program, RECON-ONLY tier-2 variant: this stream is already
board-visible (`zeo --locate notation-reconcile` → `n:2 rev:b status:FINDING`), not dark — it was
missed by every prior batch this session and picked up on a final board sweep. 2 files on disk,
read to EOF this session in git birth order — count matches disk (`ls
projects/ducktyper/sow/notation-reconcile/` → 2 entries). Birth order confirmed by
`git log --diff-filter=A --follow`: `NOTATION-RECONCILE-SOW-01-make-sense-of-two-lanes.md` at
`4fc42ce` (2026-07-13), `NOTATION-RECONCILE-SOW-02-two-lanes-reconciled.md` at `6abfa4e`
(2026-07-14) — filenames do not lie here, birth order matches numbering. `zeo --inbox
notation-reconcile` → "3 documents · 2 readable · 1 INVISIBLE (pre-schema)... 0 truly open · 0
answered-by-ruling · 0 resolved · 0 by-supersession" (the third, invisible document is the frozen
`_legacy/postmortem/` file, correctly outside the tool's SOW count). `learnings/notation-reconcile/`
(fleet-wide root) does not exist; a project-nested
`projects/ducktyper/learnings/notation-reconcile/2026-07-14-harvested.md` DOES exist — one entry,
`kind: gotcha` (diff-sign direction), already harvested from the `_legacy/postmortem/` file by
DOCS-SORT-5 (SOW-56) on 2026-07-14. Per this task's instruction, no new diary file is filed under
the fleet-wide root to avoid duplicating that existing entry (see close of this recon).

Also read: `_legacy/postmortem/NOTATION-RECONCILE-Postmortem-01-squash-absence-and-diff-sign.md`
(frozen, 2026-07-14) — it is this chain's own postmortem, explicitly naming `SOW-01 → SOW-02` as
its chain (`:3`), read as historical record only, not live doctrine. Also read outward, because
`zeo --inbox` under-reports this chain's ruling history (see 3e): `ruling/
MASTER-SOW-06-seat-pause-handover.md`, `projects/ducktyper/ruling/RULING-080-notation-lane-
disposed.md`, `projects/ducktyper/ruling/RULING-081-bubble-speaks.md`.

## 3a. DoD as first stated, and what the last rev claims

**First-stated DoD** (`NOTATION-RECONCILE-SOW-01-make-sense-of-two-lanes.md:33-35`, ledger claim
`two-notation-lanes-reconciled`, `state: PLANNED`; body §D at `:84-96`): produce a byte-grounded
FINDING stating (a) the RELATIONSHIP between phase-sp (merged) and held/ls-notation (unmerged) —
identical/delta/converged — with the file-diff proof, (b) what held/ls-notation UNIQUELY holds if
anything, (c) a DISPOSITION RECOMMENDATION for Master among three named options
(`retire-redundant` / `revive-the-delta` / `already-superseded-by-phase-sp`), and (d) whether the
"notation-narrator wiring gated on the MS lane" thread is still open.

**What the last rev (SOW-02) claims:** DoD fully met, all four sub-items answered byte-grounded.
The relationship is a squash-merge (`NOTATION-RECONCILE-SOW-02-two-lanes-reconciled.md:63-86`, §A);
held holds nothing unique (`:119-134`, §C); the recommendation is `RETIRE-REDUNDANT`, with the other
two named options explicitly rejected by name (`:184-197`, §F: "Not 'revive-the-delta'... Not
'already-superseded-by-phase-sp'"); the wiring thread is answered "Partly, but not as a blocker"
(`:159-173`, §E). Three ledger claims, each `state: FINDING` with a runnable git check
(`:35-50`). **But the chain's own LAST WORD about its own completeness is not "done" — it is
"awaiting":** §H (`:224-227`) reads "Awaiting Master's ruling on disposition (recommended:
retire-redundant) and Master's owed Rev2 correction to ls-notation SOW-01 §C." That wait ended
2026-07-23 (nine days after filing) per `RULING-080` (see 3e) — but no rev of this chain records
that the wait ended. As filed on disk today, this chain's own last claim about its status is stale
relative to ground truth by 24 days.

## 3b. Ideas raised in some rev, absent from every later rev — the dropped set

**Two of the four chains the charter directed reading are never cited in the FINDING.**
`NOTATION-RECONCILE-SOW-01-make-sense-of-two-lanes.md:61-69` (§B) directs reading four chains:
`sow/spokenform/`, `sow/llmals/`, `sow/LS-00/`, `sow/notation-text/`. SOW-02 cites `sow/spokenform/`
(`NOTATION-RECONCILE-SOW-02-two-lanes-reconciled.md:49,99`) and `sow/llmals/` rev-ag (`:113-115`),
but never `sow/LS-00/` or `sow/notation-text/` anywhere: `grep -n "LS-00\|notation-text"
projects/ducktyper/sow/notation-reconcile/NOTATION-RECONCILE-SOW-02-two-lanes-reconciled.md` →
no hit (exit 1). Whether those two chains were read-and-found-irrelevant or never opened is not
statable from the chain itself — only the citation's absence is a fact. Corroborating: RULING-080
independently discovered the `notation-text` lane on its own three weeks later, attributing
full-frame notation rendering to it (`projects/ducktyper/ruling/RULING-080-notation-lane-
disposed.md:49-52`, §2b) — a chain notation-reconcile's own FINDING never touches, suggesting the
drop was real, not merely uncited.

**The two rejected disposition options are not a drop** — `revive-the-delta` and
`already-superseded-by-phase-sp` are raised in SOW-01 (`:91-93`) and explicitly named and refuted
in SOW-02 (`:192-197`), so they are answered, not silently absent. Recorded here only to distinguish
from the genuine drop above.

## 3c. Claims asserted without a check

The chain's own ledger is well-instrumented (all three SOW-02 claims carry runnable git commands,
`:35-50`). The unchecked claim sits one layer out, at the RULING that granted this chain's
recommendation: `RULING-080-notation-lane-disposed.md:28-31` authorizes "the local
`held/ls-notation` ref and `origin/feat/ls-notation` may be retired at will... retirement is an
operator-paced act, not urgent" — a SHIPPED-shaped action (retire the branch) with no ledger claim,
no commit, and no check anywhere in this stream's own chain, in `RULING-080`, or (per the sibling
archaeology recon) in `ls-notation`'s own chain either: `LS-NOTATION-SOW-2-archaeology-recon.md:
101-108` finds `zeo --locate ls-notation` still reports `status:HELD` (confirmed live this session:
`zeo --locate ls-notation` → `latest LS-NOTATION-SOW-2-archaeology-recon.md n:2 rev:b
status:FINDING` — the underlying branch-disposition question was never re-stated as executed by
either chain). So: notation-reconcile's central deliverable — "safe to retire, nothing is lost" —
was granted by ruling but whether the retirement itself ever ran is unestablished by any document
this recon found.

Separately, SOW-02's third ledger claim (`:46-50`) asserts phase-sp's guard is "live-verified" by
citing another stream's already-filed claim (`sow/spokenform/SOW-phase-sp-spoken-form-rev-c-
stage1-close.md:11,18`) rather than re-running a check within this chain — a citation-of-a-claim,
not a fresh instrument. Reasonable for a cross-stream recon, but it means this chain's
"live-verified" language rests on trusting spokenform's own ledger, not on independent proof filed
here.

## 3d. Open questions answered in prose

- **The core puzzle** — `NOTATION-RECONCILE-SOW-01-make-sense-of-two-lanes.md:57-59`: "same files +
  same size + main has deriveMoments, BUT ls-notation's commits aren't patch-equivalent-present.
  Same content via a different lane? A small delta? Convergent evolution? That is the question." —
  answered in prose at `NOTATION-RECONCILE-SOW-02-two-lanes-reconciled.md:63-86` (§A): resolved to a
  single mechanism, squash-merge via `sovereignagents-platform@aaffb5cd`.
- **The wiring-gated-on-MS-lane question** — `NOTATION-RECONCILE-SOW-01-make-sense-of-two-
  lanes.md:94-96` (§D item 4) — answered in prose at
  `NOTATION-RECONCILE-SOW-02-two-lanes-reconciled.md:159-173` (§E): "Partly, but not as a
  blocker... the user-facing gate is closed, by a different implementation" (phase-sp's verbalizer),
  while the literal wiring task for ls-notation's own table remains "technically un-done"
  (`:169-170`) and reduced to an unchartered design question, not resolved as a task.

## 3e. Blocked/held/deferred items, and whether a ruling landed

- **The disposition recommendation itself** was deferred to Master by SOW-02's own closing words
  (`:224-227`, §H: "Awaiting Master's ruling on disposition... and Master's owed Rev2 correction to
  ls-notation SOW-01 §C"). **A ruling landed:** `RULING-080-notation-lane-disposed.md`, dated
  2026-07-23, `requested_by:` this exact file (`:8`, `requested_by:
  ducktyper/sow/notation-reconcile/NOTATION-RECONCILE-SOW-02-two-lanes-reconciled.md`), `binds:
  [notation-reconcile, ls-notation, sb, ep01, master]` (`:13`). §1 (`:23-24`) grants the
  recommendation "in full... GRANTED (owed since 2026-07-14)" and §1 (`:32-40`) records the owed
  SOW-01 §C correction "by statement" rather than a Rev2 (`:102-103`, "nothing owed").
- **This chain never cites the ruling that answered it.** `grep -n "RULING-080"
  projects/ducktyper/sow/notation-reconcile/*.md` → no hit in either file (exit 1). `zeo --inbox
  notation-reconcile` (run live this session) reports "0 answered-by-ruling" despite `RULING-080`
  being this chain's own `requested_by:` target and naming `notation-reconcile` in `binds:` — the
  tool's cross-index and the ruling's own text disagree, and this chain's on-disk status (`n:2
  rev:b status:FINDING`, dated 2026-07-14) has never been updated to reflect that its own request
  was granted 2026-07-23. A fleet-level summary line does note the outcome informally —
  `ruling/MASTER-SOW-06-seat-pause-handover.md:63`: "notation-reconcile, ls-notation
  (retired-redundant at RULING-080)" under a "CLOSED" heading — but that is a Master handover
  digest, not a rev filed in this stream's own dir, and does not change what `zeo --locate` or
  `zeo --inbox` report for this stream.
- **The table-wiring design question** (RULING-080 §2, `:57-61`: "STANDING from notation-reconcile
  §E, unchanged by this ruling... Not chartered here") remains unchartered as of this pass: `grep
  -rln "speakMath\|narrateNotation" ruling/ projects/*/ruling/` → only `RULING-080` and
  `RULING-081-bubble-speaks.md`, and `RULING-081`'s one mention (`:49`) restates RULING-080's
  finding as background for its own (different) bubble-rendering fork rather than resolving the
  wiring question. No ruling or SOW chartered work against it.
- **Whether `held/ls-notation` / `origin/feat/ls-notation` were actually retired** is unresolved —
  see 3c above; `RULING-080` authorized but did not execute or ledger the retirement, and neither
  this chain nor `ls-notation`'s own chain records it as done.

No diary entry is filed by this recon. The one doctrine-shaped lesson this chain produced (the
diff-stat sign-direction gotcha, §G/`_legacy/postmortem/` Lesson 2) was already harvested to
`projects/ducktyper/learnings/notation-reconcile/2026-07-14-harvested.md` by DOCS-SORT-5 on
2026-07-14 — filing a second entry at the fleet-wide `learnings/notation-reconcile/` root for the
same ground would duplicate it, not add to it, and this task's instructions direct filing only on a
genuine new doctrine-candidate. The one new fact this recon surfaces — a chain whose own
`requested_by:`-cited ruling granted its recommendation but was never cited back into the chain —
is a tooling/process gap (3e), not a craft lesson with its own ground distinct from what
`ls-notation`'s sibling archaeology recon already names identically for the cross-index mismatch
(`LS-NOTATION-SOW-2-archaeology-recon.md:143-148`); recording it twice in prose here is sufficient
without a duplicate diary entry.

NOTATION-RECONCILE-SOW-03-archaeology-recon
