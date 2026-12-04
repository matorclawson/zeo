---
name: Social distribution studio
overview: "Turn `/renders` into a scalable distribution workspace: searchable episode/render browsing, Markdown-backed companion posts, durable publishing history, and draft-first Buffer delivery through stable public R2/S3 media URLs. Keep provider code behind an adapter so Postiz can be added later without changing authoring or UI contracts."
todos:
  - id: social-contract
    content: Add and validate the episode-linked Markdown social-post collection and durable receipt model
    status: completed
  - id: renders-library
    content: Fix scrolling and build the searchable, filterable, sortable, paged episode/render grid
    status: completed
  - id: distribution-workspace
    content: Build companion-copy editing, per-channel previews, copy, preview, and download tools
    status: completed
  - id: buffer-r2
    content: Implement provider-neutral distribution services with Buffer drafts and stable R2/S3 media hosting
    status: completed
  - id: safety-history
    content: Add explicit scheduling/publish confirmation, idempotency, durable history, diagnostics, tests, and verification
    status: completed
isProject: false
---

# Social Distribution Studio

## 1. Define the durable social-content contract
- Add a strict `socialPosts` collection in [`content-collections.ts`](content-collections.ts), backed by `content/social-posts/<episode-slug>.md` and linked to an existing episode slug.
- Store reusable editorial metadata in frontmatter (`schemaVersion`, episode, tags, enabled channels, lifecycle state) and platform-specific copy in Markdown sections (`Default`, `Instagram`, `Threads`, `LinkedIn`, `Bluesky`, `X`, `TikTok`, `YouTube`, plus manual `Telegram` and `Substack`). Store append-only Buffer receipts/external IDs and scheduled/published timestamps in the same document so history survives deletion of `.studio/`.
- Keep social metadata outside Episode IR and render packages. Extend [`apps/studio-web/src/server/paths.ts`](apps/studio-web/src/server/paths.ts), [`library.ts`](apps/studio-web/src/server/library.ts), and shared API types to index social posts alongside episodes and renders; watch both social Markdown and `$SA_MEDIA_ROOT/renders` so new output appears without a restart.

## 2. Replace `/renders` with a scalable library
- Refactor [`apps/studio-web/src/app/routes/Artifacts.tsx`](apps/studio-web/src/app/routes/Artifacts.tsx) into a full-height scrollable route, fixing the current clipping caused by the shell’s `overflow-hidden`.
- Present one responsive episode card per episode with thumbnail/video summary, render count, latest timestamp, tags, pillar, formats, and distribution state; expand/select a card to choose a specific render.
- Add fuzzy scoring (reusing the command-palette matcher), tag/pillar/character/status/ratio/quality filters, sort by newest/title/episode/publish state, URL-backed controls, result counts, and paged incremental rendering so a 500-episode library remains usable.
- Add explicit video preview and download controls rather than making playback the only card action.

## 3. Build the episode distribution workspace
- Replace the playback-only modal with a route/drawer that combines selected-video preview, render selection, Markdown editing via the existing [`Editor.tsx`](apps/studio-web/src/app/ui/Editor.tsx), per-channel previews/counts, copy-to-clipboard actions, and direct video download.
- Add conflict-safe GET/PUT/autosave APIs modeled on the episode editor in [`apps/studio-web/src/server/api.ts`](apps/studio-web/src/server/api.ts) and `drafts.ts`; support creating a companion document from episode title, description, CTA, and tags.
- Clearly separate Buffer-supported channels from manual-only Telegram/Substack workflows while preserving copy/download tools for every channel.

## 4. Add provider-neutral distribution services
- Introduce a distribution interface in [`packages/studio/src/`](packages/studio/src/) with channel discovery, media publication, draft creation, scheduling, immediate publish, status lookup, and normalized receipts. Implement Buffer now and leave a Postiz adapter seam around the existing [`packages/studio/src/postiz/`](packages/studio/src/postiz/) contracts.
- Implement the current Buffer GraphQL API using a personal Bearer key, connected-channel discovery, channel-specific metadata, and `saveToDraft: true` by default. No scheduling or `shareNow` call occurs without a second explicit, summarized confirmation.
- Implement an S3-compatible/R2 uploader that publishes immutable, stable HTTPS object URLs (not expiring presigned URLs), verifies public reachability, and reuses uploads by content hash. Keep credentials server-side and add documented variables to [`.env.example`](.env.example).
- Add local-only Studio API endpoints for provider health/channels, upload progress, Buffer draft creation, scheduling/publishing, and status refresh. Validate channel limits and media requirements before external writes, and write successful receipts back to the social Markdown history.

## 5. Complete the operator workflow and safeguards
- Add a review screen showing exact copy, channel, selected video, public media URL, and action (`draft`, `schedule`, or `publish now`) before submission; make retries idempotent and surface partial per-channel failures without duplicating successful posts.
- Add Makefile/doctor support for content generation, Buffer/R2 configuration checks, and social-post validation while keeping binaries under `$SA_MEDIA_ROOT`.
- Cover schema validation/episode linkage, fuzzy filtering/sorting, safe file writes, R2 hashing/upload reuse, Buffer GraphQL/error normalization, draft-first enforcement, idempotency, and API handlers with mocked external services. Run focused package tests/typechecks, `make content-gen`, `make agent-smoke`, then `make verify`.

```mermaid
flowchart LR
  EpisodeMd[EpisodeMarkdown] --> SocialMd[SocialPostMarkdown]
  RenderMp4[RenderedMP4] --> R2[PublicR2Object]
  SocialMd --> Studio[DistributionWorkspace]
  R2 --> Studio
  Studio -->|"explicit create draft"| Buffer[BufferGraphQL]
  Buffer --> Receipt[DurableReceipt]
  Receipt --> SocialMd
  SocialMd --> Manual[CopyAndDownload]
  Manual --> Telegram[Telegram]
  Manual --> Substack[Substack]
  Studio -. future adapter .-> Postiz[Postiz]
```

Buffer currently supports the requested YouTube, Instagram, Threads, LinkedIn, Bluesky, X, and TikTok channels. Telegram and Substack remain manual in this slice because Buffer does not support them. Google Drive is intentionally excluded from Buffer media delivery because Buffer’s official API requires a direct, public, stable, non-redirecting URL and explicitly rejects Drive share links.