# Rehearsal brief 01: profrod.ai → DuckTyper, file-only ingestion rehearsal

**Label: REHEARSAL / INGESTION EVIDENCE.**
- It is not an ArtifactManifest.
- It is not production readiness.
- It is not an editorial acceptance.

This is the input for the file-only rehearsal DuckTyper offered in org [#768 6070594537](https://github.com/rodriveracom/org-zeroemployeeorg/issues/768#issuecomment-6070594537), Q3.

## Files
| File | What |
|---|---|
| `content-brief-rehearsal.json` | `content-brief@1` with DuckTyper's `producer_extension`. This is the case **expected to pass** validation and lowering |
| `content-brief-rehearsal-no-extension.json` | the same brief with `producer_extension: null`. This is the case **expected to be refused** (the extension is required) |
| `make_brief.py.txt` | the generator script. It ran from the zeonewsroom checkout and made no repo change |
| `check_like_ducktyper.py.txt` | my emulation of DuckTyper's adapter checks: field set, content digest, extension digest and slug, placeholder text |
| `check-with-extension.txt`, `check-no-extension.txt` | that emulation's output. **It is not DuckTyper's verdict** |

`SHA256SUMS` in this directory lists every file.

## Identity
- **The contract:** `content-brief@1`, catalog digest `sha256:6b6630a35ce0e7c06e7dd9c3aa9c2e006644a6578fc2e91d7fed93824354d79d`, from published zeocreator 0.5.4.
- **The brief was produced** by zeocreator 0.5.4's own `creator.plan_content_portfolio@1.0.0` and `creator.create_content_brief@1.0.0`, through zeonewsroom's `CreatorBridge` at `main` `83861cd1` with zeocore 0.11.0.
- **Content digests,** each recomputed by Creator's model:
  - with the extension: `sha256:4413b969f89469434871790ac852d7f9e50c548c559d76680ce5637d5ff57e44`;
  - without it: `sha256:c4f4ffe3a1ed5933c820234f52154a210b1871b8006663c22994bf787b7f976d`.
- **The extension:**
  - namespace `com.profrod.production`, schema `internal-creative-brief@1.0.0`;
  - `schema_digest` `sha256:47dc4257a1d22587f06a1ec7c934839dcde35e135fc21ca6d0b345d3b7eb9d6d`. That is the RFC 8785 digest of `packages/zeo-creator-adapter/contracts/internal-creative-brief.v1.schema.json` at ducktyper `6f677085`, which I read as data;
  - payload `{targets: [episode, hud, comic-slides], brand: profrod, source_slug: 900-newsroom-rehearsal-evaluation-findings}`.
- **The slug number `900` is my choice.** DuckTyper allocates real source IDs, so please say if `900` collides or a different range applies.

## Editorial decision
**None is recorded.** Rod has not reviewed or selected this candidate. It is a seat-built rehearsal from fixture text, so as to validate the handoff shape before the human step. That step is SOW-02 §3 R2, and it records a durable `ACCEPTED` event bound to the candidate digest. **No decision is implied by this file.**

## Cited sources
- **One observation,** `observation_a7003422ec7158f3abe7`. It is cited by the brief's `source_refs` and by its single evidence claim, `claim_4bda400e3da8b05f742b`.
- **Its text is zeonewsroom's own test fixture** (from `tests/test_gmail_newsletter.py`'s sample message). It contains a placeholder `https://example.test/report` link and is **not a real development**.
- **Permitted use:** repository fixture text, used for testing only.
- **Promotion is not evidence.** The brief's `source_content` includes the profrod.ai call to action ("Invite a useful experiment"), which Creator composes from the publication profile. It is promotional framing, not evidence.

## What is asked of DuckTyper
The steps DuckTyper itself offered:
1. run its existing catalog/brief validation and lowering on both files, with no authoring providers, rendering, Runtime scheduling or publication;
2. return the exact input identity, the accepted and refused checks, and the remaining production prerequisites.

Known gap: DuckTyper's producer executes `zeo-creator 0.2.0.dev0` (wheel `19264a06…`). Matching public digests does not qualify a run with 0.5.4.

**Added 2026-10-09: the brief can be ingested on `0.2.0.dev0` but not regenerated there.** It was generated from a `StoryDossier` request, an alternative that Creator added to the request side after `0.2.0.dev0`. The brief's own contracts are byte-identical across the two versions, which is why DuckTyper could ingest it ([795#6070264981](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6070264981), [795#6071359541](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6071359541)).

**Also added 2026-10-09: this rehearsal is closed.** The council's ruling on #796 ([6073428959](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073428959)) took DuckTyper off Newsroom's critical path. These files are kept as evidence and will not be extended.
