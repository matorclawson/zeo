---
sow: zeocore
n: 12
rev: c
supersedes: none
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-10
updated: 2026-10-10
requested_by: "operator, 2026-10-10: support Nano Banana and Recraft in zeocore through ZEOconnect, so DuckTyper holds no image-provider keys in .env and gets one image API; discuss with ZEOconnect and build both"
cites: "zeoconnect contract/broker-contract-v1.md 1.2.2 at 243409bc (sha256 358bcb0f…72fbc) §3, §6, §10; ducktyper main 3dee9416 packages/cast-art-pipeline (read-only survey); zeocore main 3a06f60d"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 4   # (1) ZEOconnect agrees the 1.3.0 shape, (2) zeocore imaging package and hosted proxy, (3) local profile and zeo-image command, (4) pin to merged 1.3.0 and DuckTyper switched over
next_three_acts: ["clear 1.3.0 once ZEOconnect takes changes A and B (refusals before a reservation are not recorded; a per-model output allowlist)", "on the 1.3.0 pin and the council ruling on billed computation: pin #95 and take it out of draft", "send DuckTyper the reviewed zeocore image schema with a credential-free replay example; build the schemas ZEOconnect asks for in #94"]
done_when: "the imaging PR is approved by the Architect and pinned to a merged 1.3.0 contract, or ZEOconnect declines the shape and this SOW records the replacement"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow12
work_repo: zeroemployeeorg/zeocore
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocore-worktrees/imaging-nano-banana-recraft-20261010
branch: records/zeocore-sow12-imaging
last_host: matormini
last_head_sow_repo: b8d549984
last_head_work_repo: 1c482029
open_questions:
  - id: zeocore#12#input-upload
    q: "ZEOconnect: is an input-artifact upload route (§3.2) acceptable in 1.3.0, and at what bound?"
    status: RESOLVED
  - id: zeocore#12#billed-approval
    q: "ZEOconnect/council: may billed generation run without per-call browser approval, under controls and a per-connection budget (§3.3)?"
    status: OPEN
  - id: zeocore#12#ducktyper-interface
    q: "DuckTyper: is a zeo-image JSON command the right seam for its TypeScript pipeline?"
    status: RESOLVED
  - id: zeocore#12#refusals-not-recorded
    q: "ZEOconnect 1.3.0 draft 2: refusals before a reservation must not be recorded against the key (change A); output_mime_type allowlist per model (change B)"
    status: RESOLVED
  - id: zeocore#12#cli-schemas
    q: "ZEOconnect: which zeocore schemas first, and vendor files or call the command? (#94)"
    status: RESOLVED
ledger:
  - claim: ducktyper-image-usage-surveyed
    state: FINDING
    commit: ducktyper@3dee9416
    check: "read-only survey of packages/cast-art-pipeline/src. Nano Banana: gemini-3.1-flash-image over /v1beta/interactions, one PNG reference, 1:1, 1K, JPEG out; tldw uses gemini-3-pro-image-preview via generateContent. Recraft: imageToImage (recraftv3, strength<=0.2, n=1, URL out), removeBackground (png/webp <=5,000,000 bytes, b64 out), vectorize (data URL in, SVG URL out), GET /users/me as a credit gate. All raw fetch, keys from .env (GEMINI_API_KEY, RECRAFT_API_KEY), one call at a time, at most ~37 images per batch"
  - claim: broker-1-2-2-cannot-carry-inputs
    state: FINDING
    commit: zeoconnect@243409bc
    check: "§3: request bodies at most 64 KiB (relay chunk the only exception); §6: artifacts are download-only via GET /v1/artifacts/{id}; zeocore HostedOperationResponse allows exactly one of result or artifact when confirmed, so per-call metadata must travel in receipt"
---

# ZEOCORE-SOW-12: hosted image generation, Nano Banana and Recraft

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DESIGN`

## 1. The ask

The operator wants DuckTyper to call Nano Banana (Gemini image models) and Recraft through ZEOconnect, so their API keys live in Broker custody instead of `.env` files, and wants one consistent zeocore API for image generation and asset creation.

## 2. What DuckTyper does today

Surveyed read-only at ducktyper `3dee9416` (ledger). Every call is raw HTTP from TypeScript, one at a time:

| Need | Provider call today |
|---|---|
| Edit from one reference | Gemini `gemini-3.1-flash-image`, one PNG in, 1:1, 1K, JPEG out |
| Text to image | Gemini `gemini-3-pro-image-preview`, aspect ratio, 1K |
| Restyle a seed | Recraft `imageToImage`, `recraftv3`, strength at most 0.2, n=1 |
| Cut out | Recraft `removeBackground`, png/webp at most 5,000,000 bytes |
| To vector | Recraft `vectorize`, SVG out, then a genuine-vector check |
| Credit gate | Recraft `GET /users/me` |

DuckTyper keeps its own content-addressed cache, call caps and provenance. It does not import `zeo_core.integrations` today.

## 3. Proposal to ZEOconnect: contract 1.3.0 (additive)

### 3.1 Operations

Two providers, each an API-key connection enrolled in WEB, the key held in Broker custody. One image per call; a confirmed response carries the image as `artifact`, and per-call facts (model, credits, provider image id, usage) in `receipt`, which is already an open object.

| Operation | Arguments | Artifact |
|---|---|---|
| `gemini.image.generate` | `model` (`gemini-3.1-flash-image` \| `gemini-3-pro-image-preview`), `prompt` (1..16000), `input_artifact_ids` (0..6), `aspect_ratio` (1:1, 2:3, 3:2, 3:4, 4:3, 9:16, 16:9, 21:9), `image_size` (`1K` \| `2K`), `output_mime_type` (png \| jpeg) | png or jpeg |
| `recraft.image.generate` | `prompt` (1..1000 bytes), `model` (`recraftv3`), `style?`, `negative_prompt?`, `size?`, `random_seed?` | png, or svg for vector styles |
| `recraft.image.image_to_image` | `input_artifact_id`, `prompt`, `strength` (0..1), `model`, `style?`, `negative_prompt?`, `random_seed?` | png |
| `recraft.image.remove_background` | `input_artifact_id` (png/webp, at most 5,000,000 bytes) | png |
| `recraft.image.vectorize` | `input_artifact_id` | `image/svg+xml` |
| `recraft.account.read` | `{}` | none; `result` `{credits}` |

Which Gemini endpoint the Broker uses is its own choice. A Recraft URL output is fetched by the Broker and stored; provider URLs are never returned to a client.

### 3.2 Input upload

`POST /v1/artifacts:upload`, raw bytes, at most 10 MiB, headers `X-Zeo-Connection`, `Content-Type` (png, jpeg, webp) and `X-Zeo-Content-SHA256`. It answers `{artifact_id, content_sha256, size_bytes, media_type}`. It is a second named exception to §3's 64 KiB bound, like the relay chunk. The id is usable only by operations on that connection, for a bounded time, and the same bytes on the same connection give the same id.

### 3.3 Billed, not published

Generation spends money but publishes nothing. Per-call browser approval would make a 37-image batch unusable. Proposed: these operations are a billed class, governed by the existing admission, dispatch and stop controls plus a per-connection budget set in WEB, with no per-call approval. Exact replays (§6) never bill twice. A provider timeout is `ambiguous`; there is no provider read to reconcile it, so zeocore never resends, and a new key is the caller's own decision. This is a policy choice for ZEOconnect and, if needed, the council.

### 3.4 SVG

An SVG is active content. It is served as an attachment, and zeocore treats it as untrusted bytes: it checks it is a genuine vector (paths present, no embedded `<image>` or script) before handing it on.

## 4. zeocore side

`zeo_core.integrations.imaging`, one API over both providers:

- Typed requests (`GenerateImage`, `ImageToImage`, `RemoveBackground`, `Vectorize`) and one result, `GeneratedImage`: bytes, media type, sha256, provider, model, operation, execution id, replayed, and receipt facts.
- A hosted proxy over the Broker, registered in the reviewed hosted registry, with the upload added to the hosted transport.
- A local profile for hobbyists with their own keys, same API, so the call site does not change between profiles.
- A `zeo-image` JSON command, so DuckTyper's TypeScript can call it without its own provider code.
- One stable idempotency key per request digest, so a retried call is an exact replay, never a second bill.

Built as a draft against §3 with the Broker faked; it pins only when 1.3.0 merges.

## 5. Status

2026-10-10: survey done; proposal going to ZEOconnect; build started on `principal/imaging-nano-banana-recraft-20261010`.

2026-10-10, ZEOconnect's answer, DuckTyper's answer, and two PRs:
- ZEOconnect accepted §3 with changes (`ans_b5207dfe`). The upload is 10 MiB, 24 h ids, outputs reusable as inputs, and a 40 MP guard. Billed computation is a new class under a mandatory WEB budget: reserve before the call, settle when confirmed, stay charged when ambiguous, never charge twice on replay. It is gated by the `billed-computation` capability and the two codes `BUDGET_EXHAUSTED` and `INPUT_ARTIFACT_UNAVAILABLE`. n=1. Draft 2 (org `7bb90d92`) adds the Architect's conditions: a Broker-held price table, egress limited to the caller's own inputs, and append-only budget records. I asked for two changes before clearing it (`ans_feebcfa7`):
  - (A) a refusal before any reservation is not recorded against the key, so a fixed request can run;
  - (B) the output allowlist is per model.
  I also asked for clarity on in-flight replay, the provider wait, and the upload stop body. The no-approval point is with the Architect for the council.
- DuckTyper (`ans_5b9c1587`) agreed the JSON seam. Its corrections are taken:
  - `gemini-3.1-flash-image` refuses png live, so output is JPEG only;
  - the local profile uses the Interactions shape;
  - an unsupported parameter is refused, never dropped;
  - every answer carries a stable request identity and a retry hint.
- The operator asked for a non-import way to use zeocore, especially for ZEOconnect. #94 (`63ee3ca7`) is the `zeocore` command: `schema`, `validate`, `digest` and `version`, with schemas committed under `contracts/zeocore-v1/` behind a drift test. The gate passed: 4348 passed, 0 failed. ZEOconnect has been asked which schemas it needs.
- #95 (draft, `d5b5d40a`) is the imaging package and `zeocore image`. It merges #91 and #94. The gate passed: 4612 passed, 0 failed, coverage 91.15%.
- Whichever of #94 or #89/#91 reaches main second must regenerate `contracts/zeocore-v1`, because they change the request model and the error enum. The drift test enforces this.

2026-10-10, 1.3.0 cleared through draft 6, and the one client command:
- **1.3.0:**
  - Draft 4 took A to E: unrecorded refusals before reservation, per-model values, in-flight replay, a 150 s wait, and the upload stop.
  - Draft 5 added `artifact_expired` after 30 days, 411 without Content-Length, and `storage_capacity_exceeded`.
  - Draft 6 lists `gemini-3-pro-image` (DuckTyper's live calls) and drops `-preview`.
  - I cleared draft 6 (org `b0a2cd4a`, sha256 `8c80b993…`, recomputed). The billed class still waits for council item 12.
- **#95** takes every draft 5 and 6 client rule and DuckTyper's ordered, labelled inputs; a role is provenance only. The Architect approved it as a source draft with no findings. It is held for the pin and the ruling. Head `cc0c9953`; 4636 passed, 0 failed.
- **The one command.** ZEOconnect proposed a single client command for every app and seat (org `b0a2cd4a`). I agreed and own its design. Four changes are now AGREED:
  - the name stays `zeocore`, because `zeo` is the governance CLI;
  - the exit family is the YouTube publish command's (0, 2, 10, 11 waiting, 20), plus 12 not paired or no session store and 13 ambiguous;
  - stdout is JSON lines with the result last;
  - the schema order is ZEOconnect's.
  The Broker keeps importing zeocore and vendors the schemas only as fixtures.
- **#94** carries the agreed protocol and the Architect's F1 to F3: undeclared keys are redacted, an internal error answers `{ok: false, outcome: internal}` with exit 1, and stdin is bounded. Head `c44505a4`; 4352 passed, 0 failed. It was approved at `63ee3ca7`, and the delta is out for re-review.
- **#96 (new)** is the client: `login`, `logout`, `whoami`, `connections`, `invoke` and `artifact get`.
  - It holds one Keychain grant per `--profile`, and fails closed at 12 with no plaintext store.
  - It derives the request key, so a repeat replays, and supports `--wait-approval`.
  - It publishes `hosted.connection-summary`.
  - Head `1c482029`; 4555 passed, 0 failed. It is out for review.

