---
sow: llmals-hud
n: 57
predecessor: llmals-hud-SOW-56-e2-port-merged.md
legacy_name: LLMALS-HUD-SOW-13-e2-port-plan.md
project: ducktyper
corpus: org
rev: b
created: 2026-07-14
updated: 2026-07-14
supersedes: SOW-12 (LLMALS-HUD-SOW-12-closeout-pipeline-proven.md)   # rev-a was the plan; rev-b is the result. Chain head is now SOW-13
status: SHIPPED           # E2 port complete, make verify green, operator-judged sibling-quality. MERGE pending MASTER-MERGE
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud
branch: feat/llmals-hud
last_host: riverar
last_head_work_repo: 2dfc210e   # the E2 port commit (feat/llmals-hud) — pushed; awaiting MASTER-MERGE onto main
issue_first: true
# E2 PORT SHIPPED, operator-judged. TweetSpotlight Hook + Main forward-ported onto
# SceneBand/hudScale (2dfc210e). make verify rc=0; operator verdict on the full render:
# "it does look like its siblings." ITERATED once: the first Main used three loose
# align=distribute children (heading flung to top, detached, empty band) — the OPERATOR
# CAUGHT IT at the eyeball; the fix groups heading+Hairline+bullets in a tight inner
# column with align=center (the QuickTip/ConceptOfTheDay sibling pattern). The eyeball
# gate working as designed. Merge pending MASTER-MERGE. FINDING raised below: the cover
# gap (black frame 0) — a templated cover exists but isn't baked as the video's frame 0.
ledger:
  - claim: "TweetSpotlight-E2-port — Hook + Main scene bodies forward-ported onto SceneBand/hudScale, matching the six E2 siblings. The layout the pipeline render exposed, modernized."
    state: SHIPPED
    commit: "sovereignagents-platform@2dfc210e (feat/llmals-hud; awaiting MASTER-MERGE onto main)"
    check: "BEHAVIORAL: make verify rc=0 (full gate). PERCEPTUAL: operator eyeball on the full 2026-07-13 tweet-spotlight render — 'it does look like its siblings.' Iterated once (Main distribute→grouped/center) after the operator caught the first attempt."
    gate: "make verify + operator eyeball vs E2 siblings (both passed)"
---

# LLMaLS-HUD SOW-13 rev-b — TweetSpotlight E2 port SHIPPED (operator-judged), + a cover finding

> rev-a was the plan; rev-b is the result. The Hook + Main scenes are forward-ported onto
> SceneBand/hudScale (`2dfc210e`), `make verify` green, and the operator judged the full
> render **sibling-quality**. Merge pending MASTER-MERGE. One honest iteration is recorded
> (the eyeball caught my first Main). A separate finding — the black cover frame — is raised
> for Master's ruling at the end.

## A. What shipped
`TweetSpotlight.tsx` Hook + Main scene bodies recomposed onto `SceneBand` + `hudType` roles (E.1: hook line → `hudType.headline`; E.2: hero card as a `SceneBand` child sized from local `CARD_LAYOUT`, `cardRise` unchanged). Old per-AR layout literals dissolved; the card SVG build, `InterCardFont`, `VideoShell`, `CtaScene`, schemas untouched (scope fence held). Committed `2dfc210e` on `feat/llmals-hud`; `make verify` rc=0.

## B. The iteration (the eyeball gate working — recorded honestly, not buried)
My **first** Main was wrong: I made `SectionHeading` + `BulletList` + attribution three LOOSE `align="distribute"` children, so `space-evenly` flung the heading to the top (detached, reading tiny) and spread thin content across the whole band — the operator's verdict: "too small and somehow flying around detached… not on the same level of quality as the others." Correct catch. The recon (E2-97) showed every sibling GROUPS heading + `Hairline` + bullets in a tight inner column (`gap: L.gap * 0.5`) and the sparse single-column ones (QuickTip, ConceptOfTheDay) use `align="center"`, not `distribute`. The fix (`port-tweetspotlight-e2-mainfix-v1`) applied both. Re-render → operator: "yes, this looks better… it does look like its siblings." The eyeball caught what green gates could not — layout is perceptual, and self-grading it would have shipped the detached version.

## C. Merge-pending
Bringing commit `2dfc210e` to Master for **MASTER-MERGE** (verified ancestor-check) onto main. Nothing self-merged. The tweet-spotlight fixture post (`content/daily-posts/2026-07-13-tweet-spotlight-e2-proof.md`) is the render vehicle — untracked; whether it lands as proof-of-record is Master's call (as with the announcement proof).

## D. FINDING for Master's ruling — the cover gap (RAISE, not build)
The operator observed the video's **first frame is black**. Byte-grounded (recon E2-102):
- A **templated video cover exists** in `@sa/image`: `hud-sm-shorts-cover` kind (`packages/image/src/renderer/playwrightRenderer.ts:21,39`, `entry.tsx:30`), cover layouts/designs (`covers/layouts.ts`, `covers/comicCover/designs/*`), `pickVideoDesign` (`covers/comicCover/pickDesign.ts:19`), invoked via CLI (`make image-hud-sm-shorts-thumb-one post=…`, Makefile).
- It is **decoupled from the video render.** `packages/hud-sm-shorts/src/root.tsx:12-16`: thumbnail compositions were removed from Remotion — "thumbnails are now produced by `@sa/image/covers/videoCover/*` via CLI, not by Remotion." `render.mjs` produces the mp4 with **no cover as frame 0**, so frame 0 is the Hook's spring-entry start = blank/black.
- **The gap:** the templated cover is generated separately (for thumbnails/social) but never baked as the video's first frame. The operator wants it baked in automatically as frame 0.
- **Proposal (for Master to rule/route):** bake the `@sa/image` `hud-sm-shorts-cover` as the video's opening frame(s) — e.g. a cover "hold" prepended in the video composition, or composited in `render.mjs`. This is **cross-package** (hud-sm-shorts render ↔ @sa/image cover) and touches the composition structure, so **ownership is Master's call** — it may fit this stream (I own the hud-sm-shorts surface and I'm in the render loop) or a cover-focused stream. This is the same "both halves exist but aren't wired" class Master has been banking. **I raise it; I do not start it** (scope discipline — no self-authorized cross-package charter).

## E. Chain
SOW-12 (pipeline SHIPPED) → **13 rev-a (E2 port plan) → rev-b (E2 port SHIPPED, operator-judged sibling-quality, merge-pending; cover finding raised)**. Next: MASTER-MERGE of `2dfc210e`; Master's ruling on the cover finding.

LLMALS-HUD-SOW-13
