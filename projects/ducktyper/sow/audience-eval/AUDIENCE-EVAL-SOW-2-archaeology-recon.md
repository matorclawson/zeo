---
sow: audience-eval
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: AUDIENCE-EVAL-SOW-01-synthetic-panel-design-memo.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
last_head_sow_repo: 6d7535a
last_head_work_repo: 65e5f31
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'OPERATOR-TUNABLE legibility budgets' /Users/rodbot/code/zeroemployeeorg/ducktyper/packages/episode-visuals/src/codeblocks/densityReport.ts → hit at line 13"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — audience-eval (`AUDIENCE-EVAL-SOW-01` — synthetic panel design memo)

RULING-241 chain-archaeology program, RECON-ONLY variant: this stream is **already board-visible**
(`zeo --locate audience-eval` → `latest AUDIENCE-EVAL-SOW-01... n:1 rev:a status:HELD`). No stub is
filed and `status: HELD` on SOW-01 is not touched by this recon — this file is a new, additive rev
in the chain, recording what the chain contains.

## Chain census (RULING-241 method step 1)
1 file: `AUDIENCE-EVAL-SOW-01-synthetic-panel-design-memo.md`, 122 lines, read to EOF this session.
N=1, no truncation. Birth order: the only path-touching commit under the current
`projects/ducktyper/sow/audience-eval/` location is `9ea53bc` (2026-08-02, the `projects/`
restructure move) — that is not authorship. `git log --follow` on the file surfaces the true birth:
`dd6b239 2026-07-24` ("...the audience eval design memo recording the operator synthetic panel
proposal the per beat retention sharpening and the fences with ollama already built"). Note: the
frontmatter's own `created: 2026-07-23` (`SOW-01:7`) is one day earlier than the git birth commit's
date (2026-07-24) — a minor, non-blocking discrepancy, recorded not resolved.

`zeo --inbox audience-eval` (run this session): 1 document, all readable, **0 open · 0
answered-by-ruling · 0 resolved · 0 by-supersession**. No `learnings/audience-eval/` dir exists
(`ls learnings/audience-eval/` → `No such file or directory`).

## 3a — The DoD as first stated, and what the last rev claims
This is a single-rev chain: the first-stated DoD and the last rev's claim are the same text, since
no second rev exists yet. `SOW-01:32-35` states the document's own frame: *"AUDIENCE-EVAL - the
synthetic panel, and why per-beat retention is the real target... Status: HELD (design memo,
operator proposal + this seat's recon). Nothing built."* The resume pointer (`SOW-01:107-111`)
restates the same terminal claim: *"Nothing built, nothing chartered. On the operator's word this
becomes a charter whose first act is the corpus read in s F, then the s E data act, then a
consistency-only panel."* `held_on` (`SOW-01:12`) gives the reason directly: *"the operator's word.
A design memo capturing an operator proposal plus this seat's recon and fences... Nothing built,
nothing chartered."* So the DoD-as-stated is not "ship X" — it is "record the proposal and the
fences so a future stream can build from bytes," and the chain's own last word confirms that
narrower DoD was met (the memo exists, is filed, and nothing beyond recording was ever claimed
done).

## 3b — Ideas raised and dropped
**Vacuous for this chain as filed.** N=1: there is no second rev to grep a carry-forward against,
so the method's "raised in rev X, absent from rev X+1 and every later rev" test has no later rev to
run against — this is not a skipped step, it is a correctly-empty one. Internal cross-check (does
the resume pointer, `SOW-01:107-111`, actually carry forward everything raised earlier in the same
document): the ledger's second claim (scene optimizer not in code, `SOW-01:27-30`) is explicitly
restated in the resume instruction ("the corpus read in s F"); section E's data-collection act is
restated ("the s E data act"); section C's fences are implicitly carried via "then a
consistency-only panel" (fence 1, `SOW-01:62-66`, is what makes a panel "consistency-only"). No
internal idea in `SOW-01` is raised and then absent from its own closing section.

## 3c — Claims asserted without a check
**Within the ledger: none.** Both ledger claims carry runnable checks and both re-verify true this
session:
- `SOW-01:23-26` (ollama provider + two cost surfaces exist) — re-checked: `ls
  /Users/rodbot/code/zeroemployeeorg/ducktyper/packages/llm/src/providers/ollama.ts` and its
  `test/ollama.test.ts`, `providers/index.ts`, `packages/llm/src/types.ts` all present;
  `packages/episode-visuals/src/codeblocks/densityReport.ts:13` still reads `// ---- OPERATOR-TUNABLE
  legibility budgets (taste defaults, NOT asserted truth) --------------------`; `pacingReport.ts`
  present beside it. Claim holds, unchanged, three weeks later.
- `SOW-01:27-30` (scene optimizer not in code, only in the SOW corpus) — re-checked: `grep -rn
  "costFunction|optimizer|optimise|optimize" --include=*.ts packages/` in the ducktyper work_repo
  today returns only `dynamics/attractors`, `voice/translator`, and the `narrate-code`/
  `code-narrator` family (`optimizeForVoice` — a voice-delivery reshaping pass, not a scene cost
  function) — no scene-optimizer package exists today either. Claim holds.

**Outside the ledger, in prose (not completion claims, but unverified assertions worth recording):**
Section D's *"Only L3 has a real ground-truth signal available today"* (`SOW-01:86-87`) is a
design-opinion assertion carrying no check, ledger entry, or citation of its own — it is presented
as architecture rather than as a claim, so it does not fail the keystone rule, but a reader should
not mistake it for verified fact.

## 3d — Open questions answered in prose
None. `grep -n '?' AUDIENCE-EVAL-SOW-01-synthetic-panel-design-memo.md` → zero hits. The document
is a design memo (proposal + recon + fences), not a question-raising draft — it poses nothing that
a later rev could be seen answering.

## 3e — Blocked / held / deferred to a ruling
The whole chain is `status: HELD` on a single ground: **the operator's word** (`SOW-01:12,
held_on`), not a ruling-wait — `zeo --inbox audience-eval` confirms 0 open and 0
answered-by-ruling, consistent with no formal ruling-request ever having been filed from this
stream. The four rulings the memo cites (`RULING-082`, `RULING-024`, `RULING-053`/`062`,
`SOW-01:65,74,91,110-111`) are pre-existing, already-landed doctrine used as grounding for the
design, not open requests — confirmed present at `projects/ducktyper/ruling/RULING-082-episode-
cache-tracked.md`, `RULING-024-fail-closed-linter-and-hook-sequencing.md`,
`RULING-053-engine-split-phase-0.md`, `RULING-062-moat-restatement-and-three-entity-separation.md`.
`RULING-082`'s cited content is directly confirmed: `.episode-cache/` is tracked/committed
(`RULING-082...md:18,24`), matching the memo's claim that retention data would land in an
already-tracked location.

**The load-bearing deferred item, checked live and found not yet acted on.** Section E
(`SOW-01:89-94`) names what it calls "the cheapest first act, and it is not a build": *"From the
next published episode onward, save YouTube's retention CSV next to that episode's IR in
`.episode-cache/`... That is a two-minute manual act per episode that costs nothing and cannot be
recovered retroactively... The dataset is the bottleneck, not the model."* This session,
`/Users/rodbot/code/zeroemployeeorg/ducktyper/.episode-cache/` was listed in full: it holds
`*.ir.json`, `*.actions.json`, and `*.props.json` files (one real episode, `001-memory-
architecture`, plus a run of `9xx-fixture-*` coverage fixtures) — `find . -iname '*retention*'`
across the work_repo returns zero hits, and no file in `.episode-cache/` carries a CSV extension or
a name suggesting retention data. 23 days after this memo was filed (2026-07-24 birth → today
2026-08-16), the one-time, low-cost, "cannot be recovered retroactively" act it names has not
started. This is a live, checkable fact about the chain's own stated bottleneck, not an inference —
recorded here as observed, not diagnosed or escalated (outside this fact-finder's circle of
control; whether/when to act on it is Master's or the operator's call, not this recon's).
