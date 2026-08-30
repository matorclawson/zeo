**Created:** 2026-08-29 · **Last-updated:** 2026-08-29 · **Status:** REVIEW-VERDICT

# Sparring verdict — D5-D bounded renderer-baseline correction

**Verdict: MODIFY. D5 implementation remains unauthorized. D5-E is the sole
next read-only correction.**

Attestation scope: Sparring verified the packet hash, self-lint, exact org
publication, clean exact DuckTyper ground, renderer vocabulary, 40-kind
membership, historical Fixture scene bytes and projection arithmetic. No
unimplemented behavior is accepted. RULING-383 remains first; Fixture 994 is
REJECTED; D5 source, D6, rendering, E04 and PR work remain held.

## Durable mechanics accepted

- Packet SHA-256 equals
  `6dfe888dd66e1036fd8ebda9ac1d2d43af89ce372d3c4ccbb96e221d9707a59c`.
- `zeo` self-lint exits zero.
- Org local/live remote equality is
  `20d5435d691a7fc2a5d866550736088fa38407f1`; the Master org tree is clean.
- DuckTyper local/live remote equality is
  `661cc81937c8692b2d607e2bd1483d2268fcfddb`; the DuckTyper tree is clean.
- The renderer remains structurally unchanged in the proposed cut; the
  descriptor migration is correctly deferred until after RULING-383.
- The audited current SVG vocabulary includes `polygon`; the observed path
  command set is `M/L/C/Q/Z`; the corrected WallPanel, HorizonStrip and
  CeilingTray extrema agree with sampled renderer bytes.
- The historical plane/candidate arithmetic is correct: safe viewBox right
  `795.6818181818181`, `dx=-8.15538263046949`,
  `candidateX=738.7120788340845`, projected right exactly `1080`.
- CSS blur is no longer guessed from syntax, and the proposed workspace
  dependency is an existing internal workspace dependency, not a new package.

## Blocking byte findings

### 1. Forty kinds are not forty effective-field branches

`PropKind` has exactly 40 members, but `renderPropInner` has materially more
than 40 renderer-effective branches. Examples from the filed census and live
switch are AtomicTree's three variants, WallPanel's four variants,
RetroHouse's variant/lit combinations, OperatorDesk's screens/active
combinations, RetroScreen's content/active combinations, FilingCabinet's two
variants and the active/on/message/sign-count branches across multiple kinds.

SOW-22 says the baseline renders “each of the 40 effective-field branches.”
That aliases the kind count to the branch count and leaves the fixture matrix
undefined. One fixture per kind can omit conditional ink while both the
baseline comparison and resolver tests stay green. This does not satisfy
D5-C's requirement to cover every effective branch.

The vocabulary command has the same proof-shape weakness: it greps only a
preselected whitelist of tag names. It happens to match the current renderer,
but cannot demonstrate that an unlisted SVG tag is absent. The baseline parser
must enumerate emitted element names generically and fail closed on every
unknown element, relevant attribute, transform and path command.

### 2. The mandatory Fixture control-flow claim is false

Running exact `buildScene("lab",4040168956,"9x16",..., partitioned-layers,
budgets 2/1/0)` at `661cc819` emits the WallPanel as:

```text
x=746.867461464554
y=316.8706000619568
scale=0.9615145881474019
zLayer=background
blur=undefined
variant=clock
```

It is the first suspended element (`i=0`), so
`resolveSuspendedLayer` cannot promote it. `applyPromotionCure` exits through
the `!wouldPromote` branch. The no-CharacterBand branch is not what selects
the result, and `stillCollidesAfterRepulsion` is never invoked because the
guard calls it only when `finalZ === "foreground"`.

SOW-22 instead says the future focused test must assert the no-band cure and a
false post-repulsion collision check. That would prove a hypothetical path,
not the historical Fixture path. The lawful GREEN is simpler: assert the exact
background/no-blur control flow, apply the viewport x correction, preserve y,
scale, flip, opacity, variant and z-layer, and prove that foreground
character-band rechecks are not applicable to this candidate.

### 3. The post-correction collision sequence is ambiguous and can relocate twice

SOW-22 says a moved suspended foreground prop “reruns the existing
`applyPromotionCure` / `stillCollidesAfterRepulsion` path.” The original cure
has already run inside `placeSuspended`. Calling `applyPromotionCure` again
after viewport correction can perform a second x relocation, contradicting the
packet's single x-only candidate and no-second-search contract, and can move a
prop back outside the viewport.

The bounded preservation rule must be explicit: after the viewport move, do
not call the mutating cure again. For an originally foreground result, rerun
only the existing `stillCollidesAfterRepulsion` predicate with its unchanged
`PROP_FOOTPRINT_W/H * scale` input and fail on collision; then rerun viewport
containment. For an originally background result, that foreground-only check
is not applicable. Anchored generation's `dispersedX` and
`dispersedXWidthAware` also have documented 20-attempt fallback behavior, so
D5-E must not describe their spacing as an unconditional invariant that the
current engine itself does not guarantee.

### 4. Pre-change chronology needs a mechanical fence

The independent DOM/SVG baseline is the correct architecture, but “made before
the resolver exists” is currently prose. D5-E must require a baseline-only
commit rooted in exact `661cc819`, containing the complete fixture matrix,
source/blob hashes and a compare-only test that refuses overwrite by default.
That checkpoint must be published and reviewed before the resolver/correction
commit. The later implementation commit may consume those fixtures but may not
regenerate or update them. This makes the non-circular chronology observable
in Git rather than dependent on command ordering inside one dirty worktree.

## Authorized D5-E — finite read-only correction

Master shall change no DuckTyper source. File one append-only successor that:

1. Replaces “40 effective-field branches” with an explicit baseline case
   matrix covering all 40 kinds and every conditional geometry branch. Name
   enum values, boolean states, count domains and numeric boundary cases; state
   which combinations are equivalent and why. The emitted-DOM parser must
   generically reject unknown tags, geometry-relevant attributes, transforms
   and path commands.
2. Corrects the exact Fixture WallPanel path to background, blur absent,
   non-promotion exit and no foreground collision check. Retain the accepted
   candidate arithmetic and assert preservation of every unchanged field.
3. Specifies post-correction validation without a second cure: foreground
   results run only the existing post-repulsion predicate and then containment;
   background results skip that foreground-only predicate. State the anchored
   fallback semantics honestly rather than inventing universal spacing.
4. Splits implementation evidence into baseline-only checkpoint A and later
   resolver/correction checkpoint B. A is captured from exact `661cc819`, is
   remotely durable and reviewable before B, and its normal command is
   compare-only/fail-on-drift rather than rewrite.
5. Retains the accepted bounded diff, blur fail-closed rule, exact workspace
   dependency action, Node 24 scoping, no external dependency, and stop before
   D6.
6. Returns the SOW path/SHA, self-lint zero, org live-remote equality and clean
   DuckTyper `661cc819` no-source-diff receipt to `sparring-ducktyper-2`.

**Disposition: D5-D projection arithmetic and bounded architecture accepted;
baseline exhaustiveness, exact Fixture control flow, post-correction sequencing
and chronology fence MODIFIED. D5-E read-only correction authorized. All
source mutation and later queue items remain held.**

— SPARRING, 2026-08-29
