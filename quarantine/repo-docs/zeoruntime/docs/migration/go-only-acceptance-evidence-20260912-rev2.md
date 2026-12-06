**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Go-only acceptance evidence — revision 2

This is a new ledger revision after the actual full gate and distribution
qualification and actual clean-root run at `8b9363f6231857e5f34a93dc0a038364e2ec2692`. It supplements the
[initial ledger](go-only-acceptance-evidence-20260911-rev1.md) and
[independent gap review](go-only-acceptance-gap-review-20260911-v1.md), preserving
their earlier observations. It does not declare migration, installed adoption,
archive custody, native acceptance or G20 complete.

The full gate, six distribution archives and bounded Linux foreground-daemon
proof are actual results. Both older and current daemon sources are identified
below. Remaining concrete implementation includes the org hook companion's
reviewed input-boundary corrections. Archive rights/provenance, publication
credentials and native capacity are separate prerequisites; they do not prevent
finishing those corrections or the final behavior-disposition ledger.

Authority remains the accepted full-Go proposal revision 2, org PR689 and elders
issue688. Runtime stays Go and the app stays Swift. This ledger uses the proposal's
G01–G21 identifiers; the older source inventory's local G01–G08 finding numbers
are a different numbering scheme.

## Evidence binding and corrections

Evidence root is `/Users/rodbot/.local/share/zeo/go-only-migration-20260911`.
Request artifacts below are in `local-ci/requests/<request>/`. This reviewer
read receipt fields, the full-gate output and selected clean-root observations,
and independently matched all seven log hashes listed below. Principal separately
reports full distribution-log enumeration, trusted receipt reverification and
independent data-only verification of the received archives, and full inspection
with identical event readback for the newer clean-root run. This review does
not claim a fresh signature verification or a second execution of those checks.

| Evidence | Exact binding | Result and scope |
| --- | --- | --- |
| F — full gate | Request `ef1337ab299e523038f6d3080ecbfea0e3d60055325abb56ff30d4ae12b3a129`; plan `runtime-go-only-full-gate-20260912-v2`; source `8b9363f6231857e5f34a93dc0a038364e2ec2692` | PASSED/0, completed `2026-09-11T23:25:52.337824Z`. `make verify`: registry, format, vet, race tests, release fragment, host-safety and no-Python gate. Actual interpreter/package/linkage/image checks. App registry remains PLANNED, so this is not the native app gate. |
| D — distribution | Request `9512c4f5e20088a21f303cc9a08909bdd1b71670ed4d6381b854983a66225c65`; plan `runtime-go-only-distribution-20260912-v2`; same source as F | PASSED/0, completed `2026-09-11T23:27:38.127293Z`. Four runtime and two protected-controller archives, contents/build metadata, alias and resource closure, positive receiving and collision-negative org companion behavior, tampered metadata refusal. No publication, signing or G20. |
| C — clean-root artifact build | Request `c3a889d66a48726510a27425135e50a7f41c67ba897496def6cd3524ccfcc0e0`; plan `runtime-go-only-clean-root-build-20260912-v3`; same source as F | PASSED/0, completed `2026-09-11T23:44:16.28109Z`. Build evidence, paired with N's actual receiver execution. |
| L — actual clean-root execution | `clean-root-execution-v2/{prepare,observe,run,readback}-v4.log`; source `fb92ed06b3a97c4c62053cb646e14a6251652ad9` | Actual exit0 in retained container `de909551366d79422f0d77ab87c20230461d0ea4231f1f2c03c255e3b1c14896`. Foreground daemon, real kernel peer identity, persisted RPC state across restart and owned shutdown cleanup. UID65532; no shell/source checkout. Explicit `service_manager_install=false` and `separate_recipient_G20=false`. |
| N — current clean-root execution | `clean-root-execution-v3/{prepare,observe,run,readback}-v4.log`; same source as F | Actual exit0 in retained container `1546e5c84786ecb2228a5cd5a51d3aa69684602ebb92fa2eaf178bbed8317338`. Same bounded foreground-daemon, kernel identity, persistence and shutdown coverage as L; service-manager installation and G20 remain explicitly false. |

F, D and C bind image
`sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a`,
worker `576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6`,
base `2bcc12f18f182a69b15cac6a2a24814565e58953`, and source-bundle digest
`db200a940fe8c8ede6bc8b5b1126765006190a206e1a427793dafb19b165e382`.

| Evidence | Receipt plan SHA256 | Full output-log SHA256 |
| --- | --- | --- |
| F | `0277211eac90307523709652e93f36d2c75664920ff5c47f93f1e025cf5e575b` | `9bed72a00bce7564f8fed3617b44144e5f7c088b25fece63e772eae5a884eaf7` |
| D | `4f9d07e94ef572028d40130c60d763d1e702387c3a1bc9d5019bb9ff01322d15` | `c010022f589a9285442d8a29a9c9fdb4d35d8144853865d30455976b2dfec4f0` |
| C | `d278efb9c82b64a7cc824ab1bf1fcde404b97adcd27d1ebc4b31f18a53c7e86a` | `085468a3b747279d9b8649b273f759afbdca4d0cc7e29db2b423a668207436e9` |
| L run | Separate retained execution, not a CI plan digest | `ee1aa6f3ce5215a5f1d22ee70a4abdbcbf87267e72241820c5edc87d0417ab54` |
| L readback | Separate retained execution, not a CI plan digest | `7491fa6ce8f4877a7091aed2775b57afda8b7d0720fcfa74bc46b14c4e4d561e` |
| N run | Separate retained execution, not a CI plan digest | `c73e8ae1d06b3d4dd1a4ea3cef1bf95eb7ba04ff1483c47f8233b61761b94539` |
| N readback | Separate retained execution, not a CI plan digest | `9d9202e22ad58fee325f4db3fcc1ab5b06df3468b0061ebd61ab1d899cc4b72b` |

**Correction:** the consumed distribution-plan review v2 labels `ef1337ab…` a
full-gate plan SHA256. It is the request ID. The correct plan digest is F's
`0277211e…` above. D's admitted receipt plan digest must likewise not be confused
with the prepared JSON file hash `b10a1023fd79e87f22804196a7070615f74fd0e03c4adfd62ff2c1478786228c`.
The consumed packet remains unchanged.

D used the actual workflow build shell and the three explicitly reviewed
qualification adaptations in
[distribution packet v2](go-only-distribution-qualification-plan-20260912-v2.md).
The workflow blob `1311e3ae1d67c8e763b503f612582c8da1033345` was unchanged from
the earlier packet source. The receiving directory
`distribution-artifacts-8b9363f-v1` holds six archives and 51 evidence files;
Principal reports exact member/type/owner/alias/manifest and every binary's
metadata/hash verification after receipt. These host data-only checks do not
execute Darwin binaries or establish installed release behavior.

L uses image `sha256:0f629ae55da750a1b3be52da6d98d9febc8606a9c2b043a3c7aa36f936613913`.
Its readback records real `/proc/mounts`, competing coordinator refusal, unknown
method/debug-disabled/version/JSON refusals, admitted transcript, rejected
artifact, preserved transcript after restart and unavailable-snapshot refusal.
It explicitly identifies the older source and executable hash
`c1edcba35b3bdce24f77eb1976a4fc8c2846e5cf1babbf0bfb4eb0c4aed69d41`.
The older no-procfs chroot refusal remains historical evidence; L closes that
particular foreground-daemon observation gap without claiming service-manager
installation or silently upgrading its source identity to C. N now independently
records the newer source using runtime SHA256
`afcc40587565a98c8599e5ca77b1f6fbb2601cb04fdf75da6b62cec1476773b3`,
artifact SHA256 `80bcb2da430df6a82047a498e36a75c65747b225c4687b18c60e95b12618a7ae`
and image `sha256:a0b97513c3464bcaa65e393e7c6c49adf349c15fbf241a93fbcd06e98aae21b1`.

## Current G01–G21 ledger

“Observed” is limited to the named cases and source. An open receiving witness
does not by itself identify a code defect. Existing failed receipts remain
failed; later fixes and passes are separate records.

| Gate | Current evidence and remaining acceptance |
| --- | --- |
| G01 — complete disposition | The baseline inventory enumerates 190 `.py` files: 39 package sources, 120 tests, 22 scripts and nine app support files, plus three disguised programs and consumer mappings. F proves the selected Go suite. Finish the per-family invariant/caller disposition addendum; package existence and total counts do not prove every retired assertion. The inventory's app-transaction IN_PROGRESS entry is now obsolete: `internal/repositorycheck/app_v0_transaction.go:27` and `TestAppV0Transaction` / `TestAppV0TransactionMalformedAndBounded` cover required keys, exact version/type, absolute paths, recursive credential keys, malformed/duplicate/oversized/deep input and value-redacted refusals; F passes that package. |
| G02 — no retained implementation | F's exact retirement simulation passes tracked-tree content scanning after the 262-path retirement. Active integration still preserves legacy bytes pending archive conditions. Final actual publication head must receive its own required gate; simulation is not completed deletion in main. |
| G03 — prevention | F passes mandatory `verify-no-python` and repository-check controls for disguised programs, embedded invocations, workflows, links and bounded archive inspection. Keep that mandatory wiring. No new prevention defect established by this update. |
| G04 — payload closure | D and independent received-data verification qualify all four runtime and two protected-controller tar archives at the selected source. Native runtime pkg and Swift DMG extraction/layout/signature/closure remain unqualified; opaque-format refusal is not native closure success. |
| G05 — interpreter-free operation | Earlier packaged offline commands establish init/scaffold/board/cost/receipts/MCP without checkout or interpreter. L and N add actual foreground daemon and persistent RPC restart with real kernel facilities, including current source 8b. Service-manager installation and approved receiving-host behavior remain separate. |
| G06 — gates and CI workers | F passes the full active Go gate in the measured Python-free image. The [actual helper review](go-only-actual-helper-retirement-review-20260911-v1.md) closes the former unobserved install/retirement gap: exact pinned helper, refusal with a real stopped-container mount, successful scoped removal and durable replay at fb92. Native/app gates and the CI conditional-write requirement remain open. |
| G07 — public CLI/MCP | F passes `cmd/zeo` and `internal/mcp`, including the actual compiled stdio client acceptance suite. Supported 2024-11-05 negotiation and unsupported fallback, tool inventory/schemas, success/refusal/errors, malformed root with zero effects, missing/empty kind, ack aliases/precedence, root discovery and ignored unrelated fields now have behavioral cases. Output capture and typed timeout controls use inert executables. Frozen envelope/default corrections and initial erroneous inference are recorded in the MCP contract-audit chain. Final installed client's executable resolution remains G12; no newer MCP protocol profile is claimed. |
| G08 — historical records | F runs mandatory independent 266 lint-report and 155 tooling-reference comparisons captured from frozen a3 by request `8da17f0bc1b3410b8e0c282ae2d1efd53831204d434e119aa6d2a5de825f2f7f`. Preserve the three named authorized lint safety corrections and original failure evidence. Broader per-invariant mapping remains G01; fixture counts alone do not prove every historical shape. |
| G09 — tolerant reads/strict effects | F passes corrupt/partial read-view, strict message decoding, unsupported authority and safe-root refusal cases. Earlier actual project CLI projection evidence remains bounded. Installed callers must preserve incomplete/error versus successful-empty output. No newly identified source defect. |
| G10 — stale/collision/lease/budget | F passes relay/principal/receiver/budget/preimage controls. D adds actual received org helper collision refusal. This does not close the distinct companion input-boundary findings below or replace live transition identity proof. |
| G11 — writers and crash boundaries | F includes existing real cross-process relay locks/promotions and delivery child interruption, plus journal/epoch recovery tests. Earlier opt-in synthetic project replacement remains separately evidenced at 85d6bc0. Actual native writer interruption and offline recovery with accepted work remain open; ordinary F must not be described as rerunning every opt-in witness. |
| G12 — installed consumers | Exact current user aliases, selected org MCP, selected org/runtime Git hooks and four running launchd services are recorded in the [installed preimages packet](go-only-installed-consumer-preimages-20260912-v1.md). Launcher plan/apply/recover is implemented. Receive/admit final artifacts, finish companion correction/qualification, then conduct the scoped consumer barrier and actual invocation checks. An inactive provider hook file or absent bridgewatch is not an installed consumer to migrate. |
| G13 — existing state and recovery | Signed standalone cutover and durable recovery are implemented; synthetic project replacement has a real process witness. Existing operating/canary state migration, real interruption with both relays unavailable, preserved accepted work/acknowledgements and independently invoked offline recovery still need native custody/authority and execution. Keep all four observed services protected. |
| G14 — numeric behavior | F runs mandatory 67-token, 60-cost and 28-canonical-receipt frozen comparisons. No numerical mismatch remains from the captured corpus. Complete resource/downstream family references in G01 without replacing the oracle with Go-generated answers or relaxed tolerances. |
| G15 — embedded resources | Packaged offline init/scaffold/repeat and D's companion manifests plus tampered metadata refusal qualify runtime resources at their exact sources. Native app/package resource closure is pending G04/G16. An archived source checkout is never an installation dependency. |
| G16 — Swift preservation | Go app-support tests pass F. Swift compilation/tests, real socket/launchd/restart integration, signed windows/screenshots/OCR, Finder/DS_Store layout and Operator visual judgment require their native venue. Hosted mechanical workflow and protected-native route are prepared; neither source presence nor registry PLANNED supplies those results. |
| G17 — independent archived repo | Full frozen history/bundle and blob manifests are prepared. Creation/access and held provenance dispositions remain pending; then transfer approved exact refs, independently retrieve/compare history/modes, retain provenance and verify private/archived status. No local bundle or distribution artifact closes this gate. |
| G18 — final review/publication | F and D qualify exact 8b simulation source. Trusted publication must bind the actual required receipt and allowed ref; workflow OAuth remains a reported publication blocker. Do not inherit F across later implementation changes or use draft publication as permission for archive-gated retirement/main deployment. |
| G19 — installed enforcement | F passes disposable real hook controls. Current org fixed hook still selects the legacy v3 companion; the corrected inactive companion needs its own counterexamples and admission. Actual selected hooks/MCP/provider enforcement must then prove valid operation and missing/tampered/prohibited refusal with zero effects. Do not install an unselected provider hook incidentally. |
| G20 — independently received release | D proves qualification-artifact transfer and data integrity, not intended release distribution. Actual separately received versioned macOS/Linux release, signing/notarization/Gatekeeper where applicable, ownership/aliases/service/CLI/MCP and upgrade/interrupted-upgrade remain open. L explicitly sets G20 false. |
| G21 — pre-transfer inspection | Existing full-history audit found 139 review items; disposition records 91 non-secret, 26 synthetic and 22 held findings across 12 distinct values. Resolve the held provenance against exact reachable-object closure and destination rights before transfer. Preserve findings without reproducing values or rewriting history to manufacture a clean result. |

## Work possible now and external dependencies

1. **Org companion implementation and isolated qualification, already owned by
   the companion stream.** The [host admission review](org-governance-host-admission-review-20260912-v1.md)
   at product 8b / companion 77267d7 identifies F1–F5. Close Git replacement/lazy-fetch/
   optional-lock behavior; hidden assume-unchanged/skip-worktree/sparse inputs;
   governed and brief symlinks; ignored Markdown and external registry/disposition
   inputs; and executable Git filters before the first status comparison. A new
   immutable wrapper and inert counterexamples can be implemented and qualified
   in the existing isolated venue without archive rights, OAuth or native
   capacity. Its owner is preparing wrapper v7. During this review Principal
   reported product preflight commit `291d2c8464ae665eeaeda8f1e8a188f91cfdbdec`
   with a good initial independent source review. Static commit inspection shows
   `internal/orggovernance/{gate,preflight,preflight_test}.go`; this ledger has no
   actual qualification result for those newer bytes. D's positive/collision
   proof predates these findings and does not qualify the correction. Preserve
   the assigned owner and qualify the final helper/wrapper pair; do not duplicate
   that work or inherit F's source binding for the newer product commit.

2. **Finish the source/behavior disposition delta and receiving packet.** Resolve
   the old inventory's already-completed rows to concrete test names, approved
   historical dispositions and actual consumer owners. Bind exact received
   artifact manifests/hashes to the selected consumer packet; distinguish
   current running MCP/service identities from future PATH resolution. These
   are bounded evidence/adoption-preparation tasks, not reasons to redesign
   already passing runtime families or rerun unchanged suites. Actual host
   adoption still requires its qualified artifact and consumer barrier.

3. **Preserve the completed newer Linux receiver evidence.** N arrived during
   this review and closes the previously pending execution after C. Principal
   read the whole inspection/event output; this reviewer matched both log hashes
   and read the source, exit, runtime hash and bounded PASS fields. No repeated
   run or preemptive source repair is called for. The remaining service-manager
   and G20 witnesses require their distinct receiving venue and scope.

4. **Resolve the CI policy architecture separately.** Current
   `internal/runtimecutover/ci.go:18,65–69` retains
   `ErrCIConditionalMutationUnsupported` for production writes. The
   [conditional-mutation decision](go-only-ci-conditional-mutation-decision-20260911-rev1.md)
   preserves the signed-preimage no-overwrite requirement because no qualified
   provider atomic conditional/fencing mechanism exists. Read-only preparation
   and reconciliation remain usable. This is an unresolved architecture/provider
   contract requiring a qualified mechanism or a new Principal disposition;
   OAuth renewal alone cannot fix it. Repeated GETs or passing injected providers
   are not a substitute. No broad implementation under an assumed weaker
   contract is authorized by this ledger.

External prerequisites stay explicit: archive destination rights and held
provenance; workflow-capable publication credentials; admitted native capacity
and exact toolchain; approved public trust-anchor provenance and signed service
plans; release signing/notarization and actual recipient/Operator evidence.
The installed preimages packet does not establish that a private signing key is
missing. Existing authoring activity is not a quiesced consumer barrier. These
conditions block their dependent effects, not the independent work above.

No host candidate execution, build, test, service change, publication or archive
transfer was performed for this revision. Validation is read-only source/evidence
review, independent data hashing and document whitespace verification. F remains
the actual full-gate result for 8b; this documentation revision is not another
full-gate receipt.
