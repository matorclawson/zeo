# LS-10b — the trust query (specification, not built)

LS-10a shipped the **write** path (the ledger). LS-10b is the first **read**: the trust query that gates a freeze-line move (§S), whose first use is the emphasis-seam flip (Decision 1, deferred from LS-09a). This spec pins its shape so the implementer doesn't re-derive it.

## Signature

```ts
interface TrustThreshold {
  readonly field: string;        // e.g. "emphasis"
  readonly minCycles: number;    // N — consecutive clean cycles required
  readonly minCharacters: number;// M — distinct characters those cycles must span
}

interface TrustResult {
  readonly field: string;
  readonly earned: boolean;      // true => the field may move below the freeze line
  readonly cleanRun: number;     // consecutive clean cycles on the current suggester version
  readonly charactersSeen: number;
  readonly suggesterVersion: string;
}

function trustQuery(
  cycles: readonly CycleRecord[],   // the full ledger, append/temporal order
  threshold: TrustThreshold,
  currentSuggesterVersion: string,
): TrustResult;
```

## The query (read it off the one ledger — no separate eval corpus)

A cycle **counts toward** field F's clean run iff **all** hold:

1. `record.suggesterVersion === currentSuggesterVersion` — **version-aware** (the `suggesterVersion` `$comment`). A correction from an older suggester is evidence against *that* version, not the current one; a clean cycle from an older version is not credit for the current one. Walk back from the newest cycle and **stop at the first cycle whose version differs** — the run is measured only over the current version's tail.
2. `F ∈ record.reviewed` — the field was **surfaced** at the gate (R2). A field never shown is not evidence of approval.
3. `F ∉ record.corrections.map(c => c.field)` — the field was **not corrected**. Any correction to F **resets the run to zero**.

`earned = cleanRun >= minCycles && charactersSeen >= minCharacters`, where `charactersSeen` is the count of **distinct** characters appearing across the clean run (from `generated`/`reviewed`, however the cast is surfaced) — so trust can't accrue from N repeats of one character.

## Bootstrapping (doubly conservative, by design)

`earned` is false early, for two independent reasons, both correct:
- the human is correcting F (run resets), and/or
- no review surface is live yet, so `reviewed` is empty and condition (2) never holds.

A field moves below the freeze line only once a review surface has been **surfacing** F and the human has **stopped correcting** it for N cycles across M characters — the Pixar bar (the director saw the cut N times and didn't ask for a fix).

## Reversibility

The query is recomputed each time; it does not latch. If corrections to F resume after F moved below the line, the next clean run is short, `earned` flips false, and F moves back up. The ledger keeps recording, so the gate self-heals (§S).

## What LS-10b builds

- `trustQuery` (pure, over `CycleRecord[]` — readable straight off `cycles.jsonl`).
- A committed `TrustThreshold` for `emphasis` (the human-set N/M floor — set once, cheap).
- The wiring that, when `trustQuery(...).earned`, lets the suggester leave `size` **unset** on emphasis beats so the existing `applyEmphasisSeam` lowers `high→lg` (the single-owner seam from Rev G) — the deferred Decision 1 flip, now gated on accumulated trust rather than a hand-authored gold set.

## Open dependency

The trust query is only as honest as `reviewed[]`. Until the **minimal freeze-gate review surface** (LS-10a's operator-lane piece) populates it, every field's `cleanRun` is 0 by condition (2). LS-10b must not ship its threshold as `earned`-capable until that surface is live; otherwise it measures inattention. (See the `reviewed` `$comment`: "shown ≠ affirmed" — and the possible `surfaced[]`/`affirmed[]` split when full editorial §R lands.)
