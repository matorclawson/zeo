---
sow: connection-program-682
n: 7
schema_rev: 17
project: zeocore
status: BLOCKED
lifecycle: ESCALATION
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
requested_by: connection-program-682#1
---


**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** BLOCKED

# Browser proof and remaining admission boundaries

Issue682 is NOT complete. This rests the independent browser implementation from SOW06 at a reviewable, tested boundary. The source brief remains SHA256a227baf42162f5d53d58540e5ed7fe194a9de98102664d2abaf2a5ddd5f0d66a. All72 cases remain represented in conformance-progress-v2.json; fourteen have explicitly partial local evidence, none is promoted to full profile qualification. Human sign-in proof does not substitute for business OAuth, Runtime authority, native continuity or actual sending. ZC72 remains subsequent ten-working-day adoption evidence, not an invented prerequisite to the first controlled send.

## Reviewable code and proof

Core PR68 remains1fe8981dc308d848e08971d01897f21eae8b399a with green CI and REVIEW_REQUIRED. Private ZEOconnect PR5 is now67335bc20c6775702127b066c88f1c68c20b346c, pushed and green in CI run34556807766. Its rewritten description covers the final candidate: shared setup/status consumers; callback/PKCE/revocation reference repairs; verified human membership; server-rendered Google PKCE sign-in, current organization display, refresh and local sign-out. README, changelog and environment example reflect implemented behavior and remaining gates. Source contracts remain a git-pinned Core candidate, not a new PyPI release. Independent protected review is still required; no self-approval or merge occurred.

The real Web composition exposes GET /signin, POST /signin/start, POST /signin/cancel, GET /auth/callback, GET /signin/result, GET /account, POST /account/refresh, POST /account/logout and GET /v1/human/organizations. Browser login is explicitly disabled by default. Enabling requires configured Web identity and a fixed HTTPS origin. Cookies are Secure/HttpOnly/host-only; server state stores bearer digests only. At most four pending browser flows have separate PKCE custody for ten minutes; the local session has a fixed24-hour ceiling. Exchanges and refreshes are claimed before I/O; lost responses cannot cause another exchange. Callback completion and browser logout share the browser transaction lock, and refresh cannot resurrect revoked sessions. An inactive or unknown membership does not become entitlement or a Runtime organization selection.

make verify passes192 tests at92.31% coverage, formatting, lint, strict typing and deployment self-test. Auth HTTP is explicitly injected in automatic browser journeys. The actual migrated local PostgreSQL17.6 restricted Web role passes concurrent callback/refresh claims, prior refresh refusal, both logout/callback orderings, transaction-local RLS reset and denied public/Broker reads. Existing custody role proof passes against real Supabase. New migration constraints explicitly refuse NULL browser binding for live sessions; old unbound rows revoke instead of inventing identity. No deployed-role, restore or live Auth acceptance is claimed.

Running Uvicorn logging was also exercised: a callback canary query is absent from its access log while an ordinary visible-control query is present. Platform-level Vercel access logging remains a separate qualification gate. WebKit captured actual sign-in renders at390x844 light and1280x800 dark, with document width matching viewport. These are fixture-configured local pages and carry no visual/accessibility PASS. Artifacts are signin-mobile-light-v1.png and signin-desktop-dark-v1.png. The Operator remains the visual verdict.

## Corrected Runtime delivery

The original Runtime request used an unregistered project label. Exact live registry resolution requires lower-case principal and identifies zero-employee Principal zep7, binding principal-zeroemployee-zep7-20260911-codex. Upper-case Principal or project zeo-runtime falsely appears vacant in that legacy resolver; neither observation was used to replace a seat. Re-delivered directly on issue668 at https://github.com/rodriveracom/org-zeroemployeeorg/issues/668#issuecomment-5628739583, with canonical envelope retained as runtime-binding-request-v2.txt. This corrects delivery, not evidence of acknowledgment. Latest Runtime main rechecked at this checkpoint remains35b7d99f29d065c33f9df055dfa4d5051e94f57b; no reply to the jointly required contract has landed.

## Exact next gates and unfinished implementation

1. Runtime zep7 must bind the actual issuer/key enrollment, signatures, canonical bytes, operation/attempt/fence schema, consume proof and version/deadline semantics under brief section21. Core/Broker must jointly accept that concrete contract before implementing governed prepare/consume/commit. Canonical organization/installation pairing and separate native/Runtime audiences consume that same owner's real contract. Do not invent it while waiting.
2. Operator must identify the actual HubSpot portal/account and single designated rehearsal recipient; that question remains pending. Qualify the authorized account's features/scopes/sender/subscription/audience before committing to the send path. No upgrade purchase, transactional-mail bypass, account inference from display email, or unapproved send is authorized by silence.
3. Qualified human Auth project, Google configuration, exact callback allowlist and platform log behavior, plus explicit server-managed entitlement admission and Runtime-linked organization selection remain required. The browser candidate is not public signup or a paired installation. No actual human login was performed by the fixtures.
4. After those boundaries are supplied, finish actual HubSpot enrollment/account/resource selection/refresh and app-access bindings, Runtime/Core/Creator governed draft and publish stages, native task/preview/decision/recovery surfaces, deployed composition/role/restore/canary/rate/retention proofs, recipient delivery and exact production approval, then user/performance/accessibility trials. These are UNIMPLEMENTED/UNQUALIFIED where not evidenced, not silently cut from scope. Existing models and tests remain the starting point; SOW01's six slices still govern.
5. Core PR68, private PR5 and org PR683 await independent protected review. A reviewed Core release must replace the git source override before production. Prior publication authorization completed Core0.11; it does not make this candidate already released.

No customer credential admission, production deployment, provider operation, newsletter send or arbitrary new dependency occurred. The disposable Supabase and local render server used fixture-only data. Their owned processes can be stopped after evidence capture; the existing standing zcp4 inbox poller is left intact. Resume from this exact SOW and the two PR heads when the external inputs arrive; preserve all unrelated Runtime/App worktrees.
