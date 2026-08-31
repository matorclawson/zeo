---
brief: ducktyper-principal-current-stream-program
n: 02
slug: current-stream-algorithmic-disposition
project: ducktyper
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: ACTIVE
prepared_by: 'Principal (DuckTyper), current binding seated 2026-08-31'
provenance: 'Authored from a fresh origin/main board snapshot at 0655af4ff1e48e4a2801b253dd11097a15ebef23, then reconciled through origin/main at 83ca86b1edad20cf7e02d87f1c4b173e3d0fd91f using live GitHub and trusted-remote probes and the cited chain tails. This is a nonbinding Principal working brief; decisions extracted from it travel as separately linted envelopes.'
---

# Principal brief: algorithmic disposition of the current DuckTyper board

## 1. Executive recommendation

Do not dispatch the board as a flat list of four `PROGRESS` rows. The board is
mixing four different kinds of state:

1. work that is technically authorized and ready for a bounded execution
   packet;
2. work waiting on Operator-supplied visual assets or eyes;
3. old progress tails whose source branch or exact commit is no longer durable;
   and
4. work prohibited by a newer production-gate ruling even though its old tail
   still says `PROGRESS`.

Run two constrained lanes and one hygiene pass:

- **Safety-unblock lane:** clear the three recorded D5-P1 prerequisites, then
  execute exactly D5-P1 under SOW-44 and RULING-400. Its active window is open,
  but SOW-45 blocks execution on the production Remotion browser decision and
  canonical-checkout index disposition, while SOW-46 holds evidence durability
  on two named destinations. Clearing these gates authorizes no P2 or
  production advancement.
- **Cadence lane:** reconstruct `comic-slides-release` from current main and
  current artifacts, then make at most the one still-observable Rasa-mark scale
  correction and produce one complete carousel evidence packet for Operator
  eyes. Its old branch is absent, so this is reconstruction, not continuation.
- **Board-currency pass:** close the already-adopted Sparring handover, mark the
  2026-08-18 Master handover historical, and replace stale `PROGRESS` tails with
  honest HELD, RECON, or CLOSEOUT successors. This pass changes no product code.

Everything Episode-004-shaped remains held behind the RULING-383/RULING-397
sequence. When that gate eventually opens, the two Episode 004 regression
chains must feed one materialized IR and one final mux, with separate ledgers
but no duplicate production renders or duplicate Operator review.

This ordering optimizes the governing metric: sustainable daily publication.
It advances one reusable safety mechanism while preserving a small independent
content-delivery path and minimizing Operator review batches.

## 2. Evidence boundary and corrections to the board

The board snapshot was generated from a temporary archive of fetched
`origin/main@0655af4ff1e48e4a2801b253dd11097a15ebef23`, then its moving facts were
reconciled through
`origin/main@83ca86b1edad20cf7e02d87f1c4b173e3d0fd91f`. The live board CLI in the
working checkout crashes because it attempts to read a `.git/worktrees/*.md`
directory as a Markdown file. The archive removes that malformed metadata input
without changing corpus bytes.

The status label is therefore treated as one input, never the decision. Moving
facts were rechecked independently:

- DuckTyper main is
  `5bf36ac204880237426de6ecf52be8637cb9df60`.
- PR #145 and PR #146 are merged; the incoming DuckTyper Sparring filed
  `projects/ducktyper/ruling/SPARRING-ADOPTION-RECEIPT-DUCKTYPER-2026-08-31.md`.
- D5-P1 is bounded by
  `llmals-shared-episode-world-bubble-contract-SOW-44-d5p1-scope-binding-resting-successor-2026-08-31.md`.
- D5-P1's active window is open, but SOW-45 records two execution blockers: the
  exact production Remotion browser is absent, and the canonical bare checkout
  contains an unrelated 491-file staged index that this program must not touch.
- SOW-46 holds the two D5 evidence roots in volatile storage until two distinct
  durable destination paths are named and the copy is independently verified.
- The Sparring structural-literals ruling now requires every P1-and-later
  expected domain count to come from the blind contract, never from an inline
  literal, with mismatch injection and a passing control.
- Only the old Episode 004 branch remains under its original remote name. The
  comic-release and Rasa-regression branch names are absent. Rasa evidence is
  preserved under
  `archive/rescue/rasa-episode-release-regression-20260824` at
  `5dcf0dee4d6e1653a0a1dee0c974878db5f3071d`; it is evidence to reconcile, not
  a head to merge.
- `covers` and `repo-split` report SHIPPED, but the covers chain still names a
  live-orchestrator follow-on and an unrun Operator preference session.
  Therefore ProfRod’s later visual-surface gate is not inferred complete.

## 3. The scheduling algorithm

### 3.1 Stream state vector

For each stream `s`, compute:

```text
X(s) = (A, F, R, D, E, H, C, V, M)
```

Where:

| Field | Meaning | Fail-closed test |
|---|---|---|
| `A` | authority current | latest tail is consistent with later rulings and Principal decisions |
| `F` | facts current | heads, PRs, artifacts and Operator verdicts re-read now |
| `R` | remote durability | exact work is reachable from a trusted live remote ref |
| `D` | dependencies closed | every predecessor gate has an accepted receipt |
| `E` | executable packet | next act has a bounded scope, falsifier and acceptance check |
| `H` | human checkpoint | credentials, canonical art, eyes or ears are still required |
| `C` | resource conflict | action contends with a higher-priority production use of `matormini` |
| `V` | cadence value | estimated repeatable Operator minutes removed per issue |
| `M` | manual review cost | estimated new Operator minutes required for this packet |

Execution readiness is conjunctive, not a weighted guess:

```text
READY(s) = A ∧ F ∧ R ∧ D ∧ E ∧ ¬H ∧ ¬C
```

A false predicate determines the state:

| First false predicate | Classification | Allowed next act |
|---|---|---|
| `A` | `AUTHORITY-HELD` | file a current successor; no implementation |
| `F` | `RECON-REQUIRED` | reproduce the live defect or close it |
| `R` | `RECOVERY-REQUIRED` | inventory surviving bytes; never merge an old head blindly |
| `D` | `DEPENDENCY-HELD` | work only the named predecessor |
| `E` | `PACKET-UNDEFINED` | define falsifier, scope and check before dispatch |
| `H` | `OPERATOR-CHECKPOINT` | present one compact decision or review packet |
| `C` | `RESOURCE-QUEUED` | yield the renderer to production and resume later |

### 3.2 Priority rule

Among READY streams, order lexicographically:

1. removes a safety or correctness blocker from the publication pipeline;
2. reduces repeatable per-issue Operator work;
3. produces a complete publishable artifact rather than an intermediate;
4. has the lowest expected Operator review cost `M`;
5. has the smallest verified resume cost;
6. preserves optionality and introduces no new dependency.

This deliberately prevents a large infrastructure program from starving a
small content packet, while also preventing a visually attractive packet from
bypassing a safety gate.

### 3.3 Shared render-host scheduler

`matormini` is a single constrained machine resource. Use a non-preemptive
queue with production priority:

```text
operator production render > accepted content evidence render
  > D5 diagnostic Chromium run > speculative benchmark
```

No D5 diagnostic run may interrupt an Operator production session. D5-P1 may
prepare source, fixtures and receipts off the render lane, then acquire one
bounded diagnostic window. All artifacts are content-addressed; a resource
wait never licenses overwriting the previous packet.

## 4. Current stream disposition matrix

| Stream | Board tail | Reconciled class | Principal approach |
|---|---|---|---|
| `llmals-shared-episode-world-bubble-contract` | SOW-46 `HELD` after SOW-45 `BLOCKED` | EXTERNAL-PREREQUISITE-HELD | Do not dispatch: first settle the production-browser command, quarantine/dispose the 491-file staged index, and name two durable evidence destinations; then D5-P1 only, Sparring review, no P2 |
| `comic-slides-release` | SOW-4 `PROGRESS` | RECON + RECOVERY | Reconstruct from current main/media; prove phone-scale defect persists; one scale-only correction; complete 10-slide packet |
| `comic-slides-bubbles` | SOW-36 `PROGRESS` | OPERATOR-CHECKPOINT + RECOVERY | Obtain/designate two canonical lockup SVGs; then reconstruct descriptor delta on current main and run 5×2 grid |
| `episode-004-final-integration` | SOW-5 `PROGRESS` | AUTHORITY-HELD | File HELD successor citing RULING-383/397/400; preserve acceptance tests; no render |
| `rasa-episode-release-regression` | SOW-3 `PROGRESS` | AUTHORITY-HELD + RECOVERY | Preserve archive as evidence; after gate, reproduce music/mouth/URL failures on current main before any delta |
| `profrod-site` | SOW-4 `HELD` | DEPENDENCY-HELD | Re-evaluate covers-eyes/full-episode predicates; then decide outro dialect versus separate surface with Operator examples |
| `session-handover-2026-08-31-sparring-swap` | SOW-1 `HANDOVER` | ADMIN-CLOSEOUT | File CLOSEOUT citing the integrated adoption receipt; no product dispatch |
| `master` | SOW-101 `HANDOVER` from 2026-08-18 | ADMIN-STALE | Mark historical/superseded; never recover its old uncommitted work from prose alone |

## 5. Dependency graph

```text
production Remotion browser decision
  + canonical-checkout staged-index disposition
  + two durable evidence destinations and verified copies
  -> D5-P1
  -> Sparring exact-byte acceptance
  -> separate Principal decision for P2, if earned
  -> D5-P2 -> Sparring
  -> separate Principal decision for P3, if earned
  -> D5-P3 -> Sparring
  -> reviewed baseline/runtime ruling
  -> RULING-383 readiness and containment repair
  -> fresh Fixture 994 packet -> Operator eyes/ears
  -> one coherent Episode 004 correction packet
       -> final mux/contact sheet/waveform/mouth/URL evidence
       -> Operator eyes/ears

canonical lockup SVG pair
  -> comic-slides-bubbles descriptor reconstruction
  -> five covers × two brands
  -> phone/logo/pair gates -> Operator eyes

current-main carousel reconstruction
  -> one Rasa-mark scale decision
  -> complete carousel packet -> Operator eyes

covers preference/eyes + accepted full episode + repo split
  -> ProfRod chrome/outro design fork
  -> bounded visual alternatives -> Operator eyes
```

The graph forbids two shortcuts: D5-P0 acceptance does not imply P2, and a
source-level Episode 004 fix does not imply a release-ready mux.

## 6. Bounded work packets

### Packet A — D5-P1 renderer-grounded support observation

Authority: SOW-44 and RULING-400 §4.2.

Preconditions: SOW-45's production-browser and staged-index blockers are
closed; SOW-46's evidence roots have been copied to two named, distinct durable
destinations and verified. P1-and-later expected domain counts are sourced from
the blind contract under the structural-literals ruling, with mismatch
injection and a passing control. No inline count literal may substitute.

Required outputs:

1. production Remotion browser path receipt;
2. raw decoded RGBA support, pixel-cell hull and AABB;
3. adaptive capture-extent proof with alpha-zero guard;
4. paired visible/`visibility:hidden` production-context isolation;
5. same-process and fresh-process determinism; and
6. injected failures for missing identity, coverage gap, guard contact and
   changed context, each paired with a passing control.

Stop if any instrument has not been shown to go red. Stop on dependency,
engine, lockfile, production-placement or baseline change. A passing packet
returns to Sparring and authorizes nothing beyond review.

### Packet B — comic carousel current-ground reconstruction

This packet is intentionally small because daily publication matters.

1. Resolve the exact current carousel inputs and last Operator-approved packet.
2. Render or inspect S9 at phone scale and decide whether the Rasa mark is still
   too small. If the defect no longer reproduces, file CLOSEOUT with evidence.
3. If it reproduces, change only the attribution scale treatment. Preserve
   S0–S8, wording, handle/chrome, bubble containment, CTA and alpha treatment.
4. Render all ten slides, thumbnail, PDF, manifest and contact sheet to a new
   unique artifact root.
5. Run mechanical completeness and phone-scale probes, then present one compact
   Operator-eyes packet.

The missing old branch is not recreated by guessing. Current source and the
last accepted visual packet are the two inputs.

### Packet C — canonical lockup decision

No more implementation occurs until two canonical committed SVG lockups are
identified. Present the Operator with exactly:

- brand identity;
- candidate asset path and SHA-256;
- 200px render;
- monochrome and production-background previews; and
- the exact descriptor reference that will be written.

Once both assets are approved, reconstruct SOW-36’s descriptor work against
current main, then run the five-cover/two-brand matrix. Do not fabricate or
temporarily substitute taste assets.

### Packet D — coherent Episode 004 release, later

Do not run this packet until the RULING-383/397 sequence opens it. When opened,
combine the acceptance obligations of both old Episode streams into one run:

- complete dialogue bubble-body clearance;
- temporally stable backgrounds;
- continuous chiptune fade and non-speech energy;
- rendered mouth-region differences for supported characters;
- zero forbidden URL in source, IR and selected frames;
- retained GP zeppelin and `@profrodai` outro;
- one full mux, full-duration contact sheet, waveform and targeted crops.

Keep separate defect ledgers so every claim is attributable, but materialize
the IR once and ask the Operator to review one final coherent packet.

### Packet E — board-currency repair

Append, never rewrite:

1. CLOSEOUT the Sparring-swap chain against the adoption receipt.
2. Mark the 2026-08-18 Master handover superseded/historical.
3. File HELD successors for Episode 004 rows against current rulings.
4. File RECON successors for rows whose exact branch is absent.

This packet is successful when the board predicts what may execute. It does not
need, and must not include, product code changes.

## 7. Option matrix

| Program shape | Cadence | Safety | Operator load | Failure mode | Disposition |
|---|---:|---:|---:|---|---|
| Dispatch all `PROGRESS` rows | Low | Low | Very high | stale branches and held E04 work collide | Reject |
| D5 only until full architecture closes | Low | High | Low initially | content publication starves behind engineering | Reject |
| Content only; defer D5 | Medium short-term | Low | High later | known containment gap remains structural | Reject |
| Two bounded lanes plus board hygiene | High | High | Batched | requires strict host scheduling and holds | Adopt |
| Merge Episode streams immediately | Superficially high | Low | Medium | bypasses RULING-383 and loses defect attribution | Reject |

## 8. Must-not invariants

DuckTyper MUST NOT:

1. equate `PROGRESS` with executable readiness;
2. merge or resume a diverged/archive branch without current-main reproduction;
3. render Episode 004 before the RULING-383/397 gate opens;
4. let D5-P1 silently become P2, baseline, placement or production work;
5. fabricate canonical brand lockups or use placeholders to bypass Operator
   taste;
6. run two independent final Episode 004 muxes for overlapping defect lists;
7. count a source grep, AAC stream, or single still as rendered behavior;
8. accept an instrument that has never been proved capable of failure;
9. overwrite an old render or baseline while retrying;
10. preempt an Operator production session on `matormini`;
11. treat this brief as a ruling; or
12. modify unrelated staged Zeocore work through this briefing scope.

## 9. Operator checkpoints

The immediate Operator surface is deliberately small:

1. **D5 evidence durability:** name two distinct durable destination paths,
   one for the 1,186-file instrument root and one for the two-file blind-contract
   root; the volatile originals remain until manifest and hash verification.
2. **Canonical-checkout containment:** decide the disposition of the unrelated
   491-file staged index before any actor uses that checkout.
3. **Canonical lockups:** choose or supply the two SVGs when Packet C is ready.
4. **Carousel eyes:** review one complete reconstructed carousel packet, not
   implementation archaeology.

Later checkpoints remain gated:

- Fixture 994 and Episode 004 eyes/ears only after the production gate;
- ProfRod chrome/outro choice only after its predecessor predicates are
  reverified and bounded visual alternatives exist;
- alpha/safe-area product policy only when a later D5 packet reaches policy
  semantics. It is not required to begin P1 measurement.

## 10. Immediate sequence

1. File the board-currency successors so forbidden work no longer appears
   active.
2. Resolve SOW-45's exact production-browser prerequisite and the unrelated
   canonical-checkout staged index without touching that index from this scope.
3. Name SOW-46's two distinct durable evidence destinations; copy, manifest and
   independently hash-verify both roots before deleting nothing.
4. Dispatch one D5-P1 stream only after those prerequisites close; its active
   window is already open.
5. Independently reconstruct the comic carousel from current main; close if the
   defect is absent, otherwise produce the single scale-only packet.
6. Prepare the two-lockup Operator decision packet without further cover code.
7. After D5-P1 returns, Sparring reviews exact bytes; Principal then decides
   whether P2 is earned. No automatic progression.

## 11. Confidence and limits

High confidence: the board requires currency repair; D5-P1 is the only currently
authorized D5 packet but is not executable until SOW-45 and SOW-46 prerequisites
close; Episode 004 is held; the carousel needs reconstruction; the lockup
checkpoint is real; and one coherent final mux is cheaper and safer than two
overlapping renders.

Medium confidence: the carousel defect still exists on current source, because
its old branch has no durable head and the current main must reproduce it.
Medium confidence: ProfRod’s covers gate is still open, because the covers chain
is SHIPPED but its own tail retains unexecuted preference and orchestration work.

Low confidence: any claim about the content of inaccessible historical local
worktrees. Those bytes are not reconstructed from prose. If a surviving trusted
worktree appears, it is an input to compare, never an authority to merge.

The operating posture is:

> A board row proposes. Fresh authority, durable bytes and a falsifiable packet
> decide. The scheduler protects production. One coherent artifact reaches the
> Operator only after every mechanical predicate closes.
