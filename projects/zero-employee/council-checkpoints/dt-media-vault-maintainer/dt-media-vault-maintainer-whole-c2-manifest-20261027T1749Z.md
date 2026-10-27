# Whole C2 source and control manifest, proposal for exact allocation

**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** HELD

sow: dt-media-vault-SOW-01

PROPOSED finite whole unit. None of the paths below is allocated by this document.
It answers issuer ans_cb8b22589aad04ff without guessing a new SOW number or
silently overriding the Architect/Council staging conflict. Canonical baseline
b3b21531e7f372e41d9dc7ae4142724de04e1c28, treef351dfbe. Existing PR3 patch
bcb1492 remains preserved as DRAFT, not discarded or relabelled whole-C2 clearance.
No additional product edit/import/test follows receipt of the issuer conflict.

## Exact six-module behaviour closure and two test destinations

| Exact source path | Intended bounded hunks |
|---|---|
| src/media_toolkit/analyzer.py | scan/process/detect_duplicates/generate_manifest: distinguish preview and hash-qualified manifests even when empty; report duplicates without dropping any required location; explicit selected roots instead of a host default; propagate incomplete/changed reads into manifest non-executable status |
| src/media_toolkit/migrator.py | manifest load/migrate/main: validate selected existing source/target roots and executable manifest before effects; no duplicate filter; reject traversal/symlink/mount escape and target collision; exclusive destination creation, no replacement; stable source/target hash-size verification and nonzero failure; preserve originals and report partial copies without deleting them |
| src/media_toolkit/link_into_project.py | safe_symlink/main: remove unlink/replacement behaviour; refuse differing existing aliases, permit identical alias idempotence; validate project/shoot/device relative components and root containment before effects; no symlink/mount escape or absent-root creation |
| src/media_toolkit/verifier.py | retain/reconcile PR3 error/coverage/CLI fix; share the whole manifest/root validation contract, verify every required location, fail closed on changed/unreadable/omitted content; never imply deletion authority |
| src/media_toolkit/models.py | exact manifest version/mode/coverage validation, explicit preview versus executable state; proposed shared pure root/path/manifest validation helpers live here, no new broad helper package; reject unknown preview/invalid digest and mismatched coverage before effects |
| src/media_toolkit/utils/hash.py | compute_file_hash/verify_file_hash: real BLAKE3, selected ordinary file, stable open-file identity and pre/post size/mtime observations; refuse a demonstrated in-read replacement/change rather than return a trusted digest |
| tests/test_verifier_safety.py | NEW relative to canonical, already present in retained PR3: preserve its14 actual verifier/Click tests and3 killed mutants; reconcile to the whole manifest contract without weakening outcomes |
| tests/test_c2_storage_safety.py | NEW: all seven cross-module local-fixture behaviours and assertion-killed mutations below; actual classes/CLI, real BLAKE3, bounded deterministic filesystem fault injection, no fake replacement modules |

The full manifest schema fields and compatibility/refusal details must be included
in the eventual issued implementation boundary; proposed mode/version changes are
not an adopted producer contract yet. Legacy/preview inputs must fail closed before
copy or apparent verification success; no automatic conversion or production migration.
Duplicate reporting alone never authorizes omitting or removing original locations.
No rename/delete/replace operation on originals, NAS or backups is introduced.

## Whole seven-category acceptance and mutation contract

Every scenario uses an owned short ENG temporary tree containing only synthetic
ordinary files. Each refusal asserts bytes, modes, link identities and directory
membership unchanged outside explicitly new positive-case fixture outputs.

| C2 category | Positive/refusal cases | Assertion-killed mutation |
|---|---|---|
| Duplicate coverage | Two equal-content files, both flagged by analyzer, remain in required copy/verification coverage; verify all explicit destinations. Missing one required destination fails, even if its twin exists | Restore is_duplicate filter and show the real coverage assertions fail |
| Path/collision containment | Valid relative destination succeeds only in selected roots; reject absolute escape, dot-dot, malformed component, ancestor symlink, directory/file collision and simulated mount boundary before effects | Remove containment/no-follow or collision guard; outside-tree/no-effect assertion must fail, not merely import or timeout |
| No overwrite | Identical existing file/alias may be recorded as verified/idempotent; differing or dangling collision refuses. Keep original and existing destination byte/inode/link identity; exclusive-create handles competing creation | Restore copy2 replacement or alias unlink; existing destination immutability assertion must fail |
| Verification errors/omissions | Preserve actual read-OSError/missing/corrupt/manifest-count/duplicate/empty cases and CLI nonzero; genuine complete manifest succeeds without cleanup message | Legacy error-blind success predicate, dropped CLI propagation and filtered entries each fail a real assertion |
| Changed reads | Real content hashing succeeds for stable files. Deterministically change or replace a fixture while reading and require explicit failure/non-executable status, no trusted unchanged digest | Remove stability comparison and demonstrate the source_changed assertion fails |
| Preview manifest rejection | Valid qualified manifest can exercise the positive copy case in fixtures. Nonempty and empty preview manifests, DRY_RUN sentinel and malformed/unqualified digests refuse before directory/copy/alias creation | Drop mode/digest admission; unchanged-tree assertion or explicit refusal expectation fails |
| Absent roots | Existing ordinary selected directories are positive; missing/non-directory/symlink source or target roots refuse, also in dry-run, with no implicit mkdir or green empty scan | Remove root admission; missing-root/no-effect assertion fails |

These mutation plans are NOT claimed executed. Existing PR3 has only its recorded
three verifier mutations executed. Real transport/N9 qualification remains a later
relay-specific task, not supplied by local filesystem doubles or these tests.

## Exact gate, Python pin and full current-HEAD scrub closure

Additional EXISTING paths requested, bounded as follows:

| Path | Intended bounded hunks |
|---|---|
| Makefile | Owning offline verify contract includes original controls plus both named local suites; preserve all seven unconditional NAS target refusals, unknown-target failure, and removed storage defaults; no live storage target enabled |
| scripts/verify-source.sh | Exact issued path/SOW policy, preserve all18 existing controls including merge-history audit and seven recipe mutants; run both exact synthetic suites; enforce agreed interpreter pin; inspect every tracked text at HEAD for the finite public-data boundary, no changed-text-only exemption |
| pyproject.toml | Correct advertised runtime floor for actual Path.walk use; no new project dependency. Proposed reproducible owning-gate interpreter pin Python3.14.6 matches existing ENG venue, while package floor is at least3.12; issuer may select another exact supported pin explicitly |
| README.md | Generic public sample storage paths/labels; source/whole-C2 qualification and limitations, no personal topology, cleanup or automatic dedup promises |
| README_GETTING_STARTED.md | Same finite public sample scrub, actual interpreter/owning gate and disabled storage workflow instructions |
| docs/design/sow-01-media-vault-design.md | Exact reviewed source findings, selected schema/gate/pin and category evidence/remaining holds; do not overwrite prior decisions or claim live NAS access |
| scripts/create_structure.sh | Finite sample scrub and keep unapproved live writer unavailable; no expansion into a production provisioning tool |
| scripts/new_shoot.sh | Remove host default/sample topology; keep unapproved live writer unavailable, no production metadata writer scope |
| scripts/scaffold_project.sh | Same finite public sample/default scrub and refusal boundary |
| src/media_toolkit/catalog.py | Help/example public-path scrub ONLY; no SQLite schema/indexing/custody/retention changes |
| config/device_mappings.yaml | Public synthetic template/sample labels only, no real personal/device inventory; exact semantic sample mapping changes require reviewer readback, never import a private configuration |

Total finite request:17 existing paths plus2 tests NEW relative to canonical.
Canonical tracked file list and literal host-prefix scan were actually read; matching
files are the two READMEs, three scripts, analyzer, catalog and link module. Actual
host/path values are deliberately not repeated in this packet. This is a bounded
HEAD scrub plus manual review of examples/configuration, not a claim to detect all
secrets or personal information. History rewriting is excluded and remains a
separate operator decision if an actual leak is found. Unchanged LICENSE,
.gitignore, package __init__ and ffprobe module still receive the whole-HEAD check;
newly found necessary edits outside the finite manifest require exact amendment.

Exact canonical preimages, path list is a request rather than permission:

```text
100644 blob 40c1db3af8ef45822cad4b9af9206f0e47f2a06b	Makefile
100644 blob e1d41bd323c58cbd3f9200df13b5f2134e875e57	README.md
100644 blob c33746cace4dc09d5ede89324306b85a8fa70fb8	README_GETTING_STARTED.md
100644 blob 5e03f9f6c5fc3440ee761400f7b3bbf82e366f9f	config/device_mappings.yaml
100644 blob 9ae48715c265f8d001ffc6ad9520aaf4f5d1b5fb	docs/design/sow-01-media-vault-design.md
100644 blob 29e69e8922adb772ba55774ec17e614b635ced26	pyproject.toml
100755 blob 2d4bbdf77d8809d4cd35857816403325c50f29a9	scripts/create_structure.sh
100644 blob c956faf114f3cb58b0d05681690f96d6412e708c	scripts/new_shoot.sh
100755 blob 20676f302d4418c34700042a0ace0770afb5694e	scripts/scaffold_project.sh
100644 blob c0c5e45398d7f03a18e4a5a01c632f58ee3fa59e	scripts/verify-source.sh
100644 blob 1fb046ffc446ff49fc597a8d701e07d25b0f7d49	src/media_toolkit/analyzer.py
100644 blob 623cbd7f5a7c4858fccbcb6f9ac8841308126ca0	src/media_toolkit/catalog.py
100644 blob 0c2f6f5f201160d5466c4b1cbd1b6a6b22faf5f0	src/media_toolkit/link_into_project.py
100644 blob ba31b964879c7b33f2a8a0b749f45b63110a03f2	src/media_toolkit/migrator.py
100644 blob cf7ff7ec4d9e9e97a51062afefb744249223afce	src/media_toolkit/models.py
100644 blob 778d997f7d0595e9c63119edb7f14504f62f84ab	src/media_toolkit/utils/hash.py
100644 blob 48188d7a4da5010349b19917754b3b8f8e98a489	src/media_toolkit/verifier.py

```

Both tests destinations are absent at canonical baseline. The existing PR3 file
must be preserved/reconciled, not overwritten by a second actor or parallel writer.

## Dependencies, execution and independent receiving

Sole proposed implementer dt-media-vault-maintainer. First verify no other current
claim, refresh canonical/source preimages and use one isolated branch. No code scope
from the standing cross-project rule or this manifest alone. Issuer allocates exact
whole unit or reconciles the actual staged Architect primary with Council.

ENG-only tests/imports/mutations; no source fixtures or gate execution on the Mac.
Reuse existing declared project dependencies and the approved pinned BLAKE3 wheel /
RECORD-verified cached wheels from the prior verifier gate. Additional declared
runtime packages required by the six modules, notably Pydantic, require installed/
cache version and provenance preflight; no extra download or dependency is granted
by the previous BLAKE3-only exception. Return an exact missing-environment input
rather than stub imports or weaken tests. Full resolved list/hash evidence is
required before qualification.

Prospective bounds: nice10, <=180s per full synthetic suite, <=64MiB fixture data,
<=2GiB own checkout/env, one short owned TMPDIR and serial cleanup receipt. Start
only after actual scope, observed load<8/no same-repository run, Scheduler grant/
release under existing capacity rule; no new GO request. No real root, media,
NAS mount/account, provider call, credential, generic shell proxy or shared120 write.

Full ordinary owning gate on exact clean HEAD before any new/ready product PR,
HEAD/tree/host/pins/exit/raw SHA and explicit per-mutant assertion failures retained.
Independent Council whole-C2 decision and zeoreviewer source review, Architect
signature and normal integration remain required. Actual postmerge canonical gate
and eventual operator-approved discovery/restore are distinct acceptance stages.
No generic product vote, schema migration, service, deploy or relay contract scope
is requested here. This is the concrete alternative to the unresolved staged unit.
