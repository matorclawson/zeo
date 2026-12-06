**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Actual private CI helper retirement evidence review

The saved evidence supports the scoped install, refusal, completed-job retirement
and durable replay claim for the exact helper below. This closes the earlier
absence of an actual guest observation for that path. It does not grant product
daemon acceptance, broad cleanup permission, archive completion or a claim of
hostile privileged-actor containment.

Reviewed evidence root:
`/Users/rodbot/.local/share/zeo/go-only-migration-20260911/helper-qualification-v1`.
The reviewer read all named text/JSON result logs, the three full qualification
scripts, the original request/receipt/plan and complete 1,287-byte job log.
Independent hashes and byte comparisons were performed. No helper or controller
was executed, no guest action occurred, and no signing key was read in this audit.
This review supplements the earlier controller acceptance reviews v1/v2.

## Exact binding and custody

| Binding | Value |
|---|---|
| Request | `1cedb949b9d5c32987a03ec51c22dcaf3dc11bc81dacac7e569a1380f0e2150f` |
| Source | `fb92ed06b3a97c4c62053cb646e14a6251652ad9` |
| Plan | `runtime-go-only-helper-qual-20260911-v1` |
| Plan digest | `c20748a7de713fa9e8dabb499fb1e3a5a5d65edb6b2c03657353b3be68c09a38` |
| Image | `sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a` |
| Helper/readback SHA-256 | `7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455` |
| Guest identity | UID 501, GID 1000, `/home/rodbot.guest` |

The installer binds the helper to the content-addressed path under canonical
guest home, requires owned non-writable ancestry and private pin directories,
creates executable/source-pin files exclusively, verifies hash/owner/mode and
syncs them. The saved installation and replay outputs name the same source,
helper hash and UID. Independently hashing the received `helper-readback` bytes
matches the plan's helper pin. The retained scripts match the corresponding
`/tmp` invocation scripts byte for byte at audit time.

The finite transport checks the script hash and the existing Colima hash
`55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf`,
then uses only the existing `zeoci` profile with a sanitized host environment.
Guest identity derives from this trusted transport and the actual UID/GID/home
checks. Kernel confinement checks alone do not attest a VM.

The first install and init logs preserve generic exit-1 failures. Principal
reports that these exposed owned group-writable `.local` and `zeo-ci-jobs`
directories, then narrowed their modes from 0775 to 0755 before successful
retries. The successful scripts enforce the resulting ownership/mode conditions.
The saved failure logs alone do not independently establish that diagnosis or
the complete before/after metadata; that attribution remains Principal's report.

## Refusals and real removal

The six refusal records correspond to malformed arguments, correct local
confinement followed by deliberately wrong source, nonempty credential and agent
environment variables, wrong helper hash, and a helper symlink. The proof script
requires exact diagnostic text for source mismatch and credential/agent cases.
The source-mismatch case reaches `retirement source changed`, demonstrating that
the actual production confinement check accepted this guest before the evidence
check refused. Hash and symlink refusals occur in the controller-equivalent
descriptor guard before helper execution. The script verifies the job, original
source/outcome, sibling and absent retirement marker after the refusal group.

The real Docker test creates a stopped container with one read-only bind from
the exact job's work directory. It independently pins Docker executable, daemon
and image identity, verifies the container's ID/name/image/state/request label
and exact mount shape, and then invokes the actual helper. The recorded container
is `ac6e4d12fec8d95b65302c46afd15319908b548f7d257f9bcfaf5298260e1bb1`.
The helper refuses with `container still references job`; the separate controller
attempt reports `ci.guest_retirement_refused`. No marker/job removal is allowed
by the proof script in that case. The same inspected stopped container is removed
by exact ID without force or volume removal. A later positive Docker inventory
establishes that no proof-labelled container remains before retirement.

Successful controller retirement records timestamp
`2026-09-11T22:02:40.992275Z` and receipt digest
`63f32af29f720d96c824a528fa46cf9238c5b35340a32a98bc410d8522a086f7`.
The after-retire script verifies job absence, exact durable marker content and
unchanged owned sibling. Recorded marker hash is
`4da5c162d427953323a6f75329875368ef6cbfc2ea5830a7f8cf885c7b5befa2`;
sibling hash is
`979953f5a087654cf0e04e58f4a1cf68a28b525af82c1af2d6a2fe9ba10b6e73`.
The controller replay JSON is byte-identical to the first result, and after-replay
output is byte-identical to after-retire output. This proves stable returned
evidence and observed final state; it is not a syscall trace proving an exact
number of removal calls.

## Host evidence and limits

All five original host artifacts independently match `host-baseline.json`:
request, source bundle, original output log, signed receipt and helper-aware plan.
The source bundle still hashes to
`d228056538dbb0c4f128df19314c75fde0cdb1bc5270dc3144ecfb1cf620ebbe`;
the complete original log still hashes to
`cbeec4cd81beba2f7df0f7c9e53dd05488418cb32ba2f5dd99a9d2c938f8171f`.
The durable retirement file independently hashes to
`f4961a49e6023e37ddf1ea947f1a7e0c88ba6e08ddec330cda3795d62b187963`,
matching the saved retirement hash. Empty successful command stderr files were
observed; the two initial failures and controller overlap refusal were retained.

The original receipt is PASSED/0 for a narrow qualification-owned setup job;
its plan creates the owned fixture after basic container checks. It is not a
full `make verify` receipt and cannot replace the separate exact-source full
gate/build evidence required for controller/helper admission. This reviewer did
not independently rerun signature verification; the real controller retirement
uses the reviewed signed-receipt/log verification path, and Principal retains
that execution evidence.

The proof covers actual stopped-container overlap and a successful retirement
plus durable replay. It does not exercise a newly appearing concurrent mount,
hostile privileged path replacement, interruption during removal, or the fourth
confinement check failing after privileged work removal. Those untested cases
remain distinct from the observations established here. The workflow-scope
publication refusal and archived-destination prerequisite remain separate open
items; neither is closed by successful private CI cleanup.
