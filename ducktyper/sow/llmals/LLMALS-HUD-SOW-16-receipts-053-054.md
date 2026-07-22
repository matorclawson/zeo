---
sow: llmals-hud
n: 16
rev: a
schema_rev: 16
project: ducktyper
created: 2026-07-22
updated: 2026-07-22
supersedes: LLMALS-HUD-SOW-15-resync-ep01-reception.md
status: HELD              # RESTING (Rev 16 terminal-state) — chosen wait on three named triggers, each owned elsewhere; nothing owed now
lifecycle: HANDOVER       # genre: two ruling receipts + heal + resume pointer for the next seat
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: sovereignagents-llmals-hud
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud
branch: feat/llmals-hud
last_host: riverar
last_head_sow_repo: 43ce390      # org HEAD this SOW is written against (§SHARED-MAIN — read live at RECON-02, not from memory); the filing commit descends from it, durability proven below
last_head_work_repo: 4599628e    # platform origin/main tip carried from SOW-15; unchanged (no code this SOW); VERIFY LIVE at resume — platform worktree not under its old name in current siblings
issue_first: true
# RECEIPTS + STAND-DOWN. Two rulings landed against llmals-hud since SOW-15: RULING-054
# (namespace disposition — ratifies my SOW-15 §C flag as law) and RULING-053 (engine-split
# Phase 0 — THE ONE RULE now binds every ducktyper stream). This SOW cites both (citation is
# the receipt), states SOW-15's real on-disk filename to heal 054's requested_by-ghost WARN,
# and adopts my RULING-053 boundary line. HELD is unchanged and terminal-state-conformant
# (HELD is RESTING, Rev 16 §5). No code this session — receipts only.
ledger:
  - claim: "RULING-054 (llmals namespace disposition) received and cited; SOW-15's real on-disk filename stated to heal 054's requested_by-ghost WARN."
    state: FINDING
    commit: "org@43ce390 (HEAD written against; this SOW's filing commit is the receipt record — durability proven below. Ground: ducktyper/ruling/RULING-054-llmals-namespace-disposition.md, read to EOF, 67 lines)"
    check: "ls ducktyper/sow/llmals/LLMALS-HUD-SOW-15*.md → LLMALS-HUD-SOW-15-resync-ep01-reception.md (real name); RULING-054 requested_by = LLMALS-HUD-SOW-15-resync-AND-ep01-reception.md (differs by '-and-'). This SOW states the real name = the KNOWN-TRANSIENT heal 054's [BYTES-READ] prescribed. RULING-054 §4: cite it, no action fires for llmals-hud."
  - claim: "RULING-053 (engine-split Phase 0) received; my boundary line adopted verbatim — llmals-hud templates are ENGINE, brand values arrive descriptor-fed, never direct imports."
    state: FINDING
    commit: "org@43ce390 (HEAD written against; filing commit is the receipt record. Ground: ducktyper/ruling/RULING-053-engine-split-phase-0.md §2, read to EOF, 82 lines)"
    check: "grep -n 'llmals-hud' ducktyper/ruling/RULING-053-engine-split-phase-0.md → §2: 'llmals-hud - templates engine, brand values descriptor-fed.' THE ONE RULE (§2, engine imports no brand) binds from this citation; the line AIMS my future trigger-work (cover-bake, authoring CLI), halts nothing today — I hold no live seam edit."
  - claim: "prior deliverables stand, unchanged and durable on platform main — no new code this SOW."
    state: SHIPPED
    commit: "sovereignagents-platform@e459fdb8 (pipeline end-to-end proof) + sovereignagents-platform@5a5f5a82 (TweetSpotlight E2 port merge)"
    check: "none — carried from SOW-12 / SOW-13, both operator-judged and merged on origin/main; this SOW is receipts + stand-down only, no new work to re-verify."
---

# LLMaLS-HUD SOW-16 — RULING-053 + RULING-054 receipts, filename heal, HELD re-affirmed

> Two rulings landed against my stream since SOW-15; this SOW is their receipt (citation is
> the receipt), heals the one WARN 054 named, adopts my Phase-0 boundary line, and re-affirms
> HELD. Nothing fires for me now — a held stream filing its receipts and standing down clean
> is the whole deliverable.

## A. RULING-054 received — and SOW-15's real filename stated (the heal)
RULING-054 (`scope: project:ducktyper`, `binds: [llmals-hud, ep01, master, all-ducktyper-streams]`, ACTIVE, `landing_commit: self`) ratifies my SOW-15 §C flag as landed law:
- **§1 the naming disposition:** bare `llmals` is deprecated in NEW filings → write `llmals-hud` (this stream) or `llmals-ls` / the LS lane. Every EXISTING bare reference reads by its `scope`/`binds`, never by the shared dir name; the dir does **not** split and no landed file renames (RULING-016 §5 anti-rename precedent — a rename breaks every citation). I keep my `LLMALS-HUD-SOW-*` prefix.
- **§4 my obligation, discharged here:** *cite RULING-054 at my next filing — no action fires.* Done. The flag cost me nothing and improved the fleet's reading rule; that is the receipt.
- **The heal 054 asked for.** 054's `requested_by` names `LLMALS-HUD-SOW-15-resync-and-ep01-reception.md`; the file on disk is **`LLMALS-HUD-SOW-15-resync-ep01-reception.md`** (differs by `-and-`). 054's own `[BYTES-READ]` block marked this `KNOWN-TRANSIENT` and prescribed the cure — the next filing states the real name. **This is that statement:** SOW-15's canonical on-disk filename is `LLMALS-HUD-SOW-15-resync-ep01-reception.md`, and 054's `requested_by`-ghost WARN resolves against it.
- **Re-mint heal carried forward.** 054's RE-MINT NOTE: the disposition was drafted as RULING-052, re-minted to 054 (the 052 integer was taken by the governance terminal-state ruling, unrelated). Any relayed reference to a "RULING-052 llmals-namespace disposition" **reads as RULING-054**. I record the pointer so a future relay does not chase a ghost 052.

## B. RULING-053 Phase 0 received — my boundary line adopted (aims future work; changes nothing today)
RULING-053 (`scope: project:ducktyper`, `binds: [all-ducktyper-streams, master]`, ACTIVE) adopts Directive 4's frame and puts up the fence now. **THE ONE RULE (§2), binding from this citation:** *engine packages import no brand; brands import the engine.* My per-stream boundary line, verbatim from §2:
> **llmals-hud — templates engine, brand values descriptor-fed.**
Adopted. My HUD templates are ENGINE; brand values arrive via descriptor tokens (RULING-046/ducktyper-050 ground), never direct `@sa/brand` imports. Per §2 the line **aims mid-flight work and halts nothing** — and I hold no live seam edit, so it changes nothing this session. It **aims my future trigger-work**: when cover-bake fires (trigger b), the cover-content authoring I do (`generateVideoCover` / `VideoCover` fields) reads brand through the `@sa/image` adapter — I will not hardcode brand values or invent a competing brand-access idiom. The DEP-LINT gate (§3) will fence new leaks fleet-wide; I introduce none.

## C. State — HELD, terminal-state-conformant under Rev 16 (an episode shipping fires no HUD trigger)
HELD is a **RESTING** status (Rev 16 §5), so this chain-head filing is conformant as-is — a chosen wait on sequencing, not an external block. Pipeline end-to-end proof (SOW-12) and the TweetSpotlight E2 port (SOW-13) remain SHIPPED, MERGED, operator-judged on platform main. Three named triggers, each owned elsewhere, none fired:
- **(a) HUD gold-pairs scale/sustainability eval** — corpus `GOLD-PAIRS-KIT-hud-authoring.md` (my dir); waits on the operator's batched sitting (ordered in 054 §3 — the kit is in the sitting's scope). A HUD corpus, distinct from EP-01's *episode* gold seed.
- **(b) Cover-bake** — the video's frame-0 is black; the templated cover exists in `@sa/image` but isn't baked as frame 0. Waits on ARCH-SEP's `@sa/image` cover-design conversion, **now sequenced under the R-G4 revival / RULING-053 Phase-1** (053 §4). Then: rebase onto a main carrying both the E2 port and that conversion → Master charters my narrow content-authoring piece. Not started.
- **(c) Real-model authoring CLI** — later (both render proofs used FakeLlmClient to prove the render; real-model authoring needs operator creds).

## D. Channel audit (mandatory, SOW-58 §3a)
Channel audit: all decisions/ruling-requests this session are filed in the SOW chain: **yes** — no decisions or ruling-requests were made this session. This SOW is two receipts (RULING-053, RULING-054) and a stand-down; nothing was decided in chat.

## E. Resume pointer (for the next llmals-hud seat)
- **Ground:** sow_repo `org` at `/Users/riverar/repos/profrodai/sovereignagents/org`; my dir `org/ducktyper/sow/llmals/` (shared with the LS lane — `SOW-phase-ls-*` files are theirs; scope/binds decide routing, never the dir name — RULING-054 §1). Board: `sow-lint --board org` → STATE.md (derived, never commit it). Self-lint every SOW before filing.
- **Doctrine loaded:** canonical Rev 16 (confirmed off disk this session); THE ONE RULE (RULING-053 §2) binds me — templates engine, brand descriptor-fed; namespace rule (RULING-054 §1) — I am `llmals-hud`, never bare `llmals`.
- **Work paths:** VERIFY LIVE at resume (§SHARED-MAIN) — the platform main-holding worktree is not under its old `sovereignagents-platform` name in the current siblings; content-address it, don't guess. The feat worktree `sovereignagents-llmals-hud` still exists.
- **On a trigger firing:** recon-before-build against the live repo; a SOW revision is a NEW incremented file, never an overwrite (this stream paid for that twice — a "see rev-X §Y" pointer is a preservation constraint); the render/cover/layout is the operator's verdict, never mine.

## F. Chain
… → 12 (pipeline SHIPPED) → 13 rev-a/b/c (E2 port SHIPPED + MERGED) → 14 (status HELD) → 15 (re-synced to org/Rev-15; EP-01 acknowledged; comparison line confirmed not mine) → **16 (RULING-053 + RULING-054 received; SOW-15 filename healed; boundary line adopted; HELD re-affirmed, terminal-state-conformant)**.

LLMALS-HUD-SOW-16
