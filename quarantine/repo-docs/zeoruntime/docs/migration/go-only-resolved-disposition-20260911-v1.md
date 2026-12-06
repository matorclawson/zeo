**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Resolved Go implementation, invariant and caller disposition

This ledger replaces the stale implementation-destination status in the
[original source inventory](go-only-source-inventory-20260911.md) at integration
`09a1eccc70cf7370730fcba028fd0cc436ecbea3`. It preserves that inventory and
its original memberships. It does **not** close G01 behavioral acceptance or
declare active Python retired. Doctrine: CLAUDE.md Rev 18.

The [neutral ledger](go-only-resolved-disposition-20260911-v1.json) is the
path-level record. Every original source path has its frozen blob identity,
family owner, explicit disposition and current/simulation presence. Every
original test declaration has its source line and family obligation. Every
family names concrete Go or Swift destinations, APIs, retained invariants and
named Go test witnesses. Every consumer has an explicit successor path/family
and disposition.

## Scope and accounting

| Inventory view | Count | Meaning |
| --- | ---: | --- |
| Original Python files | 190 | 39 package modules, 120 test/support files, 22 scripts, nine app helpers |
| Test/support files within those 190 | 120 | 1,272 lexical `test_` declarations; parameter expansion is not counted |
| Disguised executable programs | 3 | Historical window experiments ending in `.py.txt` |
| Original consumer view | 108 | Overlaps source and disguised-program views; not 108 additional programs |
| Scaffold resources | 27 | Each old resource has an explicit embedded Go resource/blob mapping |
| Resolved families | 39 | Original 33 plus six concrete cross-cutting caller owners |
| Distinct Go test witnesses mapped | 474 | Source declarations, not an execution or parity count |

Baseline:
`a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`.
All 190 Python files and three disguised programs remain present at the
integration pin. All 193 are absent in qualified removal simulation
`fb92ed06b3a97c4c62053cb646e14a6251652ad9`. That simulation's broader manifest
has 262 paths; it is not an archive-transfer or live-retirement receipt.

The original 120 test files were read as Git data. Neutral declaration extraction
covers all of them. Actual assertions were sampled for the retained packaging,
adapter isolation, hook installation, trunk guard, and warning/escalation
contracts. This is complete path accounting with a concrete invariant index,
not an assertion that every legacy assertion has been individually audited or
translated. Findings are requirements still owed, not accepted omissions.

## Status meanings

- **SOURCE_IMPLEMENTED:** a concrete replacement owner exists at the integration
  pin. The named implementation and invariant responsibility replace a vague
  `IN_PROGRESS` row. This does not certify every edge case.
- **ISOLATED_PROVED:** only the named receipt, source and observed scope passed.
  A matching source/test blob gives provenance context, not equivalence of the
  entire program or evidence that an optional test ran.
- **INSTALLED_PENDING:** actual installed runtime, bridge, native worker or app
  acceptance has not been established by this ledger.
- **Format obsolete:** Python import namespaces, wheel/sdist containers and
  `py.typed` metadata retire with the implementation language. Their user-facing
  contracts, such as aliases, embedded resources and dependency-free invocation,
  remain required in the successor.
- **Test invariants retained:** the requirement is assigned to a concrete family.
  A family-level mapping is not itself a completed per-case coverage proof.

The JSON separates original source membership, legacy test declarations, Go test
witnesses, consumer membership and embedded resources. Shared witness references
are intentional; do not add the per-family witness counts.

## Concrete replacement ownership

All rows are SOURCE_IMPLEMENTED within the definition above. Invariants and
individual test names are in the neutral ledger; the table is its navigation
index. Runtime and app rows remain INSTALLED_PENDING.

| Family | Concrete owner paths | Witness references | Remaining qualification |
| --- | --- | ---: | --- |
| CLI | `cmd/zeo/migrated.go`, `internal/legacyquery/command.go` | 9 | Receipt scope applies |
| PARSE | `internal/corpus/frontmatter.go` | 44 | Receipt scope applies |
| GRADE | `internal/corpus/lint.go`, `internal/corpus/relations.go` (+1 in ledger) | 44 | Receipt scope applies |
| VIEW | `internal/corpus/views.go`, `internal/corpus/relations.go` (+2 in ledger) | 44 | Receipt scope applies |
| ANALYTICS | `internal/corpus/analytics.go`, `internal/corpus/cost.go` | 53 | Receipt scope applies |
| MUTATE | `internal/corpusmutation/promote.go`, `internal/corpusmutation/project.go` (+2 in ledger) | 22 | Receipt scope applies |
| MODEL | `internal/corpusmutation/migrate.go` | 19 | Receipt scope applies |
| ORIENT | `internal/orientation/orientation.go`, `internal/orientation/render.go` (+3 in ledger) | 16 | Receipt scope applies |
| AUTHOR | `internal/authoring/sow.go`, `internal/authoring/draft.go` (+2 in ledger) | 33 | Receipt scope applies |
| INTAKE | `internal/authoring/intake.go`, `internal/authoring/cli.go` | 33 | Receipt scope applies |
| SCAFFOLD | `internal/authoring/scaffold.go`, `internal/authoring/templates` | 33 | Receipt scope applies |
| RECEIPT | `internal/tooling/receipt.go` | 8 | Receipt scope applies |
| DISPATCH | `internal/tooling/dispatch.go` | 11 | Receipt scope applies |
| ENVELOPE | `internal/tooling/envelope.go` | 16 | Receipt scope applies |
| COST | `internal/tooling/cost.go`, `internal/tooling/tokenizer.go` (+1 in ledger) | 10 | Receipt scope applies |
| OLLAMA | `internal/tooling/ollama.go` | 58 | Receipt scope applies |
| SEAT | `internal/tooling/seats.go`, `internal/tooling/poll.go` (+2 in ledger) | 11 | Receipt scope applies |
| GIT | `internal/tooling/git_session.go`, `internal/tooling/lock_unix.go` (+1 in ledger) | 8 | Receipt scope applies |
| SESSION | `internal/sessiontools/session.go`, `internal/sessiontools/provisioning.go` (+1 in ledger) | 18 | Receipt scope applies |
| HOOK | `internal/sessiontools/hooks.go`, `internal/nativecourier/guard.go` | 23 | G01-F1, G01-F2 |
| RELAY | `internal/relay/store.go`, `internal/relay/schema.go` (+3 in ledger) | 31 | Receipt scope applies |
| RELAYVIEW | `internal/relay/read_view.go` | 11 | Receipt scope applies |
| CODEX | `internal/tooling/codex.go`, `cmd/zeo/tooling_runtime.go` | 8 | Receipt scope applies |
| WORKSPACE | `internal/workspacetools/workspace.go`, `internal/workspacetools/command.go` (+1 in ledger) | 10 | Receipt scope applies |
| MCP | `internal/mcp/server.go`, `cmd/zeo/mcp.go` | 10 | Newest protocol tests require later source receipt |
| REPO | `internal/repositorycheck/git.go`, `internal/repositorycheck/registry.go` (+2 in ledger) | 6 | Receipt scope applies |
| TRANSACTION | `internal/repositorycheck/app_v0_transaction.go` | 3 | Receipt scope applies |
| DIST | `internal/repositorycheck/python.go`, `internal/repositorycheck/command.go` (+3 in ledger) | 14 | Receipt scope applies |
| CUTOVER | `internal/runtimecutover/plan.go`, `internal/runtimecutover/process.go` (+5 in ledger) | 30 | G01-H1 |
| APP | `cmd/zeo-app-support/main.go`, `cmd/zeo-app-support/window.go` (+4 in ledger) | 2 | Native and receiving-host proof pending |
| ORACLE | `internal/migrate`, `testdata/python-corpus-sanitized` (+2 in ledger) | 79 | Receipt scope applies |
| FIXTURE | `internal/repositorycheck/host_safety.go`, `internal/tooling/io.go` (+1 in ledger) | 3 | Receipt scope applies |
| PACKAGE | `cmd/zeo/main.go`, `cmd/zeo/migrated.go` (+2 in ledger) | 0 | Packaging format deliberately replaced |
| BOOTSTRAP | `internal/bootstraptools`, `internal/guestcleanup` (+3 in ledger) | 51 | Receipt scope applies |
| BRIDGEOPS | `ops/bridge-watch-supervisor/pin-zeo-executables-v5.sh`, `ops/bridge-watch-supervisor/bridgewatch-install-v3.sh` (+2 in ledger) | 24 | Receipt scope applies |
| NATIVE | `internal/nativeci`, `internal/nativecontroller` (+2 in ledger) | 31 | G01-H2 |
| CONSOLE | `cmd/zeo/terminal_tool.go`, `internal/service/project_relay.go` (+1 in ledger) | 3 | Receipt scope applies |
| DOCS | `docs/getting-started.md`, `docs/operator-runtime-operations-v7.md` (+1 in ledger) | 0 | No product-effect proof claimed |
| HISTORY | `testdata/python-corpus-sanitized`, `docs/decisions` | 0 | No product-effect proof claimed |

The former app-transaction `IN_PROGRESS` row now resolves to
`internal/repositorycheck/app_v0_transaction.go` and its test file. Its retained
contract includes bounded strict JSON, exact keys, schema version, absolute
paths and recursive credential-key refusal. The old scanner/distribution,
bootstrap, embedded retirement, guard and app callers likewise have concrete
Go/Swift owners in the consumer records.

Two ops uninstall-harness references are specifically **inert historical
comments** in shell fixtures. They are not executable Python programs and
remain as native shell fixtures. The three `.py.txt` programs have the opposite
disposition: their suffix does not excuse executable content.

Historical transition and window generations are superseded by the latest
retained contracts, with originals awaiting archive custody. Oracle generators
also await archive custody; their independently produced neutral expected data
remain active fixtures. Current receipts must never be substituted into those
historical expected files.

## Observed receipts and limits

The JSON records exact request, plan, source and full-log hashes. Receipt
identity fields and log hashes were read back during this review chain;
the full R1 log was examined. This ledger references the Principal's controller
qualification evidence; it does not claim a new independent key verification.

| ID | Request prefix | Source prefix | Observed scope |
| --- | --- | --- | --- |
| R1 | `326cb72a11be` | `fb92ed06b3a9` | Full `make verify` in Python-free Linux arm64 removal simulation; 56 packages, six without tests, 42 advisories |
| R2 | `1ae92bdd1553` | `108e8c10b99f` | Earlier complete Go suite |
| R3 | `a9efacffddc8` | `108e8c10b99f` | 32 checks, four runtime archives, empty Linux root at UID65532; aliases and bounded runtime command smoke |
| R4 | `1463f0d5de74` | `85d6bc0cc3c0` | Actual five-step tmux/Go CLI replacement proof; actual injected managed root, same bytes, survivor kernel identity |
| R5 | `8da17f0bc1b3` | `77ca47dc367c` | Frozen-baseline capture: 266 lint reports and 155 tooling cases; mandatory Go comparison passed in R1 |

R1 image:
`sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a`.
R1 is an earlier source than this ledger's integration pin. Current destination
and test blobs are compared with R1 in the JSON; changed files require a later
receipt. In particular, new MCP acceptance/negotiation tests are not retroactively
qualified by R1.

R3 had no shell, interpreter, package manager or source tree in its execution
root. Its daemon-service result was explicitly NOT_QUALIFIED without procfs.
R4 is an isolated synthetic project, not the operating writer cutover. Native
opt-in tests are not assumed to run during R1. R5 proves only its named cases:
the three approved refusal differences are duplicate metadata keys, nested
duplicate keys and unterminated frontmatter; no broader mismatch is accepted.

## Findings that remain owed

**G01-F1 — 23 trunk-guard and settings behavior probes lack a Go successor test.**
The original `tests/test_trunk_guard_hook.py` exercises the installed shell
template against temporary Git repositories: accepted trunk merges/pushes,
branch switches, rebase continuations, foreign repository handling, forbidden
force/deletion/rebase paths, script-location repository identity, and the
settings-based stash deny contract. Go
`TestInitAndBridgeIdempotent` checks hook presence/executable mode; that is not
these behaviors. The source implementation remains in
`internal/authoring/templates/claude-hooks/check-trunk-guard.sh` and
`claude-settings.json`. Port all 23 probes by invoking the actual installed
template from isolated Go tests, preserving JSON allow/deny outcomes. The JSON
contains every original test name and line.

**G01-F2 — six uncited-governance warning/escalation probes lack Go coverage.**
Original `tests/test_hooks_install.py` lines 641–718 cover settings, CLAUDE.md,
tool-hook and mixed staged paths, third-commit escalation, and per-session
counter isolation. Go `Hooks.PreToolUse` and `bumpWarning` retain this logic;
the current tests do not exercise those warning/counter cases. Add otherwise
admissible inputs so current required-trailer enforcement remains intact.
Assert warning-only behavior before the third event, escalation at the third,
and no count carryover into another session.

**G01-H1 — CI protection mutation is safely refused, not operationally complete.**
The Go CI transition helper explicitly refuses apply/rollback without qualified
provider-side conditional mutation. This is a necessary refusal boundary,
not permission to omit the original cutover objective. Preparation and signed
local approval remain implemented. Provider qualification or an explicit
Principal disposition is still required.

**G01-H2 — native source and installed qualification are separate.**
The protected transport deadline-arbitration and process-census findings remain
bound to this integration pin. Worker corrections `aff5cdb` and `d292323`
were reported afterward and must receive their own integration/source receipt.
No native kernel credential, guest cleanup, launchd, Accessibility or app
receiving-host outcome is inferred from Linux tests.

## Archive and deployment holds

The archive repository is intended to be
`rodriveracom/zero-employee-python-archive`. Read-only custody, access and
12 distinct value-provenance questions remain pending in the Principal's
archive work. This ledger neither transfers nor sanitizes history.

The v6 bridge plist is a candidate that installation refuses until separately
reviewed and bound. Actual old-writer stop/new-writer bind, queue-custody
recovery, protected native transport qualification, signed/notarized
receiving-host app checks and G20 staffing/runtime outcomes remain separate
gates. The [acceptance gap review](go-only-acceptance-gap-review-20260911-v1.md)
retains the gate-by-gate context.

Static ledger validation checks exact baseline blobs, complete inventory
membership, existing destination paths, test-witness references and all counts.
No host candidate execution, Python execution, signing, deployment, push or
archive mutation was performed for this ledger.
