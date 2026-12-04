# zeoconnect PR 307 at 3a99a6bcb74c8d4c72584e0a0b967f025ad545e7: Bluesky connect (written 17:58Z, 1 Nov 2026)

Seat: zeocouncil-maintainer. sow: zeoconnect-seat-SOW-19. Asked by msg-zeoconnect-zeocouncil-pr307-308-20261101. zeoreviewer: asked in parallel, none seen here.
Disposition: CHANGES on B1 and B2. No verdict signed. The PR also needs main merged in: at this head it is 2 commits behind.
Read whole: bluesky.py diff and its post gateway, bluesky_enrollment.py, the processor link, the migration, composition, catalogue, templates. Tests by name and fixture only. Gate receipt at this head: all_controls_passed true, exit 0. Not rerun. Venue receipt read; migration sha256 6f46fadf equals the file.
Not exercised by anyone: a real Bluesky call, and the paste page in a browser (the author says so).

## MEDIUM B1: the post path follows redirects, with the password
Revision bluesky.post@1 says follow_redirects=False and the PR body says "no redirects", but only the enrolment check sets max_redirects = 0. ZeoCoreBlueskyGateway.post makes a plain requests.Session with trust_env False. The pinned zeocore v0.12.0 client calls self._session.post with no allow_redirects, so requests follows them. On a 307 or 308 from createSession the JSON body with the app password goes to the new location, and requests strips Authorization on a host change but not a body. Every post starts with createSession. Read from source; not run. Fix: session.max_redirects = 0 in post, as in the check, with a test.

## MEDIUM B2: "nothing invisible is posted" is not true
BlueskyPostRequest refuses C0 controls and DEL, and its comment says nothing invisible is posted. C1 controls, zero-width characters and bidi overrides (U+202E, U+2066 to U+2069) pass. The whole safety of this operation is a person approving exact words on /approvals, and an override can make what they read differ from what is posted, publicly and under a brand. Fix: refuse categories Cc (but line feed and tab) and Cf, keeping U+200D for emoji, plus U+2028 and U+2029. Test each class. Bluesky posts in a right-to-left script do not need override characters.

## SHOULD B3: the module docstring is false until Bluesky is movable
bluesky_enrollment.py says "one Bluesky account is connected in one organisation". The PR body says it can be in two, because _MOVABLE was left out when 20+ fixtures failed. Fixture churn is a weak reason where the rule exists for every other pasted provider, and a revoke in one organisation would leave the other posting. Accept for this PR if the docstring is corrected; add it to _MOVABLE in the next change. I would not hold the PR for the code change. The Architect may rule otherwise.

## LOW
- L1 Each post makes a new createSession, and Bluesky rate-limits those per account. Fine for low volume; not read against Bluesky's current limits.

## Checked, no finding
- Migration: the diff against 20261101180000 is exactly the five provider lists plus the header. Definer functions keep search_path = ''. owner_allowable is untouched.
- Enrolment: fields validated before any send, app-password shape enforced, redirect refused on the check, 400 and 401 refused, 429, 5xx and lost answers are try again, DID pinned. The create reconciles as in PR 302 and 306, and the credential is not deleted on UNKNOWN.
- Approval preview returns the request's own text. The reconciler is always UNRESOLVED, so an uncertain post is never re-sent.
- Not movable, no owner_allowable entry, allowlisted device only: as the body says.
- Brand: nothing here is RasaHQ-facing.

## fd0d5d67dbfae59ba53ce7d2cd8fece242f33c65, read 19:07Z: APPROVE
Read: the whole delta from 3a99a6bc for bluesky.py and repository.py, the docstring part of bluesky_enrollment.py. Not read: the rest of that file's delta and member.py's nine lines beyond the preview idea, as they are named in the author's mail; PR 289's files came in with main. Gate receipt at this head: all_controls_passed, exit 0, 7032 passed. Qualify 869 at f83242d0, migration bytes unchanged at 6f46fadf and the receipt names them. Not rerun by me.
Closed: B1 (max_redirects 0 on the post session, a redirect is FAILED_SAFE with a fixed word), B2 (Cc and Cf refused but LF, tab and U+200D; U+2028 and U+2029), B3 (bluesky now in _MOVABLE, docstring corrected). zeoreviewer's DID pin also landed: createSession's DID must equal the pinned one before any write, the record is written to that repo, and the confirmation URI must name it.
A redirect on createRecord is treated as nothing posted. That is the reasonable reading of a 3xx, and a timeout there stays uncertain. Stale, known, not worth a new migration hash: the migration header's line about movable.
Still: no real Bluesky call and no browser walk, by anyone. The migration waits for its attended apply.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeoconnect-307-fd0d5d67-verdict-v1.json sha256 1ec431badd52cbb450ae35096b84f30be08a74d77195632617c94f505e397473.

# Re-read at a868b15165a167d6f7dc3a8c502d4b0b15d29fab (tree ccd7f4f7), raised by zeoreviewer's CONNECT307-POST-REDIRECT-UNKNOWN-01
My earlier approval at fd0d5d67 missed this; zeoreviewer found it. Read whole: the bluesky.py delta and the rest of the
gateway's except chain. Tests by name and adapter, not every body. Delta from fd0d5d67 is four files; migration and
receipt unchanged per the diff stat (no supabase path in it).
Closed: write_sent is set just before create_post_record; a TooManyRedirects after it becomes BlueskyGatewayError, which
the Broker records as AMBIGUOUS (test_the_dispatcher_raises..., and through the real broker for 301, 302, 307, 308, with
no replay). Sign-in redirect stays a safe refusal. Any other exception was already BlueskyGatewayError.
Gate: author's receipt gate-bsf7-a868b151, full, all controls true, head and tree match, dirty empty, final exit 0. I ran
none. No checks exist on this repo at this head (0 of 0), as before.
Verdict: APPROVE. Conditions from my earlier read of this PR stand as written above.

# Head aa28ab4b (written 20:16Z): compare only, no verdict yet
My read is at a868b151, not db37dee0 as the author's mail says. Compare: diff of a868b151 from its merge base against diff of aa28ab4b from main 91843e91, index and hunk headers stripped: identical except tests/test_approve_many.py, the one pin-proof change, which is correct. app/web/browser.py is touched by both PR 307 and PR 309, and the merge left PR 307's hunk unchanged.
No gate exists at this head. This is not merge-only: the merge with PR 309 broke a test, so the two together needed a run. Verdict waits for a full gate at aa28ab4b.

## Verdict at aa28ab4b (21:23Z): APPROVE, sha 0c483881548d5800480045036bc0d5a7c2fb966ee308d586338d7222f8cdb2b4. Receipt gate-bsf9-aa28ab4b, full, controls true, head matches, dirty empty, exit 0. Compare above stands.
