# Fixed synthetic fixture documents for the issued-login journey

sow: zeoconnect-ui-SOW-31

Requested by Ops msg-zeoconnect-ops-msg-zeoconnect-ops-ui-seed-ask-20261103; Architect msg-architect-arch-ui-seed-ask-owner-20261103 assigns the generator PR and requires Reviewer and Council review before signature. Owner proposal msg-zeoconnect-ui-ui31-fixture-document-generator-proposal-20261103 accepted without amendment in msg-zeoconnect-seedgen-eta-20261103. This document describes the generator contract; production application remains Ops' separately reviewed operator workflow.

Run `python -m scripts.runner_fixture_documents seed --json` or `reseed --json` from the reviewed product checkout. Extract `.sql`; execute that read-only SELECT on the scratch venue or inside the reviewed Ops script. It connects to nothing itself. Each SQL file has stable bytes and one PostgreSQL `transaction_timestamp()`; output JSON binds time on the database server. No schema, credential, execution or grant is created by running this SELECT.

The fixed marker is UI31_SYNTHETIC_FIXTURE_V1. Organisation e2e-fixture, issuer zeoconnect-runner, subject 09beae89-dc18-4d4d-a4f8-24c84e3f709d. The sole owner membership is active. Application app_00000000-0000-4000-8000-000000003101; connection con_ui31_synthetic_readonly is explicitly revoked, has no scopes, no custody material and an unregistered synthetic connector revision. An opaque nonresolvable SecretRef satisfies the existing model; it is not a credential. No provider credentials, device/application grants or executions are supplied. Four pending approvals end in 3111 through 3114; newest is apr_00000000-0000-4000-8000-000000003114; older order is 3113,3112,3111 with the same full prefix. Real ApprovalRecord, snapshot builder, snapshot digest and persistence row builders construct the documents, and actual grouping self-checks before emission. The synthetic HubSpot URL is shape-valid only; the runner never follows an external target.

## Time and guarded renewal

Seed output gives four issued times separated by one minute, latest at the server clock, and each a standard thirty-minute expiry. The earliest remains usable for 27 minutes from seed. Column and document expiry agree. Reseed produces only approval IDs and new expiries with an explicit update-column list `expires_at`, `document.expires_at`. The Ops script may apply those two fields together only to the exact marker/org/fixed IDs still pending and undecided; it must preserve issued_at, preview, snapshot, snapshot_digest, status and all decisions. Never resurrect consumed, approved, refused or foreign data. Existing row collisions and extra rows/memberships require refusal, not a broad upsert. Ops owns the admitted transaction/locking/row-count checks and F1–F3 harness.

## Key and digest correction

The runtime key is exactly 64 lowercase ASCII hexadecimal characters without a newline, generated and kept by Ops at the admitted runner-local path with uid503, mode0600 and no symlink. Product `app.identity.browser_store.digest` is plain SHA256 of those UTF-8 bytes: hash the 64 characters, not the decoded 32 random bytes. Earlier UI wording calling it domain-separated was incorrect and is superseded by this source-checked statement (Ops answer ans_77a94b5f64222220). No key or runtime digest is stored in these records.

## Discovered reader correction

Actual PostgreSQL qualification at93afcc0 exposed missing application names: migration18:00 rewrote private.web_definer_session_owns to require the writable digest, although the applications SELECT policy also uses it. The fixture approvals and foreign-organisation exclusion worked, but grouping was unavailable. The additive20261103205500_runner_application_read_owner.sql restores the original scoped read lookup, preserves ownership/grants and retains every restrictive write floor. The regression also requires application reads to succeed while a direct application update changes zero rows with an unchanged table fingerprint. Architect ans_413609a19255fc82 accepts this correction shape; Reviewer and Council must read the full SQL, and production application requires the operator's separate yes through Decide204 or an earlier approved item. No production application has occurred.

## Isolation and revoke

The fixed issuer/subject must have exactly one total membership, including revoked rows; it must be the active e2e-fixture owner membership with consistent document data. An additional revoked foreign membership refuses login. SQLite exercises actual SqlRunnerIdentity.issue and SqlWebApprovals readers; PostgreSQL exercises the actual reader functions under zeoconnect_web with a synthetic read_only session, four fixture rows and an otherwise similar foreign-organisation row. The PostgreSQL producer runs in a separate read-only transaction, and public-table fingerprints remain unchanged across producer calls.

Revoke preserves audit rows. Setting only web_runner_credentials.revoked_at prevents new login; existing sessions expire within fifteen minutes. Immediate administrative revoke additionally sets status=revoked only on this fixed issuer/subject's read_only sessions under the admitted migration identity. The ordinary SqlBrowserState.revoke deliberately excludes read_only sessions and is not an administrative revoke path. Delete nothing. Ops owns the exact guarded commands, admission and readback.

The producer and fixture qualification are source/scratch evidence. Installed acceptance still requires admitted fixture/transport/T4 proof, the closed four-field binding, the issued-login journey and independent receiving. Neither generated SQL nor a successful source gate proves an installed consumer journey.

## Qualified deterministic artifacts

Author PostgreSQL qualification at6b6623e8135c0f1199b738996135225fc98fb7b7 passed92 migrations,925 tests with zero skips/failures/errors, custody0, socket0, Go0; source unchanged, PostgreSQL17.11/Vault0.3.1/pgcrypto1.3 matches target. This is author scratch qualification, not independent review or live application.

| File | SHA256 |
|---|---|
| [seed.sql](runner-fixture-pg6/seed.sql) | f8f30b2cadf8db4909a1ce79a37a62338a9f32b6336959353bbd2e03de6d8e03 |
| [reseed.sql](runner-fixture-pg6/reseed.sql) | e942b0d24184379543a0e5902488b21380c5b467dba1720d79d3546b80338729 |
| [Additive reader migration](20261103205500_runner_application_read_owner.sql) | 0ca1bf8e058f71b6aafd9458d47b6a35f09dce73af7e3c1fa6cb680fd6179cf0 |

These SQL files are inputs to review. The SELECT files return row data; the additive migration changes the helper. Neither is permission to apply production data or SQL. Artifact stability is checked again against the final qualified source output.

The normal gate at45aef5d had one source-only guard failure,7396 passed and926 skipped: the old rule forbade every post-fence raw session lookup. The corrected guard admits only the exact original read-helper definition from the immutable original migration, including header and body. Mutation cases reject changing the owner check, membership status or function security. This source-only guard change does not alter the PostgreSQL-qualified SQL or product execution; it must be read alongside the migration.

## Review target

[PR323](https://github.com/rodriveracom/zeoconnect/pull/323), candidate9f3f7d0e76865cef96d7b9a2059ff6f16a0a0cb4/tree447ac648b73d36af15b8168f062b33750a27a34e. Main3482f2a is merged; it added contract/changelog text. The migration, product code and PostgreSQL tests are byte-identical to the925-test qualification; see [equivalence proof](QUALIFIED-SOURCE-EQUIVALENCE.json). Normal gate93cd16d passed7398/926/92.77%, format/lint/mypy533/Go/deploy and receipt checker; the final candidate adds only the numbered changelog and contract-main merge and requires its own normal gate before push. Final receipt is stored with this packet after collection. No independent verdict is implied by author qualification.

## Final author qualification

Final9f3f7d0e76865cef96d7b9a2059ff6f16a0a0cb4: normal unchanged `make verify` **7,398 passed /926 skipped /92.77% coverage**, format/lint/mypy533, Go race/vet and deploy self-test passed; migration receipt checker passed. [Full head-bound log](runner-fixture-gate9/make-verify.log). The925 actual PostgreSQL cases ran separately with zero skips, all92 migrations and custody/socket/Go passed. Generated SQL bytes match the PostgreSQL-qualified artifacts. [Final positive drain/slot release](runner-fixture-gate9/OWNER-TERMINAL-AND-SLOT-RELEASE.json): original0/watch0; known51541/PG51641/source/TMP absent; slot released21:21:43Z before21:44:56Z deadline. PeakRSS1334MiB, disk1038MiB, cache growth0. No active UI job remains.

Review status at publication: author-qualified source; independent Reviewer/Council reads and production operator approval are outstanding. Installed journey remains NOT_EXERCISED.
