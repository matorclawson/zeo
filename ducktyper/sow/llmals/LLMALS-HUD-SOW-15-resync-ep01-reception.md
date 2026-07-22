---
sow: llmals-hud
n: 15
rev: a
schema_rev: 15
project: ducktyper
created: 2026-07-21
updated: 2026-07-21
supersedes: LLMALS-HUD-SOW-14-status-held.md
status: HELD              # unchanged — chosen waits on three named triggers, each owned elsewhere
lifecycle: HANDOVER       # genre: re-sync + EP-01 reception + resume pointer, corrected to the org repo
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: sovereignagents-llmals-hud
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud
branch: feat/llmals-hud
last_host: riverar
last_head_sow_repo: 011948b      # org HEAD this SOW is written against (injected live at filing — §SHARED-MAIN, not from memory)
last_head_work_repo: 4599628e         # platform origin/main tip at last work; VERIFY LIVE at resume (platform worktree not under its old name in current siblings)
issue_first: true
# RE-SYNC + EP-01 RECEPTION. The sows repo moved sovereignagents-sows → org (this SOW
# corrects every stale path). Canonical is Rev 15; this SOW is conformant (project:/n:/
# schema_rev:), unlike SOW-01..14 which carry the project:/n: backfill debt (handled by
# the migration or when next touched). EP-01 shipped 2026-07-21 — acknowledged on the
# ALL-STREAMS line (cite by shipped identity). The notice's per-stream 'llmals' line
# (comparison run / gold seed / Script Writer) is byte-confirmed as the LANGUAGE-SERVER /
# ep01 stream's, NOT llmals-hud's — flagged below. My HELD state is unchanged; an EPISODE
# shipping does not fire a HUD trigger.
ledger:
  - claim: "re-synced to the org repo (was sovereignagents-sows) and Rev-15 schema; this SOW is conformant, SOW-14's project:/n: gaps fixed here."
    state: FINDING
    commit: "org@011948b (STATE.md regenerated via sow-lint --board; SOW-14 self-lint run)"
    check: "sow-lint --board org → STATE.md written (27 streams, 33 open questions); sow-lint SOW-14 → ✗ project-missing + ⚠ n-missing; both fields present + this SOW self-lints clean before filing (SELF-LINT-BEFORE-YOU-FILE, binding)."
  - claim: "EP-01 comparison line routes to ep01 / the language-server stream, NOT llmals-hud — confirmed, so I do not act on it."
    state: FINDING
    commit: "ducktyper/ruling/RULING-043-ep01-sfx-and-render-path.md + ruling/MASTER-TO-SPARRING-llmals-ep01-comparison-round.md (read to EOF this session)"
    check: "RULING-043 scope=stream:ep01, binds=[ep01,sfx-vault,master] (does NOT bind llmals-hud); §5 routes the LLMaLS/EP-01 comparison to Sparring, round requested_by ep01's EP01-SOW-04, subject = episode-generation-from-brief → Script Writer charter (the SOW-phase-ls chain / ep01, not HUD shorts)."
  - claim: "prior deliverables stand, unchanged and durable on main (full ledger: SOW-12, SOW-13 rev-b/rev-c). Pipeline end-to-end proof + TweetSpotlight E2 port, both operator-judged, both merged."
    state: SHIPPED
    commit: "sovereignagents-platform@e459fdb8 (pipeline proof) + @5a5f5a82 (E2 port merge)"
    check: "carried from SOW-12 / SOW-13; on origin/main. No new work this SOW — re-sync + reception only."
---

# LLMaLS-HUD SOW-15 — re-sync to org/Rev-15 + EP-01 reception (status: HELD, unchanged)

> Two things: bring my record current to the restructured repo (sovereignagents-sows → org)
> and the Rev-15 schema, and acknowledge EP-01's ship. My held state does not change; the
> notice's 'llmals' comparison line is byte-confirmed as another stream's, not mine.

## A. Re-sync (the operator's directive: update to the current CLAUDE.md + skills)
- **Repo moved:** `sovereignagents-sows` → **`org`** at `/Users/riverar/repos/profrodai/sovereignagents/org` (remote `sovereignagents/org.git`). My stream dir is `org/ducktyper/sow/llmals/`. Every path in SOW-14's identity block + resume pointer was stale; this SOW carries the corrected paths.
- **Canonical Rev 15**, all governance docs current (sow-lint grades that first — 7/7 ✓). `sow-lint` is installed (`~/.local/bin/sow-lint`, uv tool, no flags); **SELF-LINT-BEFORE-YOU-FILE is binding** — this SOW is linted clean before filing.
- **Schema:** Rev 15 requires `project:` (B1) and `n:`/`schema_rev:` (Rev 11). SOW-14's self-lint flagged both missing; this SOW has them. SOW-01..14 carry the backfill debt — handled by the `project:` migration (armed, per boot §9) or when I next touch each; not retroactively trustworthy, not blocking.

## B. EP-01 acknowledged (the ALL-STREAMS line — citation is the receipt)
EP-01 — "Why do we need meetings?" — **shipped 2026-07-21** on the operator's verdict, per the Sparring notice and **RULING-043** (§1: ships SFX-less; §4: re-render end-to-end). It is now the **fleet fixture** — cold-lint corpus, episode gold seed, comparison reference, defect-harvest source, and the first end-to-end proof that the *episode* pipeline ships. **I cite EP-01 by its shipped identity, never from memory of drafts,** in any future HUD work that references it. That is my whole obligation on this line.

## C. The 'llmals' comparison line is NOT llmals-hud's (byte-confirmed; I do not act on it)
The notice's per-stream `llmals` line (the twice-render comparison, the episode gold seed, the Script Writer charter) belongs to the **crown-jewel LLMaLS language-server / ep01** work, not my HUD stream:
- **RULING-043** `scope: stream:ep01`, `binds: [ep01, sfx-vault, master]` — does **not** bind llmals-hud.
- **§5** routes the LLMaLS/EP-01 comparison to Sparring as its own round (`ruling/MASTER-TO-SPARRING-llmals-ep01-comparison-round.md`, `requested_by` ep01's `EP01-SOW-04`), with **ep01** holding the comparison work until the round closes. The round's subject is generating **episodes from a brief alone** → the Script Writer charter — the `SOW-phase-ls-*` chain / ep01, i.e. the language server. My stream renders **HUD short-form video**; different corpus, different pipeline.
- **The conflation:** both stream-ids file into the same `org/ducktyper/sow/llmals/` dir — `LLMALS-HUD-SOW-*` (mine, 14 SOWs) and `SOW-phase-ls-*` (the language server, 33 files). A reader keying on the dir name `llmals` could mis-route the notice's `llmals` line to me. **Flagging so it isn't mis-assigned** — not requesting a ruling; whether the shared dir should be disambiguated is Master's call. I do **not** begin the comparison run: it's another stream's, its preconditions (contamination protocol + committed input manifest) bind under a ruling that doesn't bind me, and its sequencing is fenced by RULING-043 §5.

## D. My state — HELD, unchanged (an episode shipping does not fire a HUD trigger)
Pipeline end-to-end proof (SOW-12) and the TweetSpotlight E2 port (SOW-13) are SHIPPED, MERGED, operator-judged; both proof posts durable on main. Three named triggers, each owned elsewhere:
- **(a) HUD gold-pairs scale/sustainability eval** — my corpus is `GOLD-PAIRS-KIT-hud-authoring.md` (in my dir); HELD on Master's gold pairs. This is a **HUD** corpus — distinct from EP-01's *episode* gold seed; the two are not the same trigger.
- **(b) Cover-bake** — HELD on ARCH-SEP's `@sa/image` cover-design conversion off hardcoded `@sa/brand` onto the adapter → rebase → Master's narrow content-authoring charter. Not started.
- **(c) Real-model authoring CLI** — later.

## E. Resume pointer (corrected)
- **Ground:** sow_repo `org` at `/Users/riverar/repos/profrodai/sovereignagents/org`; my dir `org/ducktyper/sow/llmals/`. Board: `sow-lint --board <org>` → STATE.md. Self-lint every SOW before filing.
- **Work paths:** verify LIVE at resume — the platform main-holding worktree is not present under its old `sovereignagents-platform` name in the current siblings; content-address it (§SHARED-MAIN), don't assume. My feat worktree `sovereignagents-llmals-hud` still exists.
- **On a trigger firing:** recon-before-build against the live repo; a SOW revision is a NEW incremented file (never overwrite — SOW-13 lesson); the render/cover/layout is the operator's verdict, never mine.

## F. Chain
… → 12 (pipeline SHIPPED) → 13 rev-a/b/c (E2 port SHIPPED + MERGED) → 14 (status HELD) → **15 (re-synced to org/Rev-15; EP-01 acknowledged; comparison line confirmed not mine; HELD unchanged)**.

LLMALS-HUD-SOW-15
