---
sow: llmals-hud
n: 55
predecessor: llmals-hud-SOW-54-phase-ls-llm-language-server.md
legacy_name: LLMALS-HUD-Charter-Rev1.md
project: ducktyper
corpus: org
rev: 1
created: 2026-07-11
updated: 2026-07-11
supersedes: none
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: <resolve on boot — the sows worktree path on your device>
work_repo: sovereignagents-platform
work_worktree: <resolve on boot — the platform worktree path on your device>
branch: feat/llmals-hud            # fork from CURRENT integration tip, NOT aaffb5cd (Rev AG standing note)
last_host: <resolve on boot>
last_head_sow_repo: <resolve on boot>
last_head_work_repo: <resolve on boot — the integration tip you fork from>
issue_first: true
# This charter is a DESIGN memo — it defines the stream, not a shipped claim.
# The ledger below is the GATED WORK PLAN: each entry is state:DESIGN (planned,
# not built) with the check that WILL prove it once built. No SHIPPED claims yet —
# nothing is built. First real act is BOOT + recon, per §0/§1.
ledger:
  - claim: "hud-ls-thin-instance — the classify-1-of-N + extract-bounded-fields adapter emitting frozen video: frontmatter via the existing SuggestionProvider seam"
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: eval against HUD's gold prose→frontmatter pairs (byte-faithful on the frozen DailyVideoSchema); make verify green on platform"
  - claim: "north-star-DoD — the operator can author a HUD by BRIEFING LLMaLS instead of hand-writing yaml-markdown, repeatably"
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: operator authors N real HUDs via brief→LLMaLS→frozen frontmatter→render, and reports it is faster + sustainable vs hand-authoring (the operator's verdict, perceptual)"
---

# CHARTER — LLMaLS-HUD: the HUD authoring lane (build the thin instance the seam was designed for)

## The north star (governs every decision in this stream)
**Does this let the operator author HUDs sustainably — 4 a day, every day, for 365 days, without the manual-work cost that killed every prior attempt?** The operator ran OpenCLAW Daily in early 2026 and STOPPED it — not because it couldn't produce a post, but because hand-authoring meant 4–5am bedtimes. Same with the 2025 Canva comics: shipped, then stopped, because manual time couldn't hold the pace. **Audiences punish disappearance more than they punish waiting.** So this stream's DoD is NOT "LLMaLS emits one HUD frontmatter" — it is "the operator authors HUDs by briefing LLMaLS instead of hand-writing yaml, repeatably and sustainably." Sustainable authoring, not a single successful emit. If a design choice makes the authoring loop faster/more reliable for the operator, it wins; if it only makes the engine more elegant, it does not.

## What you are building (and what you are NOT)
You are building the **thin HUD instance** of an engine that ALREADY EXISTS and is PROVEN. Per the LS foundation (Phase LS Rev AG, merged, 199 green on integration):
- The **`SuggestionProvider` seam** is built and vocabulary-agnostic: `buildRequest → StructuredRequest` + `runSuggestion`. **Episode is its byte-identical first instance.** The HUD instance is the SECOND instance of the same seam.
- The seam was DESIGNED for this: "not a HUD reimplementation" (§0.c). You instantiate it, you do not rebuild it.
- The doctrine seam is pinned: **LLM → frozen source a human accepts, NEVER → IR.** LLMaLS emits the `video:` frontmatter (frozen, auditable, human-editable source); the HUD pipeline compiles that. You never emit IR or JSON directly — you emit the frozen authored source.

**The shape of the HUD instance (from V2d recon + LS Rev AG):** a thin adapter that does **classify-1-of-N** (which of the HUD formats is this prose?) + **extract bounded fields** (pull the format's required content fields from the prose) → **one `video:` frontmatter** (the frozen source the HUD pipeline consumes). It is a classifier + bounded extractor, not a generator — small, seam-pre-pinned, bounded.

## THE HARD GATE (this stream cannot start its core build until this fires)
Per LS Rev AG, the HUD-LS instance is **GATED on HUD freezing `DailyVideoSchema`** (HUD-1 + HUD-8 — the 9 formats). Building against an unfrozen schema is the moving-target trap LS correctly routed around. So:
- **BEFORE the core build:** confirm HUD has frozen `DailyVideoSchema` (HUD-1 landed + HUD-8 — the 9 formats — landed, schema frozen). Per HUD Rev G, HUD-1 was landed (render-verdict pending), HUD-8 comes after HUD-RH → HUD-2. **Verify current state by reading HUD's latest SOW revs and the actual schema bytes — do not assume from this charter.**
- **If the schema is NOT yet frozen:** this stream does its RECON + DESIGN half (map the seam, the gold pairs, the classifier design) against what exists, then HOLDS on the freeze — status `BLOCKED`, lifecycle `ESCALATION`, gated-on named. Do NOT build the instance against a moving schema.
- **If the schema IS frozen:** proceed to the core build against the frozen `DailyVideoSchema`.

This is a real gate. Respect it — the moving-target trap is a paid failure LS already routed around, and repeating it wastes the stream.

## First moves (§0/§1 — you do not know where you are until BOOT proves it)
1. **Message-1 identity handshake:** echo Stream `llmals-hud` · SOW `LLMALS-HUD-Charter-Rev1` · DoD (the north-star sentence above).
2. **Boot Block 1** (the §1 read-only diagnostic block) — assume NO worktree exists for this stream until boot proves otherwise.
3. **Fork from the CURRENT integration tip, not `aaffb5cd`** (Rev AG standing note — integration moved since the LS merge; BR/WP/HUD/SEAM all landed). Verify the tip; your `last_head_work_repo` is that tip.
4. Provision per the §10 worktree ritual (npm ci, link-fonts, the type-producers — LLMaLS is TypeScript on the platform side; the D1 type-starvation paid-failure applies).

## The build plan (recon → design → gated build → eval), gated per the hard gate
1. **RECON (read-only, no gate needed, do now):**
   - Read the `SuggestionProvider` seam bytes — `buildRequest`/`StructuredRequest`/`runSuggestion` and the episode instance as the reference (`suggestion-provider.ts`, the episode `buildRequest`). The episode instance is your template; the HUD instance mirrors its shape with HUD vocabulary.
   - Read HUD's `DailyVideoSchema` + the 9 formats (`hud-sm-shorts/schemas/`, the discriminated union) — is it frozen? What are the 9 formats to classify among? What bounded fields does each require?
   - Find HUD's GOLD PAIRS (prose → frozen frontmatter examples) — these are your eval corpus. If they don't exist, that's a coordination item with HUD (you need gold pairs to eval against; flag it).
   - Read the pinned seam contract (`LLM → frozen source, never IR`) so the emitter emits `video:` frontmatter, not JSON/IR.
2. **DESIGN (propose to Master before building):** the classifier (classify-1-of-N over the 9 formats) + the bounded-field extractor per format + the frontmatter emitter. File it as a design rev for Master's ruling — the design fork (how the classifier is structured, how bounded extraction maps to each format's schema) is a ruling, not a self-grant.
3. **BUILD (gated on schema freeze + design ruling):** the thin instance against the frozen `DailyVideoSchema`, mirroring the episode instance's shape on the vocabulary-agnostic seam.
4. **EVAL (the verdict):** run the instance against HUD's gold prose→frontmatter pairs — byte-faithful emission on the frozen schema is the mechanical check; the operator authoring real HUDs via brief→LLMaLS and reporting it sustainable is the north-star verdict.

## Coordination (this stream runs parallel to EDITORIAL-DESIGN; they JOIN later)
- **EDITORIAL-DESIGN is building the ARTIFACT-LAYER linter in parallel** (safe-area, anim-count — lints the compiled IR/HUD-JSON, no dependency on you). You two run independently now.
- **The JOIN:** when you land the HUD-LS instance (LLMaLS feeds both pipelines) AND EDITORIAL-DESIGN lands the artifact linter, the **source-layer linter** becomes buildable as ONE build for both products — because LLMaLS is now the shared authoring front-end. That source-layer linter is the join deliverable, chartered after both streams land. Do NOT build the source-layer linter in this stream — it's the join, and it depends on both halves.
- **The operator's explicit plan:** even if you (LLMaLS-HUD) are midflight when EDITORIAL-DESIGN finishes its artifact linter, the operator can start authoring good episodes while waiting for you. So your being midflight blocks nothing — the artifact linter and current authoring proceed without you. You are not on anyone's critical path to block; you are the sustainability multiplier that lands when it lands.

## Scope fences (the circle of control)
- **You build the HUD INSTANCE, not the seam** (the seam is proven; instantiate it). If you find yourself wanting to change `SuggestionProvider` itself, STOP and escalate — that's shared-surface, LS's owned engine, ask-first.
- **You emit FROZEN SOURCE (`video:` frontmatter), never IR/JSON.** The pinned seam is doctrine.
- **You do NOT freeze `DailyVideoSchema`** — that's HUD's (HUD-1/HUD-8). You build against it once frozen; if it's not frozen, you hold. Coordinate, don't reach into HUD's schema.
- **The 922 hold fixture / §Y.15 toolchain reconciliation** (LS in-lane housekeeping) is NOT yours — it's LS's, explicitly "not worth doing just to seem busy."
- Anything you notice outside your scope: RECORD in findings, ESCALATE, never fix in-stream.

## Standing gates and doctrine (§14/§15/§6/§7 — you are held to modern doctrine)
- Every SOW you author carries the §15 identity block + the §14 ledger (SHIPPED claims bind commit + non-empty check, or explicit `check: "none — <reason>"` for perceptual verdicts). This charter models it; your revs must too. (The prior LS SOW predates this doctrine — you author to the MODERN schema.)
- **Presence ≠ behavior:** "the instance emits a frontmatter" is presence; "the emitted frontmatter renders a correct HUD AND the operator finds authoring sustainable" is behavior. Your DoD is behavior.
- **The render/operator verdict is the verdict** — a byte-faithful emit is necessary, not sufficient; the operator authoring sustainably is the real DoD.
- **Every consequential block anchors to its worktree (§15 F4) and ends with a block-id `LLMALS-HUD-<TAG>-<SEQ>` (§15 F5).**
- **Every relay names sender AND intended recipient** (Master Claude → LLMaLS-HUD Claude), so a misrouted message gets rejected by the wrong recipient.

## DoD (the terminal this stream is graded against)
The HUD-LS thin instance, built on the proven seam against the FROZEN `DailyVideoSchema`, eval'd byte-faithful against HUD's gold pairs, AND — the north-star verdict — the operator authoring real HUDs via brief→LLMaLS→frozen-frontmatter→render and confirming it is faster and sustainable versus hand-authoring the yaml. Not "it emits once" — "the operator can author this way every day without the 4am cost."

## Changelog
- **Rev 1 — 2026-07-11:** chartered. The HUD authoring lane: instantiate the proven `SuggestionProvider` seam as the thin HUD instance (classify-1-of-N + bounded extract → frozen `video:` frontmatter). Hard-gated on HUD freezing `DailyVideoSchema` (HUD-1 + HUD-8); recon+design now, build on freeze. Runs parallel to EDITORIAL-DESIGN's artifact linter; joins it for the source-layer linter. North star: sustainable HUD authoring (the operator's 365-days-without-a-bump test), not a single emit. Written to modern §14/§15 doctrine (the prior LS SOW predates it).

LLMALS-HUD-CHARTER-01
