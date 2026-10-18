**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — actual export integrity and held-context review accepted; fixture and remote acceptance remain separate

# Independent actual filtered export review v1

**Verdict: ACTUAL_EXPORT_MAPPING_AND_HELD_CONTEXT_ACCEPTED.** Every stored
export object matches both the reviewed plan and the independently reconstructed
permitted bytes. The actual ref/closure, source ancestry, manifest and held-context
checks passed. This bounded result does not authorize or claim remote transfer,
archived repository state, fixture behavior or general absence of all possible
secrets. Principal retains those separately sequenced acceptance decisions.

## Received artifacts and bindings

Evidence root:

`/Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-filter-export-receiving-v1`

| Artifact or event | Exact binding |
| --- | --- |
| Principal-reported isolated export request | `76c409c94df0eae6a42f74edf2a3220ec77c665ec23fb8fd3a8a56b7122d174e` |
| Principal-reported export log SHA256 | `78ed700da6f67b56eb19efd18328e277cc58e7dcbaeae5f92555d2e0dd056e80` |
| Received `archive-filter-export-v1.tar.gz` | 25,219,200 bytes; SHA256 `6a1cbfb67089f58039ea043bca9cb5d1a8cd076f0c80051df709ae3cc23fda1b` |
| Sibling `tar-inventory-v1.json` | 7,210 entries; SHA256 `ef84af38c3ec70ac8f23c54f58ce38ac66ea7a34fdaab37b63dfe28d1a676880` |
| Actual `export/manifest.json` | 2,881,819 bytes; SHA256 `a1df406d646524dbdaf23f778618e65246d49ddc5e90868c0dbcb7e0227e7252` |
| Reviewed plan | The same digest, independently reviewed in product commit `e5c556f8c334bc7e8d843cfb24a845476792cbe8` |
| Bound instrument SHA256 | `a37259b73cba8ed109e9fb9869c08a9634c4b4a95a4047b38789d29f81f6ce86` |
| Reviewed org instrument source | `514c3c0eecb9af9da703a61da9bcf23d93d48ba9` |
| Reviewed specification SHA256 | `2055235455eb2d10900297cd3f365375260bc56de56583ac68e6d60ef614616c` |

The tar, inventory and extracted manifest digests were independently measured
and rechecked without modification. The inventory's complete path/type/file-size
set exactly matches the safely extracted data. Its 266 directories and 6,944
files exclude the enclosing `export` directory. Extraction intentionally
restricted permissions rather than reproducing archive modes for Git
administrative files; Git tree entry modes are independently preserved below.

`export` contains exactly `repository.git`, `manifest.json` and `COMPLETE`.
The actual manifest is byte-identical to the previously reviewed plan.
`COMPLETE` contains exactly that manifest digest plus one newline. There is no
`INCOMPLETE` marker or additional top-level artifact. These marker checks are
supporting evidence; the object comparisons supply the substantive acceptance.

## Actual object comparison

The prior independent plan verifier was extended to read the actual exported
raw bodies using system Git. The candidate instrument was not executed, and
no archived source was checked out, evaluated or run. Original source bodies
came from the independently reconstructed original bare repository, bound to
`a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8` and original bundle SHA256
`7f213b4f369ae1104eca38f586a6ca65ed5f1ebed2d18fd743957cd9c38a888b`.
Every original object was again checked against the pinned audit report
SHA256 `794617ab098944f8969b32c9bf148cc7ddac02233589400f9f567524781fe951`.

Expected filtered bytes were independently reconstructed in memory from the
reviewed 36 spans, neutral constructions and permitted tree/commit changes.
Then every actual stored exported object was compared byte for byte with its
expected body, with independent Git object hashing and exact type checks.
This is an actual-output check, not an assumption that a successful plan command
or matching completion marker predicts export behavior.

| Object type | Actual stored and reachable objects | Changed from original | Unchanged |
| --- | ---: | ---: | ---: |
| Blob | 3,336 | 11 | 3,325 |
| Tree | 2,840 | 981 | 1,859 |
| Commit | 748 | 614 | 134 |
| **Total** | **6,924** | **1,606** | **5,318** |

All 6,924 actual bodies equal the independently reconstructed expected bodies.
Every actual OID, raw-content SHA256 and size therefore agrees with the reviewed
manifest. The set of all stored objects exactly equals the actual reachable
closure; no extra original, dangling or unlisted object is hidden in the
repository. None of the 11 original edited blob OIDs is present in the exported
store. The full source-to-filtered mapping remains complete and one-to-one.

The actual bytes preserve all 62,601 raw tree entry prefixes, including names,
modes and ordering, and all 897 ordered parent edges across 748 commits. Messages
and retained identity metadata remain byte-identical. Exactly 99 invalidated
`gpgsig` headers are removed with matching recorded hashes, and 614 changed
commits receive the disclosed original-OID provenance header. Unchanged commits
retain their signatures. The 262 original retirement rows and 12 group records
remain exactly bound to the original specification and manifest.

## Actual refs, ancestry and repository custody

The exported bare repository has exactly one ref:

`refs/heads/python-final-20260911` → `320291acafd9a8c73c89ebfaa84ee8a842d8f4bf`

`HEAD` points to that same ref. Actual `rev-list --count` reports 748 commits.
PR111's mapped predecessor is
`a8f12c5da8a7a037672435f01385c3078005f8d9`; an actual exported-repository
`merge-base --is-ancestor` check returned 0 against the filtered tip.

System Git `fsck --full --strict --no-reflogs` returned 0 with no stdout or
stderr diagnostics. The repository is bare, has no remotes, alternates,
HTTP alternates, grafts, shallow marker, reflogs, symlinks or shared file
inodes. Its local configuration contains only expected core settings; replacement
objects, hooks and protocol access were disabled for the verification commands.
No candidate or archived hook was executed.

The extracted data comprises 267 directories mode `0700`, including the outer
`export` directory, and 6,944 files mode `0600`; all are UID 501/GID 20, with
one hard link per file. Permissions restrict local access but do not establish
independent physical backup, another custodian's access or remote archive
availability. The original reconstruction's same-filesystem custody limits
remain unchanged.

## Scan of actual raw bodies and manifest

All actual raw object bodies, including commits and binary tree data, and the
entire actual manifest were searched in memory for the 12 original held
sequences. No held value or held-value digest was printed or included in this
review.

- The actual manifest contains **zero** occurrences of any of the 12 sequences.
- No original opaque sequence from O01–O05, O07–O10 or O12 remains in any actual
  stored object. Every declared held context has the exact reviewed replacement.
- The only remaining raw matches are the already reviewed incidental common
  strings: O06 has 1,527 substring occurrences, including 14 unrelated quoted
  negative controls; O11 has 168, including one unrelated quoted role-refusal
  control. These exactly match the independently reconstructed expected bytes.

The classification and exact additional-context object IDs are preserved in
product review `9abc6ede98c4b92b9f96c342d4436b273a3da629`. They are not additional
credential-shaped values or permission for broad word substitution. This review
does not claim that every occurrence of a common spelling must disappear or
that the known-sequence check proves absence of all unknown secrets. Original
scan dispositions and the explicit neutral-fixture review remain applicable.

## Acceptance boundary

This result accepts actual export object integrity, reviewed transformation
fidelity and the bounded held-context scan. The parallel affected-fixture
qualification remains independent. Principal must combine those results before
any transfer, then independently verify the retrieved destination objects/refs,
private visibility and archived state. The original restricted bundle must not
be uploaded alongside the filtered history.

No original bundle, reconstructed source, received export, reviewed plan,
active product implementation, frozen removal simulation or remote state was
modified by this review. No additional runtime-language gate was applied to the
historical archive.
