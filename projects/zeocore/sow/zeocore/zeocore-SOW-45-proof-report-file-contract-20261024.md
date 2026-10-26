---
created: "2026-10-24"
done_when: Exact data-only zeo.proof-report/v1 Pydantic contract, written to zeocore-SOW-39 section E, independently reviewed by zeocore and Council, exact-head required gates then normal integration and dt-proofreader item7 consuming acceptance
genre: sow
lifecycle: DECISION-RECORD
"n": 45
project: zeocore
requested_by: operator directive Architect msg-architect-architect-confirm-zeocore-proof-sow-20261024; zeocore msg-zeocore-20261024T140210Z-37ab84; Architect ans_7bd23689da9d8df7 (SOW-39 section E wins)
restaufwand: 1
rev: 3
schema_rev: 17
sow: zeocore
sow_repo: matorclawson/org-zeroemployeeorg
status: PROGRESS
supersedes: "rev 2, the issuer's normative correction (zeo-rt-ledger msg-zeo-rt-ledger-rtl-core45rev2-full-issued-20261024, cumulative body sha256 a3d24e8ef59735a30c22e4c7e30fddcd7033fd6fbe1085d09757b69ebcdb704d), whose scope and boundaries this record keeps; this continuation was first filed in org PR 1190 at head cf139027bcad77fa28b2a4fb80de379a0af9bec4 (record sha256 33ded25a5bc575b60c704552c7f93b66bf7dbd76c79fa77a22216bf4611dafca) and is amended here to the issuer's revision numbering"
updated: "2026-10-24"
work_repo: zeroemployeeorg/zeocore
your_next: Architect decides whether SOW-45 may precede raw-ref, library-item and selection (SOW-39 order); then dt-proofreader branches from the base below in its own worktree and implements only the files below
---

# zeocore-SOW-45 rev 3 (zeocore continuation) — the owning source record: finite file contract for zeo.proof-report/v1

sow: zeocore-SOW-45

This is the owner record rev 1 asked zeocore to file before any source mutation. It adds no authority beyond rev 1. Nothing here is implemented, executed or approved.

## Normative source and what is withdrawn

The normative design is zeocore-SOW-39 section E (with A, F.3 and G.6), in org PR 1156 at feb75b06130a638ddc0a857440435fb2d501cc20, file sha256 d8a2622fbe51cd722170b6bfaeffa2afff366c8df674af4a25fb6cbfb302cb6c; council design verdict r16 f11ba9c9 ADEQUATE. The Architect confirmed in ans_7bd23689da9d8df7 that section E wins and that zeocore's earlier cut (ans_557a347f459b6102) is withdrawn where it differs.

Reviewed: dt-proofreader's delta /Volumes/ZeoWork/dt-proofreader/evidence/2026-10-24/core45/field-proposal-delta-v2.json, sha256 eb96449bcc665832e5495260632172ae806d9bb27d46a3a39366581bda7de8fe. Owner agreement: its field deltas match section E (prf_ identity over RFC 8785 with proof_id omitted; subject bindings; claim_total and inventory_complete with the 500 rule; the mandatory attribution and quote-budget checks; closed verdict, status, severity and owner enums; decision precedence; no lifecycle and no receiving block in the report bytes; internal only, with zeo.proof-view/v1 left to dt-library). Withdrawn and not to be coded: a bare sha256 report_id, the verified and correction_required statuses, offset-only spans, and receiving or lifecycle inside the report.

## Decisions (owner, for the Council to check at the PR)

1. Location wire (the one point section E leaves open): `{view_sha256, start: {line, column}, end: {line, column}}`, strict integers at least 1, one-based Unicode code points over the exact pinned LF UTF-8 view, end exclusive, end not before start. The model checks shape and order only; checking a range against bytes needs the pinned bytes, which the model does not hold and does not read.
2. CLI: the schema PR registers the contract with `zeocore validate` and `zeocore schema` (section A.3: the schema PR adds the schema, the checks and the vectors together). Name `proof.report`, alias `zeo.proof-report/v1`. Not a byte contract: the existing strict parse (duplicate keys, NaN and Infinity, 1 MiB) already applies to every non-byte contract; cross-field checks are model validators.
3. Canonical JSON: `rfc8785` directly (already a pinned dependency, 0.1.4). No import from an adapters package into contracts, no new dependency.
4. Id and size grammars (proposals inside section E, not new wire fields): claim, check and finding ids `^[a-z0-9][a-z0-9._-]{0,63}$`, unique within their kind in a report; message at most 1024 UTF-8 bytes, reason 512, proposed_edit 2048; claims at most 500 (E); checks at most 200; findings at most 500; evidence refs per claim at most 16; scorer runs at most 32; excerpt cache at most 500 entries, each `{sha256, text}` with text at most 4096 UTF-8 bytes and sha256 equal to the digest of that text.
5. Metadata strings are NFC, Unicode 16.0.0 (A.5); the four draft strings and all evidence are never normalized.

## Finite file contract (base, preimages, absences)

Base: zeroemployeeorg/zeocore main 7d3e6877a40ec9662ae3cdc271359c522d3548a8 (observed 2026-10-24 14:5x UTC). The implementer fetches upstream and rechecks that these preimages still hold before editing; if main moved, the record is rechecked, not guessed.

Create (ABSENT at base):
- src/zeo_core/contracts/proof/__init__.py
- src/zeo_core/contracts/proof/report.py
- tests/test_contracts/test_proof_report.py
- tests/test_contracts/fixtures/proof_report/ with exactly these files: valid-minimal.json, valid-maximal.json, valid-claim-total-501-blocked.json, valid-metadata-nfc-evidence-decomposed.json, refuse-duplicate-key.json, refuse-unknown-field.json, refuse-schema-v2.json, refuse-bad-digest.json, refuse-bad-timestamp.json, refuse-claims-501.json, refuse-proof-id-mutated.json, refuse-pass-missing-attribution-check.json, refuse-pass-quote-over-budget.json, refuse-pass-unsupported-claim.json, refuse-pass-incomplete-inventory.json, refuse-lifecycle-field.json, refuse-receiving-field.json, refuse-metadata-decomposed.json
- changelog.d/proof-report-contract.md (first line `bump: minor`)
- contracts/zeocore-v1/proof.report.schema.json (added in rev 3, found by dt-proofreader's read-only preparation: tests/test_cli/test_zeocore_command.py requires a committed snapshot, byte-equal to `render_schema`, for every SCHEMAS entry and no unnamed file). A published schema is maintainer-reserved (CONTRIBUTING): the implementer generates it, byte-exact, by the command that test names, without weakening any test; zeocore regenerates it from the PR head and compares digests before approving, and reviews it as a contract change.

Modify (PRESENT at base, one hunk each; Amendment A adds a third path below):
- src/zeo_core/cli/schemas.py, sha256 779a5f5c63c86380818656a5b0a0714b4d2df54fd1b2ddf511695949b4796b4a: one SCHEMAS entry and one ALIASES entry.
- docs/reference/cli.md, sha256 feda32bd1bdda8c18cfa2bd0a4d0d6b4e83f76e85be685f1f324599710b657ed: the schema name where the page lists names.

Amendment A (rev, 2026-10-24 20:3xZ; narrowed by the Architect's word msg-architect-architect-core45-stdlib-allowlist-20261024, which supersedes the owner's first Amendment A and decision 3 above): the full gate fails `TestDependencyBoundaries.test_no_forbidden_imports` on `proof/report.py`. The Architect ruled the third-party `rfc8785` import out (use the standard library) and accepted ONE line: add `unicodedata` to the standard-library list in `tests/test_contracts/test_dependency_boundaries.py` (preimage sha256 e1e9b58d00df4ce70f61a4a2f6297db96f7f76e4e3e57b2ae34652055d978af1), in dt-proofreader's PR, nothing else. No rfc8785 exception, no new checker cases. Decision 3 (rfc8785 directly) is withdrawn: the contract computes the RFC 8785 form of its data with the standard library only (key order by UTF-16 code units, integers and strings only, minimal string escapes), and the vectors pin the resulting proof_id digests so a wrong form fails.

Route change (Architect, ans_c15fe6db674cd701, 2026-10-25 00:05Z, "(a), go"): the council's lane check does not list dt-proofreader for zeroemployeeorg/zeocore, so PR 187 (dt-proofreader's branch) could not receive a verdict. The zeocore seat pushed the SAME sha c10d199a3e6ae3f03191fe09ab5df0a62066e122 to zeocore/proof-report-sow45 and opened PR 188 from it; 187 is closed with a pointer. This is a one-time push of unchanged commits: no byte of source differs and authorship is kept, and dt-proofreader remains the exclusive writer of the contract paths for any later change (a follow-up PR goes through the zeocore seat the same way unless the council lists the seat). Two council non-blockers are follow-ups: parse_proof_report raising RecursionError on very deep nesting, and unique excerpt_cache entries. cli.md carries a second hunk (the Python entry point and the 1 MiB note) at the council's request; accepted by the owner.

Amendment B (owner, 2026-10-25 04:5xZ; the follow-up the council recorded as non-blocking on PR 188: `parse_proof_report` raises RecursionError on very deep nesting). Requested by dt-proofreader (msg dtproof-core45-parser-depth-claim-fragment-scope-20261025), who is the writer. Modify, one hunk each, both PRESENT at zeocore main 6bd62fbb: `src/zeo_core/contracts/proof/report.py` (translate excessive nesting into a generic ValueError that echoes no input; nothing else) and `tests/test_contracts/test_proof_report.py` (a refusal at real million-level nesting and a hand-made mutant showing the translation load-bearing). Create: `changelog.d/proof-parser-depth.md`, first line `bump: patch`, the one fragment AGENTS requires (a merged fragment is never edited). No model, schema, identity or closure change; the committed `proof.report.schema.json` stays byte-equal; unique `excerpt_cache` entries stay a separate, unimplemented follow-up. Carrier: the council's lane check does not list dt-proofreader for zeroemployeeorg/zeocore, so as for PR 188 the zeocore seat pushes the same commits unchanged from a `zeocore/` branch and opens the PR, after the exact-head full gate; the council approves independently. Any other path is a further amendment.

Read, not changed: tests/test_cli/test_zeocore_command.py (ad6b0e40926d849be19d9d939c4cac36f3730fcbe46cfe843c9d94f702f56a0e; it derives its cases from SCHEMAS, so it needs no edit), src/zeo_core/contracts/__init__.py (edea92b12d01087c9278b95e5fd60aff81f719bd66baf9069412ce35bbb6f642; the contract is internal and is not exported there), tests/test_contracts/test_ui_card.py (91eb44db7c16b439393f791d596ab3e92ad06f4eee9ad2078225032e14f442fb; the convention to follow). Gate configuration (Makefile, pyproject.toml tool sections, .importlinter) and packaging are maintainer-reserved and not in this contract: if the gate demands a change there, it is a further amendment filed here first. Any other path is a new amendment, not permission. Exclusive writer: dt-proofreader, from one isolated worktree and branch it names to zeocore, one non-draft PR. Nobody else writes these paths until that PR closes.

## Order, validation, review

Architect release (msg-architect-architect-proof-emitter-owner-20261024, 2026-10-24 19:56Z, "This mail is the issue"): SOW-45 is released from HELD; dt-proofreader implements now, and zeonewsroom builds its receiver against the contract and vectors on the branch, not after merge. This lifts the "no push before org PR 1190 merges" condition below; the other conditions stand (no cross-contract import, the finite file contract, requester-implements, exact-head gate, council approval). The mail asks for "freshness, stop and unchecked semantics" and five vectors (valid, stale, wrong bytes, unresolved, malformed); section E keeps lifecycle and receiving out of the report bytes and the outward proof-view and fresh receipt are dt-library's. The owner reads that request inside the file contract: unchecked semantics and the vectors that section E's checks can express are in; a freshness or stop field in the report is NOT, unless the Architect says so in a further word. Fixtures beyond the 18 named need an amendment filed here first.

Order disposition: SOW-39 sets the order raw-ref, library-item, selection, proof-report, and the issuer's rev 2 granted no waiver. The Architect decided it in his own words (ans_e77c673760508acf, 2026-10-24 15:51Z): SOW-45 (proof-report) MAY be implemented ahead of SOW-39's order, as a data-only contract whose references to raw-ref, library-item and selection are opaque digest strings checked by format only, with NO import of contracts that do not exist yet; dt-proofreader implements it under requester-implements AFTER org PR 1190 merges. So: no source and no push before org PR 1190 has merged, and no cross-contract import in the code.

Council disposition 2026-10-24 (item 3), added to the review the owner will make: (a) every opaque reference field (raw-ref, library-item, selection digests) has its digest semantics written in the model docstring and the CLI schema description: sha256 of what bytes, lowercase hex, format-checked only; (b) the contract says plainly that a valid structure is not verified supporting evidence, and an absent or unresolved reference is reported as unchecked, never as checked (a fixture shows a report with an unresolved reference that validates structurally and is not marked verified); (c) one producer fixture is agreed with Newsroom's receiving implementation, and schema publication and Newsroom acceptance stay separate outcomes. The owner reviews the schema and fixtures before approving source.

Vectors and mutation checks as in dt-proofreader's validation plan and SOW-39 A.6: each validator is shown load-bearing by a hand-made mutant. Every commit and the PR carry `sow: zeocore-SOW-45`. The exact candidate head is gated with the full `make verify` on the implementer's own lane (log sha256, HEAD, DIRTY and EXIT in the PR body); zeocore reviews as receiving maintainer; the Council approves independently; the merger merges. A passing static validation proves shape only, never truth, current eligibility, or permission to create or send a draft. Consumer acceptance is dt-proofreader item7 using the accepted contract, not the merge.

All decisions and ruling requests this filing records are filed in this SOW chain: yes.
