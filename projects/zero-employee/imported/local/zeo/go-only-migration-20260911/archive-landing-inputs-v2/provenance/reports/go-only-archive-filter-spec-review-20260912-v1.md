**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — specification review complete; isolated plan/export qualification pending

# Independent archive-filter specification review v1

**Verdict:** no blocker was found in the exact pinned specification that prevents
Principal from commissioning isolated plan qualification. This is not export or
transfer acceptance. The resulting object graph, manifest, filtered-content scan
and affected historical fixture behavior still require actual qualification.

Reviewed org commit: `514c3c0eecb9af9da703a61da9bcf23d93d48ba9`, all source,
tests, module declaration, `spec-v1.json` and `REVIEW-v1.md` under
`tools/stream-instruments/archive-filter-20260912-v1`. Principal independently
owns the execution and object-rewrite review. This review owns specification
fidelity, held-context coverage, fixture invariants and preservation bindings.
No filter binary, archived source, source tests, build or remote action ran here.
System Git and a read-only Ruby data inspection read raw objects; the held
sequences stayed in memory and were replaced by group labels before contextual
source excerpts were displayed. No held value or held-value digest is recorded.

## Bound source and coverage

The exact specification hashes to
`2055235455eb2d10900297cd3f365375260bc56de56583ac68e6d60ef614616c`.
It binds original commit `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`, dated ref
`refs/heads/python-final-20260911`, and bundle SHA256
`7f213b4f369ae1104eca38f586a6ca65ed5f1ebed2d18fd743957cd9c38a888b`.

The authoritative held provenance for this review is product commit
`72069c5496682d6cc2923dd40abd9a5362bd58b7`, including
`go-only-archive-held-provenance-20260912-v1.json`. It has 22 held finding IDs
and 12 groups; the older 21-finding/11-group proposal is not the current count.
Comparison of every provenance reference with the specification found:

- 42 detector occurrence references, covering all 22 distinct finding IDs;
- 32 distinct referenced group/blob/line locations, after overlapping detectors;
- 36 declared spans across exactly 11 blobs and 12 equality groups;
- four additional context-preserving spans: O08's repeated assertion, O09's
  repeated assertion, and O10's repeated assertion plus later mutation control.

Every declared span was independently checked against the original Git blob
hash, byte length, adjacent matching quote characters, original line number and
same-group value equality. Distinct groups remain distinct. The source enforces
ordered, nonoverlapping spans and exact group census in `main.go:182`–250.
All historical blob paths are checked by `git.go:175`–249; this review's direct
provenance/path comparison found no undeclared path in its recorded references.

The specification's 262 retired mode/OID/path entries exactly match the frozen
retirement manifest and the original source tree. The manifest document SHA256
is `eebfc3c233d08652dcf554945b047acdb2fdf43b49c8cd98aa42258e70b8df38`.
An independent system-Git `merge-base --is-ancestor` check returned 0 for
PR111 commit `a0276e140b2000fce56f9f4e5765e216848d8567` against the original tip.
The implementation rechecks ancestry and each supplied retirement row in
`git.go:122`–173. The row count and manifest-document digest are frozen review
bindings, not a claim that this generic loader enforces a universal count of
262 for any future specification.

## Full original-object occurrence descent

The original object store used for independent inspection is the fresh bare
reconstruction recorded in product commit
`0cf9876390a8f8ff860f7118ac02d56368e036dc`. All 6,924 stored objects equal the
reachable closure: 748 commits, 2,840 trees and 3,336 blobs. A raw byte search
for each in-memory held sequence inspected that entire closure, including
commit text and tree bytes, without running the filter or materializing an
export. Counts below are occurrences in distinct raw objects, not multiplied
by the number of commits referencing a shared object.

| Group | Declared spans | Additional complete quote-bounded matches | Other raw substring matches |
| --- | ---: | ---: | ---: |
| O01 | 1 | 0 | 0 |
| O02 | 5 | 0 | 0 |
| O03 | 5 | 0 | 0 |
| O04 | 5 | 0 | 0 |
| O05 | 5 | 0 | 0 |
| O06 | 3 | 14 | 1,513 |
| O07 | 3 | 0 | 0 |
| O08 | 2 | 0 | 0 |
| O09 | 2 | 0 | 0 |
| O10 | 3 | 0 | 0 |
| O11 | 1 | 1 | 167 |
| O12 | 1 | 0 | 0 |

O06's other-substring count comprises 1,479 blob occurrences and 34 commit-text
occurrences; O11's comprises 165 blob occurrences and two commit-text
occurrences. These are short common strings. “Other substring” is a mechanical
classification, not a blanket credential-provenance clearance for every line.
There were no tree-byte matches. All occurrences of the other ten complete
sequences fall within declared spans: no additional opaque/provider/JWT-shaped
value span was discovered.

All 15 additional matching quoted literals were read in context with values
masked. They are unrelated negative controls, not the held secret/token fields:

| Group | Context | Count | Observed obligation preserved by leaving it unchanged |
| --- | --- | ---: | --- |
| O06 | `internal/lifecycle/controller_test.go`, `TestImmutableCommandIdentityConflict` | 11 historical blobs | Change `command.Instruction`; require `ErrIdentityConflict` for the existing command identity |
| O06 | `tests/test_relay_read_view.py:146` | 1 | Invalid `message_id`; require `identity_path_mismatch` |
| O06 | `internal/operator/operator_test.go:271` | 1 | Change `proposal_id` under the same request key; require `ErrConflict` |
| O06 | `internal/writing/assets_test.go:91` | 1 | Supply conflicting bytes at an existing durable upload offset; require `ErrConflict` |
| O11 | `internal/money/money_test.go:311` | 1 | Refuse financial mutation for the supplied actor/role combination |

The corresponding object identities are listed at the end of this review.
Replacing short strings globally would change these unrelated controls and
ordinary prose. No extra replacement span is recommended for those contexts.
Consequently “no original held byte sequence anywhere” is not an accurate
acceptance statement. The accepted scope must remain the exact held contexts
and complete opaque credential-shaped sequences, with incidental text handled
explicitly in the independent filtered scan.

## Actual fixture invariants

The following descent checked original consumers, not just the replacement
regexes in `main_test.go:278`–324. Behavioral execution remains unperformed.

| Groups | Source-grounded invariant and result |
| --- | --- |
| O01, O12 | `internal/delivery/probe23_test.go:54` supplies invalid PEM through `fakeSecretSource` to `MintAppJWT`, requires refusal and scans the diagnostic. Its scanner accepts the generated JWT's `eyJ` prefix and segment lengths, and checks both `ghs_` and `ghp_`. The constructed JWT and provider-prefixed fixture preserve the intended redaction probes. No opaque original signature bytes are copied. |
| O02–O04 | Five `tests/test_cold_start.py` histories interpolate the variables into userinfo/query/fragment, then require absence from survey/rendered/filed results. Generated characters introduce no URI delimiter or quoting boundary; the same variables still drive all assertions. |
| O05 | Five cold-start histories require exactly one `github-token-shape` finding and omission of the value from all outputs. The actual `_CREDENTIAL_PATTERN` and classification regex accept `gh[pousr]_` plus at least 20 alphanumeric characters; the constructed input meets that consumer contract. |
| O06, O07 | Three recovery histories preserve different identity-file and process-record token values, PID mismatch and the unrelated child. `internal/service/process.go:70` rejects differing token/PID before command inspection. Generated distinct tokens cannot turn this case into provable ownership. The test still requires survival and quarantine. |
| O08, O09 | Unknown/invalid fields and their corresponding absence assertions receive identical group replacements. Unsupported structure, diagnostic expectations and snapshot-equality checks remain unchanged. |
| O10 | Broken canonical record, matching redaction assertion and later strict-mutation unknown-field control are all covered. Malformed/unsupported structure and refusal assertions remain intact. |
| O11 | The extra field in a provider-choice catalog remains present; `store.Plan` must still reject the tampered catalog. Replacing only the field value preserves that rejection cause. |

The synthetic tests meaningfully cover byte islands, equality mismatch refusal,
invalid span/census/path/ancestor cases, modes, sibling identity, signatures,
source preservation, plan pinning and fresh-output refusal. They do not execute
the affected historical fixture consumers above. Those behaviors cannot be
claimed qualified from the replacement-shape test alone.

## Output disclosure and reconstruction boundaries

The complete specification JSON contains zero occurrences of any of the 12
held sequences. Generated manifest fields in `main.go:54`–99 and `main.go:372`
contain object identities, full-object hashes/sizes, paths, span coordinates,
group metadata and static reconstruction text. They do not serialize the
in-memory original literal values or an inverse patch. Full-object hashes are
not individual held-value hashes. The deterministic plan additionally binds
the actual executable and exact specification digests.

`compute` visits the source tip, all parent commits, trees and blobs; includes
identity mappings for unchanged objects; checks expected object census; refuses
edited blobs outside the closure; and detects collapsed commit identities.
The independent reconstruction supplies the original objects for reversing a
mapping without publishing held bytes. The planned 6,924-entry mapping still
needs actual output comparison: source review is not a generated manifest.

**General guard limitation:** `prepareEdits` rejects a replacement containing
its own original value, but `compute`/`exportObjects` do not scan all generated
object bodies or manifest bytes for complete held sequences. The test at
`main_test.go:155` proves one original edited blob OID was not copied into its
synthetic export; it does not prove complete content absence across every
output object. For this exact input, the full original occurrence census above
supports the declared span scope. A future input/specification cannot inherit
that result. Before transfer, independently scan the actual filtered closure
and manifest, account for the common-word contexts, review generated neutral
fixtures, and verify every changed byte interval and object/ref mapping. A
`COMPLETE` marker or successful `fsck` does not replace those checks.

**Consumed-record correction:** org `REVIEW-v1.md` calls `0cf9876` an org commit.
It is a **product repository** commit containing
`docs/migration/go-only-archive-independent-reconstruction-20260912-v1.md`.
This review records the correction without modifying the consumed review.
Its same-filesystem, UID-501 custody and no separate physical backup limits
remain unchanged; this review adds no remote/archive completion claim.

## Additional quoted-context object identities

O06 lifecycle histories:
`02494d70364021fbae4fca345ecae2bcf2713ab4`,
`0e367987ba84919b1967d8bd2f695da3d86cc4ce`,
`102cfe4846915f49959aee960e643920300f220c`,
`5c4448146da03d9aff4095606e4a9605524a436e`,
`5cadbbdb8aea06febeecca5d98e7317f30ee4cdc`,
`88d98365ace9c13f74e41c88bcbf7bab6836d1f0`,
`a2581c9e69017d9cb154bbc301f7992eb746527d`,
`b894a41fe6b1baba139ddf2d3eb4f22b3fead2f0`,
`e18c9551337fb85b4fea714330b430a0fe874998`,
`ebb7fd2484d09093f83a9e903791bf6b903d416b`,
`f60b3b38b722ffb8e88444bb23119a00d277e55b`.

O06 relay, operator and asset contexts respectively:
`a749949868be91514d13fc6d7d304dbdfb8bbeb4`,
`b40ee348cf0f0268fe5f3b15f5f6d97017cfb3d2`,
`c1e39aa2c6832e327d5cd31b185ea3bd21b0c0fa`.
O11 money role-refusal context:
`fcb98e27b245b6d8552780d908fa0eaffc5e26b4`.
