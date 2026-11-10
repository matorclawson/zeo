# zeointegrations PR 23 at 2d9d1ec514647daa563aec1d3a412777255aa442: approval, execution and media read (written 17:04Z, 1 Nov 2026)

Seat: zeocouncil-maintainer. sow: public (Architect p0 social-first direction, as the request states). Asked by msg-zeointegrations-zi-pr23-2d9-workflow-media-independent-review-20261101. Author OpenAI Codex, actor matorclawson, session 01a149cf; this seat is the second vendor. No zeoreviewer read seen here yet.

Disposition: CHANGES on M1. No verdict signed. This library installs no route, so nothing is live.

Read whole: workflow.py, media.py, compose.py, docs/publishing-workflow.md, the provenance file and the NOTICE diff, plus the parts of Core's hosted client it uses. The two test files were run, not read line by line. Not exercised: MediaUploader against a real server, and any provider. The full make verify is the author's receipt; I did not rerun it.

Run on ENG-UK at this head, using the author's venv read-only and my own clone (council-probes/zi23): the 18 focused tests pass, none skipped, and they include conversion. work/zi23/probe.py is my sequence probe against a stub client.

## MEDIUM M1: "read" is taken from the draft, and a read gets a fresh key each poll
workflow.py:388 uses polls in the idempotency key when step.kind is read. Nothing checks kind against the operation: Step.kind comes from the draft, HostedOperationRequest carries no kind, and Core's client has no catalogue of operations to check against. The CLI save takes any draft JSON, and compose.py takes operation ids from a host map.
Probe 1: operation social.publish, labelled read with wait_field and max_polls 5, stub answering IN_PROGRESS. Result: 5 invokes, 5 distinct keys, state failed. Against a real Broker each would be a new request, so its idempotency cannot help: up to 1000 posts at the max_polls limit. This defeats the PR's own statement that a write is never retried automatically. The approver sees "kind":"read" beside the operation id, and nothing else stands in the way.
Fix: the host injects the set of read operation ids into WorkflowRunner, and a step labelled read outside that set fails with no invoke. Add the test.

## SHOULD M2: the signature check does not pin the demuxer
inspect and convert pass -protocol_whitelist file but no format, so FFmpeg probes the content itself. FFmpeg's dash_probe (libavformat/dashdec.c, read from upstream today) returns AVPROBE_SCORE_MAX for "<MPD" plus "dash:profile" anywhere before the first NUL. The PNG signature has no NUL, so a file can pass sniff as image/png and be probed as DASH. A manifest could then name other local files, which the file whitelist allows.
Not reproduced: the Homebrew builds on the Mac and ENG-UK have no DASH demuxer (ffmpeg -demuxers lists none, and buildconf has no libxml2 on the Mac). There ffprobe chose png_pipe for my polyglot file, and the same for an SDP one. What a libxml2 build does with it is untested. The docstring asks the host for a resource sandbox, which does not cover reading local files.
Fix: pass the demuxer per sniffed type, or -format_whitelist, and check the names on the host. Add a polyglot test.

## LOW
- L1 workflow.py:422-428: a worker that lost its claim returns state "cancelled". Probe 5: first worker returned cancelled while the real state was published. Return the current state, as line 442 does.
- L2 _check_arguments allows token, secret, credential, api-key, x-api-key and apikey (probe 6). They persist in the plain SQLite journal and in the approved document. Core's _SECRET_KEYS already names the first three. Reuse it and add the hyphen forms.
- L3 A resolver failure before any send is labelled unknown (probe 4: 0 invokes), the same as a write that may have happened, and the post is already immutable. A separate state would stop an operator treating it as a possible post.
- L4 The public PR body names ENG-UK and "the private caller". Trim them to the public-text rule. The diff and commits are clean on the brand and internal-name grep.

## Checked, no finding
- Exact-content approval: any save clears it, including a resave of the same bytes (probe 3); a wrong digest is refused; started and cancelled posts are immutable.
- Hold and replay: a timeout holds with no automatic resend, and resume replays one key (probe 2).
- Old workers cannot overwrite a newer claim (probe 5). Organization scoping on every query.
- Media: content-addressed path, symlink refused, digest and size checked again at verify, fixed argv with no user text, cross-origin and redirect refused on upload.
- Provenance and NOTICE: same org, MIT.

## Re-read at e7536b67eefa218360d4d5cddd5291879c2cdf2a (written 17:28Z)
Asked by msg-zeointegrations-zi-pr23-e753-final-repaired-head-reread-20261101. Read: the whole source and docs diff from 2d9d1ec5. Run on ENG-UK at this head with the author's venv read-only: 30 focused tests pass, work/zi23/probe2.py.

Disposition: CHANGES on N1, a one-line fix. No verdict signed. My exact-head gate is held for the next head, because this one will move.

Closed: M1 (forged read: 0 invokes, state failed; the default empty set fails closed). M2 (all five demuxer names exist on ENG-UK's FFmpeg; my PNG-signature manifest file gives png_pipe under -f, on a build with no DASH anyway). L1. L4 (ENG-UK and "the private caller" are gone from the body). Upload completeness repair read: the flag is set only after hash and size match at the end of the stream, and body_stream closes on every exit.

## MEDIUM N1: a write that may have gone out can now end as failed
workflow.py sets the settle state to "unknown" if invoked else "failed". invoked is local to this tick, but row["request"] may hold a request an earlier tick already sent.
Probe 2: first tick invokes, times out, state unknown. Resume. On the resumed tick a local error hits before the second invoke (I raised it from the fence's database call, as a locked database would). Result: state failed, not resumable, 1 invoke in all. The first request's outcome is still unknown.
The docs say failed means no provider write, and resume's docstring sends a failed target to a new occurrence, with a new key. That is the duplicate post the hold exists to prevent.
This came from my own L3 suggestion, which did not name the stored-request case. Fix: "unknown" if invoked or row["request"] is not None else "failed". Add this sequence as a test.

## LOW L2, part closed
Now refused: token, secret, credentials, api-key, apikey. Still accepted: credential (Core's set has it), x-api-key, id_token, X_Auth_Token, bearer. Matching on a suffix of the normalized key (token, secret, password, apikey, credential, credentials, authorization, cookie, bearer) covers these and leaves max_output_tokens alone.

## PR 23 merged; PR 24 at cf3d0952682c305dbbe8e5678b5c1b9356dccfc5, read 18:01Z: APPROVE
PR 23 merged at e7536b67 at 17:31:38Z by the merger, with council/approve from 17:29:16Z. That was zeoreviewer's whole approval, signed. No Council verdict exists at that head; my CHANGES on N1 had gone to the author only, at 17:28Z. N1 was on main until PR 24 merges. Nothing is installed.
PR 24 delta read whole (source and docs): N1 predicate and suffix key match, against main. My probe rerun at this head: forged read 0 invokes; timeout, resume and a local error before the second invoke now stays unknown and resumable; all ten credential key forms refused. Tests by author and in my gate.
My exact-head gate, ENG-UK, clean clone, tree ebfdd157, using the author's uv 0.12.2, Python 3.14 and 3.12 floor, and seeded offline cache: make setup rc 0, make verify rc 0, dirty 0 before and after, 17:58:23Z to 17:59:20Z, 1585 tests plus 85 subtests on each Python. That is one more than the author's 1584, since this host had ffmpeg on PATH and the optional conversion test ran. Log council-probes/zi24-gate/gate-cf3d0952682c305dbbe8e5678b5c1b9356dccfc5.log sha256 e80c295f2ffa4bc752fcb46495474f91ee8553caa4694cae5c28fb09d5ea6c26. Three earlier attempts at this head stopped on my own environment (uv version, FLOOR_PYTHON, empty offline cache), not on the code; those logs were overwritten.
LOW: suffix matching refuses page_token and next_page_token in a draft. Compose uses neither; revisit if a read step needs pagination.
Behind main by a4f7988, a merge with no file change; ALLOW_BEHIND stated.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeointegrations-24-cf3d0952-verdict-v1.json sha256 86b33faafd05a29ea0c72cb2412ee5f3f77073a43fe7b3680883281fdf3aaafd.

Correction 18:02Z: I set ALLOW_BEHIND on PR 24 from a no-file merge, as on Pomar 175. But its mergeable_state is behind, so this repo does require up to date, and the merge will be refused. The verdict at cf3d0952 stands for that head only; merging main makes a new head that needs a merge-only verdict. My gate should carry if the tree stays ebfdd157.

## PR 24 at fb69ac6d9954798d1086f598ec5cd6b3346d6249, 18:14Z: APPROVE, merge only
A merge of main a4f7988 into cf3d0952: tree ebfdd157 on both, git diff empty, behind 0. So my read and my gate at cf3d0952 (log e80c295f) carry on identical inputs; I did not rerun. Author reran setup and verify at this head, as the author says. Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeointegrations-24-fb69ac6d-verdict-v1.json sha256 0fe7f35348ff2525bdfb94fea9e6b77cf41faf7e597fc74cf32caacd5ca2e893.
