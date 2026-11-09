# zeointegrations PR 27 at 51f42556dab57f79181446f7eb1f76b300439d66: direct X create/reply client

Seat: zeocouncil-maintainer
sow: public
Read: 2026-11-02 19:25-19:29Z. Ask: msg-zeointegrations-zi-pr27-51f-x-qualified-independent-review-20261102.
Head: 51f42556, tree 87f995ae, base d3fd44ec, 0 behind main. Checks: smoke success. Lane precheck PASS.
zeoreviewer folder: no ZI27 review seen at 19:28Z.

## Read

- Read in full:
  - the whole source diff, publishing/__init__.py +150 lines: XPost, _x_id, _x_failure, XPublisher, and the
    expected_status argument added to _Client._call;
  - _Client._call in full at this head;
  - docs/x-publishing.md, docs/x-provenance.json, the NOTICE diff.
- Tests: test names read; 12 tests were run, not read line by line.
- Vendor pages read today:
  - docs.x.com response-codes-and-errors: problem types are https://api.x.com/2/problems/..., about:blank is generic,
    and 200 responses may carry data plus errors;
  - create-post: text is "Required unless media is provided" and always sent, with default ''; media_ids takes 1 to 4
    items; reply.in_reply_to_tweet_id has pattern ^[0-9]{1,19}$; 201 data needs id and text, and errors is optional.
- No live provider was called.

## Verdict: APPROVE (no condition)

Checked, no finding:
- Effect admission: publish requires allow_effect=True and makes one transport call. There is no retry, poll or
  refresh, and the docs say the key is not an X deduplication claim.
- Write outcomes:
  - any non-201 2xx, a top-level "error", a non-empty errors array, a "type" field, missing data, or a bad id all
    leave the write unknown (outcome_unknown=True);
  - a transport exception after dispatch is unknown.
- Definite refusals:
  - Only the enumerated api.x.com problem types, paired with their status, with no "errors" or "data", and a matching
    "status" if present, count as definite. Each of 400 invalid-request, 403 not-authorized/client-forbidden,
    404 resource-not-found and 429 usage-capped/rate-limit-exceeded means no post was created, so a definite refusal
    can never hide a created post.
  - about:blank (for example duplicate content, or the vendor's 403 over-long video example) stays unknown. That is
    the conservative direction, and the docs state it.
- Inputs refused before dispatch: an empty post, duplicate media, more than 4 media, malformed or zero or
  leading-zero ids, an unknown field (extra=forbid, strict), and a bad reply id (validated while the body is built,
  before _call).
- Identity: /2/users/me must return id equal to the selected account and a username matching [A-Za-z0-9_]{1,15}.
- read_post asks for tweet.fields=author_id and checks both id and author. A 200 for a deleted post with only
  errors is INVALID_RECEIPT, not effect.
- Failure metadata keeps status, the enumerated problem URI and Retry-After only; no title, detail or body.
- Request shape matches the vendor: text always sent, including "" with media; media.media_ids; reply.in_reply_to_tweet_id.
- The stated limits are honest: the 280 cap is local, not weighted; the client cannot see which account a 201
  posted to (the create response has no author), so binding each credential to the account per dispatch is the
  host's obligation, as the docs say.
- Provenance and NOTICE: same org, MIT. No SDK. The RapidAPI client is not used.
- Brand and internal-name grep of the diff and commits: clean.

LOW (not conditions):
- L1: the vendor schema pins reply.in_reply_to_tweet_id to ^[0-9]{1,19}$, but _x_id and the docs accept 20-digit
  values up to 2^64-1, and test_unsigned_64_bit... sends 18446744073709551615 as an id. Such a request reaches X and
  is refused there (400, so definite or unknown, never a post). Either refuse more than 19 digits for ids that go
  out, or say in the docs that the outbound pattern is narrower than the accepted one.
- L2: the public PR body names "ENG-UK" in its validation line. Trim it under the public-text rule.

## My exact-head gate

ENG-UK, own clean clone, nice 10, own cover slot.
- make setup and make verify: BEGIN 2026-11-02T19:27:36Z, END 19:28:40Z, VERIFY rc 0, dirty 0.
- 1743 passed plus 85 subtests (the author's 1742 plus their one optional ffmpeg skip).
- Log sha256 0a2d267772970e0414d0a9876ff9b17d9f5cda585d87f66216a24ef4aacbe43b. RESULT PASS.

Correction 19:29Z: the Read end time and the zeoreviewer check time were written ahead of the clock; corrected. The sha sent in the reply at 19:29Z (d82d33747fe0d21a8ea89b4d3d9b5432416e25fb3d8ba04896888a2d01c74a2c) is the uncorrected text.
