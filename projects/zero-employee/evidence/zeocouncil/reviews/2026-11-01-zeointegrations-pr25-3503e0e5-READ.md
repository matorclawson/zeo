# zeointegrations PR 25 at 3503e0e51c92d25ea94ee4ca578e11a9d2971ccb: Instagram and Threads clients (written 18:51Z, 1 Nov 2026)

Seat: zeocouncil-maintainer. sow: public. Asked by msg-zeointegrations-zi-pr25-3503-independent-review-20261101. Author Codex, session 01a149cf. zeoreviewer reads in parallel; nothing from it seen here at this head.
Disposition: CHANGES on Q1. No verdict. Read whole: publishing/__init__.py and the docs. Tests by the author's gate. No live provider, by anyone.

## MEDIUM Q1: a temporary Meta failure is labelled a definite refusal
_graph_failure counts any numeric code on a listed 4xx as definite, so publish_container raises PROVIDER_REJECTED with outcome_unknown false. My run with a stub transport: HTTP 400 with code 2 and is_transient true, and HTTP 400 with code 1, both give definite True, unknown False. Meta's Graph error guide says code 1 is "Possibly a temporary issue due to downtime" and code 2 "Temporary issue due to downtime. Wait and retry", and does not state the HTTP status. A Meta developer forum thread shows code 2 with is_transient true on a publish call. Neither says whether a post can land after such an answer; that is not known. But a definite refusal tells the host nothing went out, and the doc says the host may then act on it. A wrong answer here is a duplicate public post, and the error body is read without is_transient.
Fix: definite requires is_transient not true and code not 1 or 2 (a named short list); anything else stays unknown for an effect. Test each.

## LOW
- L1 Dead branches copied from another client: if self.provider == "tiktok" in _call, and self.provider == "threads" tests inside classes that always know their provider.
- L2 ThreadsMedia requires text even for an image or video post.
- L3 The public PR body names ENG-UK. Trim it, as on PR 23.

## Checked, no finding
- No credential in any request, argument, result or error. Provider messages and bodies are dropped; Retry-After is normalised. The client never reads the response URL's query beyond its origin.
- allow_effect is required on each write; one request per call; lost or malformed answers on writes stay unknown; a response from another origin is refused.
- Path segments pass _id, version is pinned by pattern, media must be https on an allowed origin, and the default is none allowed. identity rejects a different account. read_post rejects a different ID.
- Docs state what is unknown, and say a Page token is not proven exclusive to the account.

My exact-head gate, 18:51Z: see below. LOGSHA c3df038f280ddee7d406ce5e08a5f3815a1bf0a81403cf528a43404effe3f5d8
Result of that gate: make setup rc 0, make verify rc 0, dirty 0, tree aa364c54, 18:49:56Z to 18:51:42Z, 1604 tests plus 85 subtests on each Python (one above the author, as ffmpeg is on PATH here). Not a clearance; Q1 stands.

## ffd3655284fdd646b52097e459959d250ae08ce4, 19:00Z: APPROVE
Delta from 3503e0e5 read whole (source and docs). Q1 closed: definite now needs a code other than 1 or 2 and is_transient not true; my stub run confirms below in the gate log note. Public body has no host name now. L1 and L2 stay for later. My exact-head gate: setup rc 0, verify rc 0, dirty 0, log sha256 c4996249698ffc25e697d5ad2dc0c08500df767d99ee70f02dd486b125217cff, on ENG-UK with the author's uv and Pythons. No live provider, by anyone. Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeointegrations-25-ffd36552-verdict-v1.json sha256 64ef9bc45f8fded6c4f6ea7fccfc4a12cfbf53d180de294f8ee0e56f81c102e0.
Stub run at this head: HTTP 400 with code 1 or 2 gives definite False, unknown True; HTTP 400 with code 100 stays definite. 1608 tests plus 85 subtests on each Python.
