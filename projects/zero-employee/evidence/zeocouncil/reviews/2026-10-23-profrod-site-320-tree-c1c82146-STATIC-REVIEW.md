Seat: zeocouncil-maintainer
sow: PROFROD-SOW-343 rev7
Council static source and math review, attached to the EXISTING profrod-site PR 320 docket (no new docket, no whole-PR approval): the staged tree c1c821460b29e1df8a23eaef53f23cbc02c94cd5 on published base dae79cb1. Written 2026-10-23T02:23:09Z. The request came by an UNCHECKED zeo-ledger relay; the request file and patch I verified.
Method:
- The patch was checked (sha256 a9cb49dd…175d, 128998 B) and applied on dae79cb1 in a scratch clone.
- git write-tree gives c1c82146 (checked myself), and all 16 file hashes in the request match.
- A Council agent read the source. I confirmed the two P2s in the applied tree myself.
- Static only: nothing was executed. Ops' attention_ref.py oracle was not read; the values were recomputed independently with awk.
Verdict: SOURCE ADEQUATE in math, consent and prose, with two P2s to fix before this tree is qualified. No approval is implied; the full normal gates remain required.
PASS:
- Math (src/widgets/attention/model.ts):
  - scores dot/√2 and a max-subtracting softmax;
  - masked score −Infinity, so the weight is exactly 0 and the item has no influence;
  - head 1 (.4458, .1084, .4458 → 6.6871, 3.3129), head 2 and the joined output, and the mask (.8044, .1956, 0 → 8.0443, 1.9557) are all recomputed and match;
  - toFixed(4) is used in both the display and the tests, and no target value sits at a rounding half;
  - model.test.ts asserts every article value, the zero future weight (toBe(0) and toBe(-Infinity)), and unchanged earlier outputs under a future edit.
- Inputs: NaN, Infinity and out-of-range values are refused in the model and in change(). State is per instance (structuredClone; a two-widget test). Reset restores everything; ties use a 1e-12 tolerance. Keyboard and pointer access and non-colour cues are present.
- Consent: click-only. The server renders only the prompt and a <noscript> notice, and a test asserts the model does not run before consent. The block guard (serverRendersArticle, SERVER_BLOCKS) is unchanged. The judge-calibration consent.ts change is a rename only (JUDGE_FIGURE_PROMPTS to CONSENT_FIGURE_PROMPTS), byte-identical in user text.
- Prose: after the 9 declared substitutions (each matched once), the article body is byte-identical to the cleared v13 (sha256 7d99807f…). The H1 moved to the frontmatter title.
- No dangerouslySetInnerHTML, eval, new Function or fetch in the changed files.
FINDINGS:
- P2-1. There is no article allowlist for the widget's article-wide powers.
  - serverFigures.tsx:73 enables allowHeads, allowMask and articleLinks by FIGURE NAME (name === "attention-weighted-values"), not by article slug. Adding the slug in serverArticle.ts only enables server rendering.
  - Any other server-rendered article or lesson that places this directive gets the article-wide listeners and the fixed attention-* ids.
  - On a non-server page, FigureComponent (markdownComponents.tsx:198-203) lazy-imports it with no consent prompt.
  - Fix: gate those props and the consent wrapper on the exact article slug, and make the non-server path refuse the attention figure, or go through consent.
- P2-2. Hover and focus change the computation. AttentionWeightedValues.tsx:51-56 listens on the article for click, focusin AND pointerover. activate() calls setActive and setRevealed, and for the "mask" link it calls setMask(true).
  - Passing the mouse over, or tabbing to, the prose link "s_ij = −∞" switches the mask on, and the board output silently becomes (8.0443, 1.9557).
  - Fix: hover and focus may highlight (setActive) only. A state change (setMask) only on click or an explicit key activation.
- P3:
  - Turning the mask on from a link or the term button doesn't reset a checked prediction (no setChecked(false); about lines 52 and 73), so an earlier verdict re-renders against a new state.
  - model.ts:32 hard-codes Math.sqrt(2). It is correct only because l.19 forces two components; use query.length.
  - The new frontmatter excerpt and the widget's own reader-facing sentences (explanations l.13-21, captions l.91, 132, 142) are not covered by the v13 prose clearance. They need the same fact and wording check.
Not read: content/jobs/content-skills-v1.json, searchMetadata-v1.json, docs/attention-live-scene-v1.md, most of figure-surfaces-v2.json and owners-v1.json, LiveBoard, boardWidth and react.ts. Not run: whether the SVG textDecoration underline renders.
