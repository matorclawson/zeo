---
sow: authresult-credential-repair
n: 1
rev: 1
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
done_when: Exact ZeoCore repair head is accepted by Sparring and merged without weakening the calibrated 11-path disclosure gate
restaufwand: 1
issue_first: true
requested_by: operator on canonical issue 180
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-authresult-credential-repair
work_repo: zeocore
work_worktree: /private/tmp/zeocore-authresult-repair
branch: principal/zcp1/authresult-credential-repair-20260903
last_host: rodbot
last_head_sow_repo: 5a6b8c6b2afb3edbec724ded689abb964ecba91b
last_head_work_repo: 71160099
ledger:
  - claim: authresult-no-longer-transports-bearer-tokens
    state: SHIPPED
    commit: zeocore@71160099
    check: "AuthResult.model_fields excludes token; AuthResult.model_validate with a token extra raises ValidationError; full-tree search finds no production auth_result.token or result.token consumer; Google, GitHub, Notion, and Bluesky providers retain credentials in provider-owned state."
    gate: "make verify"
  - claim: authresult-metadata-redacts-on-the-ruled-eleven-accidental-disclosure-paths
    state: SHIPPED
    commit: zeocore@71160099
    check: "tests/connections/test_authresult_leak_and_kernel_isolation.py triggers message, credentials_path, and content independently across repr, str, f-string, format, percent-s, model_dump, model_dump_json, JSON-mode model_dump, logging percent-s, deepcopy repr, and traceback; 33 of 33 cells reject the canary. The same matrix proves its positive control leaks 13 of 13 and SecretRef leaks only the ruled dict and pickle exclusions, so the negative result is calibrated rather than vacuous."
    gate: "make verify"
  - claim: credential-using-services-reacquire-provider-owned-state-after-authentication
    state: SHIPPED
    commit: zeocore@71160099
    check: "GitHub and Notion services call get_credentials again after a successful status-only authenticate result; affected provider and service suites pass, and provider tests assert the credential remains usable from provider-owned state rather than from AuthResult."
    gate: "make verify"
---

# SOW-01: AuthResult credential transport removed

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `HELD`

## 0 — Outcome

The release-blocking `AuthResult` credential disclosure is repaired at ZeoCore commit
`71160099`. `AuthResult` is now a status-and-metadata object, not a bearer-token
transport. The exact head remains held for independent Sparring review and merge; this
SOW does not authorize adding live credentials or running a provider.

Principal disposition was filed first on canonical issue #180 under the marker
`AUTHRESULT-CREDENTIAL-DISPOSITION-zcp1-20260903`. The operator's 2026-09-03 directive
authorized returning to ZeoCore credential handling. This is a new repair scope; it
does not rewrite the append-only ZC0 step-three record that correctly called the defect
out of scope for that earlier lease.

## 1 — Ground before mutation

Work began from clean `origin/main` at
`93d9f3749b7978b528528226e7cfd7c1792b3501` in an isolated worktree. Live bytes showed:

- `AuthResult` carried `token`, `message`, `credentials_path`, and `content` as ordinary
  Pydantic fields.
- Google copied the live OAuth access token into that result; GitHub, Notion, and
  Bluesky did the same with their bearer credentials.
- GitHub and Notion production services consumed `auth_result.token`.
- Every one of the four measured fields leaked through every tested disclosure path.

Before production code changed, the calibrated test was run against the base bytes:
4 failed and 6 passed. The failures were token structural acceptance plus all 11 leaks
for each of message, credentials path, and content. The passing controls established
that the matrix detected an unredacted model on 13 of 13 paths and detected SecretRef's
two ruled structural exclusions (`dict()` and pickle), rather than reporting a vacuous
negative.

## 2 — Implementation

`AuthResult` now rejects unknown fields and has no token field or token factory
argument. Its provider metadata remains byte-exact under trusted direct attribute
access but is redacted under the ruled 11 accidental serialization, rendering, logging,
copy, and exception paths.

Authentication providers keep bearer material where it already belongs:

- Google: `GoogleAuthProvider.auth`
- GitHub and Notion: each provider's `token`
- Bluesky: `_access_jwt` and `_refresh_jwt`

GitHub and Notion previously depended on token transport through `AuthResult`. They now
receive only the authentication status, then reacquire the credential through the
provider's existing `get_credentials()` boundary. Tests prove the credential remains
usable after authentication; merely deleting token output and breaking consumers would
not satisfy this SOW.

## 3 — Hard verification

At committed head `71160099`:

- Targeted disclosure contract: 10 passed.
- Affected integrations: 434 passed, 1 skipped before the final full gate.
- `make verify`: all 8 stages pass; 3,239 passed, 4 skipped, 13 pre-existing warnings;
  90.28% coverage.
- Ruff format and lint: clean.
- mypy strict: 611 source files, no issues.
- Import architecture: 5 contracts kept, 0 broken.
- Hygiene, hardcoded-secret/path scan, and plugin boundary: clean.
- Source search: no production `auth_result.token`, `result.token`, or AuthResult token
  constructor remains.

## 4 — Boundary and resume pointer

This repairs the prerequisite that barred credentials; it does not itself clear the
credential checkpoint. No real Google credential, Bluesky app password, token, or post
was used. Persistence, dispatch, enrollment, and live-provider execution remain outside
this repair.

Next act: Sparring reviews exact ZeoCore head `71160099`, including both-directions
source comparison, the calibrated matrix, and the provider-owned credential data flow.
If the head moves, the verdict is void. Only after acceptance and merge may Master or
the Principal release the next credential-bearing step.
