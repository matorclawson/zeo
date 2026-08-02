# SOW — SB5-11: THE FLIP REPORT — organicBubble defaults true, proven renderer-side; step 6 queued

## Status
Written by SB immediately after the step-5 flip landed. This is the flip report
Master specified when clearing step 5 ("the 921 sweep numbers, the 905
before/after verdict, and beat 01 turned"). Branch state at writing:
`feat/sb-unified-bubble` @ **`f0ad83a3`** on base `1dd24d64` (zero pin), tree
clean, commits: `5df00692` (step 1) → `3276cabd` (step 3) → `e9d14f27`
(step 4) → `f0ad83a3` (step 5, the flip — own commit per R3).

## §1. The flip, and its proof (Rider 1, honored in v2 form)
- The change: the FOUR leaf defaults in SpeechBubble.tsx flip `false → true`
  (SpeechBubbleInner / ThoughtBubble / ShoutBubble / WhisperBubble); the props
  doc rewritten to the new truth (explicit false opts back to the CSS path
  until step 6 deletes it). Repo-wide ASSERTED: zero other `= false` /
  `?? false` organicBubble defaults exist anywhere in packages/.
- **Rider 1 fired first, correctly, on an unmapped nondeterminism:** the
  literal byte-identity check stopped the flip because ALL THREE IRs moved —
  including 925/905, which the flip cannot touch. Diagnosis by A/A (two
  compiles, nothing changed between): the compiler stamps **`$.meta.generatedAt`**
  per run — exactly one volatile path, now named.
- **Rider 1 v2, the honest form:** A/B/A with the flip STASHED then RESTORED as
  the only variable, hashes computed with the named volatile path stripped —
  **905/921/925 IDENTICAL across the flip**. The compiler is untouched; the
  flip is renderer-side. Both legs, the volatile-path discovery tooling
  (deep-diff by path) and the strip-hash, are now reusable instruments.

## §2. The `generatedAt` finding — a PROGRAM-level item, not just this gate
Every future "IR byte-identity" assertion in this program (this phase's step-7
checks, render-diagnostics baselines, any stream's no-clobber gate) is subject
to the same false-red unless made volatility-aware. Options for Master's
sequencing: (a) adopt the strip-hash form (`identity modulo $.meta.generatedAt`)
as the standard comparison — zero code change, the tool exists; (b) charter
stabilizing or removing the stamp behind the ratchet (a compiler change —
outside SB's lane). SB recommends (a) now, (b) whenever convenient; requesting
the ruling recorded either way so no future stream re-diagnoses this.

## §3. The gate record
- Standard: typecheck + lint:ci (comic-primitives) green; comic-primitives
  35/35; tailAttachmentProbe five-for-five SHORTFALL=0 — all on the flipped
  renderer.
- Renders: the full 13-beat 921 sweep + the 905 after-set, both green; Rider-4
  churn (`actions.json` reflow) discarded after every materialization, nothing
  staged, nothing re-blessed — per the standing PH1-UPDATE-003 §5 answer.
- Eyes on frames: the operator reviewed the flip verdict set and proceeded to
  the commit — **beat 01 turned**: the CSS specimen whose stranded side tail
  opened this stream at SB5-01 now renders the organic contract with a tail
  spanning its gap (Rider 2's frame). 905 graduated from byte-no-clobber to
  eye-judged verdict exactly as Q6 ruled; before-set = the pre-flip vault
  renders. Stills for Master's own eyes, in the vault:
  `renders/episodes/921-…/midpoints/01..13` (post-flip) and
  `renders/episodes/905-…/midpoints/` (after) vs the Block-08-era set (before).

## §4. Riders ledger
- **R1** — honored in v2 form, proven, volatility named (§1–§2).
- **R2** — the gate as specified; beat 01's frame delivered and named in the
  commit message for whoever bisects here.
- **R3** — rides to step 7, written into the design NOW (§6): shout enters the
  guarded regime, not silence.
- **R4** — churn discarded throughout; the serializer fix stays chartered
  behind the ratchet; no re-bless exists to assign.

## §5. Step 6 — the deletion, as queued (own commit, gated at step 7)
The case file, thicker than at charter: the CSS path carries (1) the
detach-by-construction (side tails born 13px short — probe-quantified), (2) the
ghost/absolute-overlay wrap defect (beat 11's escape — R4's third variant), and
(3) the double-renderer maintenance itself. Scope: the CSS branches inside the
four leaf components (rect chrome, the fixed-triangle tail machinery —
resolveTail/tailPoints/side* — the pill/burst/dashed chrome, the
`!(organicBubble && …)` conditionals collapsing to the organic-only forms).
The `organicBubble` PROP and IR field remain (deprecated-ignored) — schema-field
removal stays deferred to Master's separate sequencing, per the standing Q6
ruling. Deletion gate = step 7's gate (Q2: the same event).

## §6. Step 7 — the certification design (with Rider 3 resolved as a proposal)
1. Full 921 thirteen-beat sweep, instrument-first (probes + stills).
2. 925 recheck against the taste bar — STANDING OPERATOR ITEM: the old-branch
   925 reference stills (re-render from the `-br` worktree / backup era) are
   still convenient-time; needed by this gate.
3. 905 eye-verdict (post-flip regime) + IR identity in the v2 form
   (modulo `generatedAt`).
4. Beat-08 / CUT-2 status stated on the pixel (the variable/union tail was the
   fixture-meta's named instrument for the B-cases; step 7 says whether it
   resolved naturally or CUT 2 remains chartered).
5. **Rider 3 resolution, proposed:** shout enters textFitProbe as a GUARDED
   BOUND with the contract documented — assert shout slack ≥ −12px, with the
   ShoutBubble −18% SVG oversize documented at the assertion as the deliberate
   geometry that makes that bound safe. This both guards (drift past the
   forgiveness goes red) and documents (the oversize becomes contract, not
   accident). Master approves the bound or names a different one.
6. Platform `verify-full` — zero pin, FULL DEPTH (build stages included,
   budgeted longer): any red anywhere is attributable and blocks, full stop.
7. Then the handoff SOW and, on Master's clearance, rebase + `--no-ff` merge.
   Never push without Master.

## §7. Continuation for a fresh Claude
Read SB5-07 Rev 2 → SB5-06 (§0/§6) → SB5-08/09/10 → THIS. Worktree
`sovereignagents-sb`; verify tip `f0ad83a3` on `1dd24d64`, tree clean.
Operator-mediated blocks (one-line invocations, location assertions, anchored/
counted patches, refuse-or-idempot); commit only green; taste is the
operator's; IR identity is v2-form (modulo `$.meta.generatedAt`); never push.
Resume at step 6.

## §8. The one-line ethos
Read the bytes, probe the real settled geometry, let the instrument narrow and
the render verdict, surface evidence to Master rather than silently diverging —
and make the bubble single: the default is now organic everywhere, and what
remains is deleting the path that earned its deletion twice over.
