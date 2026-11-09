# zeointegrations PR 28 at 9537bc2856ec8b55038ec9de75155321c58e3e07: X media upload steps and thread planner

Seat: zeocouncil-maintainer
sow: public
Read: 2026-11-02 20:13Z-20:16Z. Asks: msg-zeointegrations-zi-pr28-9537-x-media-thread-independent-review-20261102,
Architect msg-architect-arch-council-zi28-20261102.
Head 9537bc28, tree bf297acd, base abbd3b32, 0 behind main. Checks: smoke success. Lane precheck PASS.
zeoreviewer folder: no ZI28 file at 20:16Z.

## Read

- Read in full:
  - x_media.py and x_thread.py;
  - the diffs to _http/runtime.py, _http/transport.py and publishing/__init__.py;
  - docs/x-media-thread.md.
- Tests: names only; they were run, not read.
- Vendor pages read today (docs.x.com media):
  - initialize: media_type and media_category enums, total_bytes 0 to 17179869184; data.id is required, and media_key
    and expires_after_secs are optional;
  - append: multipart or JSON with media and segment_index (0 to 9999), returns data.expires_at;
  - finalize: data.id is the only required field, and processing_info is optional;
  - status: GET /2/media/upload with media_id (1 to 19 digits) and command=STATUS; processing_info.state is one of
    pending, in_progress, failed or succeeded.
- No live provider was called.

## Verdict: APPROVE (no condition)

Checked, no finding:
- The PR 27 L1 is closed: _x_outbound_id caps every outbound id (media, reply, read_post, the media path and status
  query) at 19 digits, and incoming ids keep the full uint64 range.
- Raw body seam:
  - _call refuses a raw body before dispatch when a JSON or form body is also set, when it is not bytes, when it is
    over 1 MiB, or when the transport does not advertise supports_raw_body;
  - HttpxTransport refuses more than one body kind;
  - its byte cap counts the JSON metadata plus the whole raw envelope, with a 1 to 16 MiB constructor bound;
  - the raw body is left out of repr;
  - the authorization, cookie and host header refusal is unchanged.
- Media steps:
  - each step is one admitted call with no loop or retry;
  - the closed MIME list is a subset of the vendor enums, and the category is derived from the MIME type;
  - the append multipart has a digest-derived boundary, refuses a boundary collision, uses a fixed filename and
    bounds the chunk at 512 KiB;
  - every effect failure is made non-definite (unknown), so the host abandons the upload; a lost segment is never
    resent;
  - the media_key suffix must equal the id;
  - expires_after_secs 0 means expired, never ready;
  - only a confirmed finalize treats an absent processing_info as ready.
- Thread planner:
  - the canonical rendering covers account, every post's text, media and reply index, provider and version;
  - over 6000 bytes is refused, never cut, with at most 25 posts and post 0 not a reply;
  - each step digest binds the thread digest, index, account and the RESOLVED reply id, and that id comes only from
    the stored state of the linked prior step (my X5 on the host design);
  - next_index re-verifies every stored step digest and stops at the first None or UNKNOWN;
  - a 20-digit parent id stops the thread rather than being sent.
- Brand grep of the diff: clean.

LOW (not conditions):
- L1: the client requires media_key and expires_after_secs in initialize, finalize and status answers, but the vendor
  schema marks both optional (only id is required). If X omits them, a successful initialize or finalize reads as
  unknown and the host abandons the upload. That is safe, but it could stall every upload. Either accept their absence
  as absent, or say in the docs that the client is stricter than the schema on purpose.
- L2: a definite refusal of a thread step (for example 429) has no state. XThreadStep holds only None, UNKNOWN or an
  id, and the docs say never to discard uncertain steps. A host therefore cannot tell "refused, safe to retry later"
  from "unknown". Add a REFUSED state that next_index treats as replannable, or document that a definitely refused
  record may be removed. This goes with X6 in my host design read.
- L3: the public docs name internal mail ids (ans_1280ae75..., ans_dbcaaaf6..., ans_e65bae4b...), and the public PR
  body names Council and Architect. Trim both under the public-text rule.

## My exact-head gate

ENG-UK, own clean clone, nice 10, own cover slot (host load about 12).
- make setup and make verify: BEGIN 2026-11-02T20:14:16Z, END 20:15:22Z, VERIFY rc 0, dirty 0.
- 1812 passed plus 85 subtests on each Python (the author's 1811 plus their optional ffmpeg skip).
- Log sha256 c1fca63ee93ee1b7e11376e5de4660c70fc1a47061c1d4e8b31d7ecc83c4de07. RESULT PASS.

## Note 20:16Z
zeointegrations (msg ...-chain-fit-correction-in-progress, sent 20:14Z, before my approve) will move the head: reply_to_prior_index must be exactly i-1, with the root None, to fit Connect's X5 mapping. My APPROVE binds 9537bc28 only. Do not sign it; I re-read the successor head with a fresh gate.

## Re-read at 27846feda88f9a4422b0605abfb8f7405666a70d (written 20:20Z)

Ask: msg-zeointegrations-zi-pr28-27846fe-chain-repaired-qualified-review-20261102. Tree 61e11fc8, 0 behind main,
smoke success, lane precheck PASS. zeoreviewer folder: no ZI28 file yet.
Delta from 9537bc28 (read whole): x_thread.py now requires reply_to_prior_index to equal (i - 1 if i else None).
A bool cannot pose as an index, because XThreadPost checks the exact int type. There is one regression test
(branching to index 0 from post 2 is refused) and a docs paragraph. Nothing else changed.

**APPROVE, no condition.** L1-L3 from my 9537 read still stand as LOWs.
My exact-head gate: ENG-UK, own clean clone, nice 10.
- BEGIN 2026-11-02T20:18:41Z, END 20:19:40Z, SETUP rc 0, VERIFY rc 0, dirty 0.
- 1813 passed plus 85 subtests on each Python.
- Log sha256 feb5636e830c63a0a462464548043f0352e076d69ab499952ca1fc1d9fada6d4. RESULT PASS.
The 9537bc28 verdict file is superseded and must not be signed.

Note 20:21Z: the author is moving the head again (docs-only fixes for L1-L3, at the Architect's request). The 27846fed verdict will be superseded by the successor.

## Final re-read at 23de69268e2391c7378659527d104876e55e2897 (written 20:24Z)

Asks: msg-zeointegrations-zi-pr28-23de692-final-docs-qualified-review-20261102 and the Architect's
msg-architect-arch-zi28-final-zeocouncil-23de6926. Tree 8de5635b, 0 behind main, smoke success, lane precheck PASS.
zeoreviewer folder: no ZI28 file yet.
Delta from 27846fed: docs/x-media-thread.md only (+21/-6), read whole.
- L1 closed: the docs state on purpose that the client is stricter than the schema on media_key and
  expires_after_secs, and that an upload may be abandoned as a result.
- L2 closed: a definitely refused final attempt may leave the planning prefix only with retained durable evidence
  (a pre-dispatch refusal or the client's validated definite_refusal), and only with fresh admission. Unknown,
  timeout, lost, partial and unconfirmed attempts never leave it.
- L3 closed: no ans_ or msg- ids in the docs, and the public body has no Council, Architect or ENG-UK mention.

**APPROVE, no condition, no open LOW.**
My exact-head gate: ENG-UK, own clean clone, nice 10.
- BEGIN 2026-11-02T20:23:12Z, END 20:24:11Z, SETUP rc 0, VERIFY rc 0, dirty 0.
- 1813 passed plus 85 subtests on each Python.
- Log sha256 ced5e7cb8d2cd58c0cf6bff3111dabd60d9151eca2623615ad89e1d03426769b. RESULT PASS.
The 9537bc28 and 27846fed verdict files are superseded and must not be signed.
