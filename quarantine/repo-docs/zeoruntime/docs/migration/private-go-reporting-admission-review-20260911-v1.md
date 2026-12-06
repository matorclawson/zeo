**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Private reporting command admission review

**Recommendation:** the Principal can narrowly admit the exact qualified
fb92 binary for the four reporting forms below, against the single owned org
worktree, subject to the stated input and sole-writer conditions. Source review
found no document-supplied command execution, subprocess or network operation
reachable through those exact forms. This is a proposed extension of SOW16
authority, not an admission effected by this review or an installed-runtime
acceptance. Doctrine: CLAUDE.md Rev 18.

## Identity and existing evidence

- Source: `fb92ed06b3a97c4c62053cb646e14a6251652ad9`.
- Executable:
  `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/controller-fb92ed06-v1/zeo-controller`.
- SHA256: `9217788a82ccc919eca098e20981fbef9b917b499a0a15e040c32fe5f7c78f0f`.
- Read-only inspection during this review found the exact digest, 28,759,026-byte
  file, mode0500, and parent directory mode0700.
- Existing full-gate request:
  `326cb72a11bea8c213cfac943657fddcecd019b8acf36ab077bea4d62d26286a`.
  Plan `69a6dba9ee8bb119358c2614e9948ba30c5c277246af1edbdaddf05938a477f7`;
  complete-log digest
  `e6c573cb653f3adc3298abf63128859847257255e0ea38f4313a43782f6777fe`.
  Its receipt records PASSED/exit0 at the exact source.
- SOW16 records independent artifact metadata readback: Darwin arm64,
  Go1.27.0, CGO_ENABLED=0, exact VCS revision and clean build.
  Its existing admission covers specific CI operations, not reporting.
- Owned reporting worktree:
  `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeoruntime-go-only-20260911`.
  Its root and `projects/zero-employee/sow/runtime-go-only` were mode0700;
  `.zeo` did not yet exist. This is a point-in-time observation, not a
  substitute for invocation-time path checks.

All source line references below belong to the exact fb92 revision. No candidate
binary, source test, hook or document check was executed on the host for this
review. The receipt was read as data; no new independent signature verification
is claimed here beyond the Principal's SOW16 evidence.

## Reachable behavior by exact form

| Form | Data flow | Filesystem and process effects |
| --- | --- | --- |
| `sow new zero-employee runtime-go-only` with all required flags below | `cmd/zeo/main.go:34` → `migrated.go:19` → `authoringCommand` → `authoring.Run` → `runSOW:322` → `CreateSOW:522` | Reads reviewed body, corpus markdown and stream names; creates/locks `.zeo/authoring.lock`, temporary sibling and one new report; explicit repository identities avoid Git entirely |
| `sow set ABSFILE supersedes N` | `runSOW` → `MutateSOW:597` → parse/render/validate → `writeAtomic:462` | Reads the selected file, replaces its frontmatter while preserving body bytes and file mode, updates `updated`; same lock and temporary-file effects; no subprocess |
| `sow doctor ABSFILE` | `doctorCommand:623` → `corpus.LintFile:77` → `ValidateSOW:408` | Reads the exact file and grades schema/name consistency, then emits reports; no writes, no check execution |
| `lint --commit-check --root ABSROOT ABSFILE --json` | `corpus.RunWithVersion:26` → `Load` → `GradeCorpus:88` → `GovernanceFindings:691` | Reads all corpus markdown for relations, selected target, canonical doctrine and authoring/boot headers; emits JSON only, without Git or other subprocesses |

The binary is named `zeo-controller`, so the special `git`/`gh` basename
dispatch in `main.go:35` does not apply. Each admitted argv begins with the
literal `sow` or `lint`, so the flag-first selector in
`internal/legacyquery/command.go:40` does not intercept it. The reviewed runtime
source contains no `func init()` declaration; the relevant dispatch enters
the selected synchronous handler.

### Document content is data

`corpus.ParseFrontmatter` (`frontmatter.go:27`) uses yaml.v3 nodes/maps;
it rejects invalid UTF8, duplicate mappings and unterminated frontmatter.
It does not construct a language object or evaluate a tag as code.
`gradeSOW` (`lint.go:139`) reads `ledger[].check` to detect an empty check,
presence-only wording and a missing gate. `presenceCheck` is a regular
expression over that string. Neither doctor nor canonical lint invokes the
string, an external executor, shell, model, editor or network client.
Body sections and references are also parsed as text.

Doctor is deliberately distinct from claim verification. A PASS is a document
grade; it does not prove a ledger check ran or authorize running it.
Canonical lint adds corpus relation and doctrine checks that doctor does not;
doctor alone must not replace that filing gate.

### Explicitly excluded reachable branches

`sow new --edit` invokes EDITOR/VISUAL or vi
(`authoring/cli.go:150`). `sow draft` enters model/draft handling.
`doctor --changed` invokes Git three times (`cli.go:596`) using ambient
configuration/environment. Top-level `doctor --codex` selects runtime
diagnostics rather than authoring. Omitting either repository flag may invoke
`git config --get remote.origin.url` (`sow.go:251`).
The `--spec` input expands the accepted shape and introduces a separate
unbounded JSON/file reader; it is unnecessary for this admission.

No omitted branch is implicitly admitted. Also excluded are arbitrary extra
flags, flag-first legacy selectors, editor/interactive modes, minting,
intake/model operations, board/index generation, corpus-wide integrity mode,
hooks, claim execution, MCP, relay, daemon, fleet, CI authority changes and PATH
or alias installation. This is command authorization, not a claim that the
general executable has lost its other capabilities.

## Residual limits and the required trust boundary

1. **The writer is not a hostile-filesystem capability boundary.**
   `ContainedPath:119` checks containment and existing symlinks by pathname.
   `withLock:443` opens the lock without a held root directory capability;
   `writeAtomic:462` later reopens paths. An adversarial ancestor exchange can
   race those checks. An intervening uncoordinated edit after the expected-byte
   comparison can also be lost by replacement. This admission requires the
   Principal to be the sole writer of the report, lock and ancestor directories
   during each act, with stable owned regular paths. It does not certify
   hostile same-UID concurrency or the stronger cutover custody contract.

2. **Read scope is larger than one report.**
   Creation scans the corpus to allocate an ordinal and resolve stream identity.
   Canonical lint loads all markdown below the root, excluding `.git` and
   symlink entries in its normal walk. `AllocateN` can nevertheless follow a
   markdown leaf symlink in the selected chain, and explicit doctor inputs are
   opened directly. Special files named as markdown can block reads. Preflight
   the admitted body/report as regular, non-symlink files and the scanned corpus
   as owned regular markdown under stable directories. Reads are not size- or
   time-bounded in this implementation; use the existing reviewed corpus and a
   bounded reviewed body, not adversarial or arbitrary filesystem input.

3. **Explicit root is not a target sandbox.**
   Doctor does not require the given file to lie below root. Set reads its input
   before the write containment check. Canonical commit lint resolves symlinks
   and may replace the supplied root with the target's discovered canonical
   corpus (`command.go:271–310`). Therefore prevalidate the exact absolute
   target under the owned chain and require its canonical marker/root to be the
   owned worktree. Do not admit arbitrary file arguments.

4. **New and set have different replay behavior.**
   New uses an exclusive hard link and will not overwrite an existing
   destination, but another invocation allocates another ordinal; it is not a
   request-idempotent operation. An interruption or fsync/output failure can
   occur after publication. Inspect the owned chain and bytes before any retry.
   Set uses fsynced temporary bytes plus rename and preserves the body/mode,
   but relies on the sole-writer condition above. Lock acquisition can wait
   indefinitely; do not remove a contended lock or signal another writer.

5. **Canonical revision is an actual input.**
   Authoring validates schema17. The owned corpus's current DOC-DATE header and
   inspected teaching headers also declare Rev17. The prose includes later
   doctrine additions, but this review does not invent a header migration.
   Reassess admission when canonical schema changes; do not suppress canonical
   lint findings to keep the reporting path green.

These are conditions for a controlled Principal-owned reporting operation.
They are not claims of general parser sandboxing or forced confinement by this
binary.

## Proposed finite invocation and acceptance

The Principal should record adoption of this exact command/path/digest scope
before executing it. One reporting transaction comprises the following:

1. Recheck the binary identity, owned worktree identity and stable path types.
   Record the existing chain tail and pre-operation tracked/untracked state.
   Review the body bytes in a bounded regular private input file; record its
   digest. The initial scope permits one new `runtime-go-only` report and
   `supersedes` assignment to its observed predecessor.
2. Invoke the exact private executable by absolute path with an explicit argv
   and a sanitized process-only environment. Set `PATH=` (empty), HOME to the
   existing private controller directory, `LC_ALL=C`, and `TZ=UTC`; carry no
   Git, model, editor, credential or ZEO-root environment defaults. The only
   reads outside the corpus are the reviewed body, executable/runtime platform
   necessities and explicitly approved evidence output location.
3. Use the following argv forms, from the owned worktree. `BIN` is the exact
   executable above; `ORG` is the exact owned worktree; `BODY` and the
   returned `NEW` must already satisfy the checked path conditions:

```text
BIN sow new zero-employee runtime-go-only --root ORG
  --title REVIEWED_TITLE --status FINDING --lifecycle RECON
  --requested-by REVIEWED_OPERATOR_DIRECTIVE
  --sow-repo rodriveracom/org-zeroemployeeorg
  --work-repo rodriveracom/zero-employee
  --body-from BODY --json

BIN sow set NEW supersedes PREDECESSOR_N --root ORG --json
BIN sow doctor NEW --root ORG --json
BIN lint --commit-check --root ORG NEW --json
```

These are argv templates, not shell-evaluated report content. Each variable is
one argument; do not splice a SOW's prose into shell syntax. New returns its
allocated relative path: validate that exact result under
`projects/zero-employee/sow/runtime-go-only/`, then form the absolute `NEW`.
No explicit ordinal override, arbitrary set key, extra mode or legacy selector
is included in this initial finite scope.

4. Capture complete stdout/stderr and exit statuses. Require a single created
   path with the expected project/stream/schema, a successful set, doctor
   reporting that exact file as SOW/PASS, and canonical lint reporting that
   exact target as PASS with zero failed/cannot-grade/skipped targets and no
   governance ERROR. Exit zero alone is insufficient because lint can SKIP.
   Inspect the resulting body and metadata, full diff and allowed write set.
   Expected auxiliary writes are only `.zeo/authoring.lock`, temporary siblings
   during publication, and the new report. No generated indexes or Git mutation
   should appear.
5. File/commit the reviewed new report through the separately authorized org
   reporting procedure. This admission grants no commit, push or hook bypass
   by the candidate command itself. A failed grade, unexpected path/effect,
   content race or ambiguous publication stops this finite transaction for
   source/state diagnosis; do not silently switch implementations.

This can remove the Principal's Python dependency for the reporting transaction
without changing the installed runtime. Repeated future use requires the same
named scope and invariant checks, not a general host-execution exemption.

## Test coverage supporting the decision

The fb92 full-gate receipt covers source tests including:

| Contract | Tests at fb92 |
| --- | --- |
| New path/ordinal and no overwrite | `TestCreateIdentityAndCollision`, `TestCreateConcurrentUniqueOrdinals`, `TestExplicitCollisionPreservesOriginal` |
| Static path/symlink refusal and invalid schema | `TestCanonicalPathRefusals`, `TestSameRootSymlinkAliasRefused`, `TestInvalidCandidateHasNoDestination` |
| Set preserves body and file permissions; stale-input refusal | `TestMutationPreservesBodyExactly`, `TestMutationRefusalLeavesBytesAndListIdempotency`, `TestExpectedBytesRefusal` |
| CLI authoring/format and doctor metadata | `TestCLISOWNewJSONAndIntakeMission`, `TestSOWSchemaWorkingFieldsAndYAMLSpecials`, `TestGreenfieldIdentityIsExplicitlyUnconfigured` |
| Canonical roots/relations and schema errors | `TestCommitCheckRejectsOutsideAndMixedCanonicalCorpora`, `TestCLICommitBatchDeduplicatesAndPreservesSingleFileSemantics`, `TestSOWCommitRulesAndEra` |
| Independent parser/grade outcomes | `TestFrozenLegacyLintReference`: 266 frozen-reference reports, with only the three explicitly approved malformed-metadata refusal corrections |

Those tests do not prove hostile ancestor-race immunity, every possible source
file type, arbitrary concurrent mutation or this exact four-command Darwin
reporting transaction. There is no dedicated fb92 subprocess-canary assertion
that doctor leaves malicious `check:` text inert; that conclusion comes from
the fully traced non-executing call graph and is limited to the admitted forms.

The later hook qualification request
`c0045f2369a113fa94e5f9219d56ed4cc58728b480b3db4a1c70a9592a7d59a9`,
source `a454198e837535016ea265dd3cf8cd11b133cd99`, is separate evidence for
29 hook probes plus two controls. It neither grants reporting authority nor
retroactively extends fb92's full-gate source. No later MCP/native fixes are
silently included in this admission.
