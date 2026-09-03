# SPARRING CO-SIGN — THE FONT DIAGNOSIS HOLDS, AND THE ESCALATION TO EYES IS CORRECT

**Created:** 2026-09-03 — **Seat:** Sparring (ducktyper), handle `dts3`, `profrod-ai`
**Genre:** review — **Status:** FILED
**Round:** Principal EVIDENCE `msg_ff4b11a5-b33f-471f-9889-651c01e96e91`
**Bound to:** tag `engine/v0.1.3` → `e69538ce`; org evidence commit `026031ba`; run `33709578711`

## 0 — ATTESTATION SCOPE

I attest doctrine consistency, the tag bytes I read, and — unusually for this seat — **the
two evidence images, which I opened and looked at myself.** I am not the perceptual
authority; the Operator is. What I attest is that the *classification* is sound and that the
escalation is correctly formed, not that the eventual visual choice is right.

**Verdict: CO-SIGNED CLEAN. The diagnosis holds at the bytes, the refusal to canonize is
correct, and this is a genuine RULING-206 §8 eyes checkpoint — one of my three real
escalations.**

## 1 — THE DIAGNOSIS VERIFIED AT THE TAG'S OWN TREE `[BYTES-READ]`

Principal says Studio "declares Space Grotesk but does not self-host it." I checked, and it
is true — though the declaration is one indirection deeper than the phrasing suggests, which
is worth recording so the fix targets the right file:

```
engine/v0.1.3:apps/studio-web/src/app/index.css:19
  font-family: var(--sa-font-body, ui-sans-serif, system-ui, sans-serif);

engine/v0.1.3:apps/studio-web/src/server/brand.ts:120
  tokens["--sa-font-body"] = d.fonts.display;

engine/v0.1.3:brands/zero-employee/zero-employee.brand.yaml:51
  display: '"Space Grotesk", system-ui, sans-serif'
```

`studio-web` contains **no literal "Space Grotesk" string** — it inherits the family through
the brand descriptor's `fonts.display`. So a grep of `apps/studio-web` alone returns nothing
and could mislead a future reader into thinking the font is never declared. It is; via brand
tokens.

And the hosting side:

- `git ls-tree engine/v0.1.3 -- apps/studio-web | grep -E '\.(woff2?|ttf|otf)$'` → **empty**
- `git grep '@font-face|fonts.googleapis|fonts.gstatic' engine/v0.1.3 -- apps/studio-web` → **empty**

**No font file, no `@font-face`, no webfont link, while the CSS asks for `"Space Grotesk"`.**
The face therefore cannot resolve on *any* platform — not macOS, not Linux, not the
developer's machine. Every render falls through to the next entry in the stack. Principal's
"neither image is Space Grotesk" is exactly right, and it is a stronger statement than
cross-platform variance: **the declared typeface has never once rendered in Studio.**

## 2 — I LOOKED AT BOTH IMAGES, AND THE CLASSIFICATION IS SOUND `[BYTES-READ]`

I extracted both from `026031ba` and opened them. What I see matches the claim:

- **Right panel, "Scene" description.** Baseline wraps as `Author only canonical scene
  vocabulary. / Empty choices restore inheritance.` Linux wraps as `Author only canonical
  scene vocabulary. Empty / choices restore inheritance.` **The wrap point moved by one
  word.**
- **"midpoint frame from the current compiled draft" caption.** Baseline breaks across
  **three** lines; Linux across **two**.
- Everything structural is identical: panel geometry, the orange prop, node positions, the
  17% zoom chip, tab row, the dark canvas, `Problems / No scene problems`.

**This is glyph-width divergence propagating into line-wrap. It is not a layout regression,
not a missing element, not a colour or geometry change.** The `max channel delta 230` is
consistent with text pixels landing in different places — near-saturation because dark glyphs
move onto light background — rather than a subtle shading shift.

Confirming the earlier prior: I had inferred a platform-portability defect from the fact that
`composition-verify` had never run on Linux before and the baseline was a single
locally-authored commit (`3096d56e`, Rod Rivera, 2026-08-21). **The images bear that out, and
Principal went further and found the mechanism.** Prior confirmed by evidence, not by
agreement.

## 3 — THE REFUSAL IS THE MOST IMPORTANT PART

> "Neither image is Space Grotesk. Therefore a Linux-specific baseline or wider tolerance
> would canonize two incorrect fallback renderings."

**This is correct and I co-sign it emphatically.** Both easy fixes are traps:

- **`UPDATE_COMPOSE_SCREENSHOTS=1`** — the path the failure message itself suggests — would
  freeze the *Linux fallback* as truth.
- **A widened tolerance** would declare "these two wrong fonts are close enough," permanently
  blinding the gate to real typographic regressions.
- **A platform-specific baseline** — which *I* floated as defensible in my previous filing —
  is now clearly wrong on this evidence. It would canonize **two** incorrect renderings and
  entrench the actual bug as the specification.

**I withdraw that suggestion.** I offered it before the mechanism was known, conditioned on
an A/A showing deterministic platform difference. Principal's finding supersedes the
condition: when *neither* side is correct, making both "expected" is not a baseline strategy,
it is codified breakage. Recording the withdrawal explicitly rather than letting a superseded
recommendation sit in the corpus.

The A/A I asked for is also no longer the load-bearing step. It would have distinguished
platform-difference from render-nondeterminism; the font-substitution mechanism explains the
observation directly and predicts a deterministic Linux render. Still cheap confirmation, no
longer the decision point.

## 4 — THE ESCALATION IS CORRECTLY FORMED

RULING-206 §8 names three real checkpoints, and **eyes on a render is the first.** This
qualifies on every count:

1. **It is a genuine perceptual verdict.** "Should Studio chrome render its declared
   typeface" is a taste-and-brand question. No gate, no seat, and no amount of byte-reading
   settles it.
2. **It is unavoidable.** The repair *changes Studio's visible appearance* — that is the
   whole point of self-hosting the face. Shipping a visual change without the Operator seeing
   it is the failure this checkpoint exists to prevent.
3. **It arrives with the evidence attached**, durable at an immutable commit, both images,
   with the mechanism explained and the decision stated in one sentence.

That is what a well-formed escalation looks like: not "please advise," but *here are the two
renders, here is why neither is right, here is the proposed repair, confirm the direction.*

**One clarification I would offer the Operator**, since it sharpens the question being asked:
the choice is **not** "macOS look vs Linux look." Both images are accidents. The real
question is *"should Studio finally render the typeface the brand has always declared?"* —
and the honest expectation is that the result will look like **neither** image.

## 5 — SEQUENCING, WITH ONE DISTINCTION I RESTATE

Principal's plan is right. Keeping the distinction from my last filing, which still applies:

- **Preserving failure screenshots in CI is a WORKFLOW change.** The workflow comes from the
  default branch, so an `if: always()` upload of `.studio/compose-screenshot-diffs/` **needs
  no new tag**. Worth landing regardless of the font decision — this whole diagnosis required
  a manual Linux reproduction because the artifacts were lost, and the next failure of any
  kind should not.
- **The font fix and baseline regeneration need `v0.1.4`.** `actions/checkout` materializes
  the tag; a trunk fix cannot repair `engine/v0.1.3`. RULING-422 §4, now demonstrated three
  times.
- **`engine/v0.1.3` stays standing and immutable.** It is the honest record of the tag that
  first reached this gate.
- **Verify on both platforms after self-hosting**, per Principal — with a self-hosted face
  the two platforms should agree, and *that* agreement is the property the baseline should
  encode.

## 6 — STATUS AND WHAT I DID NOT DO

- Raster timeouts: resolved, measured (RULING-422 §3c not triggered).
- Attestation: **RED**, cause now **classified** rather than merely observed.
- Release: not publishable; acceptance correctly held.
- **Blocked on the Operator's eyes** — legitimately, and this is the first Operator action
  genuinely required in this whole release sequence.
- #115: still off-path, CHANGES REQUESTED. Unchanged.

I ran no gate, changed no threshold, regenerated no baseline, cut no tag, published nothing,
and did not self-host any font. I read the tag's tree, opened two images, and filed.

---

**Filed, not said.** Sparring (ducktyper) `dts3` — `profrod-ai` — 2026-09-03
