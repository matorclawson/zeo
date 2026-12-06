**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Independent CI authority and archive finding review

Reviewer: delegated `relay_migration` implementation contributor. Reviewed CI
source is integration `85d6bc0`, including `f1fb77c` and `ee912b9`. Source paths
and line numbers in this document refer to that snapshot. This is an independent
source review of CI authority, not elders approval, runtime qualification, or
permission to mutate GitHub. Archive-audit implementation was authored by this
reviewer; its finding triage is therefore explicitly a self-review, not an
independent security attestation. No candidate binary, Go/Python test, service
command, credential validity probe, or remote operation ran during this review.

## CI authority verdict

The previous unsigned CI mutation route is closed in the reviewed source.
`CI.authorize` at `internal/runtimecutover/ci_authority.go:84` checks the pinned
approval digest, strict JSON decoding, Ed25519 signature, and the separately
established system trust anchor. At line 117 it binds the authority reference,
canonical directory, exact prepared plan digest, repository, ruleset, proof
source, issued/expiry window, nonce and requested action. `preparedCIBytes` at
line 53 compares exact canonical on-disk bytes and recomputes the permitted
required-check replacement; changing unrelated protection in the signed plan
is rejected. The checks list and previous CI-variable value are also covered
by the full plan digest.

`CI.Execute` at `internal/runtimecutover/ci.go:316` validates before any GitHub
call and binds a revalidation closure to the loaded plan. Every non-GET API
operation calls that closure at line 50, so expiry, approval replacement or
plan replacement between the first and second policy effects stops further
writes. Apply-only approval does not authorize rollback. Signature schema is
distinct from daemon approvals. No relay participation is necessary.

The public CLI at `cmd/zeo-cutover/main.go:84` passes the authority reference and
pinned approval without exposing trust-key injection. The API's explicit
`TrustedOperatorKey` injection is an in-process test/embedding capability, not
a user-controlled plan field; the CLI leaves it unset. The system key loader
at `internal/runtimecutover/authority.go:34` uses a fixed platform location and
requires root-owned, non-writable, non-symlink ancestors. The offline approve
command uses an existing private key and does not create or install trust.
Its existence does not authorize this agent to create an Operator key or sign
an operational approval. Root explicitly confirmed that no live CI policy
approval was issued in this session. The implementation directive alone is
not such an approval.

Source-visible tests cover independently authored signature bytes, injected
approval fields, invalid signatures, each bound scope component, invalid
actions, per-write expiry/plan/approval changes, fresh offline approval and
unsigned direct mutation refusal. These tests were read, not executed here.
The separately reported archive-audit test result is not CI authority proof.

### P1: concurrent policy edits can escape the signed preimage boundary

`internal/runtimecutover/ci.go:325` obtains the ruleset preimage once, and line
335 checks that preimage and the observed CI variable against the approved
before/after states. Apply then calls `checksGreen` at line 338, potentially
making multiple further API requests. The ruleset write at line 351 is an
unconditional PUT of the earlier prepared payload. Per-write reauthorization
checks local signed artifacts, not the current remote policy. The variable
write at line 369 similarly uses the earlier observation.

Falsification scenario: after the initial read passes, an administrator changes
the required approval count while the publisher checks are being fetched. The
following PUT restores the older signed approval count along with the intended
check-name change. Final readback equals the prepared after-image and therefore
does not detect the overwritten concurrent change. An equivalent concurrent
CI-variable change can be replaced using the stale variable preimage.

This is not a signature bypass. It is a live shared-state concurrency gap in
the claim that unrelated protections are preserved. The cutover must either
have an independently enforced exclusive policy-change window, or use an
appropriate remote concurrency precondition and fail on conflict. A fresh GET
immediately before PUT narrows the interval but alone is not an atomic guard.
Do not claim concurrent administrative edits are preserved by the current
implementation. Live cutover acceptance remains conditional on resolving this
gap; code-level signature enforcement can be assessed separately.

Required isolated behavioral case: extend `fakeGitHub.beforeCall` to change an
unrelated rule during the check-run GET after the initial policy read. Assert
that the changed rule survives and no stale policy PUT succeeds. Also change
the CI variable between its read and policy mutation. Any chosen exclusive
window needs its own enforceable evidence, not merely a test runner lock.

Other explicit limits: the nonce is not consumed; an approval permits repeated
idempotent use within its validity window. Remote effects are not a transaction;
expiry between effects leaves partial progress to reconcile under fresh
appropriate approval. Local directory locking does not serialize other GitHub
administrators or another prepared directory. Existing filesystem-custody
findings in the separate daemon review are not closed by this CI review.

## Archive finding triage

Reviewed report: `/tmp/runtime-go-only-history-audit-report-v1.json`, SHA-256
`794617ab098944f8969b32c9bf148cc7ddac02233589400f9f567524781fe951`.
The digest was recomputed from the report bytes. Its exact source is
`a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`: 748 commits, 2,840 trees,
3,336 blobs, zero tags. All 3,336 blobs and 748 commits were scanned; blob
content totals 58,947,148 bytes. Report status remains `review_required`.

| Detector classification | Findings |
| --- | ---: |
| credential_assignment_candidate | 112 |
| openai_key_shape | 11 |
| github_token_shape | 6 |
| credential_url_candidate | 6 |
| private_key_marker | 3 |
| jwt_shape | 1 |
| Total | 139 |

Every finding's raw Git object was read through `git cat-file` into an in-memory
static review classifier. The scanner's detector expressions were read as data
and applied by the existing Ruby interpreter; match counts were compared with
the Go report. Only object IDs, path/line references, counts and review
categories were emitted. No matched values or source snippets were printed.
This contextual classifier is not an independent detector and is not a
credential-validity test. Ruby regex semantics are not substituted for the
isolated Go audit's acceptance evidence.

The appendix enumerates all 139 findings, including repeated historical
versions. Context categories identify where a match resides, not its safety:

- `TEST_CONTEXT_REVIEW`: source contains a test function or fixture/probe
  artifact around the flagged content. Tests can contain genuine credentials;
  fixture placement is not automatic suppression.
- `REFERENCE_CONTEXT_REVIEW`: matched content contains runtime interpolation
  or appears in a reference/generator artifact. This supports symbolic-reference
  review, not a universal non-secret claim.
- `IMPLEMENTATION_UNRESOLVED`: implementation literals, errors, model labels or
  credential-named declarations; source shape alone did not establish whether
  the value is non-sensitive. Requires explicit disposition.
- `COMMIT_MARKER_REVIEW`: the raw commit contains a private-key opening marker.
  The inspected object contains neither a corresponding closing marker nor a
  long contiguous base64 body directly after the marker. This supports a
  marker-reference interpretation but does not itself authorize transfer.

The six provider-token findings, eleven OpenAI-shaped findings, one JWT finding
and six credential-URL findings occur in test source. The two blob private-key
findings occur in test source and include marker pairs; their contexts require
explicit synthetic-fixture evidence. The remaining private-key finding is
commit `86c0438becbaf5b0c935977cddcd328031e92594` with empty file paths. Broad
assignment matches include ordinary implementation files as well as tests;
they must not all be waived as fixtures. No classification here confirms a live
credential, and no classification automatically clears publication.

Disposition for all rows is still `needs_review`. An authorized reviewer must
record non-secret/synthetic evidence or credential remediation by object ID
and classification before remote transfer. Unresolved values remain uncertain
for the Operator; this review does not false-approve them to reduce the count.
The pattern set also cannot establish absence of encoded, split, compressed,
unknown-format or low-entropy credentials outside its matches.

## Separately preserved qualification inputs

Reviewed local directory:
`/Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-staging/qualification-inputs-v1`.
The manifest digest was independently recomputed as
`50bb185fb1183c7e0138baf2d2247a381e158cf9390ffb772c8fc0181b864f08`.
All ten listed files are regular, non-symlink files with mode `0600`, and every
file digest matches the manifest. No extra file exists beyond those ten and
the manifest itself. The manifest binds frozen source `a3ce04b` and candidate
source `77ca47dc367c3e241cbcd456a44275e84660dc05`.

Static inspection applied the same configured detector expressions separately
to both preserved oracle sources, neutral inputs/outputs, plan, request,
receipt, full output log and manifest. It found zero configured-pattern matches
in these eleven files. That is a bounded static observation, not Go audit
qualification, a proof of credential absence, or validation of receipt
signatures. Neither preserved Python oracle was executed.

These inputs are not part of the original 748-commit source or its matched
bundle. Keep them under a separately reviewed manifest/ref. If they are added
to the archived repository, declare and audit the added ref and its exact
counts, then verify the destination against both scopes. Do not silently add
them to an archive while retaining the original whole-transfer coverage claim.

## Complete redacted finding index

Each row maps the report finding to raw-object line references and contextual
review category. Every row retains `needs_review`; no value or snippet appears.

| Object ID | Detector | Paths and raw-object lines | Context |
| --- | --- | --- | --- |
| `01fb90d0d70afb2f215b39126d5e785f9f1603db` | credential_assignment_candidate | internal/lifecycle/admission_reservation_test.go; lines 87 | TEST_CONTEXT_REVIEW |
| `076a6513f5f8e9579959cdd710c5d8676c9b5a5b` | credential_assignment_candidate | internal/service/terminal.go; lines 275, 277 | IMPLEMENTATION_UNRESOLVED |
| `09765532d53e6b8403b05004d195473f06630b65` | credential_assignment_candidate | tests/test_executor_capabilities.py; lines 34 | TEST_CONTEXT_REVIEW |
| `0a2ca7aaf818af19754be8bd2c109f63c64b56e4` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2766 | IMPLEMENTATION_UNRESOLVED |
| `0ad784fc6b8d764b75eaaf68cda073403b4db31c` | credential_assignment_candidate | internal/service/terminal.go; lines 336, 338 | IMPLEMENTATION_UNRESOLVED |
| `0afffc62c99f212b3141f48d35506e87853b9042` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3736 | IMPLEMENTATION_UNRESOLVED |
| `0c86f89b3e6cfe7b0dfb2bad3217689607353df7` | credential_assignment_candidate | internal/lifecycle/admission_test.go; lines 110 | TEST_CONTEXT_REVIEW |
| `0c905bdea936db163cd33d9507e3a0d6dbd44ff1` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2568 | IMPLEMENTATION_UNRESOLVED |
| `0e47f846c14611b3cdb97c86af752ba6ddf140f4` | credential_assignment_candidate | internal/service/terminal.go; lines 380, 385, 387 | IMPLEMENTATION_UNRESOLVED |
| `0e4e59c26604323f670e6ea4ae9e1bb4a7e15e86` | credential_assignment_candidate | internal/service/testdata/consoleprobe/main.go; lines 20 | TEST_CONTEXT_REVIEW |
| `0ec2eae8ac241cd7f71ffe4feefe986660a76965` | credential_assignment_candidate | internal/service/terminal.go; lines 322, 324 | IMPLEMENTATION_UNRESOLVED |
| `128498860404263c13ad4aa29c0b2172a7a57bba` | github_token_shape | internal/delivery/probe23_test.go; lines 59 | TEST_CONTEXT_REVIEW |
| `128498860404263c13ad4aa29c0b2172a7a57bba` | jwt_shape | internal/delivery/probe23_test.go; lines 58 | TEST_CONTEXT_REVIEW |
| `128498860404263c13ad4aa29c0b2172a7a57bba` | private_key_marker | internal/delivery/probe23_test.go; lines 57 | TEST_CONTEXT_REVIEW |
| `13b1b8f1cadb3ecbec54668ea39a86e94cde00fc` | credential_assignment_candidate | app/ZEOPlayground/Voice/VoiceReply.swift; lines 205 | IMPLEMENTATION_UNRESOLVED |
| `14985ba88d73d2e4f9c427f5bd231302c3801e27` | credential_assignment_candidate | src/zero_employee/cold_start.py; lines 594 | IMPLEMENTATION_UNRESOLVED |
| `14a5e1a4cad46200c4b638420f068ffd37bbb0b2` | openai_key_shape | tests/test_cold_start.py; lines 245, 253 | TEST_CONTEXT_REVIEW |
| `163d0d8312dcbabbb05f971838727e06945dddee` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2839 | IMPLEMENTATION_UNRESOLVED |
| `1c264ff4d8190f0c75111cfffb8f7e5e8dbf275b` | credential_assignment_candidate | app/ZEOPlayground/Voice/VoiceReply.swift; lines 206 | IMPLEMENTATION_UNRESOLVED |
| `1e50ee0a422db34d4cb1086348cbba5e9abf8113` | credential_assignment_candidate | tests/test_cold_start.py; lines 150, 151, 152, 416, 665 | TEST_CONTEXT_REVIEW |
| `1e50ee0a422db34d4cb1086348cbba5e9abf8113` | credential_url_candidate | tests/test_cold_start.py; lines 153 | TEST_CONTEXT_REVIEW |
| `1e50ee0a422db34d4cb1086348cbba5e9abf8113` | github_token_shape | tests/test_cold_start.py; lines 416 | TEST_CONTEXT_REVIEW |
| `1e50ee0a422db34d4cb1086348cbba5e9abf8113` | openai_key_shape | tests/test_cold_start.py; lines 151, 387, 395 | TEST_CONTEXT_REVIEW |
| `1f8764b68eef0230fe2250e85f9016f9d05aa479` | credential_assignment_candidate | internal/delivery/app_auth.go; lines 82, 83, 84, 86, 87 | IMPLEMENTATION_UNRESOLVED |
| `206e33b1c98c1ac514c490cc5a2daa361d279f32` | credential_assignment_candidate | internal/delivery/pull_request_github_test.go; lines 72 | TEST_CONTEXT_REVIEW |
| `22858919fa72595010256ea6ba57498c0bf6d80c` | credential_assignment_candidate | internal/writing/store.go; lines 89 | IMPLEMENTATION_UNRESOLVED |
| `2439fc252e304a443e07d7ec1ecdd58db11c51e7` | credential_assignment_candidate | src/zero_employee/cli.py; lines 4230 | IMPLEMENTATION_UNRESOLVED |
| `24dab8fbbb783a1ad3ebf0a402720e40d56ef501` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2766 | IMPLEMENTATION_UNRESOLVED |
| `288be35404b6d4bf36701461e77b2f78f86af4d2` | openai_key_shape | tests/test_cold_start.py; lines 261, 269 | TEST_CONTEXT_REVIEW |
| `2bfb689c53cf6aef0bdff5c8182f5c4a2d8bf921` | credential_assignment_candidate | tests/test_cold_start.py; lines 501 | TEST_CONTEXT_REVIEW |
| `2bfb689c53cf6aef0bdff5c8182f5c4a2d8bf921` | openai_key_shape | tests/test_cold_start.py; lines 265, 273 | TEST_CONTEXT_REVIEW |
| `2c72a3f9414043d71f4726fbe290dea5488ca09e` | credential_assignment_candidate | tests/test_cold_start.py; lines 153, 154, 155, 492, 741 | TEST_CONTEXT_REVIEW |
| `2c72a3f9414043d71f4726fbe290dea5488ca09e` | credential_url_candidate | tests/test_cold_start.py; lines 156 | TEST_CONTEXT_REVIEW |
| `2c72a3f9414043d71f4726fbe290dea5488ca09e` | github_token_shape | tests/test_cold_start.py; lines 492 | TEST_CONTEXT_REVIEW |
| `2c72a3f9414043d71f4726fbe290dea5488ca09e` | openai_key_shape | tests/test_cold_start.py; lines 154, 463, 471 | TEST_CONTEXT_REVIEW |
| `2c9733e5ec419b663833e265427998be44a2346c` | credential_assignment_candidate | internal/service/recovery_test.go; lines 101, 374, 380 | TEST_CONTEXT_REVIEW |
| `2cb243b350c2b4d86dbb544a71333caa844c1152` | credential_assignment_candidate | tests/test_cold_start.py; lines 153, 154, 155, 492, 741 | TEST_CONTEXT_REVIEW |
| `2cb243b350c2b4d86dbb544a71333caa844c1152` | credential_url_candidate | tests/test_cold_start.py; lines 156 | TEST_CONTEXT_REVIEW |
| `2cb243b350c2b4d86dbb544a71333caa844c1152` | github_token_shape | tests/test_cold_start.py; lines 492 | TEST_CONTEXT_REVIEW |
| `2cb243b350c2b4d86dbb544a71333caa844c1152` | openai_key_shape | tests/test_cold_start.py; lines 154, 463, 471 | TEST_CONTEXT_REVIEW |
| `2d47362c8aeeb88dfe8c0e0808b36275fd740da8` | openai_key_shape | tests/test_cold_start.py; lines 245, 253 | TEST_CONTEXT_REVIEW |
| `2f04815e29d585de26dd95cb958dc88707d8f20f` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2590 | IMPLEMENTATION_UNRESOLVED |
| `2fe8692abcfeb5dca3addd8d5410c17c9f6ced1c` | credential_assignment_candidate | internal/lifecycle/admission_test.go; lines 109 | TEST_CONTEXT_REVIEW |
| `31bcf7aa98b9d39ce904835719e430d734157231` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2735 | IMPLEMENTATION_UNRESOLVED |
| `336411f09be4149f87b00d8be5a6332561302269` | credential_assignment_candidate | internal/service/testdata/consoleprobe/main.go; lines 20 | TEST_CONTEXT_REVIEW |
| `38f721495d554489ca75ebf7e40572ee120e590d` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3803 | IMPLEMENTATION_UNRESOLVED |
| `3e46be5d10a56b09f0d6f089ebdc0d75a22afaeb` | credential_assignment_candidate | app/ZEOPlayground/Voice/VoiceReply.swift; lines 152 | IMPLEMENTATION_UNRESOLVED |
| `3f1447f60a2c4fa61e7b17675ac4e26cde2949cf` | credential_assignment_candidate | internal/service/terminal.go; lines 346, 351, 353 | IMPLEMENTATION_UNRESOLVED |
| `41e1873cc7a57d7bf9ce44563aee0916e863f7a7` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3843 | IMPLEMENTATION_UNRESOLVED |
| `431c20419801caa574537d29b9b49d40d29d08b2` | credential_assignment_candidate | internal/service/recovery_test.go; lines 101, 270, 276 | TEST_CONTEXT_REVIEW |
| `444a2cd282bc3ed03eeda8406402f93028d00fc7` | credential_assignment_candidate | internal/lifecycle/capacity_test.go; lines 78, 239 | TEST_CONTEXT_REVIEW |
| `4598ac336b07304393b7698f351a85ff745c78a4` | credential_assignment_candidate | internal/delivery/app_auth.go; lines 81, 82, 83, 85, 86 | IMPLEMENTATION_UNRESOLVED |
| `4dca17ab4a757c06d017c5399653654a6a491c2c` | credential_assignment_candidate | internal/delivery/fleet_scope_test.go; lines 60 | TEST_CONTEXT_REVIEW |
| `4f0376f840d64ffe0716ee44d8157469e8597acc` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3938 | IMPLEMENTATION_UNRESOLVED |
| `50a795ff6324d6f2359c8f0b78c84fa6cd338c48` | credential_assignment_candidate | internal/lifecycle/admission_test.go; lines 94 | TEST_CONTEXT_REVIEW |
| `50ae5bf267f1b110b68a9a4486dd2157e5d751bc` | credential_assignment_candidate | internal/service/testdata/consoleprobe/main.go; lines 20 | TEST_CONTEXT_REVIEW |
| `52961b48a7577a6cedde5607dab888d21999df71` | credential_assignment_candidate | src/zero_employee/cli.py; lines 4171 | IMPLEMENTATION_UNRESOLVED |
| `5609f86c58a6d903d045303a79ce829beaaa528d` | credential_assignment_candidate | src/zero_employee/cold_start.py; lines 594 | IMPLEMENTATION_UNRESOLVED |
| `58a03425cba573bf95ef4076da1f4d3f5ef1fadb` | credential_url_candidate | internal/seatprofile/profile_test.go; lines 223 | TEST_CONTEXT_REVIEW |
| `5a14bb6bac6d359bbc93a83b5922079351765983` | credential_assignment_candidate | src/zero_employee/cli.py; lines 4144 | IMPLEMENTATION_UNRESOLVED |
| `5ab1d96e6546961963226e79f746c711ad886fa5` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3345 | IMPLEMENTATION_UNRESOLVED |
| `5c85ea23f742d35150c2a576dbfb159091d6fad7` | credential_assignment_candidate | internal/service/terminal.go; lines 373, 378, 380 | IMPLEMENTATION_UNRESOLVED |
| `5d03530d9c521d058f1a1570b24c7037d33f2554` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2315 | IMPLEMENTATION_UNRESOLVED |
| `6062ee7b9c3391ec6c6eb2be955cf0824a61dac4` | credential_assignment_candidate | internal/service/testdata/consoleprobe/main.go; lines 15 | TEST_CONTEXT_REVIEW |
| `617d3942d411861d3d7f2fa4e95903dd927e663d` | credential_assignment_candidate | internal/service/testdata/consoleprobe/main.go; lines 20 | TEST_CONTEXT_REVIEW |
| `638aeb67189215ded47ca29db4ea2fa3e5894024` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2626 | IMPLEMENTATION_UNRESOLVED |
| `63cd62d3e1ebbe6b92d1498222db269df40f45e1` | credential_assignment_candidate | src/zero_employee/cold_start.py; lines 545 | IMPLEMENTATION_UNRESOLVED |
| `64d53e009bfc8a631f6d65d64a34bc864cd936f6` | credential_assignment_candidate | internal/lifecycle/capacity_test.go; lines 78, 239 | TEST_CONTEXT_REVIEW |
| `6502d8032210472f4cd95e5120be23c72722bda7` | credential_assignment_candidate | internal/service/testdata/consoleprobe/main.go; lines 26 | TEST_CONTEXT_REVIEW |
| `685356d433c2601a0eda58180887665076c3d040` | credential_assignment_candidate | internal/service/terminal.go; lines 363, 368, 370 | IMPLEMENTATION_UNRESOLVED |
| `687ddc7133682a46eb1bd480eb2ff2420ae30b8a` | openai_key_shape | tests/test_cold_start.py; lines 261, 269 | TEST_CONTEXT_REVIEW |
| `6ad3004b3b26d8e883b4ced2d48d8cf75a66bd1e` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3784 | IMPLEMENTATION_UNRESOLVED |
| `709572f7ad374238e3c26349ebd1200650377b06` | credential_assignment_candidate | app/ZEOPlayground/prepare-local-voice.sh; lines 10, 12 | REFERENCE_CONTEXT_REVIEW |
| `75076ef32bc2abbc65add11a2df8db535ee94619` | credential_assignment_candidate | app/OperatorTests/OperatorTeamTests.swift; lines 94 | TEST_CONTEXT_REVIEW |
| `7745146d8207786b9ec442e96b81dcc7a201eacb` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2490 | IMPLEMENTATION_UNRESOLVED |
| `7747ec7601cb4fedde22c6a5b6bcc940a70a79bb` | credential_assignment_candidate | tests/fixtures/sandcastle/probe.json; lines 21 | TEST_CONTEXT_REVIEW |
| `77785fb6047fec8b3b3c53813260679abd19064e` | credential_assignment_candidate | app/ZEOPlayground/Voice/VoiceReply.swift; lines 152 | IMPLEMENTATION_UNRESOLVED |
| `7d18689573e5bbe9129238a6eab1bbc89fa85678` | credential_assignment_candidate | internal/lifecycle/codex_allocation_test.go; lines 41 | TEST_CONTEXT_REVIEW |
| `8040e89b8da4f41c7eb0200e75fc1d1c58efe2c0` | credential_assignment_candidate | app/ZEOPlayground/Voice/VoiceReply.swift; lines 205 | IMPLEMENTATION_UNRESOLVED |
| `80c0b834b27fbd1be8b2d08bc2cf629ef1fa3369` | credential_assignment_candidate | testdata/python-corpus-sanitized/.zeo/provisioning/receipts/attempt.json; lines 5 | TEST_CONTEXT_REVIEW |
| `83e4bb75ff23763ba176daa260d08cc7b87f4e93` | credential_assignment_candidate | src/zero_employee/cli.py; lines 4216 | IMPLEMENTATION_UNRESOLVED |
| `859facb72e3db5a21a4f48656890610bbc44d755` | credential_assignment_candidate | internal/lifecycle/admission_reservation_test.go; lines 97 | TEST_CONTEXT_REVIEW |
| `86c0438becbaf5b0c935977cddcd328031e92594` | private_key_marker | (raw commit); lines 22 | COMMIT_MARKER_REVIEW |
| `881a80a9148be0434a0edc04b748f1e7f9ad17d4` | credential_assignment_candidate | internal/writing/store.go; lines 86 | IMPLEMENTATION_UNRESOLVED |
| `92f4be4d13aedd2d6b727c8ac4b93b77ed31d9e2` | credential_assignment_candidate | internal/delivery/app_auth_test.go; lines 236 | TEST_CONTEXT_REVIEW |
| `931aa37c673cd3423be0d2d61c6229dabb84b7f8` | credential_assignment_candidate | internal/delivery/app_auth.go; lines 82, 83, 84, 86, 87 | IMPLEMENTATION_UNRESOLVED |
| `94952c0c474a7f507e28c202dcc05f1150ebae2c` | credential_assignment_candidate | src/zero_employee/cold_start.py; lines 545 | IMPLEMENTATION_UNRESOLVED |
| `96e01bcd982a11286a506e4adc0fbfdc63e14fed` | credential_assignment_candidate | src/zero_employee/core.py; lines 3223 | IMPLEMENTATION_UNRESOLVED |
| `982a6188e307a401a65de7e03a80d057bfa1dfc7` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3693 | IMPLEMENTATION_UNRESOLVED |
| `99edf09bb902f6ce34f18180b4b8a25709c70c59` | credential_assignment_candidate | tests/test_cost.py; lines 204, 211, 219 | TEST_CONTEXT_REVIEW |
| `9a5848b9fdb9d6a1d7d371ca0cbc3beda3159295` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3885 | IMPLEMENTATION_UNRESOLVED |
| `a16b01a90d29d2e5bdb3beb63be0fa5653564d40` | credential_assignment_candidate | internal/service/testdata/consoleprobe/main.go; lines 20 | TEST_CONTEXT_REVIEW |
| `a19df3da43d71c75c7d5ad627c68ff581663c9df` | credential_assignment_candidate | app/OperatorTests/OperatorTeamTests.swift; lines 81 | TEST_CONTEXT_REVIEW |
| `a1a6800e8921f810b0b67cfc6e0e471652877c31` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2440 | IMPLEMENTATION_UNRESOLVED |
| `a1d76a75f7213cd15398d469522dd50ba001e312` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2589 | IMPLEMENTATION_UNRESOLVED |
| `a202faea61aa5170cb8cd0a6c72d5b9e2651242a` | openai_key_shape | tests/test_cold_start.py; lines 245, 253 | TEST_CONTEXT_REVIEW |
| `a4990c9e8038bcd1d60001a36c976c3213373653` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3613 | IMPLEMENTATION_UNRESOLVED |
| `a60f4653882b64d7283d271a71029d1a86609a2b` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3775 | IMPLEMENTATION_UNRESOLVED |
| `a6959b69e54925b226b63e64e459055a0597b4a1` | credential_assignment_candidate | internal/lifecycle/admission_reservation_test.go; lines 87 | TEST_CONTEXT_REVIEW |
| `a749949868be91514d13fc6d7d304dbdfb8bbeb4` | credential_assignment_candidate | tests/test_relay_read_view.py; lines 81, 152, 227 | TEST_CONTEXT_REVIEW |
| `a97e90c93f4315af187285f1515a8acab644fd28` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3724 | IMPLEMENTATION_UNRESOLVED |
| `ad4ca8253caa226985575988b78044e51d67f581` | credential_assignment_candidate | tests/test_cold_start.py; lines 149, 150, 151, 386, 635 | TEST_CONTEXT_REVIEW |
| `ad4ca8253caa226985575988b78044e51d67f581` | credential_url_candidate | tests/test_cold_start.py; lines 152 | TEST_CONTEXT_REVIEW |
| `ad4ca8253caa226985575988b78044e51d67f581` | github_token_shape | tests/test_cold_start.py; lines 386 | TEST_CONTEXT_REVIEW |
| `ad4ca8253caa226985575988b78044e51d67f581` | openai_key_shape | tests/test_cold_start.py; lines 150, 357, 365 | TEST_CONTEXT_REVIEW |
| `ad63c75e94a11d9f8549cac13bc99855afaf134f` | credential_assignment_candidate | internal/lifecycle/admission_test.go; lines 110 | TEST_CONTEXT_REVIEW |
| `b024eac07e927a45c4a85e839e84adda83205795` | private_key_marker | internal/delivery/secret_source_hex_test.go; lines 20, 69 | TEST_CONTEXT_REVIEW |
| `b03d8df13d45c088f9aead17041950a5c60e7c8b` | credential_assignment_candidate | src/zero_employee/cli.py; lines 4061 | IMPLEMENTATION_UNRESOLVED |
| `b19e5c819e45d4fb23627302c6a5f6f8f15b9e37` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2735 | IMPLEMENTATION_UNRESOLVED |
| `b2d78fa899d6feeabee61e19ec227a31141236b7` | credential_assignment_candidate | scripts/generate_unit2a_golden.py; lines 117 | REFERENCE_CONTEXT_REVIEW |
| `c50a446502f999158cebe6306760ef94c3156c34` | credential_assignment_candidate | internal/service/terminal.go; lines 270, 272 | IMPLEMENTATION_UNRESOLVED |
| `c72a218a146c6ea5923125053477b74c76e9d97a` | credential_assignment_candidate | internal/writing/store.go; lines 86 | IMPLEMENTATION_UNRESOLVED |
| `c731c1acfaa1500c748ab45547db5b9bcec3f25c` | credential_assignment_candidate | internal/service/recovery_test.go; lines 139, 565, 571 | TEST_CONTEXT_REVIEW |
| `c76a7eb079b4a199299586aac073143669221f8f` | credential_assignment_candidate | app/ZEOPlayground/Voice/VoiceReply.swift; lines 205 | IMPLEMENTATION_UNRESOLVED |
| `c9252c82b0b8151a3785cb43e830de574ee04623` | credential_assignment_candidate | tests/test_app_v0_transaction_check.py; lines 52 | TEST_CONTEXT_REVIEW |
| `caa2598a11b3dd93e8d620d0255c681ef51f278f` | credential_assignment_candidate | internal/terminalactivation/team_configuration_test.go; lines 206 | TEST_CONTEXT_REVIEW |
| `cb7c5a1a35ccd64f84d05dd150098f9b579b365c` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3774 | IMPLEMENTATION_UNRESOLVED |
| `cbb0abfa010fbb332346fcf0c03c2c93a0635614` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3732 | IMPLEMENTATION_UNRESOLVED |
| `cd6990ad17198cd179c1a900e25d4e447616702c` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3917 | IMPLEMENTATION_UNRESOLVED |
| `cfe9103cb3ea6025d198b9b4a9f63acde0965897` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3783 | IMPLEMENTATION_UNRESOLVED |
| `d41676c5a8da5130af3eea8949fae7dd4cbfe9ef` | credential_assignment_candidate | app/ZEOPlayground/Voice/VoiceReply.swift; lines 152 | IMPLEMENTATION_UNRESOLVED |
| `d455a35cc873df4aa3f364495bb98b0092b44b06` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2568 | IMPLEMENTATION_UNRESOLVED |
| `d8ab9b827b4f88281c37dd5989acdbb262c2cc3c` | credential_assignment_candidate | tests/test_cost.py; lines 205, 212, 220 | TEST_CONTEXT_REVIEW |
| `d98c38eb7ab669956cb2d505b7eaabf860a6b094` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2393 | IMPLEMENTATION_UNRESOLVED |
| `da62081597840387c8545c3086553660aa7d581f` | credential_assignment_candidate | app/ZEOPlayground/Voice/VoiceReply.swift; lines 180 | IMPLEMENTATION_UNRESOLVED |
| `de7da99e075ecddadbf1836fe60dd1f6d167a402` | credential_assignment_candidate | app/ZEOPlayground/Voice/VoiceReply.swift; lines 204 | IMPLEMENTATION_UNRESOLVED |
| `e177abf00df88388891fba12ecbef4ca45b7bb85` | credential_assignment_candidate | testdata/python-corpus-sanitized/.zeo/provisioning/bundles/local.toml; lines 3 | TEST_CONTEXT_REVIEW |
| `e45ab55ce797432356b4cc5d1244cb23cdbb9025` | credential_assignment_candidate | internal/delivery/app_auth.go; lines 81, 82, 83, 85, 86 | IMPLEMENTATION_UNRESOLVED |
| `ea3edb5adbaa2d2dbac134ab58d050504fe5afa0` | credential_assignment_candidate | src/zero_employee/cold_start.py; lines 594 | IMPLEMENTATION_UNRESOLVED |
| `ea6088a75f6b95bf0ccef31316552af6186bde7e` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2860 | IMPLEMENTATION_UNRESOLVED |
| `ed18a380dd99e621b8080e7a83230e5ad98b0c38` | credential_assignment_candidate | src/zero_employee/cli.py; lines 2568 | IMPLEMENTATION_UNRESOLVED |
| `ed93e7ac02748f5d0885e2ec47370941e7e67eca` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3740 | IMPLEMENTATION_UNRESOLVED |
| `f7e42ffc85a401923ccd73ac8dc94af4ec5b69ad` | credential_assignment_candidate | app/ZEOPlayground/Voice/VoiceReply.swift; lines 143 | IMPLEMENTATION_UNRESOLVED |
| `f8ed62db8d6f61ca6d0e142823e5502a2aa3d3ca` | credential_assignment_candidate | src/zero_employee/cli.py; lines 3747 | IMPLEMENTATION_UNRESOLVED |
| `fd0b9d76d8c49695791b95051e64ac933ad6a60c` | credential_assignment_candidate | tests/test_cold_start.py; lines 151, 152, 153, 490, 739 | TEST_CONTEXT_REVIEW |
| `fd0b9d76d8c49695791b95051e64ac933ad6a60c` | credential_url_candidate | tests/test_cold_start.py; lines 154 | TEST_CONTEXT_REVIEW |
| `fd0b9d76d8c49695791b95051e64ac933ad6a60c` | github_token_shape | tests/test_cold_start.py; lines 490 | TEST_CONTEXT_REVIEW |
| `fd0b9d76d8c49695791b95051e64ac933ad6a60c` | openai_key_shape | tests/test_cold_start.py; lines 152, 461, 469 | TEST_CONTEXT_REVIEW |
| `fe61c105bcdb0c112b0cad52cc4944f0f753904a` | credential_assignment_candidate | internal/delivery/github_client_test.go; lines 29, 98 | TEST_CONTEXT_REVIEW |

Index completeness: 139 findings; COMMIT_MARKER_REVIEW=1; IMPLEMENTATION_UNRESOLVED=69; REFERENCE_CONTEXT_REVIEW=2; TEST_CONTEXT_REVIEW=67. Counts are contextual triage, not waivers.
