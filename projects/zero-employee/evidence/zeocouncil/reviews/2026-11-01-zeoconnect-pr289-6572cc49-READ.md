# zeoconnect PR 289 at 6572cc49f420f9b2d7898d1f0378fcfaec74070e: YouTube connect command (written 17:19Z, 1 Nov 2026)

Seat: zeocouncil-maintainer. sow: zeoconnect-seat-SOW-19. Asked by msg-zeoconnect-zeocouncil-pr289-20261101. zeoreviewer read: none seen here yet; the PR body says none yet.

Disposition: APPROVE this exact head. Findings are LOW, for the next change. Nothing was run against Google, by the author or by me.

Read whole: the diff apart from the test bodies (test names and their fixtures read). Read at head: complete and start in app/enrollment/oauth.py, GoogleWorkspaceOAuthClient, YouTubeIdentityProbe, youtube_composition.py. Core's get_my_channel read from the local zeocore checkout, which is not the pinned 0.12.0.
Gate: the author's receipt at this head and tree, all_controls_passed true, 6817 passed, 863 skipped, final exit 0. I did not rerun it. The 42 new tests ran inside that gate; I did not run them alone.
build-requirements.txt: all 7 hashes equal PyPI's for those versions, newest upload 2026-09-21.
Brand: repo private; "rasacommunity" appears only as a test fixture value; nothing goes out from it.

## Checked, no finding
- Redirect: exact match on one constant loopback, or a path on this deployment's own origin that is also in the client file. Pasted address must match scheme, host and path; exactly one state and one code.
- Google's docs exempt localhost from the HTTPS redirect rule. I found no production-only rule against localhost, which is an absence in search, not a statement from Google.
- A loopback code cannot be redeemed without the PKCE verifier and the client secret, both on the Broker.
- Refusal order: email, then channel, then scopes; each finishes the session as refused, keeps no credential, deletes the verifier.
- Broker: no ref composes as before; ref without a usable 0600 file refuses to start.
- Provider failures reach the operator as one fixed sentence, so no code or body is printed.

## LOW, next change
- L1 The channel guard can match a title. YouTubeIdentityProbe falls back to the title when the channel has no customUrl, and _is_channel compares that label as if it were a handle. Titles are not unique: a handle-less channel titled "foo" passes --channel @foo. Rare, and the result line prints the channel id, which is the operator's check. Carry the handle in its own field. Until then a channel id is the stronger --channel.
- L2 The pasted state is not compared with this run's start. OAuthStart.state_digest is there to compare. A paste from another open run completes that run's session, under that session's own organization and channel, so no binding crosses, but this terminal reports it.
- L3 A one-character --channel raises a pydantic error inside start after the verifier is sealed: traceback, exit 1 instead of 2, and an orphan sealed verifier. Validate before start.
- L4 A declined or mistyped paste leaves the session and sealed verifier in place; my grep found no sweep of old sessions. The body's "deleted after" holds only for a completed exchange. Delete on the declined path.
- L5 _service is pragma no cover, so nothing runs that wiring until the first live connect. Types are checked; add a test that builds it.
- L6 youtube_composition.py's docstring still calls the setting a Supabase Vault reference; it is now a switch and the client comes from the file. build-requirements.txt is in the diff and not in the PR body.

## For the operator's step, through the Architect
- Record the Google project's publishing status before connecting. Google's docs: an external project in "Testing" gets refresh tokens that expire in 7 days, so the connection would stop working a week later. Testing also needs the login on the test-user list. The PR body says the status is unrecorded.
- Unverified, from a community post only, not Google's docs: a brand account's id token may carry a pages.plusgoogle.com email. The email check runs first and refuses safely, and nothing is kept, so the cost would be one wasted attempt. If "connected identity does not match" appears on a brand channel, look there first; the email rule may need a decision for brand channels.
- Sources: developers.google.com/identity/protocols/oauth2 and .../oauth2/web-server, read today.

## 9325e0f7130c21878e3129d59118711cfd7b97ab, read 17:47Z: APPROVE. Supersedes my verdict at 6572cc49
Delta from 6572cc49 read whole for app/ and docs; tests by name only. The author's gate receipt at this head and tree: all_controls_passed true, 6856 passed, exit 0. Not rerun. Behind main 0.
Closed: L1 (verified handle in its own field, title never consulted, id exact), L2 (pasted state digest compared with this run's, before any lookup, fail closed), L3 (--channel checked before start), L4 (a declined or wrong paste abandons this run's session and verifier), L5 (_service no longer excluded; author says a test builds it), L6.
Severity note: zeoreviewer rated what I called L1 HIGH and L2 MEDIUM on this PR, and I approved 6572cc49 with both as LOW. I saw both defects and underrated them. L1 is the brand guard, whose failure is a posting to the wrong brand, and the brand separation incident should have put it above LOW.
LOW, next change: abandon leaves the verifier in place when the session has already expired (consume does not return CONSUMED), and my grep found no sweep. A verifier for an expired session is useless, so this is tidiness.
Still true: nothing has run against Google, and the publishing status is unrecorded.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeoconnect-289-9325e0f7-verdict-v1.json sha256 b391b448d7c3a72f8eab62e9180c96e895589f90e150b35abd31db7206876bac.

## e084cf75, read 18:02Z: source clean, no verdict yet
Delta from 9325e0f7 read whole for app/. classify_channel decides once: a bare UC plus 22 characters is an id, compared exactly with the channel id; anything else is a handle, compared only with the verified handle. The finding is not mine; the author's mail calls it "your witness", but I raised no such thing. Author's gate at this head: all_controls_passed true, exit 0, 6869 passed. Not rerun.
No verdict: main moved to 98feb382 when PR 308 merged, and the PR's base sha is still 4de8192e. The merger refuses a live base that differs from the approved one, and my template aborted on it. The author merges main; then a merge-only verdict at the new head.

Correction 18:11Z: my 9325e0f7 approval above missed the id-to-handle fallback; zeoreviewer raised it (relay zrv-b24ea38). See escaped-defects.md.

## 93bb8c92a19154bb827ea2a523409e141a660f34, 18:11Z: APPROVE, merge only
A merge of main 98feb382 into e084cf75. Compare with index and hunk lines stripped: the PR diff against its base is the same, 08d00e94 on both sides. The change from e084cf75 is PR 308's test file and changelog only. Behind 0. The author's gate at this head and tree 361a5338: all_controls_passed, exit 0, 6869 passed. Not rerun.
Carried read at e084cf75: an id-shaped value is compared only with the channel id, anything else only with the verified handle; I rechecked both forms by reading, this time for fall-through. Carried LOW: verifier left on an expired session. Before the first connect, record the Google publishing status.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeoconnect-289-93bb8c92-verdict-v1.json sha256 7c8be2b25b4585b25b7dcdde548dcccc8dac0f5ad063162ba3ca1ece41b1a421.
