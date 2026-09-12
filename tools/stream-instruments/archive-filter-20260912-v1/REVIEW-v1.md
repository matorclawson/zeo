**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DRAFT — exact instrument ready for Principal byte-review; isolated qualification not yet run

# Exact filtered archive instrument

This private org instrument implements the explicit filtered route selected by Principal after runtime review `72069c5`, under accepted Go migration proposal section 8.2. Doctrine: CLAUDE.md Rev 18; instrument home: `authoring/stream-instruments-SKILL.md`. Its `proven-at: UNQUALIFIED` headers are deliberate. No source test/build, transform, upload or remote mutation has run for this artifact. The staged source repository and original bundle remain unchanged.

The Operator's destination is private `profrod-principal/zero-employee-python-archive`. This instrument has no remote, credential or publishing command. Principal owns transfer and final archived-state verification after export qualification.

## Pinned inputs and source coverage

| Input | Exact binding |
| --- | --- |
| Source ref | `refs/heads/python-final-20260911` at `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8` |
| Original bundle | SHA-256 `7f213b4f369ae1104eca38f586a6ca65ed5f1ebed2d18fd743957cd9c38a888b` |
| Replacement specification | `spec-v1.json`, SHA-256 `2055235455eb2d10900297cd3f365375260bc56de56583ac68e6d60ef614616c` |
| Edited content | 36 exact byte spans in 11 raw blobs, covering 12 held equality groups and all 22 original finding IDs |
| Required predecessor | PR111 published commit `a0276e140b2000fce56f9f4e5765e216848d8567` |
| Retirement coverage | All 262 mode/blob/path rows from runtime `docs/migration/go-only-retirement-plan-20260911-v1.md`, document SHA-256 `eebfc3c233d08652dcf554945b047acdb2fdf43b49c8cd98aa42258e70b8df38` |
| Expected reachable objects | 748 commits, 2,840 trees, 3,336 blobs; no annotated tags or gitlinks admitted by this bounded instrument |

Independent static measurement for this specification verified PR111 ancestry and compared **every** retirement manifest row with `git ls-tree -r -z` at the frozen source; all 262 matched modes and blob OIDs. These rows are embedded in the specification and checked again during planning. No supplemental source ref is necessary for those retiring bytes. This is stronger than assuming the current integration snapshot includes the predecessor. The original audit/manifest and restricted bundle remain the source of truth for historical reconstruction, including unmodified test bytes.

Principal reports independent reconstruction completed in org commit `0cf9876390a8f8ff860f7118ac02d56368e036dc`: 6,924 reachable objects and 1,265 tip files match the original audit, with the single dated ref and no alternates. That independent agent's fresh-repository reconstruction from the pinned restricted bundle satisfies the proposal's independent reconstruction mechanism. This record does not invent a second physical backup or reopen that completed check. Durable bundle location/access remains documented to the Operator in the reconstruction receipt. The instrument itself receives a source bare repository; it does not re-measure a bundle file it was not given.

## Replacement specification and preserved invariants

The JSON contains only source object identities, paths, byte offsets, line numbers, group IDs and expected lengths/counts. It contains no held value or held-value digest. Offsets were derived from binary strings, not Unicode character positions. Every replacement is checked against the exact original Git blob hash, adjacent matching quotes, non-overlap, source line, group length/equality and declared occurrence count. All historical paths at which edited blobs occur are compared with their declared path lists. Only those exact spans change; no global token or word substitution occurs.

| Group | Constructed neutral replacement | Required source invariant |
| --- | --- | --- |
| O01 | Locally encoded JWT-shaped JSON with algorithm `none`, an O01 fixture payload and 15 zero signature bytes | Still a deliberate invalid/redaction input to the invalid-PEM probe; no copied opaque signature. |
| O02 | Explicit O02 neutral user sentinel | Remote password input still removed from survey/render/filing. Original and replacement contain no reserved URI delimiter, whitespace or non-ASCII byte. |
| O03 | Provider key prefix plus 26 repeated C characters | Preserve provider-shaped query input and subsequent complete removal. |
| O04 | Explicit O04 neutral fragment sentinel | Fragment value still removed; no URI syntax is introduced. |
| O05 | Provider token prefix plus 34 repeated E characters | Committed fixture still matches the token detector, increments its count and is absent from emitted artifacts. |
| O06, O07 | Distinct process token IDs with 20 repeated lowercase hexadecimal characters | Record remains validly shaped, but file/record identity cannot agree; unrelated process remains a negative ownership case. |
| O08 | Explicit O08 neutral unknown-field sentinel | Input and repeated redaction assertion change together; unknown data must not enter authority. |
| O09 | Explicit O09 neutral invalid-record sentinel | Invalid-field input and redaction assertion retain equality. |
| O10 | Explicit O10 neutral broken-record sentinel | Preserve all three uses: broken document, corresponding redaction assertion and a later strict-mutation unknown-field control. Surrounding malformed/unknown structure remains byte-identical. |
| O11 | Explicit O11 neutral added-field sentinel | Unknown team-configuration field remains present and canonical record validation must refuse it. |
| O12 | Provider token prefix plus 41 repeated L characters | Preserve the invalid-PEM probe's provider-shaped redaction input. |

The exact generation functions are in `replacement`; the original strings are never command arguments or log output. Shape preservation alone is not historical test execution: the instrument runs no archived code. The synthetic Go tests independently check replacement shape, distinct groups, quote/URI safety, equality refusals and changed input/assertion bytes. The byte-review must descend into the original functions listed in runtime provenance review v2 to assess these fixture obligations; do not infer them from a green count.

## Object construction and identity

Planning reads raw objects through a persistent `git cat-file --batch` with replacement objects disabled, verifies Git object hashes independently, and rejects missing, oversized or mistyped objects. It refuses source alternates, grafts, shallow history, unexpected refs, unsupported tree modes/gitlinks and unsupported object types. It checks the expected census and refuses an edited blob outside the selected closure. All commands use `/usr/bin/git` with a clean environment, no credential variables, no lazy fetch, no protocol access and no hooks. Git errors never print object bodies or source-derived snippets.

Every original blob/tree/commit gets a mapping entry, including unchanged objects. Trees preserve original mode/name/order bytes and only substitute mapped child OIDs. Commits preserve parent order, message and identity metadata. Unchanged commits remain byte-identical, including their signatures. Rewritten commits explicitly remove `gpgsig`, `gpgsig-sha256` and `mergetag` headers, recording each removed header's hash. Each rewritten commit receives `zeo-archive-original <original-OID>` so signature-only sibling commits cannot collapse after sanitization. An existing source provenance header is refused. The mapping records the added header; this is a disclosed metadata change, not a claim that the new object has the old signature.

There are zero annotated tags in the pinned source. This version refuses rather than silently flattening tags or external gitlinks if the scope is expanded; such an expansion requires an exact new instrument/specification. No empty commit is dropped. The original bundle provides unaltered signature/history reconstruction.

The deterministic manifest binds the specification and actual running executable's SHA-256, the source/ref/object mappings, original and filtered byte hashes/sizes, edit spans and removed/added headers. It contains no timestamps or venue paths. Planning and export must use the same executable bytes and specification, or the required plan digest will differ.

## Exact qualification and invocation

Run the following only in the approved credential-free isolated venue, from an exact reviewed source bundle of this instrument. There are no module dependencies beyond the Go standard library. Build artifacts must be brought to any later venue through its existing qualification boundary; these commands do not authorize host execution.

```sh
cd tools/stream-instruments/archive-filter-20260912-v1
go test -count=1 ./...
go vet ./...
go build -trimpath -o /tmp/archive-filter-v1 .
```

The synthetic tests use fresh bare repositories and inert data; they execute Git and this instrument, never the archived runtime or its tests. They cover exact byte islands, equality, DAG parent order, signature removal, signed unchanged commits, empty/signature-only siblings, mode preservation, missing original held blobs in the export, source immutability, wrong offsets/paths/census/ancestor, alternates/unreviewed refs, wrong plan pins and refusal to overwrite evidence.

Supply a fresh source bare repository containing only the pinned dated ref and its complete original closure. The already approved CI source checkout contains this history, so root can prepare it inside the venue without an additional host history transfer. No source checkout or source command is run by this instrument. Define the absolute paths below to existing source/spec input and new evidence/export paths under the isolated job's private scratch directory.

```sh
/tmp/archive-filter-v1 plan --source "$ARCHIVE_SOURCE_BARE" \
  --spec "$ARCHIVE_SPEC" \
  --spec-sha256 2055235455eb2d10900297cd3f365375260bc56de56583ac68e6d60ef614616c \
  --output "$ARCHIVE_NEW_PLAN"
```

Principal byte-reviews the exact instrument/specification **before** either command, and reviews the resulting plan before export. The plan SHA-256 below must be the reviewed actual output digest, not an invented value or a schema field asserted to be approval.

```sh
/tmp/archive-filter-v1 export --source "$ARCHIVE_SOURCE_BARE" \
  --spec "$ARCHIVE_SPEC" \
  --spec-sha256 2055235455eb2d10900297cd3f365375260bc56de56583ac68e6d60ef614616c \
  --plan-sha256 "$ARCHIVE_REVIEWED_PLAN_SHA256" \
  --output "$ARCHIVE_FRESH_EXPORT_DIR"
```

Export recomputes the full plan before creating its output. The output directory must not exist and must not overlap the source; symlinked source/output parents are refused. It contains `repository.git`, `manifest.json` and, only after writes/ref creation and `git fsck --strict --full`, `COMPLETE` containing the manifest digest. **Any nonzero exit, an `INCOMPLETE` marker, absent/mismatched `COMPLETE`, or mismatched manifest means no transfer.** A crash leaves a new incomplete directory for investigation, never a plausible resumable success. Re-running refuses existing output; use a new explicitly reviewed location after inspecting the previous attempt. Original packs, original refs, reflogs and replacement refs are not copied into the export.

This completion marker is only the instrument's local completion, not final archive qualification. An independent reviewer must check exact object/ref/content mappings and unchanged byte ranges, scan the entire filtered reachable closure, and review the generated neutral findings against their construction. Principal then transfers only qualified filtered refs to the private destination, independently fetches and verifies them, and finally sets/reads archived state. The original restricted bundle is not uploaded into the filtered remote. The original reconstruction receipt remains valid at its pinned source; this export's own receipt is still pending.
