---
name: Capability catalog census
overview: Make studio-web a Pixar-grade operator surface for Kurzgesagt-quality video at daily cadence — by indexing the engine (derived capability inventory) and wiring its power into the UI (vault labeling, tweet assemble, arxiv cards) as thin faces on certified make/file contracts. Inventory exists so we always know what else to bring into the studio next; every act serves that one purpose.
todos:
  - id: land-memo
    content: Pull/verify SPARRING-MEMO-STUDIO-SKUS-AND-CAPABILITY-CATALOG-01.md on org disk (sha ca079aaa…)
    status: completed
  - id: master-reception
    content: "File Master reception: north star (daily Kurzgesagt / Pixar studio) + iron rule + inventory-serves-UI + charter first surfaces"
    status: completed
  - id: census-instrument
    content: Derived capability inventory (JSON + CAPABILITIES.md + make capabilities[-check]) — the map of what the engine already has for future UI wiring
    status: completed
  - id: wire-gate
    content: Enroll capabilities-check in smoke/verify; forbid hand-maintained capability lists
    status: completed
  - id: music-label-ui
    content: "Studio Vault → Music: face on music-extract/prep/tag + web review matching music-review.mjs vault contract"
    status: completed
  - id: sfx-label-ui
    content: "Studio Vault → SFX: curate manifest curated flags + make sfx-enum / sfx-sidecar"
    status: completed
  - id: tweet-assemble-ui
    content: Studio daily workspace — TweetSpotlight form + live xCard preview + save + render/still/card (daily-bread SKU)
    status: completed
  - id: arxiv-card-ui
    content: Episode source-card / arxiv helper with buildArxivCardSvg preview on existing overlay path
    status: completed
isProject: false
---

# Studio power: inventory in service of the UI

## North star

**Kurzgesagt-like quality at daily cadence.** Episodes are the weekly flagship; tweet-videos and the vault tooling that feeds the engine are the daily bread. The studio must earn that cadence: UX and power on the order of a Pixar tool — not a dashboard of scripts, not a second pipeline with a nicer coat of paint.

One purpose for every act in this plan: **make studio-web more powerful by exposing what the engine already is.**

## How the pieces fit

```mermaid
flowchart LR
  goal["Daily cadence at flagship quality"]
  studio["Studio UI: Pixar-grade face"]
  inventory["Derived capability inventory"]
  engine["Certified engine + assets"]
  goal --> studio
  inventory -->|"what else to wire next"| studio
  engine -->|"thin invocations"| studio
  engine -->|"measured census"| inventory
```

| Layer | Role |
|---|---|
| **Engine** | Trust already paid for (templates, registries, make targets, vault, Remotion) |
| **Inventory** | Derived map of that engine — so the next UI panel is chosen from bytes, not memory |
| **Studio** | The only product surface that matters here — assemble, label, preview, certify, ship |

The inventory is **not** the deliverable. It is the instrument that keeps the studio’s roadmap honest: after tweet/music/SFX land, the board still shows what remains unindexed in the UI (atmospherics, voice casting, composition ids, image formats, …). Without it we ship panels and go blind again.

Carry line: **the engine is not hiding; it is unindexed.** The studio is where it becomes operable at cadence.

## Iron rule

Every studio button declares the `make` target or shared file contract it wraps. No second pipeline. Studio-green and `make verify`-green must not diverge.

For interactive CLIs (`music-review`): shared promote/reject module (or API writing the same vault paths); keep extract/prep/tag as `make` spawns. Never reimplement Nebius tagging or Remotion render in the browser.

## Preconditions

- Memo: [`org/projects/ducktyper/ruling/SPARRING-MEMO-STUDIO-SKUS-AND-CAPABILITY-CATALOG-01.md`](../org/projects/ducktyper/ruling/SPARRING-MEMO-STUDIO-SKUS-AND-CAPABILITY-CATALOG-01.md) — land/verify sha `ca079aaa…bc5a` before reception.
- Composition-canvas memo cite = half-door; does not block these panels.

## What already exists (do not rebuild)

| Capability | Engine today | Studio today | Cadence role |
|---|---|---|---|
| Music labeling | `music-extract` → `prep` → `tag` → `review` | None | Feeds BGM quality for dailies + episodes |
| SFX catalog | vault manifest + `sfx-enum` / `sfx-sidecar` | Vocab list only | Feeds motion grammar audio |
| Tweet video | `tweet-spotlight` + xCard + HUD render | List + Ops preset only | **Daily bread SKU** |
| Arxiv card | `arxivCard` source-card overlays | No form/preview | Episode / paper-atom polish |
| Pipeline face | `pipeline.ts` / Ops Makefile | Strong on render, weak on vault/author | Certify without leaving studio |

## Sequencing

1. **Reception** — north star + iron rule + inventory-serves-UI.
2. **Inventory** — census → board → gate (measurement before generation before consumption).
3. **First UI wave** (parallel after board): Vault music, Vault SFX, Tweet assemble.
4. **Arxiv helper** after tweet prove-out (same assemble pattern, episode path).
5. **Ongoing** — inventory board drives the next UI wave (voice casting, living backgrounds, composition canvas when memo lands, …). That loop is permanent, not a one-shot.

```mermaid
flowchart TD
  memo[Memo on disk]
  recv[Master reception]
  inv[Capability inventory]
  music[Music labeling UI]
  sfx[SFX curation UI]
  tweet[Tweet assemble UI]
  arxiv[Arxiv card UI]
  next[Next wave from inventory]
  memo --> recv --> inv
  inv --> music
  inv --> sfx
  inv --> tweet
  tweet --> arxiv
  inv --> next
```

---

## Act 1 — Master reception (org)

Ruling that:

- RECEIVES the memo; states the north star (daily Kurzgesagt quality via Pixar-grade studio).
- RATIFIES iron rule; ORDERS census → board → menu.
- Frames inventory as **studio roadmap instrument**, not a docs product.
- CHARTERS first consumers: Vault (music/SFX) + Daily tweet assemble + arxiv helper.

---

## Act 2 — Capability inventory (the map)

Derived whole, never hand-maintained (MASTER-FINDING-01 class). Collectors sized for both **immediate UI** and **future wiring**:

| Collector | Immediate UI | Later waves |
|---|---|---|
| Makefile targets | Ops + Vault actions | Full command palette |
| HUD formats + composition ids | Daily format / recipe | Canvas / multi-SKU menu |
| Source cards | Tweet/arxiv preview | Quote cards, more outlets |
| Music/SFX vault + make | Vault panels | Ambient, voice packs |
| Registries (fonts, characters, palettes, atmospherics, voice) | Pickers where needed | Cast / scene / motion panels |
| Image formats / cover targets | — | Thumb/cover assemble |

Outputs: `capabilities.generated.json` (studio + future agents), `CAPABILITIES.md` (operator board), `make capabilities` / `capabilities-check`.

Success for this act is not “a nice markdown file” — it is **a living index the studio and the roadmap both read**.

---

## Act 3 — Studio UI wave 1 (the product)

### 3a. Vault → Music

Face on extract → prep → tag (`make`); web review queue over `manifest-pending.json` with Accept/Reject/Skip writing the same `manifest.json` + `raw→library` contract as [`music-review.mjs`](scripts/music-review.mjs). Surface env readiness (`SA_MEDIA_ROOT`, `NEBIUS_API_KEY`).

### 3b. Vault → SFX

Browse/curate `sfx/manifest.json` (`curated`); `make sfx-enum` / `sfx-sidecar`; optional read-only sidecar facts. No invented SFX mood taxonomy this pass.

### 3c. Tweet-video assemble (daily-bread SKU)

`/dailies/:date` workspace: form over existing `TweetSpotlightSchema` fields, live `buildXCardSvg` preview, save daily-post markdown, actions → `hud-sm-shorts-render` / still / card. Silent by design. This is the highest cadence-per-cost path and the first proof that studio can ship without leaving the app.

### 3d. Arxiv card helper

Same assemble discipline on the episode `source-card` path with `buildArxivCardSvg` — not a new HUD format.

---

## UX bar (non-negotiable for panels that land)

- One job per surface; preview beside edit where the engine already has a visual (xCard, arxiv, track waveform/play).
- Actions named as the pipeline names them; run status visible (existing runs panel).
- Fail closed with the same errors the CLI would print — never silent studio-only success.
- Power without clutter: advanced make catalog stays behind Ops; recipe/vault flows stay first-class.

## Explicit non-goals

- Reimplementing Remotion / Nebius / ffmpeg measurement in the UI
- Hand-authored capability docs as an end product
- Full multitarget derivation (separate directive; inventory may later index it)
- Composition canvas before its memo lands
- Fixing missing `generate-sfx-library.mjs` unless ordered

## Success criteria

- Inventory regenerates and gates; studio menus consume it
- Operator labels music and curates SFX inside studio without CLI stdin
- Operator assembles, previews, saves, and renders a tweet-spotlight daily entirely in studio
- Arxiv fields editable with live preview on the existing overlay path
- Board still lists engine capabilities **not yet** in the UI — the next wave is measured, not guessed
- Every new action declares its pipeline command or vault contract
