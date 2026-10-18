**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** PASSED — seven affected Go fixture tests; remote archive acceptance pending

# Actual archive neutral-fixture qualification

The Principal reports re-verifying the trusted controller's exact signed
[receipt](receipt.json) and complete [job log](output.log). The receipt records
PASSED, exit0, and these identities:

| Binding | Exact value |
| --- | --- |
| Request | `024e256b77c44cf2b57209d01ef03a0b9ec4a5f6f8efe22850b7e36fd871ab20` |
| Plan digest | `7601fb9e4ae22692a202b68e6fd2cd0e0318f00303a7e255201f3e935bd2b0fd` |
| Runtime source | `e971f3737bdc1d39bd014021f5bbde05dc270011` |
| Source bundle digest | `b8852669b5fbfba5a3e65659730e1155ea4de6c67a117b9d38c4b24e5267a763` |
| Private org fixture source | `6532761bb84d5b2b65354d7ee178c8d6cd81b4b4` |
| Exact fixture source directory | `tools/stream-instruments/archive-fixtures-20260912-v2` |
| Worker image | `sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a` |
| Worker executable SHA256 | `576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6` |
| Built qualifier SHA256, recorded in full job log | `c7aefa1f785fc23ce53656fc5fd591044c4ba08286d5e9ef7be44be85b51cb68` |
| Receipt SHA256 | `4ab64b70af954059a4c62e7356b98dfa9afce76d792a9e2d63d4ebaa5142d816` |
| Full log bytes and SHA256 | 40,148; `8d8640570ba94740e6f6be9260cb4c2647e3ece80f2ec070380837aa2550cb76` |
| Started and completed, UTC | 2026-09-12 02:54:26.091864 through 02:55:12.706725 |
| Qualification manifest SHA256 | `27fe2313fc72e1695fc27da27b1d7e78a07df3423ed150dfe775bca07a281f37` |
| Neutral fixture SHA256 | `d789d63ee44579814446efdee8d4930a5155028db43582cb64885bb45509e267` |
| Received result archive bytes and SHA256 | 2,680; `e0f90da79f15cb1571056e7fbaae7e7b9fe43841d20f33047db2e0f89a4d85dd` |
| Actual tests.jsonl SHA256 | `41451991d3bd40e4d7b9a445d3b7cbcf74ffb5877bd221fadc4f52faea9cd93a` |

The packet author independently checked the received receipt fields against the
requested identities, the full log length/digest, the result archive digest and
all JSON test events as data. This did not execute a candidate or independently
verify the receipt signature; the trusted signature verification is the
Principal's reported observation. No controller verification key is fabricated
or inferred from the included receipt.

The actual [tests.jsonl](result/tests.jsonl) has 56 valid JSON events, zero failure
or skip events, and these seven required top-level passes across five packages:

| Package | Required passing tests |
| --- | --- |
| delivery | `TestArchiveNeutralDeliveryInputsStillRefuseWithoutDisclosure` |
| orientation | `TestArchiveNeutralColdStartActualGitSurveyAndFiling` |
| service | `TestArchiveNeutralProcessOwnershipMismatchStillRefuses` |
| relay | `TestArchiveNeutralRelayUnknownRoleAndFieldsStayReadOnly`; `TestArchiveNeutralRelayInvalidBodyCannotBecomeSuccessfulEmpty`; `TestArchiveNeutralRelayCanonicalRefusalAndMutationControl` |
| terminalactivation | `TestArchiveNeutralProviderCatalogUnknownFieldStillRefuses` |

The exact [admission](result/admission.json), [overlay map](result/overlay.json),
[test stderr](result/tests.stderr) and [received archive](result.tar.gz) are
preserved. Admission correctly says that tests had not yet run when preparation
completed; it is not rewritten to pretend it was a result. The subsequent
actual test events and controller receipt supply that result. Stderr includes
module-download diagnostics, which remain intact; this record does not claim
that the qualification was an offline dependency-cache test.

## Reproduction and limits

The [instrument source](instrument/REVIEW-v2.md), neutral data, exact qualification
manifest, five Go overlays and preparation module are copied from the pinned
org commit, with no source changes. Its original DRAFT/UNQUALIFIED wording is
preserved as authoring history. The independent [v2 source review](../reports/archive-fixture-instrument-review-20260912-v2.md)
closed the two earlier fixture findings before execution. This actual result
is separate evidence and does not rewrite either source review.

Reproduction requires the exact active runtime source, the admitted toolchain
and isolated execution venue, and these pinned inputs. Follow the source-bound
preparation and test/log-verification procedure in the instrument record.
The recorded overlay map contains the actual job's absolute paths: regenerate
it through the preparation tool in a fresh approved venue; do not execute those
paths as installation instructions. This archive supplies evidence, never a
dependency of the active runtime or app.

The run verifies affected predicates in migrated Go consumers. It does not
execute every historical Python fixture, prove kernel process identity, native
recovery, installed providers, or credential revocation. The export mapping and
held-context review establish the historical correspondence separately. Remote
publication, independent retrieval and private/archived-state verification are
still pending and are not implied by this PASS.
