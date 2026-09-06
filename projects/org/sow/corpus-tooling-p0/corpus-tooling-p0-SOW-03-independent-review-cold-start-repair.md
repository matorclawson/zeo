---
sow: corpus-tooling-p0
n: 3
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
last_head_sow_repo: aa3bda32caabcccaaf079425f1e8a4383bf752dc
last_head_work_repo: d855604bc64420bae1d6b3314a6164a16dbe5c4a
sow_worktree: /private/tmp/org-corpus-tooling-p0-fresh
supersedes: 2
work_worktree: /private/tmp/runtime-corpus-tooling-p0
---

# Corpus tooling P0 — independent-review repair

## Self-correction

The independent exact-head review held SOW-01/SOW-02's shipment claim. The first full-survey revision was append-only and contained target execution correctly, but it did not yet satisfy every RULING-278 subfact and could persist unsafe or misleading evidence. This revision corrects the claim forward; neither earlier SOW is edited.

## Repairs shipped

- P0-A: item 1 no longer runs or persists `git remote -v`. It reads only origin's configured URL and immediately reduces it to sanitized host/repository identity. URL userinfo, query, fragment, raw error text, and credential-shaped values cannot enter the survey, rendered body, or filed artifact.
- P0-B: item 1 resolves the actual default from `refs/remotes/origin/HEAD`, with a sanitized `git ls-remote --symref origin HEAD` fallback, and renders it separately from the checked-out branch plus contributor count. Item 8 records `docs/` presence. Item 9 records rough-age buckets from TODO/FIXME/XXX blame timestamps and GitHub issue creation dates. Item 10 runs a bounded known-pattern grep against committed `HEAD` content and retains only path, line, and pattern class while redacting values.
- P1: every rendered `test -e`, `test -f`, or `test -d` row now corresponds to an actually executed safe probe. Any sanitized or parsed output carries an explicit `OUTPUT POLICY`; the filing no longer calls inferred pathlib state a shell command.
- The target-code containment boundary is unchanged: configured target-owned gates remain `CANNOT-COMPLETE` and do not execute without an approved external provider.

## Behavioral proof

The 41-test focused cold-start suite covers credential-bearing remote userinfo/query/fragment, a credential-shaped value on a TODO line, redaction across the in-memory survey/rendered body/filed SOW, actual remote default versus a different checked-out branch, rendered contributor count, executed `docs/` probe, marker and issue age buckets, bounded committed-pattern classification, and command/evidence execution identity. Existing empty-chain, partial continuation, repeat safety, compatibility no-op, ordinal collision/refusal, concurrency collision, containment, and no-work-repo-mutation cases remain green.

The complete runtime gate passed under the existing local package cache after an initial transient `No route to host` prevented `uv` from fetching `hatchling`: 1,105 tests passed; one documented `tests/test_digest_item4.py` skip remains because the sibling org digest hook is absent, while structural coverage ran. Wheel/sdist isolation and all configured Go package tests passed. No dependency or gate was changed for the retry.

The complete corpus `make verify` gate passed: 88 pytest tests, 7/7 message-envelope self-tests, 8/8 mirror self-tests, brief/corpus identity, doctrine identity, and changed-document checks green. Format, lint, and typecheck remain honestly `NOT CONFIGURED` rather than implied green.

## Commits and durable refs

- Runtime repair: `zero-employee@d855604` on `refs/heads/stream/corpus-tooling-p0/runtime-01`.
- Corpus skill synchronization: `aa3bda32` on `refs/heads/stream/corpus-tooling-p0/sow-02`.
- The runtime packaged skill and corpus `.claude`/`.codex` mirrors are byte-identical.

## Remaining risk

No approved external containment provider is integrated. Items that require executing target-owned code remain honestly `CANNOT-COMPLETE`; this is a deliberate safety limitation, not a completed gate claim.

All decisions and ruling requests this session are filed in the SOW chain: yes.

## Resume pointer

Principal should request a fresh independent exact-head review of both updated PRs. This stream performed no merge or production lifecycle action.
