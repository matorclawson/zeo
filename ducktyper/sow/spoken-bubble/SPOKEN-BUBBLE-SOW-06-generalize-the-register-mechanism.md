---
sow: spoken-bubble
project: ducktyper
rev: f
n: 6
schema_rev: 16
created: 2026-07-24
updated: 2026-07-24
supersedes: e
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble
branch: feat/spoken-bubble
last_host: ENG-UK-0006
last_head_sow_repo: b23ac0e
last_head_work_repo: bcfbbe5a
issue_first: true
ledger:
  - claim: BEFORE-render-PROVES-the-bubble-shows-raw-notation-at-the-pixel-layer
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      make episode-midpoints episode=925-fixture-spoken-form-notation produced 4 stills at
      SA_MEDIA_ROOT/renders/episodes/925-fixture-spoken-form-notation/midpoints/ (rc=0, 27s,
      materialize cache-hit 0 API calls). OPERATOR-VIEWED: bubbles read "$Q$", "$x^2$",
      "$\sum_{n=2}^{5}=2+3+4+5=14$" verbatim - the authored LaTeX, NOT the spoken form. The
      frame KaTeX (orange Q, x-squared, Sigma-with-limits) renders correctly and PRE-DATES this
      stream. Perceptual verdict is the operator's; this records only what the pixels show.
      SPKB-RENDER-47 + three operator-supplied stills.
  - claim: the-spoken-string-ALREADY-EXISTS-in-the-IR-notation-free-keyed-by-momentId
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      jq over .episode-cache/*.ir.json: audioTimeline[].text carries the verbalized sentence
      ("the summation from n equals two to five...") notation-free in 54/54 speech entries
      across 7 tracked IRs; the momentId join bubble->speech is TOTAL (zero orphans corpus-wide).
      The transform the charter said to build is already computed and discarded at the render
      layer. SPKB-RECON-16/17, SPKB-RECON-24.
  - claim: nothing-was-built-this-session-by-design-the-fork-is-unruled
    state: FINDING
    commit: b23ac0e
    check: >
      git log -- ducktyper/sow/spoken-bubble/ shows SOWs 01-06 and one diary; NO commit touches
      packages/episode-ir, episode-materializer, or comic-primitives. Build fenced behind this
      escalation per s7 (no self-authorized redesign). The DoD - bubbles reading the spoken
      sentence - is UNMET and correctly so: the routing decision is above this stream.
---

# SOW - SPOKEN-BUBBLE - Rev F - ESCALATION: generalize the register mechanism (bubble speaks, frame shows) beyond notation

> **Created:** 2026-07-24 - **Status:** RULING-REQUESTED, to MASTER and SPARRING jointly.
> ASCII-only (s2). This supersedes SOW-02's narrower notation-scoped fork.

## A. WHAT WE SET OUT TO DO, AND WHERE WE ACTUALLY ARE

GOAL (RULING-081): when a speech beat carries notation, the BUBBLE shows the spoken form
("the summation from n equals two to five"), the FRAME shows the symbol. The bubble must be
sourced from the SAME string the voice speaks - never a second transform.

WHERE WE ARE, proven at the pixel layer tonight: the bubble still shows raw "$\sum...$". The
BEFORE render is captured (three operator-viewed stills). NOTHING IS BUILT - deliberately,
because the HOW is a fork this stream does not self-authorize.

WHAT THE RECON CHANGED: the charter assumed the spoken string had to be produced and persisted.
It does not. It ALREADY EXISTS in the IR at audioTimeline[].text, notation-free, keyed by
momentId, matching every bubble 54/54 across the corpus. The remaining work is ROUTING an
existing string, not computing a new one. That makes every option below small.

## B. THE REFRAME THE OPERATOR NAMED (why the old fork was too narrow)

Notation is ONE instance of a general pattern, not the whole of it. Videos that carry no KaTeX
may still carry a DIAGRAM, a CHART, a CODE BLOCK, a PHOTO, a source-card - anything the FRAME
represents visually and the VOICE explains in natural language. RULING-081 s1 already ruled the
PRINCIPLE at this generality ("the bubble carries the spoken register, the frame the symbolic").
What is unruled is the MECHANISM at that same generality. Deciding the mechanism for "$\sum$"
alone would force a second fork the first time a diagram beat needs the same treatment. The ask
here is: rule the mechanism ONCE, for the general case "the bubble shows the spoken account of
whatever the frame is showing."

## C. THE OPTIONS, WITH PROS AND CONS

All three assume the same fact: the spoken account already exists per-beat at audioTimeline[].text
keyed by momentId. The question is only how the bubble node gets it.

OPTION A - SCHEMA FIELD (the charter's shape).
  Add an additive-optional field (e.g. `spoken`) to the bubble stage node; the materializer
  writes the existing audioTimeline string into it; the component renders it when present, falls
  back to raw `text` when absent.
  PROS: the bubble node becomes SELF-DESCRIBING - it carries its own spoken form, nothing
  downstream reaches elsewhere. Matches the `narrate` additive-optional precedent already in
  schema.ts. Generalizes cleanly: the field holds "the spoken account" regardless of whether the
  frame's visual is notation, a diagram, or a chart - the SOURCE of the account is the
  materializer's concern, not the schema's.
  CONS: it is a schema change, so every episode must RE-MATERIALIZE to gain speaking bubbles;
  BubbleEventSchema is .strict() so schema+materializer land as ONE gated unit (no partial
  build). Pre-existing compiled IRs stay on the fallback until recompiled.

OPTION B - COMPONENT/CALLER JOIN (no schema change).
  The component (or its caller) resolves the bubble's momentId against the audioTimeline and
  renders that text.
  PROS: zero IR churn; every already-compiled episode gets speaking bubbles immediately with no
  re-materialize; nothing to persist.
  CONS: the renderer reaches into a sibling timeline. The momentId 1:1 join is EMPIRICALLY total
  (54/54) but DECLARED NOWHERE in the schema (12 bare z.string() momentIds, no relational
  contract) - so it relies on an invariant with no gate. If a future compiler path ever emits a
  bubble with no speech twin, the bubble silently falls back or breaks with no defined behavior.
  comic-primitives is an ENGINE package (RULING-053 s2); passing it the audioTimeline widens what
  the renderer must know about IR structure.

OPTION C - JOIN + DECLARED INVARIANT (B, made safe).
  Adopt B's join, AND declare the momentId bubble<->speech relationship in the schema/contract
  with a fail-closed guard that errors on an orphan bubble (the sibling of the 05.55
  no-raw-notation-in-rime guard, for the EYE).
  PROS: keeps B's zero-churn immediacy while converting its structural weakness into a checked
  rule. The guard is the general-case enforcement: "every bubble that should speak HAS a spoken
  source" - true for notation, diagram, or chart beats alike.
  CONS: more work than B; the guard's exact home (schema refinement vs a materialize-time check
  vs a render-time assert) is itself a small design choice.

## D. THE GENERALIZATION QUESTION THAT NEEDS ITS OWN RECON (flagged honestly, NOT assumed)

This escalation ASSUMES audioTimeline[].text is the general "what the voice says for this beat"
and not a notation-special-case. That held for all bubbles measured this session, notation and
plain alike. But whether a DIAGRAM-carrying or CHART-carrying beat (with no notation at all)
also populates audioTimeline[].text with a natural-language account is UNVERIFIED - the tracked
corpus is notation-and-plain, and no diagram-only speech beat was in reach. Before ANY option is
built at the general scope, one recon block confirms: does a non-notation VISUAL beat carry its
spoken account in the same place? If yes, all three options generalize as written. If no, the
"one source" premise is notation-scoped and the general mechanism is a larger design than any
option above. THIS STREAM DOES NOT ASSERT THE ANSWER - it names the block the next session runs.

## E. WHAT WE HIT ALONG THE WAY (so the layers above see the full picture)

1. The charter's stated cause ("the spoken form is discarded") was FALSIFIED - it is persisted
   (SOW-02). This stream filed a lean for Option A, then read the two rulings it cited from
   charter prose and found both misapplied, and WITHDREW the lean (SOW-03). RULING-081 s4d
   itself mis-cites RULING-062 s3 (should be s2(b)) - a defect in a landed ruling, reported for
   MASTER to amend, never edited here.
2. A quoted `n:` field rendered this whole chain INVISIBLE on the board (STATE.md showed only the
   charter) while sow-lint passed it green. Repaired following Master's own bce3c0d precedent;
   the fix is behavioral (board now shows the chain + the open question). guide-sweep carries the
   same defect on six files incl. its request-for-relief, and master's SOW-05 and three misfiled
   copies in ./ruling/ also carry it - FOREIGN, recorded not touched. This recurrence (3 actors,
   one the schema owner, one day) is filed as evidence for a GATE: sow-lint should reject a
   quoted n.
3. The tracked .episode-cache IR carries a cross-worktree MUSIC-BED rotation cursor
   (@sa/music pickTrack/recordUse) plus a generatedAt stamp - so a materialize rerun moves the
   file's sha on fields UNRELATED to content. Bubbles/notation never moved across 5 runs. This
   complicates RULING-082's "read the IR diff as signal" and is flagged for the materializer's
   owner - FOREIGN to this stream.

## F. WHAT WE ASK OF EACH LAYER

MASTER: rule the mechanism (A / B / C) at the GENERAL scope, or direct the s4 recon first. Also:
amend RULING-081 s4d's mis-citation; rule on the quoted-n gate; note the two foreign findings.
SPARRING: the strategy question - is "bubble speaks the spoken account of any frame visual" the
right general shape, or should the mechanism stay notation-scoped until a second instance (a
diagram beat) actually exists to ground the generalization? This stream leans general-but-recon-
first; the zero-growth / build-for-the-case-you-have instinct may say otherwise. Your call on
scope; Master's on mechanism.

## G. RESUME POINTER

On a ruling: build the chosen option as ONE gated part, re-materialize + re-render 925, and the
three stills return with bubbles reading the spoken sentences - that render is the DoD's
perceptual half, the operator's verdict. On "recon first": one block confirms whether a
non-notation visual beat carries its spoken account in audioTimeline. Nothing is built until one
of those lands. Worktree provisioned, baseline green, BEFORE render captured.

CHANNEL AUDIT: all decisions, findings, ruling-requests this session filed in this SOW chain: yes.
This escalation supersedes SOW-02's narrower fork and is addressed to Master AND Sparring.
