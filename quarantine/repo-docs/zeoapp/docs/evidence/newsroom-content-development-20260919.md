# Newsroom content development — 2026-09-19

The app consumes the immutable content/editing package at `rodriveracom/zeonewsroom@1d7b3e99f10f833c77c20ffcb9ad0689062f2bca`; reviewer packet is `a06861bd890f02d36073497ccffc1f94dcbcb84e`. See `contracts/newsroom-editorial-v1/UPSTREAM.json` for file digests and [the shared brief](https://github.com/rodriveracom/zeonewsroom/blob/1d7b3e99f10f833c77c20ffcb9ad0689062f2bca/docs/handoffs/connected-editorial-brief.md). Governance documents are referenced, not copied into a competing brief.

GitHub readback now reports Newsroom PR8 merged at2026-09-18T22:28:58Z, head a06861bd. This was verified rather than assumed and does not change the content pin or accept proposed Runtime schemas. App PR1 was still open/main22f994b at inspection, despite the reported merge. App development proceeds from the published extraction plus its separate provisional editorial checkpoint; no main or Runtime-owner worktree mutation.

## Implemented source

- Scoped HTTPS content/evidence/immutable-revision and operation reads, expected-base saves with stable request identity and explicit `html:null`; complete acknowledgement equality checks. Source/review/Creator metadata survives editing and cannot be reassigned through text editing. Redirects refuse and responses are bounded. Explicit mock HTTP is restricted to loopback.
- Native Today example opens the supplied rich-to-plain fixture; no fabricated service fallback. A visible formatting limitation and rich-to-plain save confirmation precede writes. Original immutable text and inert HTML source remain inspectable; prior revisions can be fetched. Exact escaped paragraph HTML and a native paragraph preview reflect the pinned Kit renderer. Provider template styling/WYSIWYG delivery is not claimed; the broader document model is unchanged.
- Explicit loopback mode opens the supplied service's scoped snapshot and exact immutable revision links. Refresh consumes changes, deduplicates events and handles tombstones/410/gaps. Full snapshot replacement merges into current local editor state, preserving edits made during async pagination. Local feed content and cursor persist together. Tombstones retain unsent editors, revision history and operation mirrors.
- Saving journals the same request before transport. Retry reconciles that identity; a definite422 can be corrected while unknown responses retain it. A409 fetches current content without overwriting edits. Conflict recovery keeps the reviewed subject/body against the new base's provenance. A refreshed head cannot override an unresolved save. Opening an old snapshot cannot downgrade acknowledged editing.
- Receipt mirrors merge per operation, expose missing sequence ranges, survive restart and cannot regress on older arrivals. Decision synchronization, provider outcome, publication authorization and observed delivery remain separate. Only `verified_link` becomes a browser link; IDs/API URLs are not promoted. Attention references remain inert until Runtime navigation mapping is agreed. Fixture outcomes are labelled alternatives, not a fake approval/timeline.
- Runtime admission is disabled. The separate `OperatorEditorialRuntimeActions` protocol has no endpoint implementation. Newsroom projections and receipts never decide Today membership. Runtime-owner review remains queued.

## Qualification commands (approved venue only)

Native/unit qualification: `make verify-editorial` and `make verify-operator-shell`. The latter builds the complete production view and bundles pinned fixtures. Existing CI is still inactive.

Run the supplied mock in the separate pinned clone described by `docs/newsroom-development-handoff-20260919.md`. For native interaction in the approved graphical venue, launch the built binary directly with `ZEO_OPERATOR_REVIEW_SCENARIO=Newsletter` and `ZEO_NEWSROOM_MOCK_URL=http://127.0.0.1:8096`. Without the mock variable, the view reads supplied pinned fixtures and preserves local edits but never fabricates a saved service revision. Development caches are isolated under `Zeo/EditorialDevelopment`, partitioned by mock origin.

`ZEO_APPROVED_NATIVE_VENUE=1 NEWSROOM_PINNED_SOURCE=/absolute/disposable/pinned/clone make verify-editorial-mock` compiles the content client test, starts only its own disposable supplied mock/database, tests save/conflict, restarts that process and checks durable revision and same-request replay. The flag declares an already-approved venue; it does not authorize host execution. The runner preserves evidence paths and never contacts providers. Native interaction must additionally exercise keyboard editing, Command-S, conflict recovery, sources/history, appearance/width/accessibility and actual window capture.

## Evidence limits

Static source review, exact Git-object/hash comparison, JSON parsing, shell syntax and make command-plan expansion passed. No Swift compilation, native tests, supplied mock execution or real-window verification ran: the approved isolated Xcode26.3/SDK26.2 venue remains unavailable and CI remains an inactive template. Tests are prepared, not passed. Reviewer-discovered recovery bugs were corrected by source inspection; execution is still required.

The mock's PostgreSQL/backend qualification is not rerun or claimed by this app work. Real enrollment, agreed Runtime mappings, authorized destination and a verified provider browser draft outcome remain required for connected acceptance. There was no live account access, provider effect, migration, Runtime replacement, CI activation or release.
