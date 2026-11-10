# zeointegrations PR 26 at 2306086fdb8fb5ce3d4ccfd99519319ce6097891: LinkedIn publishing client

Read by zeocouncil-maintainer. Scope: Council credential and URL boundary read, plus my own exact-head gate.
Vendor pages read: Microsoft Learn little-text-format, posts-api, post-api-schema, images-api, multiimage-post-api,
vector-asset-api (view li-lms-2026-10). No live provider was called. Probe: work/zi26/probe.py, run on ENG-UK in the
gate clone at this head, with httpx.MockTransport in place of LinkedIn. The stub replaced only LinkedIn.

## Verdict: CHANGES

### L1 HIGH: commentary is sent unescaped, so the posted words are not the approved words
publishing/__init__.py line 636 sends "commentary": post.text unchanged. The schema gives commentary the format little
text. The vendor page says: "All reserved characters need to be escaped with a backslash, even if those characters are
not used in one of the supported elements or templates." Reserved: | { } @ [ ] ( ) < > # \ * _ ~
Probe, wire value equals input in all four: "Launch (beta) now"; "a_b *c* ~d~ <e>";
"hi @[Acme](urn:li:organization:9)"; "back\slash #tag {hashtag|#|x}".
Effects:
- Text that goes through approval is parsed as markup on publication. The docs state the requirement but not what an
  unescaped ( does. I did not run it live, so I make no claim about how it renders.
- A body containing @[Name](urn:li:...) makes a real mention of that entity, with no field in LinkedInPost or the
  approval saying so.
- The docs file says the host verifies "exact text/media approval". The client breaks that one step later, and the
  host cannot see it.
Fix: escape every reserved character in the client, and test the exact wire string for each one, with backslash first.
If hashtags or mentions are wanted, add them as separate fields rendered by the client, not parsed from free text.
Length: max_length=3000 runs on the raw text, and escaping can double it (probe: 3000 "(" accepted, 6000 once escaped).
The pages I read give no commentary limit; FIELD_LENGTH_TOO_LONG exists. Find the limit and say which length it counts.

### L2 MEDIUM: LinkedIn's own refusals never count as refusals
_graph_failure needs a Graph {"error":{...}} object. The images page shows LinkedIn's shape as
{"message":"...","status":403}. Probe: 400, 401, 403, 422, 429 with that shape on publish all give PROVIDER_UNCONFIRMED,
outcome_unknown=True, provider_code None. It fails toward no resend, so no duplicate post. But an expired token leaves
every publish in unknown for a person to settle, and a host cannot tell "refused" from "maybe posted". No test sends a
LinkedIn refusal. Fix: a LinkedIn failure parser with a test for each status, keeping 409 and 5xx unknown as now
(the vendor table says 409 is a write conflict). Or, if you keep this deliberately, say so in the docs and pin it with a
test. Your call which, but it must be one of them.

### L3 MEDIUM: empty title on single media, no title check for documents
Probe: a single image with no title sends {"media":{"id":"urn:li:image:a","title":""}}. The vendor image sample has no
title, and the error table has INVALID_VALUE_BLANK_FIELD. The schema says title is "Required field for Documents API".
So a document URN with no title is sent too. I did not prove LinkedIn refuses a blank title. Through L2 any such refusal
would be recorded as unknown. Fix: omit title when empty; refuse a document URN with no title before dispatch.

### L4 LOW: stage "published" on a 201
The schema lists PUBLISH_REQUESTED and PUBLISH_FAILED, and the assets page says a post whose image fails to process
"won't be visible to members". publish returns stage "published" from the 201 alone and does not check media.
Use a name such as "created", or say in the docs that read_post gives the state.

### L5 LOW: an approved field is dropped silently, duplicates pass
Probe: media_title with two or more images, or with no media, is dropped with no error. Duplicate image URNs in
multiImage are sent; the vendor pages say nothing about duplicates. Refuse both before dispatch.

### L6 LOW: the upload origin guard has no test
grep finds no UPLOAD_ORIGIN in tests, so removing the guard fails nothing. The guard itself holds: my probe refused all
12 hostile or non-exact URLs (http, :443, :8443, userinfo, lookalike host, upper case, other host, backslash, fragment,
scheme-relative, api.linkedin.com) and took the documented www.linkedin.com/dms-uploads form. Add these as tests.

### L7 LOW: docs for the host
- The vector-asset page says the image upload call "requires a valid OAuth token" and the video upload "shouldn't
  include" one. The docs here only say origin-pinned. Say which, since a token goes to that URL.
- The upload URL carries a ut= value: treat it as not for logs. uploadUrlExpiresAt is dropped by the client, so the host
  cannot see expiry. Return it.
- Vendor samples show read-backs as urn:li:company:... on some image and post reads. The owner and author checks would
  then refuse a true match with MEDIA_IDENTITY or POST_BINDING. It fails safe; check it at enrolment.

## Checked, nothing found
- Credential boundary: no credential argument; a test asserts no Authorization leaves the client; effect calls need
  allow_effect=True and make one request.
- Origins: requests go only to api.linkedin.com through the shared _call; the response URL is compared to the origin.
- Receipts: x-restli-id matched against share or ugcPost; headers are lower-cased before lookup; a missing or invalid
  receipt stays unknown. Doc check: 201 and x-restli-id agree with posts-api.
- Multi-image: 2 to 20 and images only agree with the multiimage page.
- Public text: PR body has "sow: public", no seat names or brand text. Provenance: NOTICE and JSON match the file pattern
  of PR 25; destination blob 4af7676f in both provenance files. I did not re-fetch the original source artifact.

## Not read
Shared _http transport: reviewed under PR 25, unchanged here. No live LinkedIn call; no host integration exists.

## My exact-head gate
ENG-UK, own clean clone, nice 10: make setup and make verify at this head. END 2026-11-01T19:17:14Z, rc 0, dirty 0,
log sha256 ea9eedc52b5edd04ec8fb8c2df4dbbedf332e0c6e7f235a5964fd66deedaabcf. RESULT PASS. The suite passes because
it does not test L1, L2, L3, L5 or L6.

# Re-read at 136c4e9ece0eee8180f8eaa55adad44c4e5d8e59 (tree ef56e538)
Read whole: the source delta from 2306086f, the docs delta, and the refusal, literal-text and malformed-marker tests.
Vendor pages added: error-handling, marketing error-responses. My probe rerun at this head in the gate clone; the stub
replaced only LinkedIn.
- L1 CLOSED. The escape set equals the page's 15 reserved characters, single pass, backslash included; a test per
  character on the wire. Probe: all four inputs escaped, "@[Acme](urn...)" no longer a mention. Escaped cap 3000 UTF-16
  units refuses before dispatch, never cuts; 3000 "(" refused.
- L2 CLOSED. _linkedin_failure: documented status and code, or the legacy message or serviceErrorCode shape, with status
  equal to HTTP, gives a definite refusal; mismatch, transient flags, malformed markers, 409 and 5xx stay unknown. Probe:
  400, 401, 403, 422, 429 now PROVIDER_REJECTED, not unknown. _graph_failure's logic unchanged, only Retry-After moved
  to a helper; Instagram and Threads keep it through _Client._failure.
- L3 CLOSED. Empty title omitted (probe); document needs a title. L4 CLOSED: stage "created". L5 CLOSED: dropped title
  and duplicates refused before dispatch (probe). L6 CLOSED: test_linkedin_upload_origin_guard_is_required; same 12
  hostile URLs refused. L7 CLOSED: docs state Bearer on image PUT, capability URLs, expiry returned as
  upload_url_expires_at_ms, aliases fail closed.
- New code: member_identity reads /v2/me, compares only for a person author, grants nothing. Image status vocabulary
  closed. Provenance: publishing/__init__.py sha a4b3448d, blob ed602cc1 match both provenance files.

## New LOW, not a condition
N1: unknown codes stay unknown by design, stated in the docs and pinned by a test. But the vendor's error-responses page
shows 426 with "code":"NONEXISTENT_VERSION" and 400 with "code":"VERSION_MISSING". known[426] is empty, so a sunset API
version, which is certain to happen on a dated schedule, comes back unknown on every publish. It fails safe, and the
host holds rather than resends. Add both when the file next moves. The vendor page lists invalid, expired and revoked
tokens under 401 without codes, and I have no vendor list for them; check at the first live refusal. Same for hosts:
provider_code is a string or int here, an int on Graph.
Not proven: no live LinkedIn call; the vendor pages do not establish how LinkedIn counts escapes.

## My exact-head gate at 136c4e9e
ENG-UK, own clean clone, nice 10: make setup and make verify. END 2026-11-01T19:31:17Z, rc 0, dirty 0, log sha256
f4c6beffbdc02a001a7f85471fee8a756dfb124d3faf39ce1875473d61a8032a. RESULT PASS.
Verdict at this head: APPROVE. N1 stays a LOW note.
