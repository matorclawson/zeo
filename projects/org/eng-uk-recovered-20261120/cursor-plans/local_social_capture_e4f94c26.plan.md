---
name: Local social capture
overview: Replace paid X/Reddit API dependency for research ingest with a local Chrome extension that captures curated list pages, writing into a shared inbox that quackresearch imports. Existing API ingest stays as an optional fallback when credentials exist.
todos:
  - id: capture-schema
    content: Add shared capture schema + inbox dirs in config/ensure_dirs
    status: completed
  - id: ingest-inbox
    content: Implement ingest_inbox tool, CLI/Make wiring, fixture tests
    status: completed
  - id: serve-inbox
    content: Add localhost serve inbox sidecar (health + POST captures + curated URLs)
    status: completed
  - id: chrome-ext
    content: Build MV3 chrome-extension for X lists + Reddit with POST/download flush
    status: completed
  - id: docs-doctor
    content: Update doctor/README to lead with extension; API creds remain optional
    status: completed
isProject: false
---

# Local Chrome capture for X and Reddit

## Goal

Primary social ingest becomes: **browse curated X lists / Reddit feeds in Chrome → extension captures posts → local inbox → same `NormalizedItem` pipeline**. API tools stay in-tree but remain skip-if-no-creds.

```mermaid
flowchart LR
  curated[Curated list URLs] --> browse[Chrome logged-in session]
  browse --> ext[MV3 extension]
  ext -->|POST or download| inbox["data/inbox/{x,reddit}/"]
  inbox --> ingestInbox[ingest_inbox]
  ingestInbox --> raw["raw/{x,reddit}/"]
  ingestInbox --> items[NormalizedItem SQLite]
  apiOpt[Optional API ingest] -.-> items
  items --> compress[compress to plan]
```

## Design choices (locked)

- **Inbox is source of truth** under `{data_dir}/inbox/x/` and `{data_dir}/inbox/reddit/`.
- **Extension-first**: MV3 unpacked extension in-repo; run in Chrome developer mode.
- **Both deposit paths**: extension POSTs to a localhost sidecar when running; otherwise downloads a JSON batch you drop into the inbox.
- **API ingest unchanged** in [`quackresearch/tools/ingest_x.py`](quackresearch/tools/ingest_x.py) / [`ingest_reddit.py`](quackresearch/tools/ingest_reddit.py); still graceful no-op without keys. Daily/`ingest all` will also run inbox import.

## 1. Shared capture schema

Add a small Pydantic model (e.g. in `quackresearch/models/` or `quackresearch/capture.py`):

- Envelope: `schema_version`, `source` (`x`|`reddit`), `captured_at`, `list_url` (optional), `items[]`
- Item fields aligned with what normalize already needs: `id`, `url`, `author`, `text`/`title`+`body`, `published_at`, `metrics`, optional Reddit `comments[]`
- One file per batch (extension flush) or one file per item — prefer **one JSON file per batch** with stable filenames `{source}_{timestamp}_{nonce}.json`

Extension and CLI validate the same schema so manual curated drops work too.

## 2. Inbox ingest tool + CLI

New tool [`quackresearch/tools/ingest_inbox.py`](quackresearch/tools/ingest_inbox.py):

- Scan `inbox/x` and `inbox/reddit`
- Write mirrored raw JSON under `raw/x` / `raw/reddit` (same layout as API paths)
- Dedup via existing `content_hash` / `store.item_by_hash`
- Map to `NormalizedItem` (extract shared normalize helpers from current X/Reddit ingest to avoid drift)
- Move processed files to `inbox/processed/` (keep for audit; do not delete by default)

Wire into CLI:

- `quackresearch ingest inbox`
- Include inbox in `ingest all` and `run daily` (before or after optional API social)
- Make: `make ingest-inbox`

Config ([`quackresearch/config.py`](quackresearch/config.py) + [`config/default.example.yaml`](config/default.example.yaml)):

```yaml
inbox:
  enabled: true
  host: 127.0.0.1
  port: 8787
  curated_x_list_urls: []   # e.g. https://x.com/i/lists/...
  curated_reddit_urls: []   # e.g. https://www.reddit.com/r/LocalLLaMA/rising/
```

Also create `inbox/x`, `inbox/reddit`, `inbox/processed` in `ensure_dirs()`.

## 3. Localhost sidecar (`serve inbox`)

New CLI command `quackresearch serve inbox`:

- Bind `127.0.0.1` only (never `0.0.0.0`)
- `GET /health` → ok + inbox paths
- `POST /v1/captures` → validate schema, write batch JSON into the right inbox folder, return `{written, path, item_count}`
- CORS: allow `chrome-extension://*` for POST (or reflect Origin when it matches)
- Optional: `GET /v1/curated` returns configured list URLs for the extension popup

No auth beyond localhost + optional shared token in config if we want a tiny footgun guard (`inbox.token` checked via header). Default: localhost-only, no token.

## 4. Chrome extension (main deliverable)

New directory [`chrome-extension/`](chrome-extension/) (MV3, unpacked):

| Piece | Role |
|-------|------|
| `manifest.json` | permissions for `x.com` / `twitter.com` / `reddit.com`, host permission to `http://127.0.0.1:8787/*`, action popup |
| `content/x.js` | Extract visible tweets from list/timeline/status pages (id, text, author, metrics, url, time) |
| `content/reddit.js` | Extract visible posts (+ optional expand top comments if already in DOM) |
| `background.js` | Batch buffer, flush to sidecar or trigger download |
| `popup.html/js` | Capture visible / Flush / Open curated lists / Sidecar status / Download fallback |
| `README.md` | Load unpacked steps, curated-list workflow |

**Capture UX (minimal):**

1. Start `quackresearch serve inbox`
2. Open curated list URL(s) while logged into X/Reddit
3. Scroll to load posts
4. Popup → **Capture visible** (repeat as needed)
5. **Flush** → POST to sidecar; if sidecar down → download JSON into Downloads (user moves/copies to inbox, or we document “Save As” path)

Extension settings (chrome.storage): sidecar base URL default `http://127.0.0.1:8787`, curated URL list (seeded from `/v1/curated` when available).

DOM scraping will be brittle; keep selectors isolated and tolerate partial pages (skip items missing `id`). Document that this is for personal/local use of content you can already see while logged in.

## 5. Pipeline / doctor / docs adjustments

- [`quackresearch/cli.py`](quackresearch/cli.py): `IngestSource.inbox`; daily runs inbox ingest; social API still gated by `--skip-social` (or keep API under skip-social and always allow inbox — prefer **inbox always runs unless `--skip-inbox`**, API still under `--skip-social`)
- `doctor`: treat X/Reddit API creds as optional; add checks for inbox dirs + optional “sidecar not running” as informational
- [`README.md`](README.md): lead with extension + curated lists; demote API setup to “optional paid/API path”
- Tests: schema validation + inbox ingest unit tests with fixture JSON (no live Chrome/network)

## Out of scope

- Live X publishing still needs tokens (unchanged in [`publish.py`](quackresearch/tools/publish.py))
- Chrome Web Store packaging
- Evading anti-bot / scraping at scale — this is local, logged-in, curated browsing only

## Implementation order

1. Capture schema + inbox dirs + `ingest_inbox` + tests
2. `serve inbox` sidecar
3. Chrome extension (X first, then Reddit)
4. CLI/Makefile/doctor/README wiring
