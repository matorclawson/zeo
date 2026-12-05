---
name: Library Ops Productivity
overview: Fix broken page scroll, then reshape `/library` into a hybrid Catalog | Cast | Vocabulary workbench and `/ops` into a pipeline floor (health + curated workflows + Advanced Makefile), so daily Kurzgesagt-style output can be explored and delegated without leaving the studio UI.
todos:
  - id: scroll-fix
    content: Fix /library and /ops scroll containers to match AppShell overflow-hidden pattern
    status: completed
  - id: library-tabs
    content: Rebuild Library as Catalog | Cast | Vocabulary with URL-synced tabs and ?character= support
    status: completed
  - id: catalog-index
    content: Extend LibraryIndex with dailyPosts; Catalog fuzzy/facets + one-hop actions
    status: completed
  - id: cast-vocab
    content: Make Cast/Vocab searchable, backlinked, copyable; collapse vocab wall
    status: completed
  - id: ops-floor
    content: Ops health strip + curated make presets + bounded RunsPanel; Advanced Makefile fuzzy catalog
    status: completed
  - id: palette-wire
    content: Wire command palette deep links into new Library/Ops entry points
    status: completed
  - id: verify
    content: Extend ops/library tests and run make agent-smoke
    status: completed
isProject: false
---

# Library & Ops: Pixar-grade productivity surfaces

## Locked decisions

- **Library = hybrid tabs:** Catalog | Cast | Vocabulary — overview stays, becomes actionable, without replacing Episodes/Artifacts as primary work surfaces.
- **Ops = pipeline floor:** doctor/health + curated workflow presets + live runs; full Makefile catalog demoted to Advanced.

## Diagnosis (current)

| Issue | Cause |
|-------|--------|
| Scrollbars “don’t work” on `/library` and `/ops` | [`AppShell`](apps/studio-web/src/app/components/AppShell.tsx) `<main>` is `overflow-hidden`; both routes lack `h-full overflow-auto` / flex scroll regions that Dashboard/Episodes/Artifacts already use |
| Library feels useless | Only cast + vocab chips; `LibraryPayload.episodes/briefs/socialPosts` already fetched but unused; no search, no actions, broken `?character=` deep link from command palette |
| Ops is a Makefile wall | Flat target dump; doctor lives only on Dashboard; no “today’s ship” workflows |

```mermaid
flowchart LR
  subgraph today [Today]
    Lib[Library cast+vocab wall]
    Ops[Ops Makefile dump]
    Dash[Dashboard doctor]
    Ep[Episodes / Artifacts]
  end
  subgraph target [Target]
    Lib2[Library Catalog Cast Vocab]
    Ops2[Ops floor health presets Advanced]
    Ep2[Episodes Artifacts workspaces]
  end
  Lib2 -->|"open / filter / queue"| Ep2
  Ops2 -->|"make via pipeline.ts"| Runs[RunStore]
  Lib2 -.->|"canon at point of use"| Ep2
```

---

## Phase 0 — Scroll fix (both pages)

Mirror working routes:

- Root: `flex h-full flex-col` (or `h-full overflow-auto` for simpler pages)
- Sticky header + filter bar outside the scroll region when useful
- Body: `min-h-0 flex-1 overflow-auto`

Apply to [`Library.tsx`](apps/studio-web/src/app/routes/Library.tsx) and [`Ops.tsx`](apps/studio-web/src/app/routes/Ops.tsx). Same pattern as [`Artifacts.tsx`](apps/studio-web/src/app/routes/Artifacts.tsx) / [`Episodes.tsx`](apps/studio-web/src/app/routes/Episodes.tsx).

---

## Phase 1 — `/library` hybrid workbench

### Information architecture

Three tabs (URL-synced: `?tab=catalog|cast|vocab`, plus existing `?character=`):

1. **Catalog** — production inventory (what we have, pipeline state, next action)
2. **Cast** — character canon (registers, variants, relationships, bible) with episode backlinks
3. **Vocabulary** — compiler-legal values, searchable/copyable for authoring and LLM prompts

### Catalog tab (primary)

Reuse data already in [`LibraryPayload`](apps/studio-web/src/shared/api.ts) + Artifacts’ fuzzy/facet pattern ([`fuzzy.ts`](apps/studio-web/src/app/lib/fuzzy.ts), [`Artifacts.tsx`](apps/studio-web/src/app/routes/Artifacts.tsx)):

- Unified rows for **episodes**, **briefs**, **social posts**, and (new) **daily posts**
- Facets: kind, pipeline state (draft / compiled / materialized / rendered), pillar, character, lifecycle
- Fuzzy `q` in the URL (same as Artifacts)
- Row actions (one-hop, no new backend where possible):
  - Episode → `/episodes/:slug`
  - Brief → `/briefs/:id`
  - Social → distribution workspace
  - Render queue via existing `runMakeTarget` / palette pattern
  - Filter Cast by character from a row’s cast chips

**Index gap to close:** scan `content/daily-posts/*.md` in [`library.ts`](apps/studio-web/src/server/library.ts), add `dailyPosts` to `LibraryPayload`, surface date-keyed HUD posts in Catalog. No full HUD workspace in this phase — Catalog links to Ops preset `hud-sm-shorts-render post=YYYY-MM-DD` until a dedicated workspace exists.

Catalog must **not** duplicate Episodes’ editor or Artifacts’ player; it is the cross-kind overview + launcher.

### Cast tab

Keep current cards, but make them productive:

- Honor `?character=` (scroll/highlight/filter) — palette already navigates here
- Fuzzy filter on name/id/role/registers
- **Backlinks:** episodes + briefs that list this character (from existing library payload)
- Bible dialog stays; add “Copy id / registers” for prompt assembly
- Soft link into Catalog filtered by that character

### Vocabulary tab

Replace the 10-panel chip wall with:

- Single search box over all vocab domains (reuse `getVocabulary`)
- Grouped results with **copy value** (and optional “copy as YAML/list for LLM”)
- Keep domain sections collapsible; default collapsed when searching

This preserves the original Library intent (same data as CodeMirror completion in [`vocabulary.ts`](apps/studio-web/src/server/vocabulary.ts)) without forcing it onto the default tab.

### Command palette

Update palette entries in [`App.tsx`](apps/studio-web/src/app/App.tsx) / [`CommandPalette.tsx`](apps/studio-web/src/app/ui/CommandPalette.tsx): jump to Catalog with facets, Cast with character, Vocab with query — not only bare `/library`.

---

## Phase 2 — `/ops` pipeline floor

### Layout

Split view inside the fixed scroll shell:

```
[ Health strip ]     doctor checks + media root + one-click fix runs
[ Workflow presets ] curated daily chains
[ Recent runs ]      embedded RunsPanel (bounded height, scrolls internally)
[ Advanced ]         collapsible full Makefile catalog (current UI, fuzzy)
```

### Health strip

Pull [`getDoctor`](apps/studio-web/src/app/lib/api.ts) / [`doctor.ts`](apps/studio-web/src/server/doctor.ts) onto Ops (Dashboard can keep a summary; Ops becomes the place you act).

- Failures/warnings first
- Each check with a `fix` that is a make target → **Run** pre-fills the existing run dialog (e.g. `link-media`, `content-gen`)
- Show `mediaRoot` path and writers-room pidfile status already computed by doctor

### Workflow presets (hardcoded curated set, still shelling to `make`)

Presets are not a second source of truth — each is a named bundle of known Makefile targets + arg slots, still executed via [`pipeline.ts`](apps/studio-web/src/server/pipeline.ts) / `POST /api/runs/make`:

| Preset | Targets / flow | Arg |
|--------|----------------|-----|
| Ship episode | `episode-render` (deps already encode compile→materialize) | `episode` datalist |
| Fast iterate | `episode-render-fast` | `episode` |
| HUD daily | `hud-sm-shorts-render` | `post` (date) |
| Gate before push | `agent-smoke` then optionally `verify` | none |
| Housekeeping | `content-gen`, `link-media`, `doctor` | none |
| Social validate | `social-validate` | none |

Arg UX: extend the run dialog beyond episode/protocol — add datalists for `post` (from daily posts / social dates) and `character` where relevant.

### Advanced Makefile catalog

Keep current grouped list from [`ops.ts`](apps/studio-web/src/server/ops.ts), but:

- Fuzzy filter (not substring-only)
- Collapsed by default or behind an “Advanced” disclosure so the floor isn’t another text wall
- Favorites/recents in `localStorage` keyed by target name

### Philosophy preserved

UI never reimplements pipeline graphs; Makefile remains the dependency source of truth (existing comment in `pipeline.ts`).

---

## Phase 3 — Delegation affordances (lightweight)

Keep LLM writes on existing proposal→accept paths ([`BriefEditor`](apps/studio-web/src/app/routes), `generate.ts`). On Library/Ops only add **launch pads**, not new generation UIs:

- Catalog brief row → “Open brief / Generate proposal”
- Cast → “Copy prompt pack” (id + registers + relationship summary + bible section titles)
- Ops Gate preset → run `agent-smoke` / `verify` and surface last result in the runs panel

No new agent orchestration on these pages in this pass.

---

## Out of scope (explicit)

- Full HUD daily-post workspace / Remotion preview in studio-web
- Replacing Episodes, Artifacts, Dashboard, or Distribution
- Media vault browser / disk usage explorer
- Merging web doctor with full `make doctor` toolchain version matrix (Ops can *run* `make doctor`; detailed Node/FFmpeg versions stay in that log)

---

## Key files

| Area | Files |
|------|--------|
| Scroll + UI | [`Library.tsx`](apps/studio-web/src/app/routes/Library.tsx), [`Ops.tsx`](apps/studio-web/src/app/routes/Ops.tsx) |
| Index | [`library.ts`](apps/studio-web/src/server/library.ts), [`shared/api.ts`](apps/studio-web/src/shared/api.ts) |
| Search reuse | [`fuzzy.ts`](apps/studio-web/src/app/lib/fuzzy.ts), Artifacts facet patterns |
| Ops data | [`ops.ts`](apps/studio-web/src/server/ops.ts), [`doctor.ts`](apps/studio-web/src/server/doctor.ts), [`pipeline.ts`](apps/studio-web/src/server/pipeline.ts), [`RunsPanel.tsx`](apps/studio-web/src/app/components/RunsPanel.tsx) |
| Nav | [`App.tsx`](apps/studio-web/src/app/App.tsx), [`CommandPalette.tsx`](apps/studio-web/src/app/ui/CommandPalette.tsx) |

## Verification

- Manual: both pages scroll; Catalog filters; Cast `?character=` works; Ops preset starts a run; Advanced still lists Makefile targets
- Existing tests: extend [`ops.test.ts`](apps/studio-web/tests/ops.test.ts); add library daily-post scan coverage if present nearby
- `make agent-smoke` after TS changes in studio-web
