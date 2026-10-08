# YouTube publishing contract (v1), shared by zeocore, zeoconnect and the studio

Decided 2026-10-07 under the 2026-09-05 brief (sections 4, 5.4 and 7) and zeoconnect's custody rule: the paired device
never receives a provider credential.

## Roles

| Piece | Repo | Language | Holds |
|---|---|---|---|
| Provider client (calls YouTube with a token) | zeocore `zeo_core.integrations.google.youtube.service` | Python | nothing; credentials injected |
| Broker operations (approval, custody, orchestrator) | zeoconnect `app/connectors/youtube.py` | Python | the channel's OAuth token (Vault) |
| Device executor (bytes, resume, journal) | zeocore `zeo_core.integrations.google.youtube.publish` (+ `transfer`, `journal`) | Python | upload session links only (Keychain) |
| Publish queue, Post screen, runner | studio `server/publish/*`, Post UI | TypeScript | job records (no secrets) |
| Later: cadence/authority | ZEO Runtime | Go | adopts the job records |

## zeoconnect operations: connector revision `google.youtube@1`, provider `youtube`

Every request is JSON and at most 64 KiB. No operation accepts a URL, header or origin from the caller.

Reads (observations, no approval):

| Operation | Arguments | Result |
|---|---|---|
| `youtube.channel.get` | `{}` | `{channel_id, title, handle}` |
| `youtube.video.get` | `{video_id}` | `{video_id, title, privacy, publish_at, upload_status, processing_status, failure_reason, rejection_reason}` (nulls allowed) |
| `youtube.video.find_upload` | `{title, size_bytes, uploaded_after}` | `{matches: [{video_id, privacy, upload_status, published_at}]}`: the channel's recent uploads (newest 50) whose title equals and `fileDetails.fileSize` equals |
| `youtube.captions.list` | `{video_id}` | `{tracks: [{caption_id, language, name}]}` |
| `youtube.playlist.contains` | `{playlist_id, video_id}` | `{present, playlist_item_id}` |

Effects (exact browser approval, then the orchestrator):

| Operation | Arguments | Result |
|---|---|---|
| `youtube.video.upload_session.create` | `{size_bytes, content_sha256, mime_type, metadata:{title, description, tags, category_id, default_language}, status:{privacy, publish_at, made_for_kids}, notify_subscribers}` | `{upload_url}` |
| `youtube.thumbnail.upload_session.create` | `{video_id, size_bytes, content_sha256, mime_type}` | `{upload_url}` |
| `youtube.caption.upload_session.create` | `{video_id, language, name, size_bytes, content_sha256, mime_type}` | `{upload_url}` |
| `youtube.video.status.update` | `{video_id, privacy, publish_at, made_for_kids}` | `{video_id, privacy, publish_at}` |
| `youtube.playlist.item.add` | `{playlist_id, video_id}` | `{playlist_item_id, already_present}` (checks first; never adds twice) |

- `upload_url` is a capability for one upload. The broker never stores it. On a replay of the same idempotency key the
  broker returns `{upload_url: null, replayed: true}`. The device then asks for a new session, under a new key and a new approval.
  An unfinished session creates nothing on YouTube, so a lost session is harmless.
- Origins the broker may call: `https://www.googleapis.com` (`/youtube/v3/...` and `/upload/youtube/v3/...`). No
  redirects. `upload_url` must start with `https://www.googleapis.com/upload/youtube/v3/` (or `/upload/youtube/v3/thumbnails` and
  `/captions`). The device refuses any other link.
- Approval preview, e.g. "Upload a 4.21 GB video to @rasahq as private, published 2026-10-09 15:00 UTC: <title>. File sha256 <12 chars>."

## Device executor (zeocore)

`python -m zeo_core.integrations.google.youtube.publish run <job-dir> [--json]` and `status <job-dir>`.

- **Safe to run twice and resumable.** A per-job lock (`flock` on `<job-dir>/.lock`) means two runners never overlap. Each
  run does as much as it can, then prints one JSON status line and exits.
  - Exit 0: done.
  - Exit 10: waiting for approval (`approval_url` in the status).
  - Exit 11: waiting for time or YouTube processing (run again later).
  - Exit 20: held for the operator (with a `reason`).
  - Exit 2: invalid job.
- **Credentials.** The executor uses the device session from zeocore pairing (`ZEOconnectHTTPTransport` + Keychain). It never
  touches a provider token.
- **Transfer.**
  - Every attempt starts with `PUT Content-Range: bytes */size`. 308 + `Range` gives the resume point; 200/201 means the video
    exists.
  - Chunks are multiples of 256 KiB; the default is 16 MiB.
  - Connection errors, timeouts, 5xx and 429: back off (1 s up to 60 s, with jitter), probe again, continue. No attempt limit
    while the session lives.
  - 404/410: the session expired. 401/403: the link is refused; held as `session_link_refused` (the device needs a credential,
    which triggers the relay fallback).
  - Before each chunk the file's size and mtime are checked against the job. After a restart the sha256 is checked again. A
    changed file is held as `file_changed`.
- **The final chunk.** `final_chunk_sent` is journaled before the request that carries the last byte is sent. If its answer is
  lost and the session can't be probed (expired), the executor calls `youtube.video.find_upload`:
  - one match: `uploaded`;
  - none: request a new session;
  - several: held as `ambiguous`.

  Without `final_chunk_sent`, an expired session is always safe to replace.
- **Steps, in order:** `session` → `transfer` → `uploaded` → `thumbnail` → `captions` → `playlist` → `verify` → `done`.
  - The thumbnail, captions and playlist steps are optional. Each is its own approval and is reconciled before it creates
    anything (captions.list, playlist.contains). The thumbnail is idempotent.
  - A failure in one of these steps never touches the upload's outcome.
  - `verify`: `youtube.video.get` until processing is `succeeded`. If privacy or publish_at differ from the job, the job is held
    as `privacy_overridden` (the unverified-project lock). A processing failure or rejection is held with YouTube's reason.
- **Upload links** are stored in the Keychain: service `org.zeroemployee.zeocore.youtube-upload`, account `<job_id>/<step>`.
  They're deleted when the step completes.
- **Quota.** Not the executor's job. The studio queue limits uploads per channel per UTC day (default 6).

## Job directory (written by the studio; adoptable by ZEO Runtime)

`<publish-root>/jobs/<job_id>/`:

- `job.json`: written once, never changed. `schema_version: 1`.
  - Identity: `job_id` (`ytj_` + 24 hex), `organization_id`, `project_id`, `loop_id`, `occurrence_id`, `due_at`,
    `idempotency_key`. The last three are derived exactly as ZEO Runtime `internal/autonomy/engine.go:96-98`: key =
    `loop_id|due_at(RFC3339Nano UTC)`, `occurrence_id = "occ_" + hex(sha256(key)[:12])`, `idempotency_key = hex(sha256(key))`.
    `loop_id` = `loop_` + hex(sha256(job_id)[:12]): one AT-trigger loop per job.
  - Effect: `effect_class: "PUBLICATION"`, `operation: "youtube.video.create"`, `destination` (channel handle and
    `connection_id`), `artifact_digest` (`sha256:` + video hex).
  - `video {path, size_bytes, sha256, mtime_ms, mime_type}`.
  - `metadata` as above; `status {privacy, publish_at|null, made_for_kids}`; `notify_subscribers`.
  - `thumbnail {path, size_bytes, sha256, mime_type}|null`, `captions [{path, language, name, size_bytes, sha256, mime_type}]`,
    `playlist_id|null`.
  - `source {episode, take}`: provenance for the Post screen.
- `authorization.json`: written once, when the operator presses Publish. It holds `trust_root: "OPERATOR_DEVICE_EVENT"`,
  `authorized_at`, and `job_sha256` (the sha256 of job.json's bytes).
  - Without it the executor refuses the job (exit 2).
  - It records the studio-side request. Authority over the provider effect remains zeoconnect's browser approval.
- `events/%010d.json`: append-only. Each event is `{seq, at, actor: "studio"|"executor", type, ...}`.
  - Types: `queued, session_requested, approval_required, session_ready, transfer_progress (at most one per 1%),
    final_chunk_sent, uploaded {video_id}, step_done {step}, held {reason}, released, done`.
- `receipt.json`: written once, when the job ends.
  - Outcomes: `SUCCEEDED | REFUSED | AMBIGUOUS`.
  - Fields: `provider_object_id` (video id), `response_sha256`, `observed_at`, `video_url`.

State is the fold of `events/`. Nothing is updated in place. Runtime takeover means reading the same files, with the same IDs.
