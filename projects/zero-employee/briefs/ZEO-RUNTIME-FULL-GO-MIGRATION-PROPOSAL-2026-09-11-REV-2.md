**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** DRAFT — Operator-directed destination; implementation proposal for elders review

# Complete Go migration and Python retirement for zero-employee — Rev 2

**Revision delta:** retains the complete Rev1 proposal and adds the review disposition in section12. Rev2 supersedes Rev1 as the current single-file review packet. The acceptance contract now comprises **G01–G21**: the original18 cases plus required-hook refusal, received-binary distribution and archive-history review. The Operator's language destination is unchanged. Review PR: [#687](https://github.com/rodriveracom/org-zeroemployeeorg/pull/687); elders issue: [#688](https://github.com/rodriveracom/org-zeroemployeeorg/issues/688).

## 1. Directive and review request

The Operator directs full migration of zero-employee's runtime and tooling to Go, motivated by deployable binaries and simpler operation. No Python code is to remain in the active product repository. Retired Python moves to a separate archived repository. The zeo-app implementation remains Swift.

This supersedes the optional-Python-tooling recommendation in `ZEO-RUNTIME-LANGUAGE-ARCHITECTURE-2026-09-11-REV-2.md`. That recommendation and the independent reviews remain historical evidence; they are not exceptions to this directive. The language destination is decided. Elders are asked to challenge completeness, sequencing, compatibility, deployment, archive safety and the acceptance contract. A language objection must identify a concrete required capability and evidence of disproportionate cost or an unavailable replacement; it must not silently reduce the directive.

This is an implementation proposal and architectural review, not a migration completion report. No Python implementation was removed, no replacement was qualified and no archive repository was created during this assessment. The new org PR and review issue publish this proposal. Existing staffing work remains in [org PR686](https://github.com/rodriveracom/org-zeroemployeeorg/pull/686), [issue684](https://github.com/rodriveracom/org-zeroemployeeorg/issues/684) and [product PR111](https://github.com/rodriveracom/zero-employee/pull/111).

The document is self-contained for design review: it includes the current boundary, source evidence, alternatives considered, proposed ownership, sequence, acceptance cases and review questions. Source claims are attributed observations at the pinned heads below; reviewers without private source access must not treat the prose as their independent code verification.

## 2. Scope and exact meaning of no Python

The active product repository is `rodriveracom/zero-employee`. This org repository holds governance and review records; unrelated projects such as Sovereign Agent are outside this migration. Any external org helper that is a required dependency of the product's install, build, verification or ordinary operation must have its consumer migrated to the Go tool. The proposal does not authorize an unrelated wholesale rewrite of the org repository.

At completion, the active product branch and every distributed runtime/app release contain:

* No Python implementation, tests, helper scripts, Python notebooks, extensionless Python programs, Python code embedded in shell/workflow/configuration/documentation files, vendored Python packages, wheels, bytecode, virtual environments or executable Python hidden in archives or generated resources.
* No required Python interpreter, Python package manager, Python package installation, Python subprocess delegation, or reference to an archive checkout as a runtime/build/test dependency.
* No retained Python under a compatibility, tools, legacy or test directory; no optional-Python exception inside this repository. Historical code examples are moved to the archive and replaced with links or language-neutral explanation when still needed.
* Go implementations and tests for all retained non-Swift behavior. The app stays Swift. Python helpers under `app/` are migrated to Go or appropriate Swift test/build support in coordination with the app owner; this does not commission a Swift UI rewrite or change app behavior.

Ordinary shell launchers for platform tooling, configuration, JSON/YAML fixtures, prose mentioning Python history, and existing required native dependencies are not Python code. They cannot conceal a second runtime implementation. The gate examines content and execution as well as extensions.

This means no Python in the active tree or shipped artifacts. Existing Git history is preserved; rewriting historical commits to erase all historical Python is not requested and would damage evidence and open work. The archive supplies the explicitly frozen historical home. The acceptance receipt states this distinction, rather than claiming Git's historical object database contains no Python.

## 3. Current state and evidence

Source assessed: product integration head `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`. Published PR111 is `a0276e140b2000fce56f9f4e5765e216848d8567`; later local integration is not covered by that PR's signed receipt. Org PR686 was observed open at `f76e77e269ce567addaec242e0b28d108ec7d462`. These are observations from2026-09-11 and must be refreshed at implementation/release.

| Observed source | Finding and implication |
| --- | --- |
| `projects/zeo-runtime.toml:7` | Declares both Go and Python as primary languages. The existing project definition has not retired Python. |
| `Makefile:130,133` | Project validation invokes a Python script; runtime verification includes both Python and Go. Python tests were testing active code. |
| `cmd/zeo/bridge_relay_messages.go:73,81` | Go invokes a pinned executable for relay operations through a subprocess. |
| `cmd/zeo/bridge_relay_authority.go:132,191` | That executable is explicitly the Python CLI, used for current authority/instance resolution. |
| `internal/service/project_relay.go:20,65,96` and `src/zero_employee/schemas/relay.py:10,26` | Go maintains compatible relay rows while Python owns registry models and behavior. This is an evolving cross-language contract, not two complete interchangeable products. |
| `src/zero_employee/mcp_server.py:1` | Current MCP implementation is a small custom stdio JSON-RPC wrapper over Python operations. Replacing transport alone would leave its tools unported. |
| `pyproject.toml` | Runtime dependencies are Pydantic, PyYAML, tiktoken and Typer. No Python model-training framework is declared. |
| `src/zero_employee/ollama_client.py:17` | Inspected AI client uses HTTP JSON and a CLI fallback, not in-process model training. |
| `src/zero_employee/cost.py:183,197` | Local tokenizer is an explicitly labelled proxy with a fallback. Its numerical behavior still needs a reviewed disposition. |
| `src/zero_employee/schemas/execution_receipt.py:100` | Canonical receipt serialization has specific key ordering, indentation and Unicode behavior; hashed records may require byte preservation. |
| `internal/migrate/inspect.go:311` | Existing migration support expressly covers overlapping corpus interpretation, not Python CLI behavioral equivalence. |
| `.github/workflows/ci.yml`, `publish.yml`, `zeo.yml`; `scripts/`; `ops/bridge-watch-supervisor/` | Build, release, verification and operational support still install or invoke Python. Interpreter-free deployment requires migrating these consumers too. |
| `app/ZEOPlayground/Assets/ZEOInstallerDMG.py` and eight `test-operator-window-*.py` files | Python exists inside app support despite the app itself being Swift. These are included in cleanup and app-owner coordination. |

Tracked file inventory at the integration head: **39 Python source files, 120 Python test files, 22 Python scripts and 9 Python app-support files:190 total**. This is a lower-bound inventory of Python-bearing artifacts, not a coverage count: embedded and extensionless programs require separate classification. Seven inspected source files alone contain17,416 lines including comments. The migration is substantial behavior-preservation work, not deletion of a dormant directory.

The recovered staffing record documents two installed Python distributions with the same package version but different reader capabilities. PR111 added a compatible Python reader to address a real defect. Such tests remain useful as migration evidence; they must not remain active Python source at the final gate.

## 4. Architectural conclusion

One Go production runtime fits the existing service, persistence, lifecycle and execution code. Consolidation removes the requirement to install, pin, diagnose and release a second interpreter-based implementation for core runtime operations. It can reduce schema duplication and subprocess failure paths when the implementation actually shares domain operations. No measured latency improvement or migration duration is asserted here.

The strongest argument for retaining Python was its concise document tooling and accumulated tested validation behavior. The Operator has chosen binary distribution and uniform maintenance over that convenience. The right response is to preserve the behavior during migration, not retain a permanent Python island.

No inspected capability compels Python as a permanent runtime dependency. Pydantic validation, YAML interpretation, token estimation, JSON-RPC and crash-safe coordination all have explicit migration work. Do not substitute the unsupported claim that Go automatically makes them correct. Go's ordinary JSON decoding does not reproduce all Pydantic policies, and same-language processes still require coordinated locking and versioned contracts.

The [official Go MCP SDK](https://go.sdk.modelcontextprotocol.io/) establishes Go support, not a mandatory new dependency or a parity certificate. Existing Go dependencies already include JSON Schema, YAML and TOML support. Evaluate reuse before adding packages. Tokenizer fidelity needs fixture-based evaluation; neither a faithful Go replacement nor impossibility has been established by this review. Retaining the current estimator's semantics or making an explicitly reviewed product change are the valid outcomes; silently returning coarser estimates is not migration.

## 5. Target design

The existing Go module remains the product module. Add well-bounded packages for migrated responsibilities; do not create a parallel Go implementation of the same authority inside each adapter.

* **Domain ownership:** one canonical owner and writer protocol for registry, authority, message attempts, receipts, work and reservations. Reuse the existing controller, stores and gates where their semantics match; matching package names are not proof of equivalent behavior.
* **Adapters:** product CLI, MCP and app-facing APIs invoke the same Go domain operations. Authority is revalidated at the required transaction/effect boundary. Online mutations must not bypass the owning service merely because a CLI can open its files.
* **Offline tools:** corpus validation, authoring, scaffolding and repository checks use Go libraries and compiled commands. Offline operations need not start a daemon. Preserve required command names, flags, output contracts and exit codes, including the historically referenced `sow-lint` alias through the same Go implementation.
* **Data/resources:** schemas, templates, rate tables and fixtures become language-neutral resources embedded in the binary or packaged with a verified manifest. No runtime import of a source checkout or fetch from the archived repository.
* **App:** Swift remains the implementation language and consumes the existing versioned runtime boundary. Packaging/test helpers become Go/Swift as appropriate; visual changes require their own scope and review.
* **Deployment:** a versioned `zeo` Go executable and any necessary companion Go tool are built from the same reviewed source. Release identity reports exact source/build version. Package resources deterministically. Installation, upgrades and service launch refer to explicit binaries, without Python, pip, uv or mutable source checkouts.

Platform acceptance covers the supported macOS deployment path and the Linux isolated worker path already used by this product. Pin the actual supported OS/architecture matrix from current release contracts before commissioning builds; do not invent Windows support or claim every feature runs on every OS. Inventory dynamic/native dependencies and prove clean-host installation. A Go build alone does not prove a self-contained deployment.

## 6. Execution sequence and ownership

Existing Master owns integration and assigns exclusive file/API scopes; existing Sparring owns independent review; Principal records scope and release decisions. Reuse the current staffing owners and preserve their local work. No duplicate controller, deciding seat or unreviewed live authority transition is implied by this proposal.

| Stage | Required output | Exit condition |
| --- | --- | --- |
| 0 — Inventory and freeze the reference | Exact source/installed-consumer manifests; every Python file, snippet, generated resource, command, import and operational caller classified; portable behavioral fixtures and an archive plan | Each retained behavior has one Go owner and a check; obsolete artifacts have an explicit retirement reason; installed compatibility drift is recorded, not used as the expected implementation |
| 1 — Domain contracts and shared state | Explicit schemas and presence rules, transaction/lock ownership, serialization requirements, supported legacy reads, CLI/MCP mappings | Independent review of both success and refusal semantics; no second live writer; no unexamined cross-process mutex substitution |
| 2 — Relay and authority migration | Go registry, authority, strict mutation and tolerant observational reads, delivery attempts, leases, replay, recovery and receipt operations; real adapters wired | Isolated parity and adversarial tests pass; every bridge operation works without Python; existing seats retain delivery and authority boundaries through rehearsed cutover |
| 3 — Remaining runtime and tools | Governance/authoring/scaffold/intake/session/workspace/cost and other retained behavior; Go CLI/MCP; test and operation tooling; migrated app-support helpers | Complete command/consumer matrix passes; no unsupported command disappears; exact numerical and historical record behavior is tested or a separately approved semantic change is named |
| 4 — Binary build, verification and release | Go-based checks, Makefile/project registry/hooks/workflows and installers; versioned artifacts, pinned resources and integrity metadata | Full required gate executes without Python in clean approved venues; actual packaged artifacts install and execute outside a development checkout |
| 5 — Cutover, archive and removal | Controlled switch of installed callers to qualified binaries; destination-verified private archive; deletion of retired Python and packaging; prevention gate enabled | All acceptance cases below pass at the final product SHA; archive remote is verified archived; no active-tree or artifact Python remains |

Stages can overlap for disjoint source work after their contract dependencies are settled. Makefile, release, hooks and project-registry changes have one integration owner. Existing Go staffing work continues through agreed interfaces, including scoped identity, authority checks, atomic admission and resource accounting. Preserve its69 SA acceptance definitions,13 MX definitions and16 scenarios; migration does not cancel the five actual operating days or substitute language cleanup for staffing completion.

No new permanent Python features are part of forward development. If a production incident requires a temporary legacy correction before its replacement is available, record it explicitly, preserve it in the reference/archive, and migrate the behavior in the same programme; it is not a permanent scope exception.

## 7. Verification and cutover mechanics

Run candidate builds and tests through the existing approved isolated Linux/native venues and retain source-bound logs and receipts. Keep RULING437's separation of candidate validation and trusted publication. New plans must bind the new full gate rather than reusing receipts for an earlier SHA or silently omitting the retired Python checks' behavior. Static host inspection is not runtime qualification.

Parity uses independent expected results and immutable fixtures. The frozen Python implementation may run in a separate isolated reference checkout while Go is developed. At final removal, executable Python references and historical test code live only in the archive; language-neutral fixtures and Go/Swift regression tests remain active. Differential agreement alone is insufficient where the reference has a known bug: the specified invariant and an independent regression test decide correctness.

Compare read-only snapshots or isolated state copies. Never let old and new implementations independently mutate a live corpus to demonstrate overlap. Preserve one active writer per responsibility. Rehearse installation and takeover while old processes are present; fence or stop obsolete writers using mechanisms they actually obey. A new marker cannot control an old binary that never reads it. Prove authority freshness and delivery continuity after the switch, including interrupted and repeated cutovers.

Rollback is a compatibility decision, not simply reinstalling an old executable. Before the point at which new writes cannot be read safely by the old runtime, specify the permitted rollback, migration journal and reconciliation path. After that point, use a reviewed forward recovery or restore only under a protocol that prevents duplicate effects and loss of accepted work. An archived old binary is not automatically a safe rollback.

## 8. Archive contract

Proposed destination: **`rodriveracom/zero-employee-python-archive`**, private and marked archived after verification. It is a historical repository, not a submodule, package dependency or new development product.

1. Pin the source commits/refs, retired-path inventory, file bytes/modes and required reproduction resources. Include predecessor additions and relevant unmerged migration work, especially PR111's relay reader; do not archive only an older main tree. Preserve uncommitted predecessor material separately until its owner has reconciled it.
2. Preserve the retired implementation and its history. Use Git-native history preservation and a source-ref/content manifest; if a filtered history is proposed, include original-to-archive commit mapping and a verified Git bundle retaining the original reconstruction source. No Python-only migration utility becomes a final product dependency. Exact export strategy is reviewed before execution.
3. Retain tests, dependency locks, old package/release metadata and instructions sufficient to understand/reproduce the historical implementation. Include needed historical Go/Swift context only as frozen evidence, clearly distinct from active development; document the archive's contents and provenance.
4. Transfer privately, then independently fetch/clone the destination and compare objects, refs, content hashes and counts against the source manifest. Inspect permissions and archive visibility. Do not copy runtime secrets, credential stores or untracked host state. Review committed-history content before transfer; never silently rewrite history to hide a finding.
5. Verify retrieval and reproduction prerequisites, then set the repository's archived state and read that state back from GitHub. Save the destination URL, immutable reference, manifest digest and verification receipt in the active repository's migration documentation.
6. Only after these proofs and replacement acceptance remove Python from the active branch. Preserve source Git history. The active README points to the archive as historical, with no install or development instruction leading back to Python.

The repository must not be marked archived before required transfer/corrections finish. The final state is archived and read-only; temporarily staging archive content does not discharge this requirement.

## 9. Acceptance cases

These are required future proofs, not tests claimed to have passed. Proposed check/target names below are implementation outputs, not existing commands.

| ID | Observable completion condition |
| --- | --- |
| G01 | Every inventoried Python behavior/artifact has a Go/Swift replacement or an explicitly accepted obsolete-artifact disposition; no unclassified item remains. Optional-tooling retention is not a valid disposition. |
| G02 | Final tracked-tree scan reports zero Python source, notebooks/code cells, snippets, shebangs, bytecode, vendored packages or executable payloads, including files with misleading extensions. |
| G03 | A Go-written prevention gate rejects controlled insertions of a `.py` file, extensionless Python, an inline interpreter/heredoc call, a Python workflow install, and a packaged Python payload. It permits historical prose and inert data without weakening code detection. Remove the controls after proving detection. |
| G04 | All runtime release archives and app-support artifacts pass the same content/dependency inspection; generated artifacts cannot reintroduce code absent from the source tree. |
| G05 | In a clean environment without a Python interpreter/package manager/source checkout, the installed binary reports its build identity, starts the supported service and executes representative end-to-end operations. No network retrieval of Python occurs. |
| G06 | The full required gate, project registry, hooks, release construction and test harnesses execute using Go/Swift and declared platform tools. No command is replaced with a no-op or a vacuous empty test collection. |
| G07 | Legacy CLI and `sow-lint` entry points, flags, exit statuses and machine-consumed output remain available or have an explicitly reviewed and deployed caller migration. MCP negotiation/tool schemas, errors and tool execution are verified through real clients. |
| G08 | Governance documents across supported historical schema eras produce the specified validation results. Missing/null/zero, unknown fields, enum handling, duplicate keys, time precision and canonical receipt bytes are covered. |
| G09 | Empty queues, duplicate submissions, unknown/new roles, malformed records and per-row read degradation produce correct results; unknown data never becomes authority, and one unrelated bad row does not silently erase a valid inbox. |
| G10 | Cross-org/project collisions, stale actors, changed bindings, expired/reclaimed leases and denied authority refuse without unauthorized writes or budget consumption. Positive controls succeed once. |
| G11 | Process death at publication/acknowledgment boundaries, concurrent writers and repeated recovery preserve durable state and effect idempotency. Go process-local locks are not counted as proof of cross-process exclusion. |
| G12 | Every active bridge/relay caller reaches Go; live installed executable paths and version identities match qualified artifacts. Old installed Python consumers are explicitly retired or migrated; source removal alone does not count. |
| G13 | Rehearsed cutover preserves each existing seat's identity, inbox, message receipt and required coordination; interrupted/repeated cutover and unsupported rollback are handled explicitly. |
| G14 | Token/cost behavior and resource estimates retain provenance and specified numeric results, or have a separately accepted numerical-contract revision with downstream tests. |
| G15 | Packaged templates, rates, schema assets and scaffold outputs work outside the repository; missing or tampered resources are detected as specified. |
| G16 | Native app builds/tests and its runtime integration pass with migrated support tooling; Swift remains Swift and existing app behavior is preserved. Required perceptual checks remain with Operator eyes. |
| G17 | Independent archive destination verification matches the recorded source/ref/content manifest, required history is reconstructible, GitHub visibility is private and `isArchived` is true. |
| G18 | Final exact-SHA product gate and independent review pass; signed validation and publication receipts bind the actual final source/plan/artifacts. Deployment acceptance and remaining staffing acceptance are reported separately and honestly. |

The no-Python gate belongs in `make verify` and the release path. Introduce it with an explicit decreasing migration inventory if useful during implementation, but the final gate must have no Python exceptions. Static scans are necessary and insufficient; clean-environment execution catches hidden imports, shell-outs and installed dependencies. Keep source review of all remaining scripts/configuration to cover scanner blind spots.

## 10. Risks and decisions requested from elders

Please return findings with severity, the affected section/acceptance ID, concrete source or failure scenario, and the proposed correction. Distinguish blocking implementation defects from suggestions; no review approval should be inferred from silence.

1. Does the inventory/caller boundary cover every way Python can remain in the active tree, packaged app, build, deployment or routine autonomous operation?
2. Are registry/authority/receipt state ownership and cross-process transaction boundaries explicit enough to avoid merely translating the existing split into two Go implementations?
3. Which legacy parsing, tokenizer, receipt-byte and command contracts require additional fixtures or an explicit versioned migration?
4. Is the sequence compatible with continuing PR686 staffing work, existing owners, installed readers and the migration's own coordination channel?
5. Do the clean-host binary and release tests establish deployability on the actual supported platforms, including native-library/resource dependencies?
6. Does the archive preserve enough history and evidence without copying unrelated live state, and is destination verification strong enough before deletion?
7. Are cutover fencing, interruption recovery and the rollback point of no return sufficiently specified to prevent duplicate effects or lost work?
8. What would falsify the claimed benefit or expose a required Python-only capability? Provide concrete evidence; general language preference is already resolved by the Operator.

No schedule is invented from file counts. After the consumer inventory and contract review, Master supplies bounded implementation units and an estimate tied to their behavioral verification. File counts, existing tests and this proposal are not a completion percentage; the current baseline is the 190 tracked Python files plus the embedded-code and external-consumer inventory described above.

## 11. Review provenance and current status

The prior assessment was challenged by existing Master and Sparring. Their unchanged submissions and the Principal's corrections are preserved in `evidence/runtime-language-architecture-20260911/` and `ZEO-RUNTIME-LANGUAGE-ARCHITECTURE-2026-09-11-REV-2.md`. Valid cautions retained: tested validation behavior, coordination continuity, strict-authority/tolerant-read separation and optional-tooling migration cost. The latest Operator directive resolves that cost tradeoff in favor of complete Go migration.

Rejected unsupported arguments remain rejected: the current MCP wrapper does not depend on a Python reference SDK; Pydantic's strictness is explicitly configured rather than its universal default; no tokenizer impossibility or performance benchmark was established. Relevant primary references: [Go JSON semantics](https://pkg.go.dev/encoding/json), [Pydantic configuration](https://docs.pydantic.dev/latest/api/config/), [official Go MCP SDK](https://go.sdk.modelcontextprotocol.io/), [tiktoken source](https://github.com/openai/tiktoken).

**Current deliverable:** org proposal PR plus an elders-review issue linking the immutable proposal. **Not yet delivered:** Go migration, Python-free product tree, archived repository, deployable final binaries, or final runtime/app verification. Publishing this review packet grants none of those completion claims.

## 12. Incorporated local review and additional acceptance cases

Existing Master submitted `MASTER-PROPOSAL-OMISSIONS-REV-4.md`; existing Sparring submitted `SPARRING-REVIEW-FULL-GO-MIGRATION-PROPOSAL-2026-09-11.md`. Both reviewed Rev1 at digest `487c3ddfcfc823955358d929f5f576aa718abc8614c014ee5e7b99c6cd6eb473`. Their original submissions are retained unchanged in `evidence/runtime-language-architecture-20260911/`. This section is the Principal's disposition, not an invented independent approval of Rev2 or future implementation.

**Installed hooks and enforcement.** Add `.githooks/pre-commit`, `.githooks/pre-push`, installed Claude Code hooks, provider configuration and all consumers of `src/zero_employee/hooks_templates/` to the named inventory. The product pre-push runs the Python host-safety scanner as well as governance checks. The inspected `cc-pretooluse-git.sh` and `cc-stop.sh` try PATH, a general local bin directory and uv locations, then exit0 when no `zeo` is found. Those general locations can also hold a Go binary; they are not intrinsically Python paths. The fail-open-on-absence behavior is nevertheless real. Before retiring Python, install and verify the Go replacement and update every required hook's resolution to the qualified implementation. Required enforcement must refuse when its implementation is missing, incompatible or tampered with. Classify optional notification hooks separately and do not count their successful execution as authorization enforcement. Any change from the existing fail-open behavior is an explicit safety-contract correction requiring review, not silently called language parity.

**Received binary distribution.** The initial supported distribution is versioned release packages: a macOS Developer-ID-signed/notarized installer containing the Go runtime and manifest, and an integrity-verified Linux archive for the supported isolated-worker architecture. Pin paths, service installation, upgrade behavior, uninstall ownership and required platform resources with existing release owners. macOS signing identity, designated requirement, required entitlements, hardened-runtime configuration and notarization/stapling apply to the actual distribution container and components under Apple's rules; do not invent broad new entitlements. The install test must obtain the published artifact on a separate clean approved recipient and preserve applicable quarantine/Gatekeeper checks. It must not disable checks, strip quarantine to get a pass, or rebuild from source as a substitute for testing distribution. Linux acceptance likewise extracts the received archive, verifies its integrity and runs without a source checkout or Python. This proposal does not authorize access to signing credentials or production installation during design review.

Sparring's claim that no Go binary signing infrastructure exists is incorrect: the source contains `scripts/sign-zeo-binary-v1.sh` through `-v4.sh`, and v4 explicitly signs the Go executable with Developer ID while checking provenance and the certificate chain. Its presence does not prove current notarized distribution acceptance; reuse and qualify the existing path rather than commissioning a duplicate from a false absence. Apple documents the distribution requirements in [Developer ID signing](https://developer.apple.com/developer-id/) and [notarization](https://developer.apple.com/documentation/security/notarizing-macos-software-before-distribution). No signing or notarization was performed for this review.

**Live state and historical semantics.** Stages0/2/5 explicitly inventory and carry forward the actual configured `ZEO_RELAY_ROOT`/managed relay paths, principal-authority records, instances, messages, receipts, dead letters and in-flight attempts. Capture counts and hashes, compare state after rehearsed switch, and reconcile attempts without replaying ambiguous effects. G08 already requires historical schema-era validation; name `schema_rev` fixtures and legacy CLI exit/status cases explicitly. G13 already preserves existing coordination. These are strengthened concrete tests, not new permission to dual-write or to snapshot credentials. The migration must not uninstall a shared system Python or affect other projects; remove product-owned installations and dependencies only after consumer cutover.

**Historical evidence.** Python-produced logs, JSON results and signed receipts are evidence, not executable Python merely because of their producer. Preserve their bytes and original source bindings; do not regenerate old evidence with Go and present it as the old receipt. If an evidence artifact embeds actual executable Python code, preserve the full original in the archive and retain only a clear pointer or non-executable derived record in the active tree. Reformatting a signed historical artifact is not preservation. Each retired test's invariant must be reproduced by Go/Swift tests or explicitly dispositioned; a file inventory alone is insufficient.

| ID | Additional observable completion condition |
| --- | --- |
| G19 | After cutover, actual required provider PreToolUse, repository commit/push and host-safety enforcement reject controlled violations while allowing valid controls. Missing, incompatible or tampered gate implementations cause refusal. Hook success without enforcement is a failed test. Installed paths/configuration are checked, not just source templates. |
| G20 | A separate approved clean recipient obtains the actual versioned macOS/Linux release artifact through its intended distribution route, verifies source/artifact/signing identity and applicable notarization/Gatekeeper checks, installs without Python/source checkout, runs the service/CLI/MCP tests and exercises upgrade/interruption behavior. The builder's own execution and source-build installation cannot satisfy this case. |
| G21 | Before transfer, the exact archive refs and reachable historical content have a recorded credential/secret-content inspection with tool/version, scope and results; findings are dispositioned through the existing authority boundary without copying values into the report or silently rewriting history. Before deletion, that review and G17's independently fetched destination manifest/history/visibility/archived-state evidence all match the actual archive. Scanner success alone does not prove absence of every possible secret. |

Master's inventory comments identified useful explicit paths but some claims of complete omission were overstated: Rev1 already named hooks in sections2/6 and G06, schema-era behavior in G08, and state/coordination in sections7 and G13. Literal word absence is not contractual absence. The concrete path and negative-test additions above are adopted. Local reviewers' other unsupported language/SDK claims remain dispositioned in the prior architectural review; none creates an optional-Python exception or a migration completion claim.

**Review status:** source-supported additions incorporated by Principal; independent Rev2 and elders verdicts remain pending. **Execution status:** proposal publication complete through PR687/issue688; all runtime migration, archive and release acceptance remains outstanding.
