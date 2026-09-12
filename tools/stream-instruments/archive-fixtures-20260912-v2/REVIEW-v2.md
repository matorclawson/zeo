**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DRAFT — isolated qualification pending

# Archive neutral fixture qualification v2

PROVES: Seven named tests exercise the affected redaction, refusal and equality predicates through actual migrated Go consumers, with independent positive controls.

PAID-FAILURE: An object mapping and detector-shaped replacement alone do not prove that consumers still reject, redact or distinguish the affected inputs. A cached package result or an empty selection is also insufficient.

proven-at: UNQUALIFIED — this record describes executable tests for the Principal's approved isolated venue, not a test receipt.

Delta from immutable v1: pre-establish the exact message coordination lock with the actual ordered lock API before taking the strict-refusal snapshot; retain full snapshot equality and explicitly assert no publication. Restore the historical TODO token context and require the actual redacted marker sample and grep evidence. Correct the actual-export review repository attribution. This addresses independent product review `23b8cb55c5ad7afbbc945e18e971f50fc56166de`; v1 remains preserved and was not executed.

This is a new private instrument. It neither changes the consumed archive-filter v1 nor edits runtime production files. The Principal authorized source-bound Go overlays on the frozen Python-free runtime. No source, test, build or instrument execution occurred on the authoring host; only source review, formatting and data identity checks occurred there.

## Bound identities

| Input | Identity |
| --- | --- |
| Runtime source | `e971f3737bdc1d39bd014021f5bbde05dc270011` |
| Reviewed filter plan SHA256 | `a1df406d646524dbdaf23f778618e65246d49ddc5e90868c0dbcb7e0227e7252` |
| Actual filtered head | `320291acafd9a8c73c89ebfaa84ee8a842d8f4bf` |
| Filter specification SHA256 | `2055235455eb2d10900297cd3f365375260bc56de56583ac68e6d60ef614616c` |
| Neutral data SHA256 | `d789d63ee44579814446efdee8d4930a5155028db43582cb64885bb45509e267` |
| Qualification manifest SHA256 | `27fe2313fc72e1695fc27da27b1d7e78a07df3423ed150dfe775bca07a281f37` |

The manifest binds each overlay's bytes, destination, package and mandatory test names. The neutral data was constructed from the reviewed neutral recipe independently of filter execution. It contains no original held literal. Tests fail when its exact file is absent or altered. Their expected decisions come from the consumer contract and independently reviewed historical predicates, not from transformed output being accepted as its own oracle.

The independent actual-export review is product commit `c092bd8d032ab78961142622ea9fe41446fcc5af`: all 6,924 actual objects matched its independent reconstruction, with actual manifest byte-identical to the plan. Plan review is `e5c556f8c334bc7e8d843cfb24a845476792cbe8`; original reconstruction is `0cf9876390a8f8ff860f7118ac02d56368e036dc`. Those are byte/provenance evidence and do not substitute for this behavior run.

## Consumer predicates

| Groups | Actual Go path and assertions |
| --- | --- |
| O01, O12 | Delivery `MintAppJWT` receives an incomplete private-key input containing both detector-shaped values. It returns the expected PEM-invalid diagnostic, no token and no input disclosure. A freshly generated local RSA key succeeds through the same API. No keychain or network is consulted. |
| O02–O05 | Orientation `RunFullSurvey` reads a real temporary Git repository. The credential-bearing origin is refused; committed O05 is counted once with only safe path/line/class evidence. Its historical TODO context must produce exactly one redacted marker sample and matching actual Git grep evidence. Actual `RenderIstAufnahme` and `WriteIstAufnahme` preserve redaction. A clean origin/count control succeeds. The target Git state is unchanged and its inert Makefile is never executed. Provider CLI calls are denied by the test runner. |
| O06, O07 | Service `ProcessManager.ExactOwner` refuses different token and different PID before looking up a process command. Matching token/PID plus a controlled inert process-command response succeeds. The values remain distinct. No process is signalled. |
| O08 | Relay `ReadView` accepts the tolerant view of an unknown role/field while explicitly reporting unsupported information and omitting its value. Strict `LoadInstance` refuses. A valid initial view succeeds; file paths, modes, hashes and mtimes remain unchanged. |
| O09 | Relay actual receive projection returns partial/error status and no successful row for an invalid structured message body. A real valid inbox is the positive control; no value is disclosed or stored files changed. |
| O10 | Relay invalid canonical identity produces explicit unavailable/error behavior and strict resolve refusal. A separate valid-instance-plus-unknown-field pair remains tolerant for reads but refuses actual `Send` without changing the store after its exact inert message lock is established by `messageLock`. No lock paths are ignored and no message is published. Both historical refusal and later mutation-control uses are exercised. |
| O11 | Terminalactivation actual `Plan` accepts a valid configured provider-choice catalog, refuses the same catalog with only the unknown field added, and accepts the byte-restored original. It also refuses the exact historical empty-choices-plus-unknown-field shape. The neutral value is absent from the error and the catalog is unchanged by planning. |

The O11 file is the **provider-choice catalog**, not a numbered configuration ledger. The historical fixture had two possible refusal causes: empty `choices` and an unknown field. The paired valid-catalog case isolates unknown-field refusal rather than attributing the old negative result to an unproven cause.

## Reviewed isolated execution

The Principal supplies absolute real paths for the clean runtime checkout (`RUNTIME_SOURCE`), this immutable instrument directory (`INSTRUMENT`), and a fresh evidence directory outside the checkout (`FRESH_EVIDENCE`). Transfer and checkout remain inside the already approved credential-free venue. No archived Python is executed, and no host build is needed.

Build and test the small standard-library preparation instrument inside that venue:

```sh
cd "$INSTRUMENT/prepare" &&
go test -count=1 ./... &&
go vet ./... &&
go build -trimpath -o /tmp/archive-fixture-qualifier-v2 . &&
/tmp/archive-fixture-qualifier-v2 prepare \
  --root "$RUNTIME_SOURCE" --instrument "$INSTRUMENT" \
  --manifest-sha256 27fe2313fc72e1695fc27da27b1d7e78a07df3423ed150dfe775bca07a281f37 \
  --output "$FRESH_EVIDENCE"
```

Preparation verifies the exact clean runtime HEAD, all data/test hashes and absent new test destinations. It refuses source replacement or indirect destination parents. It emits `overlay.json` and `admission.json`; admission explicitly states that tests have not yet run. The Go overlay maps only five new uniquely named test files and leaves the checkout unchanged.

Then execute the consumer tests and require their real process exit before admitting the full log:

```sh
cd "$RUNTIME_SOURCE" &&
ZEO_ARCHIVE_NEUTRAL_FIXTURES="$INSTRUMENT/neutral-v1.json" \
go test -json -count=1 -overlay "$FRESH_EVIDENCE/overlay.json" \
  -run '^TestArchiveNeutral' \
  ./internal/delivery ./internal/orientation ./internal/service \
  ./internal/relay ./internal/terminalactivation \
  > "$FRESH_EVIDENCE/tests.jsonl" &&
/tmp/archive-fixture-qualifier-v2 verify-log \
  --instrument "$INSTRUMENT" \
  --manifest-sha256 27fe2313fc72e1695fc27da27b1d7e78a07df3423ed150dfe775bca07a281f37 \
  --log "$FRESH_EVIDENCE/tests.jsonl"
```

The verifier requires exactly one run and pass for every named test and exactly one pass for each package. It rejects every failure or skip event, malformed/truncated JSON, unexpected archive tests, missing runs and duplicate results. Its own unit tests cover manually constructed complete and incomplete event streams. The Principal's receipt must also bind the private org instrument commit, built qualifier digest, overlay admission, actual log and outer command exits. Go diagnostics on stderr remain part of the complete job log. A failure is investigated against the consumer contract; it must not be reclassified into a skipped case.

## Limits and archive closure

This qualifies the affected predicates in the migrated Go source, not every historical Python test at every commit. The archive's historical-only Python fixtures remain preserved as reviewable source with explicit replacement mappings; their original test suite is not executed here. Process-command output is controlled test data: this does not claim kernel process ownership, native recovery or installed runtime acceptance. Local terminal provider fixtures do not launch real providers or qualify their installed authority. The generated private key is a temporary positive control, not deployed signing material.

The complete archive object mapping and independent byte review establish that the generated neutral occurrences correspond to the inspected historical spans. This behavior run supplies separate consumer evidence. Neither evidence authorizes credential use or makes a revocation claim. Parent retains the original restricted bundle unchanged and has already obtained independent reconstruction from that pinned bundle in a fresh no-alternates repository. No separate physical backup is asserted or introduced as an additional gate. Actual remote transfer/archive state remains the Principal's responsibility.
