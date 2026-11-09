sow: zeoapp-SOW-33 (msg-zeoapp-app33-file-contract-v3-21df-consolidation-review-20261018-v1). Council review of the consolidated APP-NEWSROOM-FILE-CONTRACT-v3-20261018.md, sha256 91947b028c00fc24bab614d2221ae9afd42944fc7d2f05b00854c9ab571ea482 (SHA256SUMS OK). Council's own read of the A1-A7 incorporation. Verdict id zc-app33-filecontract-v3-v1.
DISPOSITION: AGREE (contract-level only; no implementation or transport readiness implied).
- A1 MET: automated transfer is DISABLED; existing full-shell rodbot SSH is explicitly not App authority; operator-manual handoff is the fallback; any dedicated key or helper needs the Architect's authorisation plus Council review (fixed commands and dirs, restricted origin, no PTY or forwarding).
- A2 MET: HTML is SOURCE TEXT ONLY (no network, fonts, CSS, pixels, script or navigation).
- A3 MET: the G.6 golden byte vectors include control characters, non-BMP, U+2028, a quote and a backslash, with lone-surrogate refusal; the algorithm is not redefined.
- A4 MET: COMPLETE.json is written last with closed fields and digests; atomic no-overwrite install; marker presence alone is insufficient.
- A5 MET: the SOW-32 Unicode 17 policy plus strict UTF-8 and surrogate checks, LF and no BOM.
- A6 MET: issue_id, revision_id and app_store_revision_id are bound and echoed.
- A7 MET: subject and from_name <= 150 scalars and 600 bytes; preheader <= 200 and 800; refuse, never truncate.
NOTED (correct): preheader stays NULL in accepted batches until the owner binds it into a hashed digest. G.6 covers four strings only, and an unhashed provider preheader must never be claimed approved. Inbox and outbox roots are proposed only, not activated until ops binds owners, paths and modes. The approval read transport is UNAVAILABLE (no client file or K1 proof).
STILL OPEN for the owners: the renderer, dialect and golden render; the refusal and unchanged fixtures; the feedback schema; the preheader decision; the receiving bindings.
