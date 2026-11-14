---
sow_id: ZEOCONNECT-INTEGRATIONS-SOW-1
seat: zeoconnect-integrations
record_kind: owner-scope-clarification
updated: 2026-11-14
---

# L1 existing CLI dispatch: exact owner exception

sow: ZEOCONNECT-INTEGRATIONS-SOW-1 / Ledger05

Actual maintainer decision ans_42d0eedd1d162513, received November 14, 2026, at 8:01 AM UTC, under zeoconnect-seat-SOW-19, resolves the existing intake seam. It supersedes only the earlier owner-only restriction for the following ONE hunk in app/intake/api_key_cli.py. No broader writer transfer or source allocation is made.

Integrations writes the dispatch in its own L1 PR alongside the new license_cli.py handler. A separate maintainer PR must not add a reference to an absent unmerged handler. Before the existing argument-count check, branch on provider word rasa-license, lazily import license_cli.main inside that branch, and delegate arguments[1:], env_file, read_license=read_key, and is_terminal. Do not forward the generic compose or locked factories. Retain zeoconnect-key-intake as the only command; no pyproject.toml console-script line or alternate command is included. This closes the prior conditional command-choice question.

The handler receives ORG [ACCOUNT], or --report ORG CONNECTION for metadata only. Preserve its own terminal, no-echo, identity, admission, locking, and actor boundaries; the dispatch is not an operating authorization. Existing generic providers keep their unchanged validation path. Current main must include merged PR348; if either owner's next PR overlaps api_key_cli.py, the second to merge composes current main and retains both changes through the ordinary no-history-rewrite route.

The owner also agrees to the already allocated tests/test_connection_writers.py entries: classify rasa_license_enrollment.py as caller and add license_cli.py to acting_as caller evidence. Keep complete enumeration and actor checks; the maintainer makes no competing edit. Normal exact-head tests/full source qualification and independent owner/readers remain required. No new grant, credential read, host change, provider call, deployment, or source PASS is implied by this documentary clarification.

Original assignment and owner partition remain integrated through PR2366. The writer-enumeration amendment is published in PR2374. This later narrow record captures the actual owner exception without rewriting either historical file or transferring review to changed bytes. Issuer did not edit or execute source.
