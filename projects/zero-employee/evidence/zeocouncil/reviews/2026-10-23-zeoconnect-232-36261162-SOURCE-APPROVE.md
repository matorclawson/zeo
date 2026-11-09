Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56

rodriveracom/zeoconnect #232 at 36261162951f1428ea10ede7eb8788e0106cfdbb (a merge of main 6bbdea93, which has #231; 4 ahead, 0 behind). The publish digest becomes CANONICAL. Files: app/connectors/template_canonical.py (new, 128 lines, sha256 435b7781… recomputed), hubspot_template_write.py (+51/-9), tests (+157/-7), changelog.d/232. Diff sha256 prefix f97d3370…. Read 2026-10-23T21:44:57Z. NOT in tests/test_newsroom_revisions_frozen.py, and no request model changed: the @3 schema and the revision pins are untouched (0 diff lines; the request shape is still paths + bundle_sha256).
AUTHOR: dt-newsroom-maintainer, session 14ee484a (all #232 commits, stated). REVIEWER: a37e1942. Maintainer zeoconnect: ACCEPT at 85bc7d0f (gate 8fd285ae); its 'label' survivor mutant is now killed.
READ: all of template_canonical.py; the Broker hunk; the changelog.
- The Broker computes canonical_bundle_digest(stored draft items); a bad stored JSON gives draft_invalid; a mismatch is refused with canonical prefixes and JSON key NAMES only (each at most 40 characters; the whole detail at most 3000), with no PUT. What goes live is the stored draft.
- canonical_text: non-JSON is raw (byte-exact); JSON is strictly parsed (object or list root, no duplicate keys, depth 32, 20,000 values), the CLOSED list {id, locked, display_width, allow_new_line, host_template_types, module_id} is removed at any depth, and the result is dumped sorted and compact. A list element added or removed still changes the digest.
- The closed list is pinned by a test; a changed value of an unlisted key (label) is refused (test).
SOURCE: APPROVE.
P3-1 (documented residual, accepted by the design): an edit in HubSpot to a listed key's VALUE (for example host_template_types, or locked) publishes without new approval. It is stated in the changelog.
P3-2: the changelog says "the approval words show the canonical digest next to the raw one", but this PR changes neither snapshot.py nor member.py. If that is requester-side (zeonewsroom), say so; otherwise correct the line in a follow-up. Not blocking: no behaviour depends on it.
P3-3: bundle_sha256 now means the canonical digest for every publish, while the frozen @3 schema's text is unchanged. State the meaning in the contract docs so a future reader of the schema is not misled.
GATE: zc232d-make-verify.log, sha256 d4a60e7c… recomputed; HEAD 36261162, DIRTY 0, ENG-UK-0006, 0 FAILED or ERROR, EXIT 0. Mutant log 38c7ef70 (9 killed), as reported.
VERDICT: to be issued at this head the moment the Architect lifts the zeoconnect freeze (after #231's fresh read). If the head moves, a delta read first.

2026-10-23T21:51:48Z: FREEZE LIFTED (Architect, after zeonewsroom's fresh read at 21:49:54Z: HTTP 200 on 0.1.62+6bbdea93). The live head is still 36261162, 0 behind main, MERGEABLE; lane-precheck PASS; the frozen-revision test is still untouched (re-checked: 0 diff lines). Stored-revision checklist item applied: no request or response model changed.
VERDICT: APPROVE at 36261162. verdict/v1 2026-10-23-zeoconnect-232-36261162-verdict-v1.json, sha256 599eb0f6c9e8e9108d9e147f0b2f3a41d72029433cfd0b711135c28f19004072. Author 14ee484a; reviewer a37e1942. The P3s go to a follow-up.
