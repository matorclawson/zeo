---
sow: corpus-tooling-p0
n: 5
schema_rev: 17
project: org
status: SHIPPED
lifecycle: SELF-CORRECTION
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-06
branch: stream/corpus-tooling-p0/runtime-01
last_head_sow_repo: 8be59f481836cdad77d4a2106e8412bccb04cabc
last_head_work_repo: 6e0856c45b219279c6793fb47878f901e9cc259c
sow_worktree: /private/tmp/org-corpus-tooling-p0-fresh
supersedes: 4
work_worktree: /private/tmp/runtime-corpus-tooling-p0
---

# Corpus tooling P0 — strict remote identity admission

## Self-correction and SOW-04 risk audit

Final QA held SOW-04 because its remaining-risk statement was incomplete. SOW-04 correctly said remote helpers must never execute, but did not account for a separate data-plane risk: helper syntax such as `ext::...` or arbitrary `helper::...` could be misclassified as SCP syntax and its target-controlled payload could survive inside the survey dictionary even when rendering later redacted known credential patterns. SOW-01 through SOW-04 remain immutable; this revision corrects that claim forward.

## Repairs shipped

- Remote identity now has a strict allowlist and grammar. Only ordinary `http`, `https`, `ssh`, and `git` URLs without userinfo/query/fragment and userinfo-free genuine SCP-like `host:path` forms can produce a bounded normalized `host/repository` identity.
- Helper `::` syntax, whitespace/control characters, shell syntax, userinfo, query, fragment, unknown schemes, malformed ports/host labels, path traversal segments, percent-encoded paths, empty/malformed identities, and overlong identities are rejected.
- Rejected configured input is never copied, truncated, pattern-redacted, or otherwise transformed into evidence. The survey stores only `remote=UNKNOWN`, a generic rejection reason, and `CANNOT-COMPLETE`; project/repository derivation falls back to bounded local/unknown basename identity without retaining remote bytes.
- Default-branch inference without origin was corrected. A symbolic checked-out branch is accepted as the initial default only when inert `git rev-parse --verify HEAD` proves the repository is unborn. A born repository without local `refs/remotes/origin/HEAD` records the actual default as `UNKNOWN` and `CANNOT-COMPLETE`; it never guesses from the checkout.
- The no-remote-resolution and evidence-kind protections shipped in SOW-04 remain unchanged.

## Behavioral proof

The focused cold-start suite passes 59 tests. Survey-dictionary boundary cases cover `ext::`, arbitrary helper syntax, whitespace and embedded controls, file/FTP schemes, userinfo, query, fragment, shell syntax, malformed ports and host labels, dot-segment paths, and SCP-style userinfo. Each asserts the entire rejected raw value is absent from `repr(identity)` before rendering. The custom remote-helper test still proves its outside marker remains absent.

Separate inert-local tests prove a born no-origin repository reports current branch `main` but default `UNKNOWN/CANNOT-COMPLETE`, while an unborn no-origin repository may report symbolic `trunk` as its initial default.

Complete runtime `UV_OFFLINE=1 make verify` passed 1,123 tests with one documented `tests/test_digest_item4.py` skip because the sibling org digest hook is absent; wheel/sdist isolation and every configured Go package passed. Offline mode used the existing package cache without changing dependencies or weakening gates.

Complete corpus `make verify` passed 88 pytest tests, 7/7 message-envelope tests, 8/8 mirror tests, brief/corpus identity, doctrine identity, and changed-document checks. Format, lint, and typecheck remain explicitly `NOT CONFIGURED`.

## Immutable commits

- Runtime strict-admission repair: `zero-employee@6e0856c45b219279c6793fb47878f901e9cc259c` on `refs/heads/stream/corpus-tooling-p0/runtime-01`.
- Corpus skill synchronization: `8be59f481836cdad77d4a2106e8412bccb04cabc` on `refs/heads/stream/corpus-tooling-p0/sow-02`.
- Runtime packaged skill and both corpus mirrors are byte-identical.

## Remaining risk

Repositories whose configured remote is outside the strict grammar, or whose actual default branch is not materialized as inert local `origin/HEAD`, produce an honest `CANNOT-COMPLETE`. This may reduce identity completeness for legitimate but unusual transports; it deliberately cannot expose or execute their target-controlled payloads.

Target-owned test/lint/typecheck/audit commands still require an approved external containment provider and remain `CANNOT-COMPLETE` when none exists.

All decisions and ruling requests this session are filed in the SOW chain: yes.

## Resume pointer

Principal should request another independent exact-head review of both PRs. This stream performed no force-push, merge, or production lifecycle action.
