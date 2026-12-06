---
name: Create briefs from UI
overview: Add a “New brief” flow in apps/studio-web so operators can start the brief → generate → accept pipeline without manually creating markdown under content/briefs/.
todos:
  - id: server-create
    content: Add POST /api/briefs + brief template/id helpers in studio-web server
    status: completed
  - id: client-dialog
    content: Wire createBrief client API, New brief dialog on /briefs, Dashboard ?new=1
    status: completed
  - id: tests
    content: Unit-test id allocation, slugify, and brief markdown skeleton
    status: completed
isProject: false
---

# Create briefs from studio-web

## Context

Briefs already have a full edit/generate/accept loop in [`apps/studio-web`](apps/studio-web): list at `/briefs`, editor at `/briefs/:slug`, then `POST .../generate` → accept into `content/episodes/`. Creation is still manual filesystem work; the empty state even says briefs “live in content/briefs”.

`PUT /api/briefs/:slug` can upsert a new file, but `GET`/`draft` 404 when the file is missing, so the editor cannot open a non-existent brief. An explicit create endpoint plus a small dialog closes that gap.

**Filename vs frontmatter (keep both correct):**
- Disk / URL slug = file stem: `925-my-idea.md` → `/briefs/925-my-idea`
- Frontmatter `slug` = bare name: `my-idea` (content-collections requires `${id}-${slug}.md`)

```mermaid
flowchart LR
  NewDialog["New brief dialog"] --> PostAPI["POST /api/briefs"]
  PostAPI --> File["content/briefs/id-slug.md"]
  File --> Editor["/briefs/id-slug"]
  Editor --> Generate["generate → accept"]
  Generate --> Episode["content/episodes/..."]
```

## Approach

### 1. Server: explicit create

Add `POST /api/briefs` in [`apps/studio-web/src/server/api.ts`](apps/studio-web/src/server/api.ts).

Request body:
- `title` (required)
- `slug` (optional; default kebab-case from title)
- `cast` (optional character ids from library)
- `targets` default `["episode"]`

Behavior:
- Allocate next numeric `id` by scanning existing brief file stems / frontmatter ids (max + 1, at least 3 digits)
- Build file stem `${id}-${slug}`; reject unsafe slug / existing file (400 / 409)
- Write skeleton markdown with required frontmatter + `# Title` + empty `## Story`
- Rescan library; return `{ slug: fileStem, path, id, title }`

Extract helpers (e.g. [`apps/studio-web/src/server/briefs.ts`](apps/studio-web/src/server/briefs.ts)):
- `nextBriefId(existingIds)`
- `slugifyBriefTitle(title)`
- `buildBriefMarkdown({ id, slug, title, cast, targets })`

### 2. Client API + UI

- [`apps/studio-web/src/app/lib/api.ts`](apps/studio-web/src/app/lib/api.ts): `createBrief(...)`
- [`apps/studio-web/src/shared/api.ts`](apps/studio-web/src/shared/api.ts): request/response types
- New dialog component used from [`Briefs.tsx`](apps/studio-web/src/app/routes/Briefs.tsx):
  - Header **New brief** button
  - Empty-state action (replace “live in content/briefs” dead-end)
  - Fields: title, editable slug preview, optional cast checkboxes from `library.characters`
  - On success: invalidate library query, `navigate(/briefs/${fileStem})`
- [`Dashboard.tsx`](apps/studio-web/src/app/routes/Dashboard.tsx): **Write a brief** → `/briefs?new=1` so the dialog opens immediately
- Optional Cmd-K command “New brief” in [`App.tsx`](apps/studio-web/src/app/App.tsx)

No changes to `BriefEditor` load path once the file exists; generate/accept stay as-is.

### 3. Tests

Add unit tests for id allocation, slugify, and markdown skeleton (new file under `apps/studio-web/tests/`, matching existing vitest style). Cover filename/frontmatter slug mismatch and collision rejection if tested at helper level.

## Out of scope

- Delete brief API
- Running `make content-gen` from the UI (save still writes valid envelope; gen remains the operator gate)
- Writers’ room / preview app (separate paths)
