---
sow: llmals-hud
project: ducktyper
rev: a
created: 2026-07-14
updated: 2026-07-14
supersedes: SOW-13 rev-c (LLMALS-HUD-SOW-13-e2-port-MERGED-rev-c.md)   # 13 is closed; 14 is the current status head
status: HELD              # a CHOSEN wait on sequencing (three named, correctly-owned triggers) — not BLOCKED, nothing obstructing
lifecycle: HANDOVER       # genre: the stream's current status + resume pointer for Master (or a fresh Claude)
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud
branch: feat/llmals-hud
last_host: riverar
last_head_sow_repo: 22ec9c3    # sows: the rev-b restore (record whole). Tripwire: origin/main must contain it
last_head_work_repo: 4599628e  # platform origin/main tip: E2 port merge (5a5f5a82) + fixture post (4599628e)
issue_first: true
# STATUS: HELD, cleanly at rest. Two DoDs shipped and merged (pipeline end-to-end proof;
# TweetSpotlight E2 port), both operator-judged. Nothing in flight, nothing obstructed,
# nothing self-authorized. Three named triggers, each owned elsewhere:
#   (a) cover-bake  — HELD on ARCH-SEP's @sa/image cover-design conversion (chartered, queued)
#   (b) scale eval  — HELD on Master's HUD gold pairs (the north-star trigger)
#   (c) real-model CLI — named, later
# Also recorded: a filing violation (SOW rev overwritten in place) and its forward recovery.
ledger:
  - claim: "pipeline-DoD — a full HUD authored by the merged provider and rendered END-TO-END, operator-judged. The north-star proof: brief → provider → video: → post → rendered HUD."
    state: SHIPPED
    commit: "sovereignagents-platform@e459fdb8"
    check: "BEHAVIORAL: make hud-sm-shorts-render post=2026-07-12 format=9x16 quality=social → rc=0, 1786/1786 frames rendered+encoded, 9.2 MB mp4; delayRender/Inter hang grep=0. PERCEPTUAL: operator verdict 'yes, it works end to end!'. Detail: SOW-12."
    gate: "make hud-sm-shorts-render + operator eye-verdict"
  - claim: "TweetSpotlight-E2-port — Hook + Main scene bodies forward-ported onto SceneBand/hudScale, matching the six E2 siblings. MERGED to main."
    state: SHIPPED
    commit: "sovereignagents-platform@5a5f5a82 (MASTER-MERGE of 2dfc210e)"
    check: "BEHAVIORAL: make verify rc=0; durability git merge-base --is-ancestor 2dfc210e origin/main rc=0. PERCEPTUAL: operator verdict 'it does look like its siblings' on the full 2026-07-13 render. Iterated once — see SOW-13 rev-b §B. Detail: SOW-13 rev-b/rev-c."
    gate: "make verify + operator eyeball vs E2 siblings"
  - claim: "render-proof artifacts landed on main as proof-of-record (the vehicles the operator's verdicts were given on)."
    state: SHIPPED
    commit: "sovereignagents-platform@e459fdb8 (announcement proof) + @4599628e (tweet-spotlight fixture)"
    check: "git show origin/main:content/daily-posts/2026-07-12-llmals-render-proof.md and :2026-07-13-tweet-spotlight-e2-proof.md → both readable (byte-verified on origin/main)."
  - claim: "record integrity — SOW-13 rev-b was erroneously overwritten in place by rev-c (9b0f249); restored forward, chain whole."
    state: FINDING
    commit: "sovereignagents-sows@22ec9c3"
    check: "grep -m1 '^rev:' on LLMALS-HUD-SOW-13-e2-port-plan.md → 'rev: b'; on ...-MERGED-rev-c.md → 'rev: c'; grep 'flying around' in rev-b → present (the §B iteration record recovered, content-verified not marker-verified). rev-a → rev-b → rev-c walkable; rev-c's 'see rev-b §B' pointer resolves."
  - claim: "cover-bake — bake the templated @sa/image cover as the video's first frame (frame 0 is currently black). NOT STARTED — held on a named upstream dependency."
    state: DESIGN
    commit: none
    check: "none yet — REQUIRED once chartered: cover renders as frame 0 through the CONVERTED (adapter-based) cover designs + operator eye-verdict. Blocked-by-choice on ARCH-SEP's @sa/image conversion (§C.a)."
    gate: "HELD-on-ARCH-SEP-cover-conversion, then rebase, then Master's charter"
---

# LLMaLS-HUD SOW-14 — status: HELD, two DoDs shipped, three named triggers

> Status for Master. The stream is cleanly at rest: the pipeline end-to-end proof and the
> TweetSpotlight E2 port are both SHIPPED, MERGED, and operator-judged; the record is whole;
> nothing is in flight and nothing is obstructed. What remains is three triggers, each owned
> elsewhere. This SOW is the resume pointer.

## A. What this stream shipped (both operator-judged, both on main)
1. **The pipeline proof (SOW-12).** A prose brief → the merged `hudSuggestionProvider` → a validated `video:` frontmatter → a daily-post → a rendered HUD, judged by the operator's eyes ("yes, it works end to end!"). The first full HUD authored-and-rendered end-to-end — the north-star proof the chain drove toward. It was earned the hard way: the render mandate surfaced a real font hang (`TweetSpotlight` module-scope `delayRender`) that every green gate was blind to; the stream BLOCKED on the real thing rather than falsely finishing (SOW-09 reversed → SOW-10 correction → SOW-11 honest block), the font-infra unit fixed it (`865bfea6`), and the render then completed.
2. **The TweetSpotlight E2 port (SOW-13).** The layout that completed render exposed — old by birth order (`c8b5d0a2`, authored after the E2 arc) — forward-ported onto `SceneBand`/`hudScale`, matching its six siblings. `make verify` green, operator verdict "it does look like its siblings." Merged `5a5f5a82`. That closes the HUD-RECOVERY → LLMaLS recovery loop.

## B. The two lessons this stream paid for (kept, not buried)
- **Green ≠ done for anything perceptual.** The E2 port's *first* Main compiled, typechecked, linted, and passed `make verify` — and looked wrong (three loose `align="distribute"` children flung the heading detached; the operator: "flying around detached… not on the same level of quality as the others"). Only eyes caught it. Recon showed the siblings group heading+`Hairline`+bullets in a tight inner column and use `align="center"` for sparse scenes; the fix matched the precedent and the re-render passed. Full record: **SOW-13 rev-b §B**.
- **A cross-reference is a preservation constraint.** I overwrote SOW-13 rev-b in place while filing rev-c — severing the very "see rev-b §B" pointer rev-c declared. Recovered forward (`22ec9c3`), content-verified (checked the iteration text was back, not just the rev marker). The mechanical rule is canon (§5: a SOW revision is a NEW incremented file; the only in-place exception is fixed-name index docs). The sharper, general rule banked: **before a write, check whether it would break a pointer another artifact — or the one you're writing — declares.** Master banked a shared half: a correction written against an unverified tree state can land on already-changed ground (content-address the tree before acting on it, including before issuing a fix).

## C. The three triggers (HELD — chosen waits on sequencing, each owned elsewhere)
**(a) Cover-bake — HELD on ARCH-SEP's `@sa/image` cover conversion (chartered, in their queue after the comic swaps).** The video's frame 0 is black: a templated cover exists (`hud-sm-shorts-cover` in `@sa/image` — `playwrightRenderer.ts:21,39`, cover designs, `pickVideoDesign`, CLI-invoked) but `root.tsx:12-16` decoupled thumbnails from Remotion, so `render.mjs` never bakes it as frame 0 — both halves exist, unwired. Master's sequence: (1) ARCH-SEP converts the cover designs (`comicCover/designs/*`, `videoCover/designs/*`) off hardcoded `import { colors } from "@sa/brand"` onto the adapter; (2) I rebase onto a main carrying both the E2 port and that conversion; (3) Master charters my **narrow** piece — author the cover-content fields the existing `VideoCover` schema / `generateVideoCover` already read (the content path exists; the adapter feeds the brand). Building before step 1 would force hardcoded brand values or a competing brand-access idiom — breaking the fence ARCH-SEP is building. **Not started; not touching the cover surface.**

**(b) Scale / sustainability eval — HELD on Master's HUD gold pairs.** This is the trigger that matters for the Rev-10 law: the pipeline *can* render a HUD (proven); whether the operator can **brief it at cadence** — publish daily without the manual cost that killed prior attempts — is unproven and needs the eval corpus. Master's carried dependency.

**(c) Real-model authoring CLI — named, later.** Both render proofs used the FakeLlmClient path (deterministic, no creds) to prove the *render*; real-model authoring (operator creds, §8) is the richer follow-up. Not urgent.

## D. Resume pointer (for Master or a fresh Claude)
- **Ground:** work_worktree `sovereignagents-llmals-hud`, branch `feat/llmals-hud` @ `806465c7`; `origin/main` (platform) @ `4599628e` — carries the provider (`881970e0`/`676924e9`), the font fix (`865bfea6`), the E2 port (`5a5f5a82`), and both proof posts. **First check on resume:** `git merge-base --is-ancestor 22ec9c3 origin/main` in sows (record durable) and content-address `origin/main` in platform live (the trunk moves).
- **On trigger (a):** when ARCH-SEP's `@sa/image` cover conversion lands → rebase onto that main → take Master's cover-content charter → recon the converted cover designs + `generateVideoCover`'s content read BEFORE editing → author content through the adapter → render → **operator eye-verdict** (a cover is perceptual; never self-graded).
- **On trigger (b):** when the gold pairs land → the scale eval (byte-faithful over the corpus) answers the sustainability question, which the single end-to-end proof deliberately did not.
- **Standing:** recon-before-build; a SOW revision is a new file; every block anchored + block-id'd; the render/cover/layout is the operator's verdict, never mine.

## E. Chain
08 rev-b (provider merged) → 09 (reversed) → 10 (correction) → 11 rev-b (render blocked → font-infra) → 12 (pipeline SHIPPED) → 13 rev-a/b/c (E2 port SHIPPED + MERGED; cover finding raised → routed) → **14 (status: HELD, three named triggers, resume pointer)**.

LLMALS-HUD-SOW-14
