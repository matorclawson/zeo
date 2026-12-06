**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Independent archive fixture instrument review

Reviewed private org commit `1610d57ecec2f7a954fe77e0f1adfba6f11a18d1`, all eleven
files under `tools/stream-instruments/archive-fixtures-20260912-v1`, against the
actual consumer source at product `e971f3737bdc1d39bd014021f5bbde05dc270011`.
Read the relevant original historical test predicates as inert Git objects.
No candidate build, test, instrument, Python or provider operation was executed.

Verdict: actual consumer calls and independent positive controls are present;
the source does not substitute its own transformed output as the expected result.
Two corrections are required before claiming the complete intended predicate
qualification. One is an expected false failure; the other can miss marker-path
disclosure. Preserve consumed v1 and use a newly named instrument revision.

## F1 — strict relay refusal legitimately creates its coordination lock

The relay overlay's strict-mutation subtest snapshots the whole store, then calls
`Send` with the fresh ID `msg_archive_refusal`, expects refusal and requires the
whole snapshot to remain equal. At the bound product source,
`internal/relay/messages.go:35` calls `messageLock` before `LoadInstance` rejects
the unknown authority field. `store.go:245` enters `lock`, which creates the
per-message lock with `O_CREAT` at line 216 and retains it after returning.
Thus the test predicts a new `message-locks/msg_archive_refusal.lock` even though
no message or authority record is written. Its snapshot includes this path.

The historical O10 test already states the same distinction: in
`tests/test_relay_read_view.py:254-257` at `a3ce04b`, existing files must remain
unchanged while the one expected message lock may appear. This is direct source
evidence for an instrument correction, not permission to relax record safety.
In a new fixture revision, either establish the inert exact lock before the
baseline or explicitly admit only its expected private regular empty form while
requiring every existing path/mode/hash/mtime and all records to remain equal.
No broad exclusion of lock directories or arbitrary additions is justified.
The isolated result should confirm the predicted cause before changing the test.

## F2 — the O05 marker redaction path is not exercised

The historical O05 case writes a credential-shaped value in a `TODO` comment,
then verifies the entire survey, render and filed artifact do not contain it
(`tests/test_cold_start.py:491-509` at the frozen Python source). That input reaches
both the secrets scan and the marker scan. The new orientation overlay instead
writes a plain `TOKEN=` line. It therefore exercises the secrets scan's safe
path/line/class projection but does not send O05 through marker redaction.

The actual Go marker path invokes `RedactCredentials` on evidence and marker
samples in `internal/orientation/cold_start.go`; the secrets scan separately
constructs safe location/class strings. A marker-redaction regression could
therefore pass the proposed overlay. A new revision should preserve the neutral
value in a TODO-bearing line, independently require the marker to be observed and
its sample/evidence redacted, and retain the exact one-match/class expectation
plus all survey/render/file non-disclosure assertions. This expands actual
coverage of the historical predicate without changing production behavior.

## Consumer descent and positive controls

| Groups | Actual consumer path | Independent control and assessment |
| --- | --- | --- |
| O01/O12 | `MintAppJWT` → actual PEM/RSA parser → controlled diagnostic. | Requires exact PEM-invalid code, empty returned token and absent neutral values; generated RSA key must produce a token through the same API. This proves parser refusal/non-disclosure, not a live credential operation. |
| O02–O05 | Real temporary Git repository → `RunFullSurvey` → strict origin identity and committed grep → render → actual filing. | Clean origin and zero-match control first; poisoned origin must be UNKNOWN and secrets count exactly one with safe class/location. Git HEAD/index entries/status must remain unchanged and inert Makefile marker absent. F2 is the remaining affected path. Provider CLI calls are denied by the injected runner. |
| O06/O07 | `ProcessManager.ExactOwner` compares identity file token/PID before invoking `ps`. | Token-only and PID-only mismatches must refuse without touching the inert lookup marker; matching token/PID/executable invokes a controlled process-command response and succeeds. Values remain distinct. This does not assert kernel ownership, signalling or a restarted coordinator. |
| O08 | Actual tolerant `ReadView` projection and strict `LoadInstance`/raw validation. | Valid initial resolve precedes unknown role/field injection; unsupported role and omitted-field diagnostics remain, values disappear, strict read refuses and snapshot stays equal. |
| O09 | Actual receive projection checks body type before producing a row. | Real valid inbox succeeds first; structured body produces partial status, exit 3, explicit invalid-field diagnostic, no successful row and no disclosure or stored mutation. |
| O10 | Actual canonical authority reconstruction and strict `Send`. | Valid canonical state and valid send precede corruption. Canonical failure remains explicit and strict resolve refuses. Unknown authority remains readable only in tolerant form; strict mutation refuses. F1 corrects its lock accounting. |
| O11 | `ProjectStore.Plan` → applied team configuration → `teamChoices` canonical catalog check. | A valid configured catalog passes, adding only the unknown field fails, byte-restoring it passes, then the exact historical empty-plus-unknown shape fails. This isolates unknown-field refusal from the historical empty-choice confounder. |

These fixtures target affected predicates in migrated Go consumers. They do not
run every historical Python test or replace the original service recovery
integration evidence. That narrower claim is explicitly stated by the instrument.

## Neutral data and provenance checks

Independently compared all twelve neutral values with the reviewed replacement
recipe in archive-filter v1 `main.go:147-179`; all match, including distinct O06
and O07 and the intended detector shapes and repetition counts. No held original
value is reproduced here. Trusted static SHA256 checks confirmed:

- Filter specification: `2055235455eb2d10900297cd3f365375260bc56de56583ac68e6d60ef614616c`.
- Neutral input: `d789d63ee44579814446efdee8d4930a5155028db43582cb64885bb45509e267`.
- Qualification manifest: `25a69d8b6e700237e07780acb3bc65d632faf5552b8e61a1abcf9b5e48fac606`.
- Every overlay hash matches its manifest entry; five destinations name new test
  files, five packages are selected and seven top-level tests are mandatory.

Correction to consumed `REVIEW-v1.md`: `c092bd8d032ab78961142622ea9fe41446fcc5af`
is a **product repository commit**, adding
`docs/migration/go-only-archive-actual-export-review-20260912-v1.md`; it is not an
org commit. This was independently verified with the product Git object. The
prior review's byte-mapping conclusions are separate provenance evidence, not a
behavioral PASS inferred by this review.

## Overlay and log gate assessment

Preparation requires the exact runtime HEAD, clean Git status, pinned manifest,
neutral and overlay hashes, canonical real source/destination parents, absent
new test destinations and a fresh evidence directory outside the checkout.
It only maps new test files through the Go overlay; its admission says tests have
not run. The qualification command uses `-count=1`, selects the seven new tests,
and requires the actual `go test` exit to succeed before log verification.

The log verifier decodes the complete JSON stream, refuses fail/build-fail and
skip events, malformed/truncated JSON, unexpected top-level archive tests,
missing/duplicated runs or passes, and missing/duplicated package passes.
Manually authored verifier controls include empty/cached-only/partial/duplicate/
skip/build-fail/malformed/unexpected streams. Source review found no empty-test
or cached-summary route to PASS under the documented command chain.

These checks assume the Principal's fresh, controlled isolated checkout and
trusted outer invocation. Git status alone is not raw committed-byte admission
for an arbitrary repository with hidden index flags or filters. Likewise the
verifier is a log validator, not a signed execution attestation: it cannot prove
that an arbitrary caller-supplied log came from its overlay. The outer receipt
must bind source, instrument commit, qualifier binary, emitted overlay admission,
neutral input, real command exits and full stdout/stderr. Keep build failures on
stderr in that full receipt. No hostile same-UID or arbitrary-log trust boundary
is inferred from this small qualification tool.

Principal owns isolated execution and any new revision. This source assessment
does not certify the seven tests as passed or authorize remote archive transfer,
archive state changes, installed runtime retirement or credential use.
