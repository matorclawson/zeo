# C2 verifier false-success review and finite next-unit request

**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** RULING-REQUESTED

sow: dt-media-vault-SOW-01

This is source review and a concrete scope request, not implementation permission.
Canonical inspected source b3b21531e7f372e41d9dc7ae4142724de04e1c28,
tree f351dfbe972216ef3fc5d35620881563822ef1cb. Same tree as clean local06ae07b.
No open canonical PR found. No new product branch, test, import or storage operation
was run. Governing issued SOW01 revision3 still grants only five design/gate files.

## Actionable finding C2-VERIFY-01

`src/media_toolkit/verifier.py:76-78` catches a verification exception and appends
to errors. Neither missing_count nor corrupted_count changes on this path.
The success predicate at86 checks only those two counters; it ignores errors,
verified_count and total expected coverage. main95-98 does not translate failed
verification into a nonzero Click result. Existing missing/corrupt branches likewise
record problems but return normally. The success message also suggests cleaning
source, which contradicts this seat's no-deletion obligation and must be removed
regardless of a verification result.

Concrete synthetic regression recipe for the authorised implementation:
- Create an owned temporary root and one ordinary file with a valid recorded hash;
  write one synthetic manifest entry for it. No real inventory or NAS path.
- Invoke the actual MigrationVerifier with its hash-read collaborator deterministically
  raising OSError. Test the real verify/control/CLI path, not a reimplementation.
- Current source control flow records one error while both failure counters remain0,
  then selects the green all-verified branch and main returns normally. This is
  a SOURCE-TRACED prediction, not a claimed executed reproduction.
- Required result: incomplete/error outcome, verified0/expected1, nonzero CLI exit,
  no success/cleanup instruction; source and destination bytes/modes unchanged.

Also require actual CLI cases for absent file, hash mismatch, omitted duplicate
coverage, read exception and absent root. An all-duplicate manifest currently gets
filtered to zero work by39-42 and can select success: never use is_duplicate to
silently discard required verification coverage. A valid empty manifest must be
explicitly distinguished from incomplete/filtered coverage; no deletion authority
comes from either result. A genuine fully verified synthetic manifest is the
positive control, with nonzero expected/verified counts and immutable fixture bytes.

## Smallest coherent allocation requested

Receiving project ducktyper-ai/dt-media-vault; sole proposed writer this seat.
Issuer/Architect may amend same01 or issue the appropriate successor; no ordinal
is guessed. Requested new source coverage beyond existing five-path rev3:

| Path | Status | Bounded purpose |
|---|---|---|
| src/media_toolkit/verifier.py | Existing, blob below | Explicit complete/error/coverage outcome, fail-closed CLI, no cleanup claim; read-only synthetic-root behaviour only |
| tests/test_verifier_safety.py | NEW, tests directory absent at inspected head | Actual verifier and Click entry-point positives/refusals, deterministic read-error injection, duplicate/empty/omitted coverage and fixture immutability |

Within the already allocated existing five paths, request an explicit PRODUCT-TEST
scope supplement for Makefile and scripts/verify-source.sh: finite path/SOW policy
for the two added paths and a named offline verifier safety gate. Preserve all18
existing controls and all seven legacy storage entry-point refusals. Current
source-only make verify must keep its meaning until the owner explicitly approves
an additive product-gate contract; do not silently switch it to live migration.
Update the already covered two READMEs and design memo only as needed to distinguish
source qualification, this partial verifier suite and outstanding whole-C2 work.
No broad src/tests/scripts wildcard, dependency, lockfile, schema migration,
connector, relay, auth, service, root admission or network change is requested.

Current preimages:

```text
100644 blob 40c1db3af8ef45822cad4b9af9206f0e47f2a06b	Makefile
100644 blob c0c5e45398d7f03a18e4a5a01c632f58ee3fa59e	scripts/verify-source.sh
100644 blob 48188d7a4da5010349b19917754b3b8f8e98a489	src/media_toolkit/verifier.py

```

The new test file is absent in canonical tree. Refresh exact preimages, work claim
and current owner work before creating an isolated branch after allocation.

## Validation and independent receiving

All application imports, tests and negative/mutation controls run only on ENG-UK.
Use the existing approved interpreter/toolchain and already available declared
project dependencies. First inspect exact installed versions without installation;
if any required dependency is absent, return the exact environment prerequisite.
No new dependency or download is authorised by this request. No fake module stand-ins
to make an unavailable environment appear qualified.

A future bounded run uses one owned short TMPDIR, synthetic ordinary files only,
network unavailable to the test code, nice10, <=120s, <=64MiB fixture data, <=2GiB
seat checkout, cleanup receipt. Apply the current load<8/no-same-repository rule and
record scheduler grant/release; do not ask another GO. Test-owned fixture cleanup
is not a NAS/backup operation. No mounted volume, personal file, source original,
shared120 input or real offsite target may be read or written.

Mutations must make real assertions fail: ignore errors in the success predicate;
return0 on failed CLI; discard flagged duplicate entries from expected coverage.
Positive and missing/error/mismatch cases must use the actual verifier. Record exact
HEAD/tree, clean before/after, host/tool versions, exit and raw-log SHA. Existing
source gate must still pass. Council retains independent C2 review; zeoreviewer can
review the read-only error/coverage patch, Architect signs and normal receiving
integrates only when applicable whole-C2 conditions permit. Do not open a new PR
before full owning gates or infer a partial C2 suite clears all seven categories.

This allocation is independent of the pending new NAS relay connection-kind design:
it repairs an existing local read-only verifier, not the Broker/relay transport.
It supplies no live NAS/session access, write operation, automatic cleanup or
future production-read acceptance. The current C2 hold is preserved. If Council
requires all seven categories in one source unit before any verifier code can be
allocated, that is the precise scope decision requested; the issuer must state the
coherent expanded path set rather than this seat infer permission.

## Remaining seven-category map

| Existing C2 commitment | Current source anchor | Remaining authorised-work question |
|---|---|---|
| Duplicate coverage | analyzer300-318 marks all members; migrator66-69/verifier39-42 filter them | Verifier unit must reject silent omission; copy/analyzer repairs are outside this smallest unit |
| Path/collision containment | migrator93; verifier57; link_into_project26-37 | Closed path validation and no-follow tests need a later exact module scope |
| No overwrite | migrator101-107 and link_into_project7-12 | Separate exclusive-create/refuse repairs; originals never removed |
| Verification errors/omissions | verifier39-98 | This concrete requested unit |
| Changed reads | utils/hash8-24; analyzer stat/hash170-185 | Stable-identity/read checks and deterministic mutation qualification remain |
| Preview manifest rejection | analyzer273-279 creates DRY_RUN; models hash accepts arbitrary nonempty text | Closed executable-manifest validation and refusal remain |
| Absent roots | migrator99 creates target parents; verifier construction lacks directory admission | Requested verifier rejection only; write-tool admission remains separate |

Python pin versus floor and full tracked-HEAD public scrub are additional retained
C2 qualifications. This partial unit does not close them. Existing source analysis
and scope preparation are covered by first-task design; implementation awaits the
specific issuer disposition. No fresh Council product vote or relay-date request
is being invented.
