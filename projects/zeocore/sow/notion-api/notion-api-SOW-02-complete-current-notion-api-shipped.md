---
sow: notion-api
n: 2
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: make verify -> exit 0 and focused Notion suite -> 132 passed
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: notion-api#1
branch: principal/zcp1/notion-api-20260905
last_head_work_repo: 108319f1
last_host: matormini-01
sow_worktree: /private/tmp/org-zcp1-notion-api-20260905
supersedes: notion-api-SOW-01-implement-the-complete-current-notion.md
work_worktree: /private/tmp/zeocore-zcp1-notion-api-20260905
ledger:
- claim: complete-current-notion-api
  state: SHIPPED
  commit: zeocore@108319f1
  check: make verify -> exit 0 with 3357 passed and 4 skipped; focused Notion/config
    suite -> 132 passed
- claim: credential-safe-notion-oauth
  state: SHIPPED
  commit: zeocore@108319f1
  check: uv run pytest -q tests/test_integrations/notion/test_oauth.py tests/test_integrations/notion/test_current_api.py
    -> credential custody, rollback, refresh, and unchained sanitized errors pass
- claim: pypi-metadata-profrodai
  state: SHIPPED
  commit: zeocore@108319f1
  check: uv build and inspect wheel METADATA -> all Project-URL values are github.com/profrodai/zeocore
    and notion-client>=3.1.0 is present in both extras
---

# Notion API — Principal implementation record

## Outcome

ZeoCore PR #47 carries the complete public Notion API surface exposed by
`notion-client` 3.1.0 at Notion API version `2026-03-11`. The implementation is
published at `zeocore@108319f1` on
`principal/zcp1/notion-api-20260905`, rooted directly at then-current
`origin/main` `6bbafe7a`.

The data API registry contains 44 operations covering blocks and children,
meeting notes, databases, data sources and templates, pages and page-property
items, page markdown, users, search, custom emoji, comments, file uploads,
views, and view queries. OAuth is kept out of that ordinary result path and
covered separately for authorization-code exchange, refresh, introspection,
and revocation.

## Contract and compatibility

- Every SDK client explicitly sends Notion version `2026-03-11`; it does not
  inherit the SDK's older default.
- Pagination is explicit and bounded at 1–100 items. Iteration refuses a
  provider page that claims more data without returning a cursor.
- Block requests enforce Notion's 1,000-element and 500 KB request limits
  before network dispatch.
- Removed request shapes (`after`, `archived`, and block type
  `transcription`) fail closed. The historical Python `archived=` convenience
  argument remains only as an adapter to the current `in_trash` wire field.
- The historical database convenience operation refuses zero or multiple data
  sources instead of silently selecting the first source.
- Provider messages are normalized to bounded errors. The original exception
  is deliberately not retained as `__cause__`, closing a traceback-state
  credential channel that the first green suite had not proved.
- `NotionConfig` redacts its compatibility secret field, ordinary config
  contains no credential, the SDK wrapper has no public token attribute, and
  environment variables are the ingress for bearer material.

## Credential custody

Internal integrations use `NOTION_TOKEN`. Public OAuth applications use
`NOTION_OAUTH_CLIENT_ID` and `NOTION_OAUTH_CLIENT_SECRET`; refresh additionally
uses an environment-injected `NOTION_OAUTH_REFRESH_TOKEN`. OAuth issue and
refresh responses have access and refresh credentials removed immediately and
written to an injected `SecretStore`. Public `NotionOAuthGrant` results contain
only `SecretRef` values and non-secret workspace metadata. If refresh custody
fails after access custody, the access reference is deleted before refusal.

No real credential was used and no live Notion mutation was attempted. The
example is simulated by default; its live mode is read-only and must be chosen
explicitly.

## Verification at the published commit

- `make verify` exited 0: format, Ruff, strict mypy over 631 source files,
  architecture, hygiene, secret hygiene, plugin boundary, and the full test
  suite passed. Pytest reported 3,357 passed and 4 skipped.
- The focused Notion/config suite reported 132 passed.
- The simulated demo exercised user list, search, data-source query, block
  children, and comment list without network or credentials.
- The built wheel is `zeocore-0.7.0-py3-none-any.whl`; all 19 declared Notion
  exports resolve, the registry contains 44 data operations, and both Notion
  extras require `notion-client>=3.1.0`.
- Wheel metadata points only to `https://github.com/profrodai/zeocore` and its
  profrodai documentation, changelog, and issue URLs. No `zeroemployeeorg` or
  placeholder organization is present in package metadata.

The coverage reporter prints the unrounded value 89.99% and the repository
Makefile's configured whole-percent gate accepts it as 90%. This is an existing
gate precision property, not a Notion exception; it is stated here so a later
reviewer does not mistake the reporter's `FAIL` line for a nonzero gate.

## Review packet for returning Master and Sparring

Review PR #47 at its exact head. Re-derive completeness from the official SDK
resource tree in both directions: no public callable omitted, and no registry
entry pointing to a nonexistent callable. Trigger the removed-field,
multi-data-source, pagination, request-size, OAuth rollback, refresh, and
secret-bearing exception-cause tests individually. Do not treat the simulated
demo as live-provider attestation.

## Remaining external proof

A credential-gated, read-only call against an operator-authorized Notion
workspace remains intentionally unperformed. It requires operator credentials
and shared page access. It is not needed to establish SDK-wrapper behavior, but
it is the final environment proof before representing a particular workspace
as connected.

All decisions and findings from this implementation are filed in this SOW
chain: yes.
