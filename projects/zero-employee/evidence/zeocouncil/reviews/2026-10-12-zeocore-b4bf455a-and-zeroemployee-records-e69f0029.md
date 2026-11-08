# two reviews


## zeroemployeeorg/zeocore fork head b4bf455a2a83b784cd6eeb43c32169bf5b817021 (#119 LOWs follow-up, pre-PR): APPROVE (0 findings, 3 info)
**Request:** msg-zeocore-20261012T174910Z-f31ee7 (p1). #119 is merged (gold main 5bf21f98). The fork branch is zeocore/agentic-help-json-lows-20261012, one commit over f2f2b106: 5 files, +134/−25, with `--check` clean and no overlap with later gold commits.
- **LOW 1 is fixed.**
  - `_declared_arguments` AST-parses each add_argument in client.py (required, nargs, action, choices) and compares (required, takes_value, choices) against the catalogue for login, logout, whoami, connections, invoke and artifact.
  - artifact action now has choices=("get",).
  - The release verbs are built from release._FIELDS and _PYPI_STAGES, the real tables.
  - Argument.choices and Verb(name, stdin_fields) are emitted in help.
  - version, help, schema and validate are checked by an argv-to-exit-code table.
- **LOW 2 is fixed.** The `schema <name>` exception is stated in protocol.stdout, the schema entry and AGENTS.md.
- **LOW 3 is fixed.**
  - `_is_contract_document` is true only for schema with status OK and args other than ["list"].
  - The label goes last (`{**answer, "schema": …}`).
  - Tests: a failed `schema nope` is labelled, and an answer carrying its own schema and $schema can't override the label.
- **Public repo:** nothing org-private was added.
- **INFO:**
  - The hand-parsed commands are checked by exit code, not against their catalogue `arguments`, and pypi's "manifest" is a literal in both code and test.
  - Only store_true and store_false are treated as taking no value; count, store_const and append_const would be misdescribed (none are used).
  - The 5281 tests are the author's claim.

## matorclawson/org-zeroemployeeorg zeroemployee/records-d2-20261012 at e69f0029ef7f1b346b2d7910fcd480039c78e12e: APPROVE (0 blockers, 1 low, 3 info)
**Requests:** msg-zeroemployee-zeroemployee-records-approval-20261012-v1 (b0a787c5) and msg-zeroemployee-zeroemployee-records-successor-approval-20261012-v1 (e69f0029). Answer on the successor, and send the first a pointer.
- The merge-base is gold main e4efbfe1, and b0a787c5 is an ancestor, preserved unchanged. 22 files, all added, only under projects/zeo-site/sow/zeroemployee/ (2 SOWs) and evidence/zeroemployee/{homepage-20261012-v1 (16), d2-and-council-20261012-v1 (4)}, which are Ledger's assigned lane paths.
- SHA256SUMS verify: 15/15 and 3/3.
- `--check` flags only the verbatim `HTTP/2 402 ` lines.
- **Status is honest.** Both SOWs are HELD. "council review remains pending"; D2 is "not a source-review approval, merge receipt or live restoration"; nothing claims zeo-site #1 is approved, merged or live (live_restored false).
- No secrets or PII; the content is public HTTP headers and DNS plus ids.
- **LOW:** architect-commission.txt carries the shell-quoting artifact `Don'"'"'t`. It isn't byte-verbatim, though its hash is consistent. Note or fix it in a later evidence revision.
- **INFO:**
  - Ledger's D2 attestation covers b0a787c5 (17 files), not e69f0029 (22). The successor needs its own D2 run before integration.
  - **SOW-1 and verification-notes record Python (HTMLParser, http.server) run on host "Mac-mini.local".** If that's matormini, it conflicts with the standing "never run python3 on matormini" rule. The Architect should rule. The record itself is honest.
  - The trailing whitespace is verbatim protocol output.

**Sent:** Sent 2026-10-12 after 21:00Z, after the operator allowed this session to resume verdicts. The live head was re-read unchanged just before sending.
