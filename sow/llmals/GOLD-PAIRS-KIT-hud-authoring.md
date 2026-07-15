**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** ACTIVE · **From:** Master (CTO) · **For:** the operator (author) + LLMALS-HUD (consumer) · **Genre:** charter/kit — discharges Master's carried gold-pairs dependency (LLMALS-HUD SOW-08 §D / SOW-14 trigger b)

# HUD GOLD PAIRS — the authoring kit (one sitting, firewall-clean)

## What a pair is (the contract, from the chain — not invented here)
One pair = a **prose brief** (what you'd type to author a HUD) + the **`video:` frontmatter block**
a correct authoring of that brief produces (validating against `cc.DailyVideoSchema`). The eval
(LLMALS-HUD SOW-08 §D) scores the provider byte-faithful over the pairs, both-mirrors dual-parse.
**Firewall §8 (LS rev-c, Decision D): the gold set is HUMAN-drafted — an LLM-drafted gold set is
banned**, because the inter-annotator ceiling it sets is the eval's meaning.

## The corpus partition (MASTER-GOLDPROBE-31 — verified against content/daily-posts/)
- **GOLD-CANDIDATE (hand-authored, pending Rod's per-post confirmation):** 2026-02-28 ·
  2026-03-12-openclaw-parallel-agents · 2026-04-03-pin-your-context-window ·
  2026-04-21-quantization-survey · 2026-05-09-week-in-local-ai · 2026-05-27-attention-equation ·
  2026-06-22-announcement-sample. (~7 posts, multiple formats.)
- **EXCLUDED, hard (the circular-test trap):** 2026-07-12-llmals-render-proof and
  2026-07-13-tweet-spotlight-e2-proof — authored BY the provider under eval; grading the model
  against its own output proves consistency, not correctness. 2026-07-04-fixture-* — a fixture.
  Rod: if any "candidate" above was actually machine-assisted, demote it to excluded — say so,
  don't stretch.

## Rod's act (target: one sitting, ~10 pairs)
1. **Retro pairs (~6-7, minutes each):** for each confirmed hand-authored post, write the BRIEF
   you would have given — 2-6 sentences of intent: topic, angle, format if you knew it, the
   points that mattered. **The leak trap + its mitigation:** write the brief from the source
   material and your memory of intent — do NOT paraphrase the yaml while looking at it, or the
   eval inherits the answer inside the question. Close the file, write the brief, then pair them.
2. **Fresh pairs (2-4, the clean core):** pick 2-4 topics you'd genuinely post; write the brief
   FIRST; then hand-author the `video:` block cold (no provider run). These are the highest-value
   pairs — zero retro contamination — and double as real content you can ship.
3. **Format coverage:** ensure the set spans the format system, weighted toward the daily
   workhorse (tweet-spotlight/clip-commentary per D2a Case B) — at least one pair per live
   format; if a live format has no hand-authored exemplar, that's a fresh-pair slot.

## Pair file format (proposed; LLMALS-HUD confirms or adjusts at harness-build — don't bikeshed)
One file per pair in the platform repo: `content/eval-gold/hud/NN-<slug>.md` —
frontmatter = the expected `video:` block verbatim; body = `## Brief` with the prose.
The dir is OUTSIDE content/daily-posts/ so nothing renders or publishes from it, and the harness
loads pairs with the same content-collections pattern it already uses. `NN` is identity (§5).

## What unblocks when this lands
LLMALS-HUD SOW-08 §D in order: composition-root CLI → byte-faithful eval over the pairs →
the operator briefs real HUDs → **the sustainable-authoring verdict** — the Rev-10 north star
itself. The single end-to-end proof deliberately did not answer sustainability; this corpus is
what makes that question answerable.

## Escalations (name them early)
- Rod can't confirm hand-authorship on enough posts → fewer retro, more fresh; a smaller clean
  set beats a larger contaminated one (the ceiling is the point).
- A format's schema has drifted since a candidate post was written → the pair pins to CURRENT
  cc.DailyVideoSchema (hand-migrate the block while authoring; note it in the pair file).

---
**AMENDMENT 2026-07-14 (operator-directed, ruled as RULING-005):** the human-drafted-only rule above governs the SEED corpus only. The gold set GROWS via human-BLESSED promotion - every L5 spot-check the operator approves is promoted into gold with provenance promoted-blessed, at zero marginal cost. Never unblessed machine output. See ruling/RULING-005-gold-set-doctrine.md - it is the governing statement; this kit stands as the seed procedure.
