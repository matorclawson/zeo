# Legacy-binding final combined shape at matorclawson/org-ducktyper-ai@3d3f8ed0b53f5558861aca0d951b22571865bb5f: ACCEPT (exact shape)

sow: ducktyper-SOW-08 / zeo-rt-SOW-715. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Prior AMEND: 2026-10-19-ducktyper07-legacybinding-contract-600bdad-AMEND.md (9 corrections). The cooperative-boundary ACCEPT is not reopened.

Unit: projects/ducktyper/evidence/runtime-legacybinding-contract-20261019/: FINAL-CONTRACT.md (16749 B, sha256 71d191cb...), COMBINED-SHAPE-MANIFEST.json (15 entries) and golden/ (10 files).
- All 15 manifest and 10 golden entries match the git tree at 3d3f8ed0. Root's copy and packet texts are byte-identical to the owner's.
- canonical-bytes.utf8: 6398 B, sha256 83a06a43d27aa1d35a8806fde3241cbd76633fb5ce78f76245d3bfc90d92517c (re-checked by me). It was independently re-encoded from canonical-fields.json with jq and is cmp-identical. It has no trailing newline, and S lengths are byte lengths.
- The golden set is internally consistent: the anchor set, envelope bytes and shas, defaults, validity and planned transcript of 53092 B all agree.
- All 9 corrections are FIXED, each quote checked with grep -F: typed-nil for all four dependencies (:15, :62, :76); reader consistency (:58); unforgeable result (:58, :62); caps (:17, :50, :52, :54); one binding digest (:66, :68); non-authority by type (:62, :76); panics (:60); closed errors (:60, :62); fixtures in tests only (:76).
- Scope holds: no production reader, store, wiring, key, runner or effect callback (:15). expected.json has production_authority:false.

## Binding readings for the source review (P3; no new shape round)
1. NON_EXPIRING_CURRENT_REVIEW (:36): the Authority snapshot's explicit kind plus the A2 recheck is the "explicit adopted current policy"; no new field is added. The source tests need an accept vector and a refuse vector for this mode.
2. LIVE_OWNER_QUERY (:44): the validator enforces the allowed source kind, the exact ref, revision and digest, and the distinct times. "Actually queried" is proven only when a real reader is adopted. The source tests need a vector for this mode.
3. "trailing" (:36) means non-whitespace data after the JSON value. A final LF is accepted and counted in the hashes.
4. TYPE-SHAPE-PROPOSAL.md is normative (:11) and is pinned here: blob 9fb46df2, 14511 B, sha256 bc252a2fe2c3297269268e9b2bac91c02524adb10c6189eb256da4b87d8ba6ad.
5. Each nil dependency returns its own *_unavailable reason (authority, terminal, content, clock) before any call.
6. The source PR names the import allowlist exactly, as a positive list of allowed importers or the forbidden effect, spend, retry and release packages.
Labels: line 5 and GOLDEN-CONSISTENCY still say pending/PENDING_AT_THIS_CHECKPOINT; update them when next touched. No ref on matorclawson/org-ducktyper-ai contains 3d3f8ed0 today: the owner keeps a durable ref.
Not an approval of source, gates, installation or production authority.
