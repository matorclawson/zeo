---
sow: fx-6
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: sow-phase-fx-6-addendum-rev-c.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: d5330ef
last_head_work_repo: d5330ef
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'weight: number' projects/ducktyper/sow/fx-6/sow-phase-fx-6-addendum-rev-a.md → hit at line 46; grep -n weight projects/ducktyper/sow/fx-6/sow-phase-fx-6-addendum-rev-b.md → absent from the CompositionObstacle contract (§3.1), disposed at §10.1"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — fx-6 (`phase-fx-wide-visual-reflow` · `-6` Design Resolution & Composition Roadmap)

RULING-241 chain-archaeology program. This stream was DARK (pre-schema, invisible to `zeo --triage`,
confirmed `pre-schema ducktyper/fx-6 (3 files)` this session). Read all 3 files to EOF this session —
count matches disk. `zeo --inbox fx-6` returns 3 documents, 0 readable (pre-schema, not counted),
0 open/answered/resolved — no ruling-request machinery in this chain. No `learnings/fx-6/` dir exists.

## Birth order (genre-first, RULING-098 — these are SOWs: the body records a work-state, a design
resolution converging on a build authorization)

`git log --diff-filter=A --format='%h %ad %s' --date=short` returns the **same** commit,
`2995b5d 2026-06-16 "adding all the sows that were before there"`, for all three files — a bulk
historical import, not their true authoring order. **Filenames and git birth-commit timestamps both
fail to order this chain**; content is the only reliable order. Internal deltas prove it:
`sow-phase-fx-6-addendum-rev-b.md:4` opens "**Rev B delta (second external review...)**" and
`sow-phase-fx-6-addendum-rev-c.md:5` opens "**Rev C delta (implementer amendments A1–A5...)**" — each
explicitly describes itself as building on the previous letter. True order: **rev-a → rev-b → rev-c**.

**Filename/title mismatch (record, not fix — circle of control):** `sow-phase-fx-6-addendum-rev-c.md:1`
titles itself `(Rev B)` — the H1 was never updated when the Rev C delta was appended at line 5. The
file's own `rev-c` filename and its Rev-C-delta paragraph (line 5) are the ground truth; the H1 is stale
in the last-birthed file itself.

## 3a — The DoD as first stated, and what the last rev claims

First-stated DoD (`rev-a:3`): resolve §6 of the (untracked, external) parent SOW's open design
questions for `-6` after "two review rounds... and one operator doctrine statement," and supersede the
§6 proposal. Last rev's claim (`rev-c:177`): **"Build is GREEN-LIT on Rev C."** — the chain's own tail
is a build authorization, not a shipped-code claim; nothing in this dir records the build landing.

**External corroboration the design was actually built** (outside this stream's own dir, so recorded
here per §6a instrument doctrine rather than assumed):
- `projects/ducktyper/ruling/RULING-084-sparring-flags-closed.md:27` — "**fx-6 governs the SHIPPED
  surface.** Its s9.1 identifies the problem as point-feature label placement... That is
  `choosePlacement` as built."
- `_legacy/readme-cards/README-episode-visuals.md:96` — `src/composition/` ships
  `choosePlacement.ts`, `safeArea.ts`, `types.ts` in the live engine tree, matching `rev-c:44-70`'s
  module layout (`composition/types.ts`, `composition/choosePlacement.ts`).

So: the chain's own last word is a design green-light; the claim that it shipped is corroborated only
by two documents this fact-finder does not own (a ruling and a legacy readme card), never by a SOW
inside `fx-6/` itself. No SOW in this dir records the implementation, its commit, or its test result —
that gap is real regardless of the external corroboration.

## 3b — Ideas raised and dropped

**i. The dormant `weight` field on `CompositionObstacle` — raised rev-a, removed rev-b, stated why.**
Raised `sow-phase-fx-6-addendum-rev-a.md:46`: `weight: number; // soft: clearance penalty multiplier`,
described at `rev-a:51` as "dead weight today and that is deliberate (a second rewrite avoided for the
cost of one field)." Absent from `sow-phase-fx-6-addendum-rev-b.md`'s `CompositionObstacle` contract
(`rev-b:44-48`, `{rect, hard, label}` only) and absent from `rev-c:46-50` (same shape) — grepped both,
no `weight:` field in either. Reason stated at `rev-b:147` (§10.1): "a field whose only documentation
is 'ignore this' is permanent cognitive debt" — the chain's own §4 doctrine (reject cost-surface
machinery as premature) applied reflexively to its own §3.1. Recovery path stated: re-added in `-7`
"together with the first soft obstacle" (`rev-b:51`).

**ii. The §8 mirrored-shirt bug — instructed to file separately, no evidence it ever was.**
`sow-phase-fx-6-addendum-rev-a.md:118` (carried unchanged through rev-b/rev-c): "File as its own
one-line ticket; it will otherwise photobomb every reflow eyeball review." Grepped the corpus for
`mirrored shirt` / the mirrored-name-texture defect (`"boЯ"`) outside `fx-6/`: **zero hits** —
`grep -rli 'mirrored shirt' projects/ducktyper/` returns only the three fx-6 files themselves. Either
the ticket was filed somewhere this corpus doesn't reach (an external issue tracker) or it was never
filed. This fact-finder can only report the absence, not its cause.

**iii. §5/§7's `-7`/`-8` sequencing — named, never chartered in this corpus.** `rev-a:101-106`
(carried to `rev-c:116-121`) names `-7` (scene-visual obstacles, gated on a §7 recon), `-8` (codeblock
migration onto the chooser), and "multi-panel frames" as future work, each described as "named, not
built." No `fx-7` or `fx-8` stream dir exists anywhere under `projects/ducktyper/sow/` (checked via
`ls`), and no file in the corpus answers the §7 recon question ("where do scene-visual rects come
from?" — `rev-a:114`). §9.3/§9.4 (`rev-b:135-137`, carried to `rev-c`) name the specific algorithms for
those phases (maximal-empty-rectangle fallback, conflict-graph priority-greedy) — also unbuilt as far
as this corpus shows. These are not "dropped" in the sense of contradicted or reversed; they are
**named and stalled** — no later rev retracts them, but no later stream picks them up either.

**iv. The implementer's amendments A1–A5 that Rev C disposes of live in a sibling stream's dir, not
here.** `rev-c:163-177` (§11) resolves "amendments A1–A5" and "recon R1–R6" — the source document is
`projects/ducktyper/sow/speechbubble/reply-to-RevB-four-amendments.md` (confirmed: its own five
headers, `A1` at line 9 through `A5` at line 57, match rev-c's disposition order exactly). This is not
a dropped idea but a **traceability gap**: a reader who stays inside `fx-6/` cannot find the amendments
being disposed of; they are only legible by knowing to cross into `speechbubble/`.

## 3c — Claims asserted without a check

The chain is pre-schema — no frontmatter, no `ledger:`, and (correctly, per genre) no `SHIPPED` claims
bound to a commit anywhere in it. The closest thing to a completion claim is `rev-c:177`'s "Build is
GREEN-LIT on Rev C," which is an authorization, not a shipped-state assertion, and carries no check —
consistent with it being a design document, not a claim ledger. Recorded here per RULING-241 §2c
because it is the chain's terminal assertion and a future reader might mistake "GREEN-LIT" for
"shipped": it is not, on this chain's own bytes; only the RULING-084 / README-episode-visuals.md
cross-reference above establishes that.

## 3d — Open questions answered in prose

The reviewer's blocking questions from `speechbubble/reply-to-RevB-four-amendments.md` are answered
directly in `rev-c` §11, each a question-then-ruling pair:
- A1 (`reply:19`, "*Ask:* agree `@sa/core.Rect` is canonical?") → answered `rev-c:165` ("A1 — canonical
  `Rect`: ADOPTED... `@sa/core`'s `Rect`... is canonical").
- A2 (`reply:23` heading, the settled-vs-sampled-at-start rect question) → answered `rev-c:167` ("A2 —
  settled rect: ADOPTED, and the recon answered your sub-question").
- A3 (`reply:41`, "*Ask:* confirm the seam is 'dispatchers resolve rect → engine consumes rect'") →
  answered `rev-c:169` ("A3 — the resolution seam: ADOPTED AS BINDING").
- §7's own open question ("where do scene-visual rects come from?", `rev-a:114`) is **not** answered
  anywhere in this chain or corpus — see 3b.iii.

## 3e — Blocked / held / deferred to a ruling

Nothing in this chain was itself blocked or deferred to a ruling at authoring time — it resolves its
own open questions internally, rev over rev, ending GREEN-LIT. One item is deferred with an explicit,
binding trigger rather than to a future ruling: `rev-c:159` (§10.3) defers promoting `safeArea` to a
first-class input ("the first consumer that must *generate within* the safe region... at that moment,
promote `safeArea` to a first-class input and delete the helper") — a self-triggering deferral, not a
ruling-request; `zeo --inbox fx-6` confirms zero open/answered ruling traffic for this stream.
Separately, and discovered outside this chain: `RULING-084` (2026-07-24, project-scope) later engaged
with fx-6's §9 prior-art table on a different question (Cassowary vs. Kiwi) and ruled fx-6's own
disposition stands unretired ("`No `valid_to` is owed on fx-6's line because nothing retired it`" —
`RULING-084:42`) — this is not a ruling this chain requested; it is a later ruling that cites this
chain as settled ground, recorded here because it is direct evidence bearing on 3a's shipped-status
question.
