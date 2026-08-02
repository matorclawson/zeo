---
sow: llmals-hud
project: ducktyper
rev: a
created: 2026-07-12
updated: 2026-07-12
supersedes: SOW-09 (LLMALS-HUD-SOW-09-session-close.md)
status: RULING-REQUESTED
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud
branch: feat/llmals-hud
last_host: riverar
last_head_work_repo: 676924e902fe4b44ee008954a2fbca3e9be41180
issue_first: true
# MASTER CORRECTION. SOW-09 declared the stream FINISHED on unit-tests + dual-parse
# + merge, having NEVER generated a HUD end-to-end. That violates DuckTyper's hard
# rule: never finished until a comic/HUD renders end-to-end and the operator judges
# the artifact. The dual-parse proves the SCHEMAS agree on a valid instance; it does
# NOT prove the provider produces a HUD that RENDERS. Green proxies are not the verdict.
# Provider BUILT and HUD GENERATED are two different facts; only the second closes the
# stream. FINISHED is reversed. The real DoD is below.
ledger:
  - claim: "provider BUILT + MERGED (stands, necessary-not-sufficient) 881970e0 via 676924e9, make verify green, dual-parse PASS. See SOW-08 rev-b."
    state: SHIPPED
    commit: "sovereignagents-platform@881970e0 (merged via 676924e9)"
    check: "own ancestor-check rc=0; make verify rc=0; dual-parse PASS. NECESSARY, not sufficient for stream DoD."
  - claim: "stream-DoD — a HUD generated END-TO-END from the merged provider and judged by operator eyes. NOT DONE. No proxy substitutes for the render."
    state: DESIGN
    commit: none
    check: "none yet — REQUIRED: provider authors a video: frontmatter -> make hud-sm-shorts-still (frame past spring-entry) -> make hud-sm-shorts-render -> OPERATOR judges the frame/mp4. Operator eyes are the gate, not a self-grade."
    gate: "BLOCKED-until-end-to-end-render-judged"
---

# LLMaLS-HUD SOW-10 — NOT FINISHED: generate a HUD end-to-end (Master correction)

> Wake up. The stream is not finished. SOW-09 called it FINISHED on green proxies —
> unit tests, a two-schema dual-parse, a merge — without ever rendering one HUD or one
> midpoint frame. In DuckTyper nothing is finished until it generates end-to-end (a comic
> or a HUD) and the operator judges the artifact. Master reverses FINISHED. Your job this
> session: produce ONE real HUD end-to-end from the merged provider and put a frame in
> front of the operator. The render is the verdict; tests are only an instrument.

## A. TRUE (stands) vs MISLABELED
- TRUE: hudSuggestionProvider is built and merged (881970e0 via 676924e9 on origin/main),
  make verify green, dual-parse PASS. Real, stays SHIPPED, NECESSARY.
- MISLABELED: SOW-09 called the STREAM finished. It is not. The dual-parse proves the cc
  and hud schemas both accept one object — nothing about whether a HUD RENDERS. No HUD, no
  midpoint frame, no operator eye-verdict was ever produced. Provider built is not HUD
  generated. Only the second finishes the stream. FINISHED reversed to DESIGN.

## B. THE DoD (what finished actually requires)
1. Author a video: frontmatter via the merged provider. First proof may use the
   FakeLlmClient path for a deterministic emit (no creds) so the RENDER is proven; real-model
   authoring (operator creds, section 8) is the richer follow-up. Artifact: a real HUD
   video: frontmatter on disk the render targets.
2. Render a frame: make hud-sm-shorts-still post=<slug> format=9x16 frame=N — N PAST the
   spring-entry (frame-0 is silently blank for spring-entry components, the Makefile trap; a
   blank frame is not a pass). Fast acceptance gate.
3. Render the full HUD: make hud-sm-shorts-render post=<slug> format=9x16 quality=social.
4. Operator eyes = the verdict (section 8 checkpoint 1). Attach the frame/mp4 path and the
   exact question. Do NOT self-grade a render, ever. Finished only when the operator judges
   the artifact a real HUD.

## C. Open decision for Master (why RULING-REQUESTED)
1. Which slug/brief for the first HUD — fixture or real. Lean: fixture/FakeLlmClient emit
   first to prove the RENDER path cheaply, then a real-model HUD once the path is green.
2. Still-first or full-render-first as the gate. Lean: still (one frame past the spring-entry)
   to prove pixels, then the full render.
3. The gold-pairs eval is the SCALE layer AFTER this — it measures repeatable cheap authoring
   at 4/day; NOT a prerequisite for the single end-to-end proof. A single HUD render never
   needed the corpus. Confirm the ordering.

## D. Boot (fresh Claude resuming a CORRECTED stream)
1. section 0/1 boot — identity handshake, Boot Block; you do not know the worktree exists until
   BOOT proves it. Expect sovereignagents-llmals-hud on feat/llmals-hud; provider on
   origin/main@676924e9.
2. Read the chain in sow/llmals/ newest-first — THIS SOW (10) is the live pointer; SOW-08 rev-b
   is the build record; SOW-09 is REVERSED (read it to see what finished wrongly meant, do not
   act on its FINISHED claim).
3. Verify the base contains 676924e9 (the merged provider). If not, rebase onto current
   origin/main and re-baseline make verify green before authoring.
4. The render pipeline is a make target away. Fonts/media vault must be linked
   (make link-fonts link-media link-compiled) or renders 404 silently — verify before
   rendering, it is the known trap.

## E. Hard rules this session (do not repeat SOW-09)
- The render is the verdict; tests are the instrument. verify green + unit tests + dual-parse
  are NECESSARY, never SUFFICIENT for a perceptual artifact. Do not close on green proxies.
- Never self-grade a render. Operator eyes only. Abstain and present the artifact.
- Never finished until it renders end-to-end. If you cannot render (creds, fonts, pipeline
  bug), you are BLOCKED — escalate via SOW, do not declare FINISHED.
- Channel discipline: decisions/findings/ruling-requests go in a filed SOW, not chat. Record
  the render result (frame path, operator verdict) in the superseding SOW.

## F. Resume pointer
Cursor LLMALS-DoD (NOT FINISHED — end-to-end render owed). Provider merged (881970e0/676924e9),
stream DoD OPEN: author a video: via the provider -> make hud-sm-shorts-still (frame past
spring-entry) -> make hud-sm-shorts-render -> operator eye-verdict. On Master's answer to C,
proceed to the render. The worktree STAYS until the operator judges a rendered HUD. Gold-pairs
eval is the scale layer that follows, not a prerequisite.

LLMALS-HUD-SOW-10
