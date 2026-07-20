---
sow: voice-cast
project: ducktyper
rev: b
n: 01
schema_rev: 14
created: 2026-07-20
updated: 2026-07-20
supersedes: a
status: DESIGN
lifecycle: DECISION-RECORD
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-voice-cast   # PLANNED — not yet provisioned (§10 ritual)
branch: feat/voice-cast
last_host: riverar
last_head_sow_repo: 0afa49c
last_head_work_repo: 5cfe8ea4
issue_first: true
ledger:
  - claim: rulings-011-033-036-read-to-eof-off-disk
    state: FINDING
    commit: none-uncommitted-recon
    check: "VC-RECON-01 §1 — RULING-011 sha adb4e04b (284L, amendments @127/187/251), RULING-033 sha a60e2054 (122L, +Amendment 1); cb0e170 & 4a32e53 --is-ancestor origin/main rc=0. RULING-036 read as relayed this session (stream-scope, Master-final)."
  - claim: work-repo-is-ducktyper-ratified
    state: FINDING
    commit: none-uncommitted-recon
    check: "VC-RECON-01 §0 (bytes live in ducktyper/{packages/voice,content/definitions}) + RULING-036 §2 (ratified; charter's sovereignagents-platform is history, not edited)"
  - claim: slate-ids-verified-present-in-live-catalog
    state: FINDING
    commit: none-VC-P1-01-relay-run
    check: "VC-P1-01 (users.rime.ai/data/voices/all-v2.json, HTTP 200): egbert FOUND @ coda/eng; pilaster @ arcana+coda/eng; woolsey @ coda/eng. Controls walnut/orion/sirius present in arcana → live data confirmed. No substitution needed."
  - claim: egbert-and-woolsey-are-coda-only-coupling-recast-to-coda-reachability
    state: FINDING
    commit: none-VC-P1-01-relay-run
    check: "VC-P1-01: egbert & woolsey exist ONLY @ coda/eng; pilaster @ arcana+coda; astra @ arcana(+). ⇒ profrod→egbert and narrator→woolsey require modelId:coda (DoD 1 becomes a hard prerequisite to 002 compile) + timeScaleFactor tempo (inverted from speedAlpha). mator→pilaster & quackster astra remain arcana-capable."
  - claim: rime-casting-casts-five-hud-rows-with-no-yaml-home
    state: FINDING
    commit: none-uncommitted-recon
    check: "VC-RECON-02 §4 — RIME_CASTING rows tool-of-the-day/feature-update/community-digest/article-spotlight/quick-tip (cove/marina) have no palette/character home; ruled by RULING-036 §3 (kept + re-scoped, not deleted)"
  - claim: rod-config-delete-collides-with-required-vendor-enum
    state: FINDING
    commit: none-uncommitted-recon
    check: "VC-RECON-02 §2 — VoiceVendorSchema z.enum(['rime','elevenlabs','openai']); loader requires a voice.yaml per character; ruled by RULING-036 §5 (stub now, sentinel deferred)"
  - claim: narrator-has-no-filed-referenceLines
    state: FINDING
    commit: none-uncommitted-recon
    check: "VC-RECON-02 §2 — profrod(3)/mator(4)/quackster(3) carry canon; narrator has none; ruled by RULING-036 §4 (auditions on the shared neutral paragraph by default)"
---

# SOW — VOICE-CAST · Rev b (SOW-01) — RULING-036 applied, P1 returned, the path re-grounded

> **Created:** 2026-07-20 · **Last-updated:** 2026-07-20 · **Status:** `DESIGN` (lifecycle DECISION-RECORD) — forks closed by RULING-036, P1 verified, execution cleared. Supersedes the relayed rev a (Master ruled on it; it never committed — this is SOW-01's first landing, per RULING-036's requested_by note).

**Receipt (RULING-036 §8 owes this).** RULING-036 read as relayed this session; RULING-011 (3 amendments) and RULING-033 (incl. Amendment 1) read to EOF off disk via VC-RECON-01/02. This rev cites all three. Rev a's recon findings stand; this rev folds the ruling's dispositions and the P1 outcome, and restates the ledger per §7.

## A. RULING-036 dispositions, applied
- **F1 (§2)** — `work_repo: ducktyper`, ratified. The charter's `sovereignagents-platform` is history, not edited (frontmatter carries `ducktyper`).
- **F2 (§3)** — `RIME_CASTING`: at the sweep increment, the **character** rows are delete-if-no-consumer / derive-if-a-consumer-exists (the executing rev records which, from bytes); the **five HUD rows are kept functional and visibly re-scoped** (rename to a HUD-scoped table or a dated header note citing RULING-011 R3 + RULING-036). HUD casting *policy* is out of lane; the mechanical split is in lane. The fail-closed guard stays untouched.
- **F3 (§4)** — the narrator auditions on the **shared neutral paragraph** by default (R1a: scaffolding needs no monologue). The operator MAY add ≤3 dated scaffolding lines (caption/transition/CTA) at sitting prep — optional, never gating, never authored by the stream.
- **F4 (§5)** — rod → minimal inert stub + dated superseded-note now; behavioral proof is compile-green **plus** the loader still skipping rod at stage 05.6 (the skip is the check, not the stub's presence). The `video`/`none` vendor sentinel is approved-in-principle, **deferred** off the EP 01 path (taken as a final increment only if capacity remains after the sitting, else a small chartered follow-up).
- **§6 filing flow (adopted; my rev-a branch lean withdrawn)** — SOWs land on org `main` directly: add by explicit path, flat commit message, commit through the hook, push immediately (RULING-007 durability, not a trunk-authority act). No per-stream org branch. If the hook blocks, route to Governance Master, never `--no-verify`.
- **§7 conformance (applied)** — `FORK-OPEN` was not a ledger-state enum; those entries are now `FINDING` (the decisions live in this prose + the ruling). Increment order and the sweep-after-compile choice ratified.

## B. P1 outcome (VC-P1-01, operator-run with own creds; the one input the stream waited on)
`GET users.rime.ai/data/voices/all-v2.json` → HTTP 200. **All three slate ids are real** — no substitution: `egbert` @ coda/eng, `pilaster` @ arcana+coda/eng, `woolsey` @ coda/eng. Controls (`walnut`/`orion`/`sirius`) present in arcana → live data confirmed, local registry not drifted for current casts.

**The coupling this reveals (the material finding):** `egbert` and `woolsey` exist **only on Coda**. So:
- profrod→`egbert` and narrator→`woolsey` require `modelId: coda`. Coda reachability (DoD 1) is therefore a **hard prerequisite on the path to `002` compiling** — `002`'s E305 is the narrator palette, and the narrator is now a Coda voice. Not a parallel increment; a gate.
- Coda tempo is `timeScaleFactor` (>1.0 *slows*), inverted from Arcana's `speedAlpha`. The adapter must branch per model; the narrator palette's arcana-tuned `speedAlpha` values do not transfer unchanged to `woolsey`@coda. The duration-ordering probe (DoD 8) is exactly the red gate that makes this impossible to get subtly wrong.
- mator→`pilaster` (arcana+coda) and quackster `astra` (arcana) can land on Arcana without Coda.
- **Sitting-time operator question (not a blocker):** the ruled slate gives a *mixed-model* ensemble (Arcana: mator, quackster · Coda: profrod, narrator). Alternatives — all-Coda, or Arcana substitutes for egbert/woolsey — change what you *hear*, so they're your court at R2. Lean: use the slate as ruled (mixed model). Coda reachability is required either way, so it proceeds regardless.

## C. The plan, re-grounded (charter increments; the coupling folded in)
1. **Coda reachability + palette fill + recast** — the smallest cut that makes `002` compile, now necessarily Coda-first: (a) `RimeModel` union admits `coda` (`rime-voices.ts:9`); loader + palette schema + adapter accept it; the adapter sends `timeScaleFactor` (not `speedAlpha`) on a Coda request, Coda-only params, no Arcana-only fields (charter DoD 1). (b) `narrator-palette.yaml` filled: `woolsey`@coda, six registers, tempo expressed as the model-correct knob. (c) recast: profrod→`egbert`@coda, mator→`pilaster` (arcana), quackster `astra` unchanged; rod → inert stub (F4). ⇒ `make episode-compile episode=002-loops-forever` → rc=0, behaviorally (E305 gone because the register resolves).
2. **Audition kit (R2)** — recon `make voice-audition` (Makefile:1498) before building; per auditioned character the FILED reference lines + one shared neutral paragraph, old-vs-new, through the real pipeline, into a folder + index for a phone speaker. Narrator: neutral paragraph only (F3).
3. **The two gates** — duration-ordering invariant (R4/DoD 8 — now doubly load-bearing given the Arcana/Coda tempo inversion) and the real-episode compile gate (R7).
4. **Dead-config sweep + R3 disposition** — `promptMood` out of the VC-RECON-02-confirmed sites; fix `synth-or-cache.ts:14`; keep the guard header + `BRACKETED_PREFIX_REGEX`; `RIME_CASTING` character rows per F2, HUD rows kept + re-scoped.

## D. State, method, resume
- **No worktree exists for this stream** (VC-RECON-01 §0). Nothing has touched the engine. **Next action: the §10 provisioning ritual, one step per block** (`git worktree add ../sovereignagents-voice-cast -b feat/voice-cast origin/main`, deduped `.env`, `npm ci`, `make link-fonts`, the type-producers, `make doctor`), then increment 1.
- **Lane** (charter): `packages/voice`, `packages/studio/src/voice`, `narrator-palette.yaml`, the four character `voice.yaml`s. Outside → escalate.
- **Standing bans honored:** no fabricated voiceId (all three verified in the live catalog before any write); no new dependency without a checkpoint; `prosody.ts` ratified not redesigned (R4/C2); casting judged only by the operator's ears (R2).
- **Nothing external is now waited on** — P1 returned. The plan is cleared to execute.
- **Resume pointer:** provision the worktree → increment 1 Coda-first (union + adapter tempo branch → palette `woolsey`@coda → recast egbert/pilaster/astra + rod stub) → `make episode-compile episode=002-loops-forever` rc=0.

## E. Channel audit
All decisions, findings, and the P1 outcome from this session are in **this SOW**: yes. This rev is pre-self-lint at authoring; the self-lint runs on save and any finding is fixed before commit (§5). Filed under the RULING-036-prescribed name; the rev-a working draft (`voice-cast-SOW-01-design-and-forks.md`, uncommitted) is removed at save.

*— VOICE-CAST, 2026-07-20. Slate verified against the ground, the coda coupling named, the operator's ears still the court.*
