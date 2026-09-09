# Issue 602 — correction response and review guide

Created: 2026-09-07. Status: CHANGES_IMPLEMENTED_REVIEW_REQUESTED.
Runtime head: `296e92a12e94d7e8d3d7bb363d4e342752847619`.
Previous reviewed head: `aae7fb06ce0f774e843da521619ed60a3a16caf0`.
Original implementation base: `9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7`.

Both implementation reviews required changes. This packet supplies the corrected
bytes and focused evidence for another independent review. No reviewer approval,
full restoration, admission or production cutover is claimed. PR 85 was merged by
the Operator before these corrections; the correction is submitted separately.

## Operator merge during packaging

The Operator merged main into PR 86 while the export was being built. The exact-head
check refused to publish mismatched evidence. We fast-forwarded to 296e92a and
verified that both revisions have identical Git tree
`36630d7473431f41f2307c8b7fc4b4996c2d239f`. The full local gate and supplemental
unit log are from correction commit 176944a, whose source tree is identical.
The final live canaries were rebuilt and rerun at 296e92a and assert that exact SHA.
The appendix retains both sets of host logs with their own SHA labels. No old CI
result is silently transferred; the snapshot records each head separately.

## How to read this one file

Everything needed for code inspection is embedded below: this response, both full
external reviews, the complete corrected source files and supporting context,
the exact patch from the previous review head, the full local gate and canary logs,
and a CI snapshot if available. Source paths, line counts and hashes identify the
bytes. No source is split into separate issue comments or separate downloads.
The private credentials themselves are not included. This is a review snapshot,
not a standalone distribution of the entire pre-existing runtime.

## Changes and evidence

The action wrapper now validates exact per-command syntax, consumes option values,
and handles -- as a literal-path boundary. Unknown/abbreviated options fail closed.
It checks the actual cwd's repository/common-dir/registration identities and enters
that verified directory descriptor before exec, preserving ordinary subdirectories.
Push requires explicit refs and refuses configured push refspecs/mirror/prune.
gh is an enumerated read-only surface, with API endpoints and GH_REPO bound to the
assigned origin. Existing hooks remain trusted, separate from account identity.

Activation reuses a fresh coordinator-owned launch authentication observation,
checks the live peer and nonce before loading the spec, and performs only local
verification before redemption. The handler and client have explicit budgets;
reply writing gets a fresh deadline. The child checks runtime revision before
challenge delivery. These changes remove the reported repeated-network deadline
failure; disk stalls, process loss and all lost-receipt recovery are not solved.

The full make verify passed: 1156 Python tests and one existing skip, Go vet and
uncached Go race tests. The final extra expired-proof assertion was also run after
the gate; that small test-only addition is stated explicitly rather than silently
attributing it to the earlier running suite. Release-fragment and diff checks pass.

Two clean exact-build live canaries passed with the actual Master and Sparring
profiles. Each records the expected SHA, journal SHA, binary and tmux digests;
reads exact author/committer back from an actual commit; exercises option refusals,
a rejecting hook, unchanged HEAD on refusal, read-only gh, implicit-push refusal,
ordinary subdirectories, nested repositories and an initialized local submodule;
compares every provider env-value/argv hash with the real nonce hash; and logs the
optional existing Principal pane-root preservation check as enabled and unchanged.
They also retain attach/detach, input, coordinator SIGKILL/restart, repeat-launch and
server-loss no-respawn tests. These are implementer-run, not independent host tests.

## Finding-by-finding disposition

Reviewer 1 findings correspond to R1-1 through R1-3. Reviewer 2 labels are preserved.
CORRECTED means implemented and locally checked, not independently accepted.

| Finding | Disposition and evidence | Remaining limit |
| --- | --- | --- |
| R1-1 / H2 actual cwd | CORRECTED: OpenActionDirectory checks actual top-level/common-dir/git-dir plus descriptor. Both real wrappers reject nested repo and initialized submodule; ordinary subdirectory commit succeeds. | Cooperative filesystem boundary; no hostile concurrent same-UID containment. |
| R1-2 / H1 abbreviations | CORRECTED: explicit per-command grammars, value consumption and -- handling. Real wrapper refuses auth/no-veri/reuse/reu/amen/gpg forms, retains rejecting hook and unchanged HEAD. | Unsupported commands/options refuse; full Master parity open. |
| R1-3 configured push | CORRECTED: explicit refs required, configured remote push/refspecs and mirror mode refuse before capture. Fixtures include forced and deletion values already present. | No real hosted transport test is claimed. |
| H3 gh breadth | CORRECTED: read-only enumerated subcommands; GET-only user/assigned-repo API; no fields/input/method/header/repo/URL overrides. Real entry points refuse mutation attempts before authentication/dispatch. | Other gh operations require a future explicit supported grammar. |
| H4 activation deadline | CORRECTED reported mechanism: no remote calls at activation, coordinator fresh proof, cheap checks first, 8-second context and remaining-budget check, fresh write deadline. Positive-control test proves VerifyLocal avoids GH/SSH. | Slow-disk/lock stalls and true lost acknowledgements still require full recovery work. No full external crash-matrix claim. |
| M1 revision before nonce | CORRECTED ordering in terminalChild: read journal and check revision before terminalChallenge. | Build-path TOCTOU remains cooperative, and a replaced-binary end-to-end fault experiment remains open. |
| M2 permanent reservation | OPEN: no safe release/reassignment yet; failed intents can block their assigned worktree. | Do not manually delete journal fragments; explicit journaled release and absence proof remain SOW-01. |
| M3 tmux fork/exec race | PARTIAL HARDENING: bounded observation of the same child/server birth while image is tmux. | No deterministic delayed-fork/exec fault test yet; held recovery remains possible. |
| M4 linked-worktree config | CORRECTED: --worktree scope only with extensions.worktreeConfig=true, in both initial and repeated observations; linked-worktree tests cover disabled/enabled cases. | No multi-assignment workflow parity claim. |
| M5 provider interpreter | OPEN; status requires a native executable matching the pinned provider path. | Actual Claude/Codex packaging and interpreter parity remain unaccepted. |
| M6 prune deletion | CORRECTED: push does not allow prune or bulk tags. Real wrapper refuses --prune --tags before dispatch. | Fetch has a separate grammar. |
| M7 configured programs | PARTIAL: filters, diff programs/textconv, editor/pager, merge drivers and remote proxies/programs refuse. Preexisting-filter fixture refuses before capture. | Existing hooks/hooksPath remain trusted executable code; full repository-code policy open. |
| M8 netrc | OPEN, unverified hypothesis as reviewer labels it. HTTPS remains UNVERIFIED; selected helper configuration is not proof of transport precedence. | Disposable HTTPS/netrc experiment and transport admission policy still required. |
| L1 cheap checks | CORRECTED: kernel peer, nonce and fresh proof checked before spec/local verification. Real socket non-child, wrong nonce and missing/expired proof tests leave CHILD_STARTED unchanged. | Same-UID hostile denial of service is not contained. |
| L2 tool build identity | CORRECTED: generated entry point checks clean build revision against journal before action. | Immutable executable handles remain open. |
| L3 duplicate branch | CORRECTED: another registered worktree on assigned branch refuses; forced duplicate-worktree fixture included. | This is cooperative registration inspection, not a global Git lock. |
| L4 shared tmux environment | CORRECTED: server/client command receives minimal PATH/LC_ALL, not first seat profile. Both live canaries pass. | No hostile same-UID metadata containment claim. |
| L5 inventory binary | OPEN: read-only inventory still uses ambient PATH tmux. | Launch/binding tmux is pinned; inventory evidence integrity needs separate correction. |
| L6 file protocol | OPEN: retained for current local workflows and disposable submodule fixture. Actual cwd check prevents unassigned nested repository path. | Explicit file/submodule policy remains SOW-01. |
| N1 intent comparison | DOCUMENTED: public repeated launch is coordinator status reconciliation, not struct equality of a newly generated Intent. | No cleanup-only refactor claimed. |
| N2 Darwin image path | ACKNOWLEDGED: exec-time path is not immutable image identity. | Same-UID replacement boundary remains. |
| N3 transition wording | CORRECTED by dated successor document: earlier file is design; no separate provider-start intent, and exec replaces memory rather than explicit scrub. | Earlier append-only historical record retained. |
| E1 canary revision | CORRECTED: required expected SHA asserted against durable intent; SHA and binary/tmux hashes printed in both actual logs. | Implementer-run evidence, independently inspectable. |
| E2 cache | CORRECTED: verify-go now uses -count=1; uncached full gate log included. | New test-only expired-proof assertion has its own supplemental uncached run. |
| E3 CI live coverage | ACKNOWLEDGED: host canaries remain opt-in, separate from CI; workflow source is included. | No CI-host identity assertion. |
| E4 attribution | CORRECTED: exact author plus committer readback from real commit, and abbreviated-option/hook regressions through the entry point. | GitHub provider-side attribution/signing is still unverified. |
| E5 crash/fault coverage | OPEN: original fault injection covered Redeem only. Current canary kills coordinator after provider startup only. | Full external transition and journal fault matrix remains mandatory SOW-01 work. |
| E6 weak tests | PARTIAL: config override fixture has valid origin and asserts exact refusal; real socket non-child/wrong-nonce checks discriminate early validation. | Other cited circular/mutation-survivable legacy tests remain open. |
| E7 nonce test | CORRECTED: compare real nonce hash to every env value/argv element hash; both host runs log absence. tmux retained-argv elements also compared. | Not a proof of absence from arbitrary substrings or external memory. |
| E8 Claude auth | HISTORICAL UNCHANGED: no new provider/auth attempt. | Existing auth result does not describe unrelated running sessions. |
| E9 Principal evidence | CORRECTED: logs enabled=true and unchanged=true. | Only the recorded pane-root kernel identity, not all descendants/bindings. |

## Reproduction

Use a full checkout at the head above. Run make verify with the repository's
existing dependencies. For the host canary, build the clean runtime and run:

```sh
go build -o /absolute/private/path/zeo-reviewed ./cmd/zeo
ZEO_RUN_CONSOLE_TEST=1 \
ZEO_TEST_EXPECTED_SHA=296e92a12e94d7e8d3d7bb363d4e342752847619 \
ZEO_TEST_BINARY=/absolute/private/path/zeo-reviewed \
ZEO_TEST_TMUX=/absolute/private/path/pinned-tmux \
ZEO_TEST_PROFILE=/absolute/private/path/master-profile.json \
ZEO_TEST_PRESERVE_SOCKET=/absolute/path/to/existing-tmux-socket \
ZEO_TEST_PRESERVE_PANE=%58 \
go test -count=1 -v ./internal/service -run '^TestLiveConsoleLaunchAndCoordinatorCrash$'
# Repeat with the Sparring profile.
```

Private credentials and host fixtures are intentionally absent. The tests use
isolated disposable sockets/checkouts and a compiled probe, not actual coding
providers. Existing production actors and daemons were not replaced.

## Requested verdict

Please review the corrected source, especially value/-- parsing, repository cwd
binding, GH origin selection and launch-proof freshness. Cite filename/original
line, failure sequence and the violated invariant for each remaining blocker.
Distinguish code inspection, supplied host evidence and your own reproduction.
Full SOW-01 restoration remains withheld regardless of this increment's verdict.


## Complete embedded source index

| File | Lines | SHA-256 |
| --- | --- | --- |
| `.github/workflows/ci.yml` | 62 | `a7da76040c0a76fe31b7a5edb6bc1a96940fc6829a282c687746b0b291ef1b1a` |
| `.github/workflows/zeo.yml` | 168 | `b4b5c4c1040b914bdc5b591a36df0f6ee5abd79686528e8f77ccf6f71b9df848` |
| `.release/seat-profile-verification.md` | 8 | `4ceede0f27bf6b34af36ae85f1c3b31a19cec8f59024987d036f4ec693248cc4` |
| `.release/terminal-action-identity.md` | 11 | `e91bbc8e0eb596b2fb4a47a4e0cd42b14b8692e22eaf00b305d03e9d5a34bf9e` |
| `.release/terminal-activation-journal.md` | 7 | `b2431b830f476bd1c31a73c254f4a38cf92558a40bc19f8abdf2ee1388fb886c` |
| `.release/terminal-commit-option-clusters.md` | 7 | `bbad47f067ccea7974248a095ad594ad8a82f128dfdd0419e2498ba14000fc8d` |
| `.release/terminal-console-canary-readiness.md` | 8 | `468b71a7cc3d12c6215f4430c0363f78801ff7736fec05c7699cb88bb6e37967` |
| `.release/terminal-inspection-cli.md` | 7 | `c5911d70c97d369b4cb6806cc16081cea5142984eda402a3ac8e1eb824c50faa` |
| `.release/terminal-operator-console.md` | 10 | `5919d7c77bec628d0433882dc193bdc3d65d90c4a510f2b44e2e68cf7ea7b862` |
| `.release/terminal-os-process-start.md` | 9 | `d5204e2636a04e9b371becb6ef5b7fddcce8adda850899e9d582e4f6c9372085` |
| `.release/terminal-review-corrections.md` | 8 | `6dc685a126f367d73d94fea0f48a924e20b08930f633bf20782236d136f80867` |
| `Makefile` | 350 | `57e25aeb84f0492ef0a3747161db3bbf10a557244af25bc4a29d75248dc1c115` |
| `cmd/zeo/main.go` | 666 | `25891c50c4d7001b13203457589c9d8a1d5b3cef2a4ff4823286890c6a2ab5d9` |
| `cmd/zeo/terminal.go` | 110 | `938ecc1d1d3017b91db360ceea64ca3cd1ad8f2d6777afbf2f827c09301c8b4a` |
| `cmd/zeo/terminal_console.go` | 187 | `71457d46c133b249b49b18d29d8928a17fb1770b42580c9d6051e37f737eae79` |
| `cmd/zeo/terminal_prepare.go` | 111 | `d7cd824e74a0f83427fc392c9f2bc6b8b18434290ef76d14f306f90e0298ebb9` |
| `cmd/zeo/terminal_profile.go` | 45 | `0bb28e4cc7bca7ec75e2d7071323fc660014df4916aee7e5e4d71e862b829de3` |
| `cmd/zeo/terminal_test.go` | 140 | `ce8e6815f38e02eb982c6c980d0dcb209e424ce7ebdc3bbf0eaca8ba76db2248` |
| `cmd/zeo/terminal_tool.go` | 162 | `11edce6abe0a7a93cd66e49c23fdbddd32cd349fd9724e90f5b9618faad66a75` |
| `contracts/contracts_test.go` | 452 | `b3e7d47892fa4ee9912edba661adbb9daf270bc5da929e8abde0433759ff770c` |
| `contracts/fixtures/terminal-adoption-plan-v2.json` | 74 | `fa18f885cdf5263bb58eccc25329d22d6d58681028caaea27e816eee84c1266c` |
| `contracts/fixtures/terminal-observation-v2.json` | 33 | `3a2c6ccf03c2486b53d1fbfb702755993a7d95a7f2b33a6371d937fde5e5da24` |
| `contracts/terminal_adoption_plan.schema.json` | 62 | `fee8db1f17d2439dd97b8f3b713e27ecda822f696cdd8b471685cd4686468085` |
| `contracts/terminal_adoption_plan_v1.schema.json` | 62 | `82ff0eb03fbebb9519c5f194246f025f6b95a01cb0bccd77ad40d15aff8bcb50` |
| `contracts/terminal_observation.schema.json` | 57 | `1f5612f8f709a7f5b8ba5bd5cf9e88ec74b5da1276b589a1d87568d8ce414a68` |
| `contracts/terminal_observation_v1.schema.json` | 57 | `374643f883c2b278f85bc39fa36e6ae429ec13d9bf2db10978d4459eeaa6180d` |
| `docs/console-action-boundary-20260907.md` | 38 | `b79118f17bcbd5ebbd39066d649567b1479805bdb0143ea7ebbda0a4805ecbcd` |
| `docs/console-review-corrections-20260907-v1.md` | 80 | `ecfd4ac7972d55e1d182c29655f7540706b9a6f149fe616bb30e0d96e86e761c` |
| `docs/operator-console-launch-20260907.md` | 63 | `1825812a162edde4eb0c9c2eb68d32c1e77dfde1c7c851689e722590271d35bc` |
| `docs/seat-profile-verification.md` | 53 | `f6d69aea41537fd030a56ccea6e02b96e2aec7a3adb234c087ff3dfa6b7b1f2b` |
| `docs/terminal-activation-journal.md` | 45 | `63e7e2002360e121a6709a87a32e80c5f6ef8d1cb71cafb2ea69d5f13c7b4bd4` |
| `docs/terminal-adoption.md` | 90 | `5a045ca09d001c93ac204ddfc60d7885bc653c3be9eb6b0c170ccaa2c83e6c4c` |
| `docs/terminal-restoration-design-20260907.md` | 57 | `8fb4609583a42da2271cc817d9e43c487f4f7564ba9cfcb73e39d8262527151f` |
| `docs/terminal-restoration-transitions-20260907.md` | 88 | `ae9fc1b9c077ab2c95034236c3b80fa45cd150e591075a005dbfe186fb790bce` |
| `go.mod` | 25 | `8e492b97264d4c553dc8e95184bd0caf2c81d1bb90c70927389843202e08ff98` |
| `go.sum` | 61 | `dc28342a2cc3799617c5ec722c6b083132225cafcca5c112bd0dc9db47f65ad9` |
| `internal/buildidentity/buildidentity.go` | 85 | `06097da8819eee9511843edb0b0df99f1403131a3ac2a7e3c9f05de91b09509b` |
| `internal/buildidentity/buildidentity_test.go` | 38 | `a54a422d4add820216360e3b2ba418a2262cad317306bbcc4dcd9afa02238a31` |
| `internal/domain/id.go` | 62 | `7e7baca2f4edf93f4dab69a6ef6b9a40faabf1df07523d65c2d1a278fc61225d` |
| `internal/processidentity/identity.go` | 38 | `5b952fb7cfb331855327102eba4082e54af3bcad2483d95d1ec1cc5a25cb810c` |
| `internal/processidentity/identity_darwin.go` | 75 | `b89cbd4b78b1312ad5c9d60cc9e2e3b0f3815452b2ba1b5e64f7433e0d50c92a` |
| `internal/processidentity/identity_linux.go` | 91 | `a9a2cc944b7c871d0588e0d9930112f15cf0f1c4ceae3dd0e5fdd4a1e1cddefb` |
| `internal/processidentity/identity_other.go` | 15 | `465e7b40154efa0bab64c3f2c88dccc6e9bb00be3e84a5592b5794619d4290b6` |
| `internal/processidentity/identity_test.go` | 91 | `f386b4a68c880f2a624925217e15c12ce3fabf537001db742126122cb27a1583` |
| `internal/seatprofile/action.go` | 70 | `975d6a903f620e191d96c38d1a0decc1ceb9afd0d3b7b42646b0e4678254f0be` |
| `internal/seatprofile/action_arguments.go` | 202 | `edbef6ef5a4e6a9a0dce9c77188eb720203d1872c19a4c9f54d9507d1d49b533` |
| `internal/seatprofile/action_test.go` | 101 | `2bce0949beededc2b343c0ae07820b6d579d9f6b27f039d77be6581a18530f49` |
| `internal/seatprofile/action_workspace.go` | 92 | `926c6d32b1f98ed7810cb2a174ad2bec818fc342b80524d8850330d5b12570e8` |
| `internal/seatprofile/profile.go` | 387 | `1aa0160cbde4083951717597cbe7a1d2bcd5f87da4a2354d4542d572d6b39b51` |
| `internal/seatprofile/profile_test.go` | 233 | `4a0cc31c3545f011bd9a9dbcc55370e6acf7491862684f3ba6b87d144c55bd4f` |
| `internal/seatprofile/review_regression_test.go` | 125 | `f882e745692f821274fdcdd94220142759a1c0fd1a1887241206b2ccfd258101` |
| `internal/seatprofile/workspace.go` | 162 | `fcff89a0bf412b4992250ef42e60b29ae880b2dd6547276bcb0b373f0b68df89` |
| `internal/seatprofile/workspace_identity.go` | 170 | `682e83aa104b95902e6c5aa036a429d8f731b5aeb848f1decf1ff9e1a24c1b7f` |
| `internal/seatprofile/workspace_identity_test.go` | 56 | `e513c4cb223ab7592ef250e5d439bdf5abfd8bb7b584f3b247a6297c523f98bf` |
| `internal/service/activation_review_test.go` | 91 | `27c2b595fa1acccd6832b727d95ecaf5077c6a7237c75d55dd5ddf83c8630b01` |
| `internal/service/api.go` | 222 | `8624bda97c597d51869eeb08379a43ed8688a95485831d9db5f88c874208a6d3` |
| `internal/service/coordinator.go` | 1379 | `ef1326abf111309cf31d01935a5c79e2c31e3c1b679876446e040e2f315f4ff1` |
| `internal/service/fence.go` | 89 | `12cd2530b5cc4216cf22a63aad479e17568fed17dc08db9089516cf6059c7837` |
| `internal/service/peer_darwin.go` | 32 | `f678a403e69826f6951451a0a97f9c4a55eec7c7d9912a016736b1dc64c33cde` |
| `internal/service/peer_linux.go` | 32 | `24798ead67ff0693ead0838bb9be94e59205e5210cff5fac5b275dab15a6a618` |
| `internal/service/peer_other.go` | 9 | `2d0955f45e2777ee67b2441f60fce56a42c538553b264baabd416d0c94f74ded` |
| `internal/service/recovery_test.go` | 650 | `f88b862e78d1fe521d17275fcfcfc38a089e0c38643aaa033bc582906f8a4c6b` |
| `internal/service/terminal.go` | 363 | `e4d3b0f4db79d8b9cdf8ecd88fb3bf2e1c11bb453a3a02daaabfb64e2f7aced4` |
| `internal/service/terminal_live_test.go` | 370 | `59f098b0420ce558c0dd7383854c002bb235d69e31c44edd433db10634347099` |
| `internal/service/terminal_test.go` | 130 | `074fafbf92db0b44297ad453143aff228695fec8de088a1de9b015f51a11eeef` |
| `internal/service/testdata/consoleprobe/main.go` | 110 | `153fed12b0b3b86853c2c6ed0d536f81f3fa2f3bf712f91ad7ca7764598c5388` |
| `internal/terminal/inventory.go` | 256 | `9bd1ea106995d0a01d1d09372a08845d27a770490c6dda3eaee2e0cbc52cf421` |
| `internal/terminal/live_tmux_test.go` | 94 | `9fb10edb7dce7e9a6e613d2ead46e267e1b39e6cb9055949e5ec87679f381853` |
| `internal/terminal/plan.go` | 232 | `13dd0b7fcf51b0cb9cd1067b1f99b41c571f0cfe4327d885563984f17d377262` |
| `internal/terminal/process_start_test.go` | 64 | `deaa668f3bdb6afd57f8f1bce5c35b0ae8a52721ce2386d4df9f04e7db8c9c6c` |
| `internal/terminal/store.go` | 270 | `5f2e549bfcaa686afaf969c943d9df0b18fe5e500d85b855cbb392c0a89b98d7` |
| `internal/terminal/terminal_test.go` | 745 | `952605077bb22134d33b1e7e0507392a893677839f3888fdc58d1a88ad189231` |
| `internal/terminal/types.go` | 301 | `85e5429b53613f0d2fcee10ea7ab86b280724bb34131bccdf6af42946b89fcf9` |
| `internal/terminalactivation/local_verification_test.go` | 73 | `1afa072d60273368d273fa5b36f355e8247966622389a433f804fbe46de3e26d` |
| `internal/terminalactivation/spec.go` | 92 | `ed09db773594df986b80f8121997a25bf5533099450c9b8da02c7609486ea20a` |
| `internal/terminalactivation/spec_test.go` | 48 | `4abaa336e932f772340fa995476d42e87a9adc369bf1c6d89d9dfb0ca0ecdd0f` |
| `internal/terminalactivation/store.go` | 474 | `6578ff582dfa002aa52c1fc983f03791034667e40eecdbca39f6d55403dfa684` |
| `internal/terminalactivation/store_test.go` | 255 | `42504a126570176df5fdad52b2c067c80020ac01183d674f5ed38cf58481744d` |

## Full external reviews of the previous head


### external-review-1.md

**Verdict: `CHANGES_REQUIRED` for the console increment at `aae7fb06ce0f774e843da521619ed60a3a16caf0`. Full restoration remains withheld.**

I extracted all **70 embedded files** and verified their SHA-256 hashes against the packet. I inspected the launch, activation, journal, process-identity and credential/action paths and supplied tests. I independently reproduced the Git behaviors below using disposable local repositories and Git 2.43.0. Go is unavailable here, so I did **not** execute the Go guard or independently repeat the private-host canary.

These are three implementation findings within the declared cooperative boundary. None requires hostile same-UID interference or bypassing the generated entry points.

**1. High — The guard audits the assigned repository but executes in the caller’s potentially different repository**

**Locations:** `cmd/zeo/terminal_tool.go`, lines 49, 59 and 76; `internal/seatprofile/action.go`, lines 137 and 151.

The cwd check establishes only that the working directory lies beneath the assigned worktree. `VerifyAction` then audits `expected.Worktree.Path`, while `syscall.Exec` preserves the caller’s cwd.

**Failure sequence:**

1. The assigned worktree contains a nested repository or initialized submodule.
2. The provider enters that directory and invokes the generated `git` entry point.
3. The guard validates the outer repository’s branch, configuration and origin.
4. Git executes against the nested repository’s branch, configuration and origin.

I reproduced the underlying mismatch: the containment check passed, the outer configuration query missed the nested credential helper, and a commit changed only the nested repository.

**Invariant violated:** The repository receiving the operation must be the repository whose identity and effective configuration were verified.

**Smallest correction:** Initially require execution from the exact assigned root and enter its checked directory descriptor before exec. If ordinary subdirectory use is required, resolve and verify the repository/common-directory/registration identity from the **actual cwd**, reject nested repositories without separate assignments, and bind execution to that checked context.

**Regression:** Exercise ordinary subdirectories, nested repositories and initialized submodules through the generated entry point. Unassigned repositories must refuse before any mutation or transport invocation.

**2. High — Abbreviated long options bypass attribution and hook protections**

**Location:** `internal/seatprofile/action.go`, lines 80, 86 and 102.

The validator rejects selected complete option spellings, but otherwise permits unknown long options. Git recognizes abbreviations that the guard does not classify.

These arguments pass the visible validator’s conditions:

| Argument                                          | Independently observed Git behavior                 |
| ------------------------------------------------- | --------------------------------------------------- |
| `commit --allow-empty --amen -m "Replacement"`    | Amends while preserving the previous foreign author |
| `commit --allow-empty --reuse-m=<commit>`         | Reuses the referenced commit’s foreign author       |
| `commit --allow-empty --no-veri -m "Replacement"` | Bypasses a rejecting pre-commit hook                |

The author tests ran with explicit expected `GIT_AUTHOR_*` and `GIT_COMMITTER_*` environment variables. The resulting author was still the foreign author.

**Invariant violated:** Accepted command syntax must not enable author reuse or hook bypass that the entry point expressly prohibits.

**Smallest correction:** Replace the long-option denylist with an explicit per-command grammar. Reject unknown and abbreviated option names; parse option values and `--` correctly. Enforce amend/reset-author rules on parsed options rather than raw token equality.

**Regression:** Run the abbreviated cases through the real entry point and inspect resulting commits and hook execution. Testing only that the validator rejects the full spellings is insufficient.

**3. High — Configured push refspecs bypass the explicit-ref and no-force policy**

**Locations:** `internal/seatprofile/action.go`, lines 55–75; `internal/seatprofile/workspace.go`, line 115.

`git push origin` is accepted without an explicit refspec. The configuration audit permits, for example:

```gitconfig
[remote "origin"]
    push = +refs/heads/seat/test:refs/heads/main
```

If this configuration exists when the spec is prepared, its routing digest remains valid. The leading `+` is never examined by the argument guard because it comes from configuration.

I reproduced a plain `git push origin` forcing a remote branch backwards using a disposable local bare repository. No network or production repository was involved. This reproduces Git’s configured-refspec behavior, not the complete hosted transport path.

**Invariant violated:** A permitted push must not acquire forbidden force or destination semantics from effective configuration.

**Smallest correction:** Require explicit validated push refspecs and reject unsupported configured push behavior, including `remote.origin.push` and enabled mirror mode. Keep destination validation separate from account authentication. A digest proves configuration is unchanged; it does not prove the configuration satisfies policy.

**Regression:** Prepare fixtures with forced, deletion and mirror settings already present before snapshot capture. They must refuse before dispatch. Continue preserving remote-drift rejection.

**What the packet does establish**

The inspected terminal dispatch remains separate from lifecycle admission. Activation requires the recorded child identity, a matching live binding and atomic nonce redemption; terminal events retain `authority: NONE`. Repeated launch/status does not visibly introduce a blind respawn path. Those are substantive improvements over the original design.

The packet also correctly leaves provider restoration, real SSH/HTTPS repository transport, complete crash recovery, reservation release, command/workspace parity and exclusive bridge rollback open. I would not turn those acknowledged exclusions into additional blockers for this bounded increment.

**Fix the three action-boundary defects and submit the corrected head with focused regression evidence.** They contradict guarantees claimed for this increment itself; the cooperative-boundary qualification does not exclude them.



### external-review-2.md

# Issue 602 — implementation review of `aae7fb06` (console increment)

**Created:** 2026-09-07 · **Status:** `FINDING` · **Reviewer basis:** code inspection of the packet bytes only, plus local reproduction of git/tmux behaviour (git 2.43, tmux 3.4, Linux). No private-host authentication or process effect was reproduced; nothing below claims host verification.

**Packet integrity:** all 70 embedded files were reassembled from the segments; segment line counts matched the declared ranges and spot-checked SHA-256s (`cmd/zeo/terminal.go`, `internal/service/coordinator.go`, `internal/terminalactivation/store.go`) match the index. Line numbers below are original file lines. The snapshot does not compile standalone (`cmd/zeo/main.go` references commands outside the packet), so no Go test was run here.

## Verdict

**The activation core is sound. The action boundary and the evidence are not yet at the bar the packet describes.** Specifically:

- The nonce / kernel-peer / journal path (challenge single-delivery, atomic single-use redemption under flock + link, hash-linked append-only journal, `Authority: NONE` enforced at write and read, no code path from `terminal.*` to lifecycle admission) held up under adversarial reading. No accidental authority claim was found.
- The per-console `git`/`gh` entry point — the thing that makes "per-seat Git identity" true — has four bypasses that are reproducible from the bytes (H1–H3, M6). Two independent review passes found the nested-repository bypass separately.
- The activation handler has a deterministic liveness defect (H4) that, combined with the documented no-release rule, wedges a seat's workspace permanently on an ordinary slow network.
- The supplied evidence does not bind the canary runs to the review head, and the local `make verify` served `internal/service` and `internal/terminal` from the Go test cache (E1, E2).

**So: "acceptable console increment, full restoration withheld" is not yet supportable as written.** It becomes supportable after H1–H4 are corrected (all are small, local changes) and one canary is re-run with the head SHA printed in the log and `-count=1`. Nothing here approves restoration, admission, or production cutover; those remain open exactly as §9 of the packet states.

---

## Findings — code

### H1 · HIGH · `internal/seatprofile/action.go:80, 86, 102` — git long-option abbreviation defeats every commit refusal

Lines: `:80` `strings.HasPrefix(arg, "--author") || strings.HasPrefix(arg, "--committer") || strings.HasPrefix(arg, "--gpg-sign") || arg == "-S" || arg == "--no-verify"`; `:86` `strings.HasPrefix(arg, "--reuse-message") || strings.HasPrefix(arg, "--reedit-message")`; `:102` `amend = amend || arg == "--amend"`.

Git's parse-options accepts any unambiguous prefix of a long option. Reproduced (git 2.43, pinned author env set as the entry point sets it): `git commit --auth='Foreign <f@x>' -m x` → `author=Foreign <f@x> committer=Seat`; `git commit -m y --no-veri` → pre-commit hook skipped; `--reu=HEAD`, `--amen` (no `--reset-author` check triggers), `--gpg=<key>` all pass the guard. Also `--outp`, `--ext`, `--textc` for the diff/log family.

Invariant violated: brief §4 "refuses … hook bypass and unsupported author/signing changes"; `docs/console-action-boundary-20260907.md:21-23`; `.release/terminal-action-identity.md`. `action_test.go:19-35` tests only the spelled-out forms, so the suite is green with the bypass present.

Smallest correction: a denylist cannot enumerate abbreviations. For `commit` (and each allowlisted subcommand) refuse any argument beginning with `--` that is not an exact member of a small allowlist (`--message[=…]`, `--file[=…]`, `--amend`, `--reset-author`, `--signoff`, `--all`, `--verbose`, `--quiet`, `--dry-run`), the way `push` already does at `:63-67`. Add a table test containing `--auth=`, `--no-veri`, `--reu=`, `--amen`, `--gpg=`.

### H2 · HIGH · `cmd/zeo/terminal_tool.go:49-52, 76` and `internal/seatprofile/action.go:137, 151` — audit runs at the worktree root; git runs in the real cwd

Lines: `terminal_tool.go:49` `relative, err := filepath.Rel(spec.Workspace.Worktree.Path, cwd)` (prefix test only); `action.go:137` `CaptureWorkspace(ctx, runner, Workspace{Path: expected.Worktree.Path, …})` and `:151` `runner.Run(… query, l.Profile.Environment(), expected.Worktree.Path)` (config audit and `remote get-url` at the root); `terminal_tool.go:76` `syscall.Exec(path, append([]string{path}, args...), env)` with no chdir — git discovers the repository from cwd.

Sequence: (1) a nested repository exists under the worktree — a committed `.gitmodules` from any prior contributor, or `/usr/bin/git init sub` (absolute-path git is on the injected PATH, `terminal_tool.go:104`; `init` is not guarded because only the entry point is). (2) `sub/.git/config` sets `remote.origin.url` to any GitHub repo (or `url.*.insteadOf`, `credential.helper`, `core.hooksPath` — none of which the root audit sees). (3) `cd sub && git push origin x` through the entry point: argv passes, root audit passes, root `origin` passes; the exec'd git pushes the nested repo to the foreign URL authenticated by the pinned gh helper or the pinned SSH key.

Invariant violated: "fetch/push address the pinned origin" (`console-action-boundary-20260907.md:21`); "separate pinned routing digest" (brief §4). Found independently by two review passes.

Smallest correction: in `terminalTool`, run `git rev-parse --show-toplevel` and `--absolute-git-dir` with `Dir = cwd` and the profile env, and require dev/inode equality with `spec.Workspace.Worktree` and `Registration`; or `fchdir` to the checked descriptor and set `GIT_CEILING_DIRECTORIES` to its parent before exec.

### H3 · HIGH · `internal/seatprofile/action.go:110-117` — `gh` is not a bounded command set

Lines: `:110` `if args[0] != "api" && args[0] != "issue" && args[0] != "pr" && args[0] != "run"`; `:113` refuses only an `api` path that starts with `-`, contains `:`, or starts with `//`; `:117` refuses `-H`/`--header`/`--web`/`--hostname`/`checkout`.

Passes the guard: `gh api -X PUT repos/o/r/pulls/1/merge`, `gh api -X DELETE repos/o/r/git/refs/heads/main`, `gh api user/keys -X POST -f key=…` (persistent account access), `gh api graphql -f query='mutation{…}'`, `gh pr merge -R other/repo`, `gh run cancel`. `gh auth` is refused but `gh api` reproduces most of it.

Invariant violated: brief §4 "permits a bounded set of ordinary commands"; "alternative command-line remotes" are refused for git but `-R/--repo` is free for gh.

Smallest correction: for `gh api` refuse `-X/--method/-f/-F/--field/--raw-field/--input` and the `graphql` endpoint (GET only); refuse `-R/--repo` everywhere; enumerate the `pr`/`issue`/`run` subcommands allowed.

### H4 · HIGH · `internal/service/api.go:116` + `internal/service/terminal.go:239` — activation does network verification inside a 10 s connection deadline; a slow handshake commits ACTIVATED and loses the receipt

Lines: `api.go:116` `_ = conn.SetDeadline(time.Now().Add(10 * time.Second))` (server, whole connection, before the handler); `terminal.go:239` `_, proof, err := spec.Verify(ctx)` inside `activateConsole` — this runs `gh api … user` and `ssh -T git@github.com` (`profile.go:241, 252`, `ConnectTimeout=10` at `:181`); `terminal.go:247` `return store.Redeem(…)` links the ACTIVATED event before the response is written at `api.go:142`, whose error is discarded.

Sequence: child sends `terminal.activate`; DNS/GitHub/SSH takes ≥10 s (ssh alone is allowed 10 s to connect); `Redeem` succeeds and links `<id>-00000003.json`; `writeFrame` fails on the expired deadline; the child's read times out → `terminal_console.go:88` `activation_outcome_unresolved` → child exits, pane closes; any retry is `activation_replay_refused` (`terminal.go:230`). The journal stays ACTIVATED with no provider; `store.go:163` (`existing.Intent.Target == … || existing.Intent.WorkspaceIdentity == …`) then refuses every future launch for that session name *and that worktree* under any new spec, forever, because nothing writes `STOPPED`.

Invariant violated: "acknowledged receipt before provider exec" must not be lost by the coordinator's own normal operation; §3 "lost acknowledgement" is presented as a crash residual, but this is a fixed deadline shorter than the work the handler itself performs.

Smallest correction: do the cheap checks first (peer == `Binding.Child`, `processidentity.Verify(peer)`, nonce hash) and reuse the proof already captured ≤5 min earlier (`validVerification` permits it) rather than re-running network verification inside the deadline; or give `terminal.*` methods a per-method budget and refuse *without redeeming* when the remaining budget is below the verification timeout.

### M1 · MEDIUM · `cmd/zeo/terminal_console.go:76 → :114` — runtime-revision check happens after the single-use step

`:76` `nonce, err := terminalChallenge(ctx, root, id)` precedes `:114` `if receipt.Intent.RuntimeReleaseSHA != (buildidentity.ExecutableSource{}).Current().Revision`. The coordinator compares only the executable *path* at `terminal.go:178`. Sequence: daemon on build A; operator installs build B at the same path; launch → child B → challenge consumed → ACTIVATED committed → child exits at `:114`. Same permanent wedge as H4 via `store.go:163`. Correction: read `Status(id)` from the store before `terminalChallenge` and refuse on revision mismatch *before* the single-use step; optionally record the child executable's SHA-256 in the binding.

### M2 · MEDIUM · `internal/terminalactivation/store.go:163` — reservations are permanent for any non-completed intent, keyed on the worktree

Documented in brief §3 ("held indefinitely"), but the consequence is not stated: every failed launch (H4, M1, M3, a stray session name on the socket) makes the *assigned worktree* unlaunchable under any future spec. `Stopped` (`store.go:37`) is written by no non-test code; `Coordinator.Recover` never touches `terminal-activation`. Rated because the governing metric is operator cadence and the only recovery is undocumented hand-deletion of `<id>-*.json` + `<id>.spec`, which `store.go:375` (`journal_gap`) can turn into a whole-journal failure. Correction: an explicit journaled `terminal.release` → `STOPPED` for `RECOVERY_REQUIRED` / stale `CHILD_STARTED` / dead `ACTIVATED` intents that requires the recorded server/child to be provably absent; make `Begin` skip terminal-state intents.

### M3 · MEDIUM · `internal/service/terminal.go:171-179` — child identity is observed in the fork/exec race

`:171` `command.Output()` returns when tmux prints `#{pane_id}`, which happens after `fork()` but before the pane child's `execvp`. `:178` `binding.Child.Executable != c.Executable` then compares against the tmux image (Linux `/proc/<pid>/exe`, darwin `kern.procargs2`) and `:179` writes `RECOVERY_REQUIRED` — permanent per M2. Window is scheduler-sized but nonzero and the outcome is unrecoverable. Correction: bounded re-observe while `Child.Executable == spec.Tmux.Path`, or record CHILD_STARTED from the kernel peer at the first `terminal.challenge` (peer PID must equal `pane_pid`), which removes the guess entirely.

### M4 · MEDIUM · `internal/seatprofile/workspace.go:39-40` — `git config --worktree` fails in every linked-worktree layout

`for _, scope := range []string{"--local", "--worktree"}` → `git config --worktree --no-includes --null --list`. Reproduced (git 2.43): in any repository with more than one worktree and without `extensions.worktreeConfig=true`, this exits 128 (*"--worktree cannot be used with multiple working trees…"*), including in the main worktree. `VerifyWorkspace` therefore returns `workspace_query_failed` for the `git worktree add` layout the org uses and that the `Repository`/`Registration` inode split (`workspace_identity.go:62-79`) exists for. Every test uses a single-worktree `git init`. Fail-closed, so not a leak — an unusable claimed capability. Correction: read `--worktree` only when `extensions.worktreeConfig` is `true`; otherwise treat the scope as empty. Add a linked-worktree fixture.

### M5 · MEDIUM · `internal/service/terminal.go:263-264` — interpreter-launched providers can never reach PROVIDER_STARTED

`expected.Executable = spec.Provider.Path` compared to the observed exec image. Claude Code (`cli.js` behind `#!/usr/bin/env node`) and the npm `codex` wrapper leave the pane PID's image as `node` (codex additionally spawns a native child with a different PID). Status stays `UNVERIFIED`; `terminal_tool.go:41-42` then refuses every entry-point call with `tool_process_unbound`. The canary is a compiled Go probe, so the evidence cannot see this. Correction: document that the pinned provider must be the native binary (with the script as an argument), or bind the provider step on PID+birth and record the observed image rather than requiring image == spec path.

### M6 · MEDIUM · `internal/seatprofile/action.go:64` — `git push origin --prune --tags` deletes remote tags

`case "--set-upstream", "-u", "--dry-run", "--porcelain", "--prune", "--tags":`. Reproduced: after a local `git tag -d t1`, `git push --dry-run origin --prune --tags` → ` - [deleted] t1`. The `:ref` deletion refusal at `:71` is bypassed. Correction: drop `--prune` from the `push` allowlist (keep it for `fetch`).

### M7 · MEDIUM · `internal/seatprofile/workspace.go:109` — local config keys that execute programs are not audited; one executes inside the audit

The refusal list is `include.*, includeif.*, url.*, credential.*, http.*, https.*, protocol.*, core.sshcommand, core.gitproxy, core.askpass, core.fsmonitor`. Reproduced: a local `filter.evil.clean='sh -c …'` plus `.gitattributes '* filter=evil'` runs during `git status --porcelain` at `:86` — i.e. inside `VerifyWorkspace`, with the credential env — which falsifies `seat-profile-verification.md:71-72` ("inspected before status can invoke fsmonitor"). Also unaudited and reachable through allowed commands: `core.hooksPath`, `core.editor` (bare `git commit`), `core.pager`, `diff.external` (plain `git diff`; the `--ext-diff` refusal only covers log/show), `diff.*.textconv`, `filter.*.smudge`, `merge.*.driver`, `remote.origin.proxy`. Brief §4 declares a cooperative boundary and "existing hooks stay in effect"; still rated because a hook or filter inherits `GIT_SSH_COMMAND` and the gh helper config and can push anywhere with real git. Correction: extend `validateGitConfig` with those keys; run status with `-c core.fsmonitor=false -c filter.*` disabled where policy is "no local executables".

### M8 · MEDIUM (verify before acting) · `internal/seatprofile/profile.go:146` — `HOME` is retained; a `~/.netrc` would take precedence over the gh helper for HTTPS

`"HOME": p.Home` with `Home` validated only as an owned non-world-writable directory (`:102`), not as a dedicated seat home; the fixture uses one directory for everything. Git's HTTP layer enables libcurl's optional netrc lookup, so a `machine github.com` entry in `$HOME/.netrc` authenticates the transport before the configured helper is consulted. `HTTPS: "UNVERIFIED"` at `:265` is honest; `console-action-boundary-20260907.md:17` ("HTTPS Git uses the explicitly selected gh credential helper") is false whenever a netrc exists. Not reproduced here (no GitHub access); reproduce with a disposable repo before relying on it. Correction: refuse a profile `home` that equals the invoking user's home or contains `.netrc`; or refuse HTTPS remotes until the transport test exists.

### L1 · LOW · `internal/service/terminal.go:229-239` — network verification before any cheap peer/nonce check

Any same-UID socket client can loop `terminal.activate {id, nonce:"x"}` and burn the seat's GitHub API/SSH quota, and make H4 more likely for the real child. Free hardening: check `peer == state.Binding.Child`, `processidentity.Verify(peer)`, and the nonce hash before `spec.Verify`.

### L2 · LOW · `cmd/zeo/terminal_tool.go:19-70` — entry point never checks build identity

The child (`terminal_console.go:57`) and coordinator (`terminal.go:111`) refuse dirty builds; the tool symlinks point at `os.Executable()` (`:131`), so a replaced binary at that path becomes the git/gh entry point unchecked. Reuse `Validate()` + `event.Intent.RuntimeReleaseSHA`.

### L3 · LOW · `internal/seatprofile/workspace.go:63` / `workspace_identity.go:38-41` — two worktrees can be bound to one branch

The registration count checks only the caller's own path, and the reservation key is worktree dev/inode only. `git worktree add -f ../wt2 <branch>` gives two seats "exclusive" reservations on one branch (after M4 is worked around). Refuse when any other registration lists the same branch.

### L4 · LOW · `internal/service/terminal.go:145, 170` — one shared runtime tmux server carries the first seat's profile env

Socket is `<RuntimeRoot>/terminal.sock` (per runtime root, not per seat); `command.Env = profile.Profile.Environment()` on `new-session` seeds the server's global environment, inherited by every later seat's pane child and visible via `tmux show-environment -g` (includes seat A's `HOME`, `GH_CONFIG_DIR`, `GIT_SSH_COMMAND` with the key path). The child rebuilds its env (`terminal_console.go:125-131`), so no credential crosses — the exposure is real, the leak is not. Give tmux a minimal env as `consoleBinding` does (`:296`).

### L5 · LOW · `internal/terminal/inventory.go:31-32, 78` — inspect/plan/status run unpinned `tmux` from PATH with ambient env

The launch path pins tmux by path + SHA-256; the inspection path does not. Read-only, so evidence integrity rather than control. Take `--tmux <abs>` and validate with `seatprofile.ValidateExecutable`.

### L6 · LOW · `internal/seatprofile/profile.go:149` — `GIT_ALLOW_PROTOCOL=file:https:ssh` admits `file:` remotes and submodules; combined with H2 a nested repo can fetch local paths. Drop `file` unless needed.

### N1 · NOTE · `internal/terminalactivation/store.go:158` — `existing.Intent != intent` struct compare includes `time.Time` monotonic bits and a fresh `NonceHash` per launch, so the same-intent idempotent branch is unreachable; repeat-launch semantics live only in `terminal.go:117`. Harmless; document or drop.

### N2 · NOTE · darwin `Executable` is the exec-time path string (`identity_darwin.go:38`), not the image; Linux gets ` (deleted)` on unlink, darwin gets nothing on rename-replace. Brief §4 admits non-atomic resolution.

### N3 · NOTE · `docs/terminal-restoration-transitions-20260907.md` says "the nonce is scrubbed before exec" and "provider-start intent … durable record before effect". Neither exists in code: exec replaces the image (adequate), and exec follows the receipt directly with no provider-start record. Label the doc as design or align the wording.

---

## Findings — evidence

### E1 · BLOCKER (evidence) · nothing in the packet binds the canary runs to `aae7fb06`

`internal/service/terminal_live_test.go:26-317` never prints or asserts the coordinator's `runtime_release_sha`, the test binary digest, or the tmux digest; the logs (evidence appendix, "Profile master"/"Profile sparring" headers) carry no revision. `launchConsole` requires *a* clean build (`terminal.go:110`) and the child requires that its revision equal the coordinator's (`terminal_console.go:114`) — both from the same binary, so any clean build of any commit passes. "Clean binary from aae7fb0" is operator narration. Missing evidence: a `status` line in the log showing `runtime_release_sha=aae7fb06…`, or the test asserting it against an env-supplied expected SHA.

### E2 · HIGH (evidence) · the local `make verify` served the packages under review from the test cache

Log: `internal/service (cached)`, `internal/terminal (cached)`, while `cmd/zeo` and `internal/seatprofile` and `internal/terminalactivation` ran fresh. `Makefile:271` is `go test -race ./...` without `-count=1`. The service suite builds `cmd/zeo` inside the test via a child `go build` (`recovery_test.go:78`), whose inputs the Go cache does not track — a cached `internal/service` verdict can be stale relative to `cmd/zeo` bytes that demonstrably changed. Missing evidence: `go test -count=1 -race ./internal/service ./internal/terminal ./cmd/zeo` on the final tree. Add `-count=1` to `verify-go`.

### E3 · HIGH (evidence) · no CI job runs any live canary; the only live evidence is the two operator-run logs

`ci.yml:36-45` → `make verify-go`; `terminal_live_test.go:27` skips without `ZEO_RUN_CONSOLE_TEST=1`, `live_tmux_test.go:17` without `ZEO_RUN_TMUX_TEST=1`; neither is set in `Makefile` or `ci.yml`; `macos-unit1` runs only `-run TestRealLaunchdSmoke`. Non-verbose `go test` prints no SKIP lines, so the skips are invisible in every supplied log. The `zeo`/`zeo-deep-governance` workflow is not in the snapshot, so its SKIPPED reason is not derivable from the packet.

### E4 · HIGH (evidence) · the canary's author-identity claim is weaker than stated

`terminal_live_test.go:280` asserts `CANARY_GIT_COMMIT ok=true`, `CANARY_OVERRIDE_REFUSED=true`, and that `AuthorName` appears *anywhere* in the scrollback. It does not assert the `CANARY_GIT_AUTHOR` line, never checks `AuthorEmail`, and never reads the commit back (`git log -1 --format=%an <%ae>`). The name searched for is the value the wrapper injects via `GIT_AUTHOR_NAME`, so the check confirms plumbing, not attribution. Override refusal is one form: `git -c user.name=Foreign status` (`consoleprobe/main.go:28`), which hits the subcommand allowlist — it does not exercise H1. Missing: assert the AUTHOR line and read `%an <%ae>` through the wrapper; add an abbreviated-option probe.

### E5 · HIGH (evidence) · fault injection covers one of five journal writes; no test covers any coordinator-death window inside the chain

The fault hook is reachable only from `Redeem` (`store_test.go:163-198`); `Begin`, `Advance→RESERVED`, `Advance→CHILD_STARTED`, `RecordProvider` are never faulted. Untested windows: coordinator death between `Begin` and `Advance` (`terminal.go:155-158`); between `new-session` and the CHILD_STARTED record (`:171-188`, a live pane the journal doesn't know); holding the in-memory nonce (`:186`); child failure after ACTIVATED (`terminal_console.go:119-146`). The three `RecoveryRequired` transitions in `launchConsole` (`:166, 173, 179`) are `_, _ =` and untested. `recovery_test.go` contains no terminal-activation tests. The live SIGKILL is from PROVIDER_STARTED only (`terminal_live_test.go:283`), which mostly proves tmux owns the process. Brief §5's "error-injected journal write/sync/link tests" overstates coverage.

### E6 · MEDIUM (evidence) · mutation-survivable and circular tests

`TestChallengeRequiresExactLiveChild` "wrong birth" (`terminal_test.go:101-105`): stubbing `state.Binding.Child != peer` leaves `processidentity.Verify(peer)` to refuse and vice versa — a single stub survives. `TestActionRechecksConfig…` (`action_test.go:70-73`): `core.sshCommand` refusal is asserted before `origin` exists, so stubbing `validateGitConfig` still yields `action_remote_unavailable`. `TestKernelProcessIdentityAndBirthRefusal` (`identity_test.go:25-28`) fails `Verify` for *any* altered Birth string. `TestContractFixturesCarryExactDerivedIdentities` recomputes expected IDs with `derivedID` on the same data (circular). No test drives `terminal.activate` through the socket from a non-child peer: store tests prove `Redeem` compares its *arguments*, not that the arguments are kernel-derived. Discriminating tests that would break under a stub: `store_test.go:84-115` (peer/birth/nonce/profile/server/expired), `:53-70` (replay after reopen), `:117-161` (competing reservation), `workspace_identity_test.go` (same-path replacement), `action_test.go:11-42` (spelled-out arg refusals), `profile_test.go:71-85` (ambient env drop).

### E7 · MEDIUM (evidence) · the "nonce did not reach the provider" instrument checks for the literal string `--nonce`

`consoleprobe/main.go:15` and `terminal_live_test.go:249` search for `--nonce`, a flag the v2 design never emits anywhere, so the check can only be green. Code inspection *does* support the claim (`terminal_console.go:125-131, 144`; `service/terminal.go:163`; `store.go:52` stores only the hash) — this is `PRESENT_BEHAVIOR_UNVERIFIED`-by-test, not a leak. Have the probe SHA-256 every env value and argv element; compare to `Intent.NonceHash`.

### E8 · NOTE · Claude auth probe `loggedIn:false / authMethod:none`

The console env is built from scratch with `HOME=profile.Home`. In that context Claude found neither an OAuth session nor an API key, so a real Claude provider launched through this exact path with this profile would start unauthenticated. Read "not retried" as "real provider not attempted"; the packet says as much in §5.

### E9 · NOTE · Principal-pane preservation is asserted only when `ZEO_TEST_PRESERVE_*` are set (`terminal_live_test.go:34-61`) and the log prints nothing either way; the reproduction block says they were set, the log cannot confirm it.

---

## Checked and found sound (with lines)

- Nonce: 32 random bytes, only the SHA-256 enters `Intent.NonceHash` (`store.go:134-141`, `terminal.go:154`); raw nonce lives only in `c.terminalNonces` (`terminal.go:186`) and child memory; delete-on-read under mutex (`:213-218`); restart empties the map; never in tmux argv (`:163`), env (`terminal_console.go:125-131`), journal, or logs (no request/response logging in `api.go`/`coordinator.go`; errors are fixed codes `terminal.go:78-92`).
- Redemption: `store.go:210-234` under flock with Lstat/SameFile re-check (`:287-314`), `O_EXCL` temp, fsync, `Link` (EEXIST refuses), dir fsync (`:418-458`); post-link fault returns `commit_ambiguous` and the reopened journal shows ACTIVATED; `Advance` cannot mint ACTIVATED/PROVIDER_STARTED (`:190`); constant-time nonce compare (`:220`).
- Peer: UID from `SO_PEERCRED`/`LOCAL_PEERCRED` (`peer_linux.go:21`, `peer_darwin.go:21`), PID from the kernel, `Observe` double-reads and refuses `(deleted)` (`identity_linux.go:44-66, 98-104`; `identity_darwin.go:20-45, 171-173`); `Peer` cross-checks socket UID (`identity.go:26`); challenge requires `state.Binding.Child == peer` and re-`Verify` (`terminal.go:208`); redemption requires `peer == Binding.Child && live == Binding` with live re-observed by pane id (`:295-315`); "other" platform refuses all `terminal.*` (`identity_other.go:10-15`, `api.go:132-136`). Client verifies coordinator UID + executable before sending the nonce (`api.go:153-158`).
- Journal: canonical-bytes check, sequence/intent/`PreviousDigest`/`allowed()` chain (`store.go:375`), unknown fields rejected (`:360`), `Authority == "NONE"` enforced at write (`:167, 365`) and read (`:273`, `terminal.go:271`), checked by the child (`terminal_console.go:107`); spec refuses extra `authority` fields (`spec_test.go:31`).
- No respawn / no authority: the only `new-session` is `terminal.go:163`, reached only on `intent_missing` (`:117-124`); `consoleStatus` only runs `display-message`; `Coordinator.Recover` never touches `terminal-activation`; `handleTerminal` is dispatched before the lifecycle switch (`coordinator.go:240-242`) and `service/terminal.go` imports no `lifecycle`; `zeo actor endpoint launch` (`main.go:164-204`) is the only path to an ActorEndpoint and requires explicit facts.
- Workspace: bound on worktree, common-dir, and git-dir dev/inode, symbolic-ref, HEAD, status digest (double-read), sorted remote digest (`workspace_identity.go:58-122`); re-checked at prepare, pre- and post-reservation, child pre-challenge and post-receipt, coordinator at activation, and every tool use; the "checked descriptor" claim is true — `OpenDirectory` fstat-compares the opened fd and `terminal_console.go:141` uses `directory.Chdir()` on it. Detached HEAD, dirty tree, and same-path replacement refuse (reproduced).
- Environment: built from a literal map, `os.Environ` never read (`profile.go:145-165`); `GIT_CONFIG_GLOBAL/SYSTEM=/dev/null` + `GIT_CONFIG_NOSYSTEM`; `credential.helper=""` reset precedes the gh helper; `GIT_SSH_COMMAND` outranks `core.sshCommand`; SSH uses `-F /dev/null`, `-i`, `IdentitiesOnly`, `IdentityAgent=none`, `BatchMode`, `StrictHostKeyChecking=yes`, pinned known_hosts, `GlobalKnownHostsFile=/dev/null` (`:179-184`); paths refuse shell metacharacters (`:135`); gh `hosts.yml`/`config.yml` digest-pinned and rechecked around the network calls (`:234, 258`) so an ambient `gh auth switch` on that dir is caught.
- Push guard: `origin` positional required; `+`, `:`, `://`, `@`, space refused; `--force`, `--force-with-lease`, `--force-if-includes`, `--repo=`, `--receive-pack` refused (`action.go:58-74`); `remote`, `worktree`, `checkout`, `switch`, `rebase`, `cherry-pick`, `am`, `format-patch`, `send-email`, `reset`, `tag`, `submodule`, `update-ref`, global `-c`/`-C`/`--config-env`/`--git-dir`/`--work-tree` and aliases refused because `args[0]` must be an allowlisted subcommand.
- Secrets: every error is a fixed code; subprocess output is parsed, never wrapped; `Verification` JSON carries no paths; `main.go:25` prints only the code.

## What would close this to "acceptable console increment"

1. H1 (allowlist commit options), H3 (bound `gh`), M6 (drop `--prune` from push) — one file, plus a table test that includes the abbreviated forms.
2. H2 — toplevel/git-dir identity check at the entry point.
3. H4 + L1 + M1 — cheap checks first, reuse the fresh proof, revision check before the single-use step.
4. M4 — `--worktree` gated on `extensions.worktreeConfig`, with a linked-worktree fixture, since that is the layout the seats will actually run in.
5. Re-run the two canaries once with the head SHA in the log and `-count=1`, asserting the AUTHOR line (E1, E2, E4).

Everything else (M2 release path, M3, M5, M7, M8, the crash matrix in E5) belongs to the still-open SOW-01 acceptance and should be tracked there, not folded into this increment.


## Corrected source at 296e92a12e94d7e8d3d7bb363d4e342752847619

### Source: `.github/workflows/ci.yml`

SHA-256: `a7da76040c0a76fe31b7a5edb6bc1a96940fc6829a282c687746b0b291ef1b1a`. Original lines: 1–62.

```text
name: CI

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]
    types: [opened, synchronize, reopened, ready_for_review]

concurrency:
  group: ci-${{ github.event.pull_request.number || github.run_id }}
  cancel-in-progress: ${{ github.event_name == 'pull_request' }}

jobs:
  python:
    if: ${{ github.event_name != 'pull_request' || github.event.pull_request.draft == false }}
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: astral-sh/setup-uv@v5
        with:
          enable-cache: true
      - name: Sync
        run: uv sync --group dev

      - name: Monorepo project registry
        run: make verify-projects

      - name: Python verification and distribution coexistence
        run: make verify-python

  go:
    if: ${{ github.event_name != 'pull_request' || github.event.pull_request.draft == false }}
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: actions/setup-go@v5
        with:
          go-version: "1.27.0"
          cache: true
      - name: Go verification and portable crash recovery
        run: make verify-go

  macos-unit1:
    if: ${{ github.event_name != 'pull_request' || github.event.pull_request.draft == false }}
    runs-on: macos-14
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: actions/setup-go@v5
        with:
          go-version: "1.27.0"
          cache: true
      - name: Require Apple Silicon
        run: test "$(uname -m)" = "arm64"
      - name: Real launchd Unit 1 gate
        run: make go-unit1-gate-macos
```

### Source: `.github/workflows/zeo.yml`

SHA-256: `b4b5c4c1040b914bdc5b591a36df0f6ee5abd79686528e8f77ccf6f71b9df848`. Original lines: 1–168.

```text
name: zeo

on:
  pull_request:
    types: [opened, synchronize, reopened, ready_for_review]
  push:
    branches: [main]
  workflow_dispatch:
    inputs:
      deep_governance:
        description: "Run explicit changed-file SOW/ruling validation"
        required: false
        type: boolean
        default: false

concurrency:
  group: zeo-${{ github.event.pull_request.number || github.run_id }}
  cancel-in-progress: ${{ github.event_name == 'pull_request' }}

jobs:
  zeo:
    name: zeo
    if: ${{ github.event_name != 'pull_request' || github.event.pull_request.draft == false }}
    runs-on: ubuntu-slim
    timeout-minutes: 5
    steps:
      - name: Checkout
        uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: Install uv
        uses: astral-sh/setup-uv@v5
        with:
          enable-cache: true

      - name: Install zero-employee (zeo) from checkout
        run: uv tool install .

      - name: ZEO CLI smoke
        run: uv tool run --from zero-employee zeo --version

      - name: Required changed-governance gate
        env:
          NO_COLOR: "1"
        run: |
          set -euo pipefail
          if [ "${{ github.event_name }}" = "pull_request" ]; then
            BASE="${{ github.event.pull_request.base.sha }}"
            HEAD="${{ github.event.pull_request.head.sha }}"
            RANGE="${BASE}...${HEAD}"
          elif [ "${{ github.event_name }}" = "workflow_dispatch" ]; then
            git fetch origin main
            BASE="$(git merge-base origin/main HEAD)"
            RANGE="${BASE}...HEAD"
          else
            BEFORE="${{ github.event.before }}"
            if [ -z "$BEFORE" ] || [ "$BEFORE" = "0000000000000000000000000000000000000000" ]; then
              git fetch origin main
              BASE="$(git merge-base origin/main HEAD)"
              RANGE="${BASE}...HEAD"
            else
              RANGE="${BEFORE}...${{ github.sha }}"
            fi
          fi

          CHANGED=$(uv run python scripts/changed_governance.py --range "$RANGE")
          if [ -z "$CHANGED" ]; then
            echo "No changed sow/ or ruling/ .md files in this range."
            exit 0
          fi

          echo "Files to check:"
          echo "$CHANGED"
          echo ""

          COMMIT_CHECK_PATHS=()
          while IFS= read -r f; do
            [ -z "$f" ] && continue
            [ -f "$f" ] || continue
            COMMIT_CHECK_PATHS+=("$f")
          done <<< "$CHANGED"

          if [ "${#COMMIT_CHECK_PATHS[@]}" -gt 0 ] && ! uv run zeo --commit-check "${COMMIT_CHECK_PATHS[@]}"; then
            echo "One or more sow/ruling files failed zeo --commit-check." >&2
            exit 1
          fi

          echo ""
          echo "Required CI validated changed SOW/ruling files. The manual deep gate remains available through workflow dispatch."

  zeo-deep-governance:
    name: zeo-deep-governance
    if: ${{ github.event_name == 'workflow_dispatch' && inputs.deep_governance }}
    runs-on: ubuntu-latest
    timeout-minutes: 10
    steps:
      - name: Checkout
        uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: Install uv
        uses: astral-sh/setup-uv@v5
        with:
          enable-cache: true

      - name: Install zero-employee (zeo) from checkout
        run: uv tool install .

      - name: Corpus-wide integrity check (ruling/SOW n-collisions)
        run: |
          if [ -f "claude-md/CLAUDE.md" ]; then
            uv tool run --from zero-employee zeo --commit-check-corpus
          else
            echo "No claude-md/CLAUDE.md marker — this repo is not a zeo corpus root, nothing to check."
          fi

      - name: Per-file commit-check (changed sow/ and ruling/ files)
        env:
          NO_COLOR: "1"
        run: |
          set -euo pipefail
          if [ "${{ github.event_name }}" = "pull_request" ]; then
            BASE="${{ github.event.pull_request.base.sha }}"
            HEAD="${{ github.event.pull_request.head.sha }}"
            RANGE="${BASE}...${HEAD}"
          elif [ "${{ github.event_name }}" = "workflow_dispatch" ]; then
            git fetch origin main
            BASE="$(git merge-base origin/main HEAD)"
            RANGE="${BASE}...HEAD"
          else
            BEFORE="${{ github.event.before }}"
            if [ -z "$BEFORE" ] || [ "$BEFORE" = "0000000000000000000000000000000000000000" ]; then
              git fetch origin main
              BASE="$(git merge-base origin/main HEAD)"
              RANGE="${BASE}...HEAD"
            else
              RANGE="${BEFORE}...${{ github.sha }}"
            fi
          fi

          CHANGED=$(uv run python scripts/changed_governance.py --range "$RANGE")

          if [ -z "$CHANGED" ]; then
            echo "No sow/ or ruling/ .md files changed in this range — nothing to lint."
            exit 0
          fi

          echo "Files to check:"
          echo "$CHANGED"
          echo ""

          FAILED=0
          while IFS= read -r f; do
            [ -z "$f" ] && continue
            [ -f "$f" ] || continue
            echo "-- checking $f --"
            if ! uv tool run --from zero-employee zeo --commit-check "$f"; then
              echo "-- FAILED: $f --"
              FAILED=1
            fi
          done <<< "$CHANGED"

          if [ "$FAILED" -ne 0 ]; then
            echo "One or more sow/ruling files failed zeo --commit-check." >&2
            exit 1
          fi
```

### Source: `.release/seat-profile-verification.md`

SHA-256: `4ceede0f27bf6b34af36ae85f1c3b31a19cec8f59024987d036f4ec693248cc4`. Original lines: 1–8.

```text
# Verify explicit host credential profiles

kind: minor

Add terminal profile-check with pinned host files, bounded authentication evidence,
fresh process-local identity settings and explicit workspace verification. Refuse
unsafe filesystem paths, identity drift and local Git authentication overrides;
do not infer HTTPS permission, actor activation or organizational authority.
```

### Source: `.release/terminal-action-identity.md`

SHA-256: `e91bbc8e0eb596b2fb4a47a4e0cd42b14b8692e22eaf00b305d03e9d5a34bf9e`. Original lines: 1–11.

```text
# Recheck console identity at the Git action boundary

kind: minor

Install per-console Git and GitHub CLI entry points that rebuild the pinned
credential environment, require a descendant of the activated provider, and
recheck workspace, branch, remote-routing and profile identity before execution.
Network operations refresh API and SSH authentication before final revalidation.
Console spec v2 adds a remote-routing digest; v1 specs require explicit replanning.
This cooperative command boundary does not grant effect authority or sandbox
same-user processes. Unsupported identity overrides and signing policies refuse.
```

### Source: `.release/terminal-activation-journal.md`

SHA-256: `b2431b830f476bd1c31a73c254f4a38cf92558a40bc19f8abdf2ee1388fb886c`. Original lines: 1–7.

```text
# Journal single-use terminal launcher activation

kind: no-user-change

Add kernel process/Unix-peer identity and an append-only, process-fenced activation
journal with exclusive target/workspace reservations and single-use nonce redemption.
These internal components do not yet launch providers or grant actor authority.
```

### Source: `.release/terminal-commit-option-clusters.md`

SHA-256: `bbad47f067ccea7974248a095ad594ad8a82f128dfdd0419e2498ba14000fc8d`. Original lines: 1–7.

```text
# Refuse compact commit author overrides

kind: patch

Reject attached and clustered Git commit options that can reuse another commit's
author, including -CHEAD, -cHEAD and -aCHEAD. The console command guard accepts only
known message/file short-option forms and standalone supported flags.
```

### Source: `.release/terminal-console-canary-readiness.md`

SHA-256: `468b71a7cc3d12c6215f4430c0363f78801ff7736fec05c7699cb88bb6e37967`. Original lines: 1–8.

```text
# Distinguish process observation from console readiness in the live canary

kind: no-user-change

Wait for the disposable provider's explicit startup acknowledgement and tmux's
session-changed event before exercising client detach. Inspect joined scrollback
for terminal assertions instead of assuming the initial screen remains visible.
Runtime process status still reports observed execution, not provider readiness.
```

### Source: `.release/terminal-inspection-cli.md`

SHA-256: `c5911d70c97d369b4cb6806cc16081cea5142984eda402a3ac8e1eb824c50faa`. Original lines: 1–7.

```text
# Inspect inherited tmux seats from the runtime CLI

kind: minor

Expose terminal inspect, plan and status using explicit socket selection and
executable provenance. Plans persist only terminal evidence; current status
refuses changed panes and never grants actor or credential authority.
```

### Source: `.release/terminal-operator-console.md`

SHA-256: `5919d7c77bec628d0433882dc193bdc3d65d90c4a510f2b44e2e68cf7ea7b862`. Original lines: 1–10.

```text
# Launch explicitly configured operator consoles

kind: minor

Wire private pinned console specifications to the runtime coordinator. Launches
reserve targets and workspaces before creating a new tmux session, authenticate
the launcher using kernel peer identity, deliver a single-use challenge outside
tmux metadata, and record provider process evidence separately from activation.
Status reconciles an already activated provider after coordinator interruption;
no terminal operation admits an actor or automatically retries an ambiguous spawn.
```

### Source: `.release/terminal-os-process-start.md`

SHA-256: `d5204e2636a04e9b371becb6ef5b7fddcce8adda850899e9d582e4f6c9372085`. Original lines: 1–9.

```text
# Use actual OS process start evidence for tmux inventory

kind: breaking

Replace the nonexistent tmux pane_created format with OS process-start observations
and bracket collection to reject server, topology or process drift. Terminal
observation and adoption-plan v2 explicitly name pane_process_started_at and
second-precision OS evidence. Historical v1 schemas and fixtures are preserved;
old records require a fresh v2 observation instead of inferred migration.
```

### Source: `.release/terminal-review-corrections.md`

SHA-256: `6dc685a126f367d73d94fea0f48a924e20b08930f633bf20782236d136f80867`. Original lines: 1–8.

```text
---
kind: patch
---

Correct operator-console action guards for exact options, actual repository cwd,
configured push behavior and read-only gh scope. Reuse fresh launch authentication
for local activation, check build revision before nonce delivery, support linked
worktrees, and bind uncached live-canary evidence to the reviewed runtime revision.
```

### Source: `Makefile`

SHA-256: `57e25aeb84f0492ef0a3747161db3bbf10a557244af25bc4a29d75248dc1c115`. Original lines: 1–350.

```text
# ============================================================
# sovereignagents — zeo Makefile
# ============================================================

GREEN  := $(shell tput -Txterm setaf 2 2>/dev/null || echo "")
YELLOW := $(shell tput -Txterm setaf 3 2>/dev/null || echo "")
WHITE  := $(shell tput -Txterm setaf 7 2>/dev/null || echo "")
BLUE   := $(shell tput -Txterm setaf 4 2>/dev/null || echo "")
RED    := $(shell tput -Txterm setaf 1 2>/dev/null || echo "")
RESET  := $(shell tput -Txterm sgr0 2>/dev/null || echo "")

SHELL := /bin/bash

VENV_NAME := .venv
REPO_ROOT := $(shell pwd)
PYTHON := $(REPO_ROOT)/$(VENV_NAME)/bin/python
UV := $(shell command -v uv 2>/dev/null || echo "uv")

# APP-V0 never reads a secret from Make. The transaction contains only
# non-secret identifiers and governed receipts; the private key stays in the
# macOS Keychain. Use an absolute path so a wrong checkout cannot select an
# unintended file.
APP_V0_TRANSACTION ?=
APP_V0_CONFIRM ?=
CI_USAGE_ROOT ?= $(HOME)/.local/share/zeo
CI_USAGE_SNAPSHOT ?=
CI_USAGE_DATE ?=

SRC := src/zero_employee
TESTS := tests

.DEFAULT_GOAL := help

help: ## Show this help menu
	@echo ""
	@echo "${YELLOW}zero-employee — Development & Governance Guide${RESET}"
	@echo ""
	@echo "${YELLOW}Setup:${RESET}"
	@echo "  ${GREEN}make setup${RESET}             - Full dev setup (venv + editable install + dev deps)"
	@echo "  ${GREEN}make check-env${RESET}         - Verify virtual environment & imports"
	@echo ""
	@echo "${YELLOW}THE GATE (run before every commit):${RESET}"
	@echo "  ${GREEN}make verify${RESET}            - Umbrella gate (project registry + active projects)"
	@echo "  ${GREEN}make verify-projects${RESET}   - Validate monorepo project topology"
	@echo "  ${GREEN}make verify-runtime${RESET}    - zeo-runtime gate (Python + Go)"
	@echo "  ${GREEN}make verify-app${RESET}        - Build and test the frontend-only voice POC"
	@echo "  ${GREEN}make verify-python${RESET}     - Python format, lint, tests, and distribution"
	@echo "  ${GREEN}make verify-go${RESET}         - Go format, vet, race tests, and crash gate"
	@echo "  ${GREEN}make meeting-runtime-test${RESET} - Focused meeting ledger, protocol, and socket tests"
	@echo "  ${GREEN}make verify-full${RESET}       - Clean caches + reinstall + full verify"
	@echo ""
	@echo "${YELLOW}Individual Checks:${RESET}"
	@echo "  ${GREEN}make format${RESET}            - Auto-fix code formatting (ruff)"
	@echo "  ${GREEN}make format-check${RESET}      - Check formatting only"
	@echo "  ${GREEN}make lint${RESET}              - Run ruff linting checks"
	@echo "  ${GREEN}make typecheck${RESET}         - Run mypy type checking"
	@echo "  ${GREEN}make test${RESET}              - Run pytest suite via uv"
	@echo "  ${GREEN}make dogfood${RESET}           - Run zeo on sovereignagents corpus"
	@echo ""
	@echo "${YELLOW}Tool Installation:${RESET}"
	@echo "  ${GREEN}make install-tool${RESET}      - Install zeo globally via uv tool"
	@echo ""
	@echo "${YELLOW}APP-V0 GitHub delivery:${RESET}"
	@echo "  ${GREEN}make app-v0-help${RESET}       - Print the safe activation sequence"
	@echo "  ${GREEN}make app-v0-build${RESET}      - Build the local Go delivery binary"
	@echo "  ${GREEN}make app-v0-daemon-status${RESET} - Report launchd state without changing it"
	@echo "  ${GREEN}make app-v0-preflight APP_V0_TRANSACTION=/absolute/path.json${RESET}"
	@echo "                            - Check local prerequisites without contacting GitHub"
	@echo ""
	@echo "${YELLOW}CI usage measurement:${RESET}"
	@echo "  ${GREEN}make ci-usage-help${RESET}       - Print the safe CI-C2 receipt walkthrough"
	@echo "  ${GREEN}make ci-usage-record CI_USAGE_SNAPSHOT=/absolute/path.json${RESET}"
	@echo "  ${GREEN}make ci-usage-show CI_USAGE_DATE=YYYY-MM-DD${RESET}"
	@echo ""
	@echo "${YELLOW}Clean:${RESET}"
	@echo "  ${GREEN}make clean-caches${RESET}      - Remove test/lint caches and pyc files"
	@echo "  ${GREEN}make clean${RESET}             - Remove build artifacts and caches"
	@echo "  ${GREEN}make clean-all${RESET}         - Remove build artifacts and .venv"
	@echo ""
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z0-9_.-]+:.*## / {printf "  ${YELLOW}%-20s${GREEN}%s${RESET}\n", $$1, $$2}' $(MAKEFILE_LIST)
	@echo ""

.PHONY: env
env: ## Create virtual environment using uv
	@echo "${BLUE}Creating virtual environment with uv...${RESET}"
	# --clear: never prompt when .venv already exists. An interactive "replace it?"
	# confirmation during `make verify-full` leaves leftover keystrokes (e.g. typing
	# "yes" when only "y" is consumed) in the shell buffer as a bogus next command.
	@$(UV) venv --clear $(VENV_NAME)
	@echo "${GREEN}✓ Virtual environment created in $(VENV_NAME)${RESET}"

.PHONY: install
install: ## Install zeo in editable mode, plus the dev dependency group
	@echo "${BLUE}Installing zero-employee in editable mode...${RESET}"
	@if [ ! -d "$(VENV_NAME)" ]; then $(MAKE) --no-print-directory env; fi
	@$(UV) pip install -e . --python $(PYTHON)
	@$(UV) pip install --group dev --python $(PYTHON)
	@echo "${GREEN}✓ zeo installed${RESET}"

.PHONY: hooks
hooks: ## Activate the tracked git hooks in .githooks (survives a fresh clone)
	@echo "${BLUE}Activating tracked git hooks...${RESET}"
	@git config core.hooksPath .githooks
	@chmod +x .githooks/* 2>/dev/null || true
	@echo "${GREEN}✓ core.hooksPath = .githooks (pre-commit: format+lint, pre-push: tests + changed governance files)${RESET}"

.PHONY: setup
setup: ## Create environment and install all dependencies
	@echo "${BLUE}Setting up zeo development environment...${RESET}"
	@$(MAKE) --no-print-directory env
	@$(MAKE) --no-print-directory install
	@$(MAKE) --no-print-directory hooks
	@$(MAKE) --no-print-directory check-env

.PHONY: check-env
check-env: ## Verify virtual environment is active and zero_employee is importable
	@echo "${BLUE}Checking environment...${RESET}"
	@if [ ! -f "$(PYTHON)" ]; then echo "${RED}Virtual environment not found at $(PYTHON). Run 'make setup'.${RESET}"; exit 1; fi
	@$(PYTHON) --version
	@$(PYTHON) -c "import zero_employee; print(f'OK: zero_employee at {zero_employee.__file__}')" || (echo "${RED}Import failed — run 'make setup'${RESET}" && exit 1)
	@echo "${GREEN}✓ Environment check passed${RESET}"

.PHONY: verify
verify: verify-projects verify-runtime ## Umbrella verification gate: topology + every ACTIVE project
	@echo ""
	@echo "${GREEN}=== make verify GREEN (registry + active projects) ===${RESET}"

.PHONY: verify-projects
verify-projects: ## Validate projection-only project manifests and path ownership
	@$(UV) run python scripts/check_project_registry.py

.PHONY: verify-runtime
verify-runtime: verify-python verify-go ## zeo-runtime gate: Python compatibility plus Go runtime

.PHONY: verify-app
verify-app: app-test app-build ## Build and test the frontend-only ZEO voice POC
	@echo "${GREEN}=== make verify-app GREEN ===${RESET}"

.PHONY: app-build app-test app-local-voice app-local-voice-models app-local-summary-model app-local-summary-test app-local-voice-test app-recording-transcriber-test app-live-speech-test protocol-check
app-build: ## Build the native ZEO app without launching it
	@NO_LAUNCH=1 ./app/ZEOPlayground/build-playground.sh

app-test: ## Run deterministic voice-command and architecture checks
	@./app/ZEOPlayground/test-playground.sh

app-local-voice: ## Build pinned llama.cpp and the native NeuCodec decoder
	@./app/ZEOPlayground/build-local-voice.sh

app-local-voice-models: ## Fetch gated NeuTTS weights and verify upstream digests
	@./app/ZEOPlayground/prepare-local-voice.sh

app-local-summary-model: ## Fetch the pinned local meeting-summary model
	@./app/ZEOPlayground/prepare-local-summary.sh

app-local-summary-test: ## Exercise llama.cpp summary generation against a grounded meeting fixture
	@./app/ZEOPlayground/test-local-summary.sh

app-local-voice-test: ## Verify native binaries, linkage, refusal and installed model digests
	@./app/ZEOPlayground/test-local-voice.sh

app-recording-transcriber-test: ## Exercise macOS 26 long-form transcription on a local audio fixture
	@./app/ZEOPlayground/test-recording-transcriber.sh

app-live-speech-test: ## Stream audio buffers through the macOS 26 long-form transcription channel
	@./app/ZEOPlayground/test-live-speech-transcriber.sh

protocol-check: ## Frontend POC has no runtime protocol adapter
	@! rg -n 'URLSession|zeo\.surface-spec|zeo\.surface-moment' app/ZEOPlayground

.PHONY: verify-python
verify-python: ## Python format, lint, tests, wheel/sdist isolation, and installed entry point
	@echo "${BLUE}Running Python doctrine gate...${RESET}"
	@echo ""
	@echo "${BLUE}[1/5] format-check${RESET}"
	@$(MAKE) --no-print-directory format-check
	@echo ""
	@echo "${BLUE}[2/5] lint${RESET}"
	@$(MAKE) --no-print-directory lint
	@echo ""
	@echo "${BLUE}[3/5] release-fragment${RESET}"
	@$(UV) run python scripts/check_release_fragment.py
	@echo ""
	@echo "${BLUE}[4/5] test${RESET}"
	@$(MAKE) --no-print-directory test
	@echo ""
	@echo "${BLUE}[5/5] Python distribution coexistence${RESET}"
	@$(UV) run python scripts/check_python_distribution.py
	@echo ""
	@echo "${GREEN}=== make verify-python GREEN ===${RESET}"

.PHONY: build-go
build-go: ## Build the Go product binary without replacing Python zeo on PATH
	@mkdir -p bin
	@go build -o bin/zeo ./cmd/zeo

.PHONY: app-v0-help app-v0-build app-v0-daemon-install app-v0-daemon-start app-v0-daemon-stop app-v0-daemon-status app-v0-preflight app-v0-integrate
app-v0-help: ## Print the APP-V0 activation and canary sequence
	@echo ""
	@echo "${YELLOW}APP-V0 safe path${RESET}"
	@echo "  1. Read docs/github-app-delivery.md completely."
	@echo "  2. Run: make app-v0-build"
	@echo "  3. Run once: make app-v0-daemon-install"
	@echo "  4. Run: make app-v0-daemon-start"
	@echo "  5. Verify: make app-v0-daemon-status"
	@echo "  6. Complete the documented GitHub App and Keychain ceremony."
	@echo "  7. Obtain a machine-generated, secret-free transaction JSON. Do not hand-author it."
	@echo "  8. Run: make app-v0-preflight APP_V0_TRANSACTION=/absolute/path.json"
	@echo "  9. Canary only: make app-v0-integrate APP_V0_TRANSACTION=/absolute/path.json APP_V0_CONFIRM=MERGE_EXACT_HEAD"
	@echo " 10. Require the two App checks only after the canary is independently certified."
	@echo ""
	@echo "The integrate target can merge a PR. The preflight target cannot."

app-v0-build: build-go ## Build bin/zeo for APP-V0 without installing or starting anything
	@echo "${GREEN}APP-V0 binary ready at $(REPO_ROOT)/bin/zeo${RESET}"

app-v0-daemon-install: app-v0-build ## Install the local launchd definition; does not start it
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon installation requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon install
	@echo "${GREEN}launchd definition installed; run make app-v0-daemon-start${RESET}"

app-v0-daemon-start: app-v0-build ## Start or restart the installed ZEO launchd service
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon start requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon start
	@./bin/zeo daemon status

app-v0-daemon-stop: app-v0-build ## Stop the ZEO launchd service without deleting its state
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon stop requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon stop
	@./bin/zeo daemon status

app-v0-daemon-status: app-v0-build ## Read launchd installed/loaded/running state; never mutates it
	@./bin/zeo daemon status

app-v0-preflight: app-v0-build ## Check local APP-V0 prerequisites; never contacts GitHub or merges
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 production activation requires macOS${RESET}"; exit 1)
	@test -x /usr/bin/security || (echo "${RED}macOS Keychain command not found${RESET}"; exit 1)
	@test -n "$(APP_V0_TRANSACTION)" || (echo "${RED}Set APP_V0_TRANSACTION to an absolute transaction JSON path${RESET}"; exit 1)
	@case "$(APP_V0_TRANSACTION)" in /*) ;; *) echo "${RED}APP_V0_TRANSACTION must be an absolute path${RESET}"; exit 1;; esac
	@test -f "$(APP_V0_TRANSACTION)" || (echo "${RED}Transaction file not found: $(APP_V0_TRANSACTION)${RESET}"; exit 1)
	@python3 scripts/check_app_v0_transaction.py "$(APP_V0_TRANSACTION)"
	@./bin/zeo daemon status | python3 -c 'import json,sys; s=json.load(sys.stdin); assert s == {"installed": True, "loaded": True, "running": True}, f"daemon is not ready: {s}"'
	@echo "${GREEN}APP-V0 local preflight passed; GitHub installation and live authority are still verified by the integrate command${RESET}"

app-v0-integrate: app-v0-preflight ## CAN MERGE: execute one exact-head governed delivery transaction
	@test "$(APP_V0_CONFIRM)" = "MERGE_EXACT_HEAD" || (echo "${RED}Refusing: set APP_V0_CONFIRM=MERGE_EXACT_HEAD after reading the canary checklist${RESET}"; exit 1)
	@./bin/zeo delivery integrate --file "$(APP_V0_TRANSACTION)"

.PHONY: ci-usage-help ci-usage-build ci-usage-record ci-usage-show
ci-usage-help: ## Print the CI usage receipt walkthrough
	@sed -n '1,240p' docs/ci-usage.md

ci-usage-build: build-go ## Build the local binary used for CI usage receipts
	@echo "${GREEN}CI usage binary ready at $(REPO_ROOT)/bin/zeo${RESET}"

ci-usage-record: ci-usage-build ## Validate and persist one provider-neutral daily CI snapshot
	@test -n "$(CI_USAGE_SNAPSHOT)" || (echo "${RED}Set CI_USAGE_SNAPSHOT to a JSON file${RESET}"; exit 1)
	@./bin/zeo ci usage record --runtime-root "$(CI_USAGE_ROOT)" --file "$(CI_USAGE_SNAPSHOT)"

ci-usage-show: ci-usage-build ## Show persisted CI usage receipts for one UTC day
	@test -n "$(CI_USAGE_DATE)" || (echo "${RED}Set CI_USAGE_DATE to YYYY-MM-DD${RESET}"; exit 1)
	@./bin/zeo ci usage show --runtime-root "$(CI_USAGE_ROOT)" --date "$(CI_USAGE_DATE)"

.PHONY: verify-go meeting-runtime-test
meeting-runtime-test: ## Verify meeting protocol, ledger, authority, replay, and Unix-socket API
	@go test -count=1 ./internal/meetings ./internal/service

verify-go: ## Go format, vet, race tests, and portable Unit 1 crash gate
	@echo "${BLUE}Running Go Unit 1 gate...${RESET}"
	@test -z "$$(gofmt -l cmd contracts internal)" || (echo "${RED}Go files require gofmt${RESET}"; gofmt -l cmd contracts internal; exit 1)
	@go vet ./...
	@go test -count=1 -race ./...
	@echo "${GREEN}=== make verify-go GREEN ===${RESET}"

.PHONY: go-unit1-gate
go-unit1-gate: verify-go ## Portable Unit 1 gate

.PHONY: go-unit1-gate-macos
go-unit1-gate-macos: build-go ## Real macOS launchd, UDS, permission, restart, and fencing gate
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}go-unit1-gate-macos requires macOS${RESET}"; exit 1)
	@ZEO_RUN_LAUNCHD_TEST=1 ZEO_TEST_BINARY="$(REPO_ROOT)/bin/zeo" go test -count=1 -v ./internal/service/launchd -run TestRealLaunchdSmoke
	@echo "${GREEN}=== make go-unit1-gate-macos GREEN ===${RESET}"

.PHONY: verify-full
verify-full: ## Full gate: clean caches + fresh install + verify
	@echo "${BLUE}Running FULL verification (fresh install)...${RESET}"
	@$(MAKE) --no-print-directory clean-caches
	@$(MAKE) --no-print-directory setup
	@$(MAKE) --no-print-directory verify
	@echo ""
	@echo "${GREEN}=== make verify-full GREEN ===${RESET}"

.PHONY: format
format: ## Format code with ruff
	@echo "${BLUE}Formatting code with ruff...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff format $(SRC) $(TESTS); $(UV) run ruff check --fix $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping format${RESET}"; fi

.PHONY: format-check
format-check: ## Check formatting only
	@echo "${BLUE}Checking formatting with ruff...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff format --check $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping format-check${RESET}"; fi

.PHONY: lint
lint: ## Run ruff linter
	@echo "${BLUE}Running ruff linter...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff check $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping lint${RESET}"; fi

.PHONY: typecheck
typecheck: ## Run mypy strict type checking
	@echo "${BLUE}Running mypy...${RESET}"
	@if $(UV) run mypy --version >/dev/null 2>&1; then $(UV) run mypy $(SRC); else echo "${YELLOW}mypy not found, skipping typecheck${RESET}"; fi

.PHONY: test
test: ## Run test suite via uv pytest
	@echo "${BLUE}Running pytest suite via uv...${RESET}"
	@$(UV) run pytest -q

.PHONY: dogfood
dogfood: ## Run zeo against sovereignagents sows repo
	@echo "${BLUE}Dogfooding zeo...${RESET}"
	@if [ -d "../sovereignagents-sows" ]; then $(UV) run zeo ../sovereignagents-sows; elif [ -d "../org" ]; then $(UV) run zeo ../org; else echo "${YELLOW}No target corpus found at ../sovereignagents-sows or ../org${RESET}"; fi

.PHONY: check-base-fresh
check-base-fresh: ## branch-gates (RULING-324): fail if HEAD's merge-base with origin/main is behind main's tip
	@$(UV) run zeo check-base-fresh .

.PHONY: install-tool
install-tool: ## Install zeo CLI globally via uv tool
	@echo "${BLUE}Installing zero-employee as global uv tool...${RESET}"
	@$(UV) tool install --force .
	@echo "${GREEN}✓ zeo installed as global uv tool${RESET}"

.PHONY: clean-caches
clean-caches: ## Clear test, lint, and Python bytecode caches
	@echo "${BLUE}Clearing caches...${RESET}"
	@rm -rf .coverage .mypy_cache .pytest_cache .ruff_cache
	@find . -type d -name "__pycache__" -not -path "./$(VENV_NAME)/*" -exec rm -rf {} + 2>/dev/null || true
	@find . -type f -name "*.pyc" -not -path "./$(VENV_NAME)/*" -delete 2>/dev/null || true
	@echo "${GREEN}✓ Caches cleared${RESET}"

.PHONY: clean
clean: clean-caches ## Remove build artifacts and caches
	@echo "${BLUE}Cleaning build artifacts...${RESET}"
	@rm -rf build/ dist/ *.egg-info src/*.egg-info
	@echo "${GREEN}✓ Clean complete${RESET}"

.PHONY: clean-all
clean-all: clean ## Remove build artifacts and virtual environment
	@echo "${BLUE}Removing virtual environment...${RESET}"
	@rm -rf $(VENV_NAME)
	@echo "${GREEN}✓ Clean all complete${RESET}"
```

### Source: `cmd/zeo/main.go`

SHA-256: `25891c50c4d7001b13203457589c9d8a1d5b3cef2a4ff4823286890c6a2ab5d9`. Original lines: 1–666.

```go
package main

import (
	"context"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"os"
	"os/signal"
	"path/filepath"
	"strings"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
	"github.com/zeroemployeeorg/zero-employee/internal/migrate"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/service/launchd"
)

func main() {
	if err := run(os.Args[1:]); err != nil {
		fmt.Fprintln(os.Stderr, "zeo:", err)
		var commandExit commandExitError
		if errors.As(err, &commandExit) {
			os.Exit(commandExit.code)
		}
		os.Exit(1)
	}
}

func run(args []string) error {
	if tool := filepath.Base(os.Args[0]); tool == "git" || tool == "gh" {
		return terminalTool(tool, args)
	}
	if len(args) == 0 {
		return errors.New("usage: zeo daemon <run|install|start|stop|status>")
	}
	switch args[0] {
	case "daemon":
		return daemon(args[1:])
	case "debug":
		return debug(args[1:])
	case "migrate":
		return migrateCommand(args[1:])
	case "organization":
		return organizationCommand(args[1:])
	case "actor":
		return actorCommand(args[1:])
	case "terminal":
		return terminalCommand(args[1:])
	case "autonomy":
		return autonomyCommand(args[1:])
	case "capability":
		return capabilityCommand(args[1:])
	case "knowledge":
		return knowledgeCommand(args[1:])
	case "delivery":
		return deliveryCommand(args[1:])
	case "ci":
		return ciCommand(args[1:])
	case "evaluate", "persist-authorization", "prepare-merge", "certify-post-merge":
		return governanceCommand(args)
	case "--version", "version":
		fmt.Println("zeo-go unit2a")
		return nil
	default:
		return fmt.Errorf("unknown command %q", args[0])
	}
}

func actorCommand(args []string) error {
	if len(args) < 2 {
		return errors.New("usage: zeo actor <admission|session|endpoint|control> <prepare|allocate-codex|launch|status|list>")
	}
	switch args[0] + "." + args[1] {
	case "admission.reserve":
		flags := flag.NewFlagSet("actor admission reserve", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute secret-free production reservation request")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission reserve requires absolute --runtime-root and --file")
		}
		request, err := lifecycle.LoadProductionReservationRequest(*path)
		if err != nil {
			return err
		}
		if request.RuntimeRoot != *root {
			return errors.New("actor admission reserve runtime root mismatch")
		}
		return callActor(*root, "lifecycle.admission.reserve", request)
	case "admission.prepare":
		flags := flag.NewFlagSet("actor admission prepare", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute secret-free production triad admission plan")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission prepare requires absolute --runtime-root and --file")
		}
		plan, err := lifecycle.LoadProductionAdmissionPlan(*path)
		if err != nil {
			return err
		}
		if err := plan.VerifyCodexAllocation(); err != nil {
			return err
		}
		if plan.RuntimeRoot != *root {
			return errors.New("actor admission prepare runtime root mismatch")
		}
		if err := plan.VerifyReservation(); err != nil {
			return err
		}
		data, err := json.Marshal(plan)
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "admission.apply":
		flags := flag.NewFlagSet("actor admission apply", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute independently reviewed production triad admission plan")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission apply requires absolute --runtime-root and --file")
		}
		plan, err := lifecycle.LoadProductionAdmissionPlan(*path)
		if err != nil {
			return err
		}
		if plan.RuntimeRoot != *root {
			return errors.New("actor admission apply runtime root mismatch")
		}
		return callActor(*root, "lifecycle.admission.apply", plan)
	case "session.allocate-codex":
		flags := flag.NewFlagSet("actor session allocate-codex", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		allocationID := flags.String("allocation", "", "exact codexallocation idempotency identity")
		worktree := flags.String("worktree", "", "absolute worktree for the fresh Codex thread")
		approvalPolicy := flags.String("approval-policy", "", "explicit Codex app-server approval policy")
		sandbox := flags.String("sandbox", "", "explicit Codex app-server sandbox mode")
		requestedAtText := flags.String("requested-at", "", "exact RFC3339 allocation intent time")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *allocationID == "" || !filepath.IsAbs(*worktree) || *approvalPolicy == "" || *sandbox == "" || *requestedAtText == "" {
			return errors.New("actor session allocate-codex requires --allocation, --requested-at, --approval-policy, --sandbox, and absolute --worktree")
		}
		requestedAt, err := time.Parse(time.RFC3339Nano, *requestedAtText)
		if err != nil {
			return errors.New("actor session allocate-codex --requested-at must be RFC3339")
		}
		intent := lifecycle.CodexAllocationIntent{SchemaVersion: lifecycle.SchemaVersion, AllocationID: *allocationID, Worktree: *worktree, ApprovalPolicy: *approvalPolicy, Sandbox: *sandbox, RequestedAt: requestedAt.UTC()}
		return callActor(*root, "lifecycle.codex.allocate", intent)
	case "endpoint.launch":
		flags := flag.NewFlagSet("actor endpoint launch", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		provider := flags.String("provider", "", "exact provider: claude-code or codex")
		endpointID := flags.String("endpoint", "", "exact endpoint id")
		controllerID := flags.String("controller", "", "exact controller id")
		organizationID := flags.String("organization", "", "organization id")
		projectID := flags.String("project", "", "project id")
		seat := flags.String("seat", "", "stable seat")
		bindingID := flags.String("binding", "", "occupied binding id")
		runtimeID := flags.String("runtime", "", "runtime id recorded by the occupied binding")
		bindingRoot := flags.String("binding-root", "", "absolute Unit 2D-I binding journal root")
		capsuleID := flags.String("capsule", "", "launch-bound identity capsule")
		externalSubject := flags.Int64("external-subject", 0, "numeric external subject recorded by the binding")
		declaredSeats := flags.String("declared-seats", "", "comma-separated governed project seats")
		epoch := flags.Uint64("epoch", 0, "binding lease epoch")
		worktree := flags.String("worktree", "", "absolute actor worktree")
		agent := flags.String("agent", "", "installed Claude agent name")
		sessionID := flags.String("provider-session", "", "exact provider session UUID")
		ownership := flags.Duration("ownership-ttl", 0, "exact controller ownership lease")
		contextWindow := flags.Int64("context-window-tokens", 0, "governed context capacity; required when provider does not report it")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *provider == "" || *endpointID == "" || *controllerID == "" || *organizationID == "" || *projectID == "" || *seat == "" || *bindingID == "" || *runtimeID == "" || *bindingRoot == "" || *capsuleID == "" || *externalSubject <= 0 || *declaredSeats == "" || *epoch == 0 || *worktree == "" || *sessionID == "" || *ownership <= 0 {
			return errors.New("actor endpoint launch requires exact organization, project, seat, binding, runtime, binding-root, capsule, external-subject, epoch, and worktree facts")
		}
		if !filepath.IsAbs(*worktree) || !filepath.IsAbs(*bindingRoot) {
			return errors.New("actor endpoint worktree and binding-root must be absolute")
		}
		now := time.Now().UTC()
		endpoint := lifecycle.ActorEndpoint{
			SchemaVersion: lifecycle.SchemaVersion, EndpointID: *endpointID, OrganizationID: *organizationID,
			ProjectID: *projectID, Seat: *seat, BindingID: *bindingID, LeaseEpoch: *epoch, RuntimeID: *runtimeID,
			BindingRoot: *bindingRoot, DeclaredSeats: strings.Split(*declaredSeats, ","), CapsuleID: *capsuleID, ExternalSubjectID: *externalSubject,
			Provider: lifecycle.Provider(*provider), ProviderSessionID: *sessionID, Mode: lifecycle.ModeManagedStdio,
			ControllerID: *controllerID, Generation: 1, Worktree: *worktree, Agent: *agent,
			Capabilities: lifecycle.EndpointCapabilities{InjectIdleTurn: lifecycle.CapabilitySupported, ObserveAcceptance: lifecycle.CapabilitySupported, ObserveConsumption: lifecycle.CapabilitySupported, ObserveContext: lifecycle.CapabilitySupported, SteerActiveTurn: lifecycle.CapabilityUnknown, TerminateSession: lifecycle.CapabilitySupported},
			State:        lifecycle.EndpointActive, RegisteredAt: now, OwnershipExpiresAt: now.Add(*ownership), ContextWindowTokens: *contextWindow,
		}
		return callActor(*root, "lifecycle.endpoint.register", endpoint)
	case "endpoint.list":
		flags := flag.NewFlagSet("actor endpoint list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.endpoint.list", map[string]any{})
	case "roster.show":
		flags := flag.NewFlagSet("actor roster show", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.roster", map[string]any{})
	case "context.observe":
		flags := flag.NewFlagSet("actor context observe", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		endpoint := flags.String("endpoint", "", "managed endpoint id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *endpoint == "" {
			return errors.New("actor context observe requires --endpoint")
		}
		return callActor(*root, "lifecycle.context.observe", map[string]any{"endpoint_id": *endpoint})
	case "control.issue":
		flags := flag.NewFlagSet("actor control issue", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		endpoint := flags.String("endpoint", "", "managed endpoint id")
		kind := flags.String("kind", string(lifecycle.CommandStatusProbe), "lifecycle command kind")
		authority := flags.String("authority", "", "exact policy or decision reference")
		instruction := flags.String("instruction", "", "bounded instruction")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *endpoint == "" || *authority == "" || *instruction == "" {
			return errors.New("actor control issue requires --endpoint --authority and --instruction")
		}
		return callActor(*root, "lifecycle.control.issue", map[string]any{"endpoint_id": *endpoint, "kind": lifecycle.CommandKind(*kind), "authority_ref": *authority, "instruction": *instruction})
	case "control.status":
		flags := flag.NewFlagSet("actor control status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		commandID := flags.String("command", "", "lifecycle command id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *commandID == "" {
			return errors.New("actor control status requires --command")
		}
		return callActor(*root, "lifecycle.control.status", map[string]any{"command_id": *commandID})
	case "control.list":
		flags := flag.NewFlagSet("actor control list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.control.list", map[string]any{})
	case "rotation.create":
		flags := flag.NewFlagSet("actor rotation create", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		file := flags.String("file", "", "rotation plan JSON")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *file == "" {
			return errors.New("actor rotation create requires --file")
		}
		data, err := os.ReadFile(*file)
		if err != nil {
			return err
		}
		var plan lifecycle.RotationPlan
		if err := json.Unmarshal(data, &plan); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.rotation.create", plan)
	case "rotation.status":
		flags := flag.NewFlagSet("actor rotation status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		rotation := flags.String("rotation", "", "rotation id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *rotation == "" {
			return errors.New("actor rotation status requires --rotation")
		}
		return callActor(*root, "lifecycle.rotation.status", map[string]any{"rotation_id": *rotation})
	case "rotation.list":
		flags := flag.NewFlagSet("actor rotation list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.rotation.list", map[string]any{})
	case "supervision.create":
		flags := flag.NewFlagSet("actor supervision create", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		file := flags.String("file", "", "supervision policy JSON")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *file == "" {
			return errors.New("actor supervision create requires --file")
		}
		data, err := os.ReadFile(*file)
		if err != nil {
			return err
		}
		var policy lifecycle.SupervisionPolicy
		if err := json.Unmarshal(data, &policy); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.supervision.create", policy)
	case "supervision.status":
		flags := flag.NewFlagSet("actor supervision status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		policyID := flags.String("policy", "", "supervision policy id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *policyID == "" {
			return errors.New("actor supervision status requires --policy")
		}
		return callActor(*root, "lifecycle.supervision.status", map[string]any{"policy_id": *policyID})
	case "supervision.list":
		flags := flag.NewFlagSet("actor supervision list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.supervision.list", map[string]any{})
	default:
		return fmt.Errorf("unknown actor command %q", strings.Join(args[:2], " "))
	}
}

func callActor(root, method string, params any) error {
	data, err := json.Marshal(params)
	if err != nil {
		return err
	}
	response, err := service.Call(context.Background(), filepath.Join(root, "service", "zeo.sock"), service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: domain.MustNewID("request"), Method: method, Params: data})
	if err != nil {
		return err
	}
	if response.Error != nil {
		return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
	}
	encoded, err := json.Marshal(response.Result)
	if err != nil {
		return err
	}
	fmt.Println(string(encoded))
	return nil
}

func migrateCommand(args []string) error {
	if len(args) == 0 {
		return errors.New("usage: zeo migrate <inspect|apply|recover|rollback|rebuild-projection|gc>")
	}
	switch args[0] {
	case "inspect":
		flags := flag.NewFlagSet("migrate inspect", flag.ContinueOnError)
		corpus := flags.String("corpus", ".", "Python ZEO corpus root or descendant")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON snapshot")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate inspect arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate inspect currently requires --json")
		}
		snapshot, err := migrate.Inspect(migrate.Options{CorpusRoot: *corpus})
		if err != nil {
			return err
		}
		data, err := migrate.WriteJSON(snapshot)
		if err != nil {
			return err
		}
		fmt.Print(string(data))
		if migrate.HasBlockingDiagnostics(snapshot) || !snapshot.Readiness.Applicable {
			return fmt.Errorf("migrate inspect readiness %s with %d blocking diagnostic(s)", snapshot.Readiness.Result, snapshot.Readiness.BlockingDiagnostics)
		}
		return nil
	case "apply":
		flags := flag.NewFlagSet("migrate apply", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		source := flags.String("source", "", "Python ZEO corpus root to re-inspect before applying")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON apply result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate apply arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate apply currently requires --json")
		}
		result, err := migrate.Apply(migrate.ApplyOptions{SnapshotPath: *snapshotPath, SourceRoot: *source, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "recover":
		flags := flag.NewFlagSet("migrate recover", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		source := flags.String("source", "", "Python ZEO corpus root to re-inspect before recovering")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON recovery result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate recover arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate recover currently requires --json")
		}
		result, err := migrate.Recover(migrate.ApplyOptions{SnapshotPath: *snapshotPath, SourceRoot: *source, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "rollback":
		flags := flag.NewFlagSet("migrate rollback", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON rollback result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate rollback arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate rollback currently requires --json")
		}
		result, err := migrate.Rollback(migrate.RollbackOptions{SnapshotPath: *snapshotPath, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "rebuild-projection":
		flags := flag.NewFlagSet("migrate rebuild-projection", flag.ContinueOnError)
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON rebuild result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate rebuild-projection arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate rebuild-projection currently requires --json")
		}
		result, err := migrate.RebuildProjection(migrate.RebuildProjectionOptions{TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "gc":
		flags := flag.NewFlagSet("migrate gc", flag.ContinueOnError)
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON GC result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate gc arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate gc currently requires --json")
		}
		result, err := migrate.CollectGenerations(migrate.GCOptions{TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown migrate command %q", args[0])
	}
}

func daemon(args []string) error {
	if len(args) == 0 {
		return errors.New("usage: zeo daemon <run|install|start|stop|status>")
	}
	action := args[0]
	flags := flag.NewFlagSet("daemon "+action, flag.ContinueOnError)
	root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
	label := flags.String("label", "org.zeroemployee.zeo", "launchd service label")
	plist := flags.String("plist", "", "launchd plist path")
	debugMode := flags.Bool("debug", false, "enable experimental debug RPCs")
	claudePermissionMode := flags.String("claude-permission-mode", "", "explicit Claude Code permission mode for managed endpoints")
	if err := flags.Parse(args[1:]); err != nil {
		return err
	}
	executable, err := os.Executable()
	if err != nil {
		return err
	}
	config := launchd.Config{Label: *label, Executable: executable, RuntimeRoot: *root, PlistPath: *plist, Debug: *debugMode, SearchPath: os.Getenv("PATH"), ClaudePermissionMode: *claudePermissionMode}
	manager := launchd.New(config)
	switch action {
	case "run":
		ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
		defer cancel()
		return (&service.Coordinator{RuntimeRoot: *root, Debug: *debugMode, Executable: executable, ClaudePermissionMode: *claudePermissionMode}).Run(ctx)
	case "install":
		return manager.Install()
	case "start":
		return manager.Start(context.Background())
	case "stop":
		return manager.Stop(context.Background())
	case "status":
		status, err := manager.Status(context.Background())
		if err != nil {
			return err
		}
		data, _ := json.Marshal(status)
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown daemon command %q", action)
	}
}

func debug(args []string) error {
	if len(args) == 0 {
		return errors.New("debug command required")
	}
	switch args[0] {
	case "child-hold":
		flags := flag.NewFlagSet("debug child-hold", flag.ContinueOnError)
		token := flags.String("token", "", "execution token")
		identity := flags.String("identity", "", "identity file")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if *token == "" || *identity == "" {
			return errors.New("child-hold requires --token and --identity")
		}
		return holdChild(*token, *identity)
	case "seed":
		flags := flag.NewFlagSet("debug seed", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		state := flags.String("state", string(domain.StateRunning), "organizational execution state")
		spawn := flags.Bool("spawn-child", false, "spawn a synthetic child (RUNNING only)")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		params, _ := json.Marshal(map[string]any{"state": *state, "spawn_child": *spawn})
		response, err := service.Call(context.Background(), filepath.Join(*root, "service", "zeo.sock"), service.RequestEnvelope{
			APIVersion: service.APIVersion,
			RequestID:  domain.MustNewID("request"),
			Method:     "debug.seed",
			Params:     params,
		})
		if err != nil {
			return err
		}
		if response.Error != nil {
			return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
		}
		data, _ := json.Marshal(response.Result)
		fmt.Println(string(data))
		return nil
	case "execute":
		flags := flag.NewFlagSet("debug execute", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		mode := flags.String("mode", "complete", "fake runtime mode: complete, fail, or block")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		params, _ := json.Marshal(map[string]any{"mode": *mode})
		response, err := service.Call(context.Background(), filepath.Join(*root, "service", "zeo.sock"), service.RequestEnvelope{
			APIVersion: service.APIVersion,
			RequestID:  domain.MustNewID("request"),
			Method:     "debug.execute",
			Params:     params,
		})
		if err != nil {
			return err
		}
		if response.Error != nil {
			return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
		}
		data, _ := json.Marshal(response.Result)
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown debug command %q", args[0])
	}
}

func holdChild(token, identityPath string) error {
	if err := os.MkdirAll(filepath.Dir(identityPath), 0o700); err != nil {
		return err
	}
	file, err := os.OpenFile(identityPath, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0o600)
	if err != nil {
		return err
	}
	data, _ := json.Marshal(map[string]any{
		"schema_version": 1,
		"token":          token,
		"pid":            os.Getpid(),
		"started_at":     time.Now().UTC(),
	})
	if _, err := file.Write(append(data, '\n')); err != nil {
		file.Close()
		return err
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return err
	}
	if err := file.Close(); err != nil {
		return err
	}
	ctx, cancel := signal.NotifyContext(context.Background(), syscall.SIGTERM, syscall.SIGINT)
	defer cancel()
	<-ctx.Done()
	return nil
}

func defaultRuntimeRoot() string {
	home, err := os.UserHomeDir()
	if err != nil {
		home = os.TempDir()
	}
	return filepath.Join(home, "Library", "Application Support", "Zero Employee", "orgs", "org_local000000000000")
}
```

### Source: `cmd/zeo/terminal.go`

SHA-256: `938ecc1d1d3017b91db360ceea64ca3cd1ad8f2d6777afbf2f827c09301c8b4a`. Original lines: 1–110.

```go
package main

import (
	"context"
	"encoding/json"
	"errors"
	"flag"
	"io"
	"os"
	"path/filepath"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/terminal"
)

// terminalCommand inspects infrastructure and launches explicit operator consoles.
// Console state never registers an actor or grants organizational authority.
func terminalCommand(args []string) error {
	if len(args) > 0 && args[0] == "prepare-console" {
		return prepareConsole(args[1:])
	}
	if len(args) > 0 && (args[0] == "launch" || args[0] == "console-status" || args[0] == "child") {
		return terminalConsoleCommand(args)
	}
	if len(args) > 0 && args[0] == "profile-check" {
		return terminalProfileCheck(args[1:])
	}
	return runTerminalCommand(args, terminal.Inspector{
		Runner: terminal.ExecRunner{}, Now: time.Now,
	}, os.Stdout)
}

func runTerminalCommand(args []string, inspector terminal.Inspector, out io.Writer) error {
	if len(args) == 0 {
		return errors.New("usage: zeo terminal <inspect|plan|status> --socket <absolute socket> [--runtime-root <absolute root>]")
	}
	if args[0] != "inspect" && args[0] != "plan" && args[0] != "status" {
		return errors.New("terminal.command_unknown")
	}
	flags := flag.NewFlagSet("terminal "+args[0], flag.ContinueOnError)
	socket := flags.String("socket", "", "explicit canonical tmux socket")
	root := flags.String("runtime-root", "", "canonical terminal journal root; required for plan and status")
	sessions := flags.String("sessions", "", "comma-separated expected session names; required for plan")
	planID := flags.String("plan", "", "persisted adoption plan identity; required for status")
	maximumAge := flags.Duration("max-age", 30*time.Second, "observation freshness, in whole seconds")
	if err := flags.Parse(args[1:]); err != nil {
		return err
	}
	if flags.NArg() != 0 || !filepath.IsAbs(*socket) || filepath.Clean(*socket) != *socket {
		return errors.New("terminal.explicit_socket_required")
	}
	if *maximumAge < time.Second || *maximumAge%time.Second != 0 {
		return errors.New("terminal.maximum_age_invalid")
	}
	if (*root != "" && (!filepath.IsAbs(*root) || filepath.Clean(*root) != *root)) || (args[0] != "inspect" && *root == "") {
		return errors.New("terminal.explicit_root_required")
	}
	switch args[0] {
	case "inspect":
		if *sessions != "" || *planID != "" {
			return errors.New("terminal.inspect_options_invalid")
		}
	case "plan":
		if *sessions == "" || *planID != "" {
			return errors.New("terminal.expected_sessions_required")
		}
	case "status":
		if *planID == "" || *sessions != "" {
			return errors.New("terminal.plan_identity_required")
		}
	}
	inspector.Socket = *socket
	ctx, cancel := context.WithTimeout(context.Background(), 15*time.Second)
	defer cancel()
	observation, err := inspector.Inspect(ctx)
	if err != nil {
		return err
	}
	store := terminal.Store{Root: *root}
	var result any
	switch args[0] {
	case "inspect":
		if *root != "" {
			if _, err := store.PersistObservation(observation); err != nil {
				return err
			}
		}
		result = observation
	case "plan":
		plan, err := terminal.BuildAdoptionPlan(observation, strings.Split(*sessions, ","), inspector.Now().UTC(), *maximumAge)
		if err != nil {
			return err
		}
		if _, err := store.PersistObservation(observation); err != nil {
			return err
		}
		if _, err := store.PersistPlan(plan); err != nil {
			return err
		}
		result = plan
	case "status":
		status, err := store.Status(*planID, observation, inspector.Now().UTC())
		if err != nil {
			return err
		}
		result = status
	}
	return json.NewEncoder(out).Encode(result)
}
```

### Source: `cmd/zeo/terminal_console.go`

SHA-256: `71457d46c133b249b49b18d29d8928a17fb1770b42580c9d6051e37f737eae79`. Original lines: 1–187.

```go
package main

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"flag"
	"os"
	"path/filepath"
	"strings"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

func terminalConsoleCommand(args []string) error {
	flags := flag.NewFlagSet("terminal "+args[0], flag.ContinueOnError)
	root := flags.String("runtime-root", "", "explicit coordinator runtime root")
	spec := flags.String("spec", "", "private console launch specification")
	id := flags.String("id", "", "recorded console launch id")
	if err := flags.Parse(args[1:]); err != nil {
		return err
	}
	if flags.NArg() != 0 || !filepath.IsAbs(*root) || filepath.Clean(*root) != *root {
		return errors.New("terminal.explicit_runtime_root_required")
	}
	switch args[0] {
	case "launch":
		if *spec == "" || *id != "" {
			return errors.New("terminal.launch_options_invalid")
		}
		return callActor(*root, "terminal.launch", service.TerminalRequest{SpecFile: *spec})
	case "console-status":
		if *id == "" || *spec != "" {
			return errors.New("terminal.status_options_invalid")
		}
		return callActor(*root, "terminal.status", service.TerminalRequest{ID: *id})
	case "child":
		if *id == "" || *spec != "" || strings.ContainsAny(*id, "/\\.\x00\r\n") {
			return errors.New("terminal.child_options_invalid")
		}
		return terminalChild(*root, *id)
	}
	return errors.New("terminal.console_command_unknown")
}

func terminalChild(root, id string) error {
	if err := (buildidentity.ExecutableSource{}).Current().Validate(); err != nil {
		return errors.New("terminal.clean_child_build_required")
	}
	spec, specDigest, err := terminalactivation.LoadSpec(filepath.Join(root, "terminal-activation", id+".spec"))
	if err != nil {
		return err
	}
	if spec.ID != id {
		return errors.New("terminal.child_spec_mismatch")
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	profile, err := spec.VerifyLocal(ctx)
	if err != nil {
		return err
	}
	peer, err := processidentity.Observe(os.Getpid())
	if err != nil {
		return errors.New("terminal.child_identity_unavailable")
	}
	// Refuse a replaced runtime build before requesting or consuming its nonce.
	journal, err := terminalactivation.NewStore(filepath.Join(root, "terminal-activation"))
	if err != nil {
		return err
	}
	state, stateErr := journal.Status(id)
	journal.Close()
	if stateErr != nil || state.Intent.SpecDigest != specDigest || state.Intent.RuntimeReleaseSHA != (buildidentity.ExecutableSource{}).Current().Revision {
		return errors.New("terminal.activation_runtime_mismatch")
	}
	nonce, err := terminalChallenge(ctx, root, id)
	if err != nil {
		return err
	}
	params, err := json.Marshal(service.TerminalRequest{ID: id, Nonce: nonce})
	if err != nil {
		return errors.New("terminal.child_request_invalid")
	}
	var receipt terminalactivation.Event
	for {
		response, err := service.Call(ctx, filepath.Join(root, "service", "zeo.sock"), service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: domain.MustNewID("request"), Method: "terminal.activate", Params: params})
		if err != nil {
			return errors.New("terminal.activation_outcome_unresolved")
		}
		if response.Error != nil {
			if response.Error.Code != "terminal.child_not_recorded" {
				return errors.New("terminal.activation_refused")
			}
			select {
			case <-ctx.Done():
				return errors.New("terminal.child_recording_timeout")
			case <-time.After(50 * time.Millisecond):
				continue
			}
		}
		data, err := json.Marshal(response.Result)
		if err != nil || json.Unmarshal(data, &receipt) != nil {
			return errors.New("terminal.activation_receipt_invalid")
		}
		break
	}
	if receipt.State != terminalactivation.Activated || receipt.Intent.ID != id || receipt.Intent.SpecDigest != specDigest || receipt.Intent.ProfileDigest != profile.Digest || receipt.Binding.Child != peer || receipt.Authority != "NONE" || !receipt.Intent.ExpiresAt.After(time.Now().UTC()) || !receipt.Verification.ExpiresAt.After(time.Now().UTC()) {
		return errors.New("terminal.activation_receipt_mismatch")
	}
	nonceDigest := sha256.Sum256([]byte(nonce))
	if receipt.Intent.NonceHash != hex.EncodeToString(nonceDigest[:]) {
		return errors.New("terminal.activation_nonce_mismatch")
	}
	if receipt.Intent.RuntimeReleaseSHA != (buildidentity.ExecutableSource{}).Current().Revision {
		return errors.New("terminal.activation_runtime_mismatch")
	}
	// One last local check after acknowledgement. No nonce is passed into the
	// provider environment or arguments, and exec preserves the bound PID/birth.
	if processidentity.Verify(peer) != nil || seatprofile.ValidateExecutable(spec.Provider) != nil || profile.Profile.Validate() != nil {
		return errors.New("terminal.child_preexec_drift")
	}
	if err := installConsoleTools(root, id); err != nil {
		return err
	}
	env := consoleEnvironment(profile.Profile, root, id)
	for _, key := range []string{"TMUX", "TMUX_PANE", "TERM", "COLORTERM"} {
		if value := os.Getenv(key); value != "" {
			env = append(env, key+"="+value)
		}
	}
	env = append(env, "ZEO_TMUX_SEAT="+profile.Profile.Seat, "ZEO_TMUX_ACCOUNT="+profile.Profile.Account)
	current, err := profile.Profile.CaptureWorkspace(ctx, seatprofile.ExecRunner{}, seatprofile.Workspace{Path: spec.Workspace.Worktree.Path, Branch: spec.Workspace.Branch, Head: spec.Workspace.Head}, true)
	if err != nil || current != spec.Workspace {
		return errors.New("terminal.workspace_changed")
	}
	directory, err := spec.Workspace.OpenDirectory()
	if err != nil {
		return err
	}
	defer directory.Close()
	if err := directory.Chdir(); err != nil {
		return errors.New("terminal.workspace_unavailable")
	}
	if err := syscall.Exec(spec.Provider.Path, append([]string{spec.Provider.Path}, spec.Arguments...), env); err != nil {
		return errors.New("terminal.provider_exec_failed")
	}
	return nil
}

func terminalChallenge(ctx context.Context, root, id string) (string, error) {
	params, _ := json.Marshal(service.TerminalRequest{ID: id})
	for {
		response, err := service.Call(ctx, filepath.Join(root, "service", "zeo.sock"), service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: domain.MustNewID("request"), Method: "terminal.challenge", Params: params})
		if err != nil {
			return "", errors.New("terminal.challenge_outcome_unresolved")
		}
		if response.Error != nil {
			if response.Error.Code != "terminal.child_not_recorded" {
				return "", errors.New("terminal.challenge_refused")
			}
			select {
			case <-ctx.Done():
				return "", errors.New("terminal.child_recording_timeout")
			case <-time.After(50 * time.Millisecond):
				continue
			}
		}
		var challenge struct {
			Nonce string `json:"nonce"`
		}
		data, _ := json.Marshal(response.Result)
		if json.Unmarshal(data, &challenge) != nil || len(challenge.Nonce) != 64 {
			return "", errors.New("terminal.challenge_invalid")
		}
		return challenge.Nonce, nil
	}
}
```

### Source: `cmd/zeo/terminal_prepare.go`

SHA-256: `d7cd824e74a0f83427fc392c9f2bc6b8b18434290ef76d14f306f90e0298ebb9`. Original lines: 1–111.

```go
package main

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"flag"
	"io"
	"os"
	"path/filepath"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

func prepareConsole(args []string) error {
	flags := flag.NewFlagSet("terminal prepare-console", flag.ContinueOnError)
	profilePath := flags.String("profile", "", "private host profile")
	workspace := flags.String("workspace", "", "canonical assigned worktree")
	branch := flags.String("branch", "", "assigned worktree branch")
	provider := flags.String("provider", "", "canonical pinned provider executable")
	tmux := flags.String("tmux", "", "canonical pinned tmux executable")
	id := flags.String("id", "", "unique launch id")
	session := flags.String("session", "", "desired new session name on the runtime socket")
	output := flags.String("output", "", "new private host spec file")
	if err := flags.Parse(args); err != nil {
		return err
	}
	if !filepath.IsAbs(*output) || filepath.Clean(*output) != *output || *id == "" || *session == "" {
		return errors.New("terminal.prepare_options_invalid")
	}
	if err := seatprofile.ValidatePrivateDirectory(filepath.Dir(*output)); err != nil {
		return errors.New("terminal.spec_directory_unsafe")
	}
	profile, err := seatprofile.Load(*profilePath)
	if err != nil {
		return err
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	snapshot, err := profile.Profile.CaptureWorkspace(ctx, seatprofile.ExecRunner{}, seatprofile.Workspace{Path: *workspace, Branch: *branch}, true)
	if err != nil {
		return err
	}
	providerRef, err := executableReference(*provider)
	if err != nil {
		return err
	}
	tmuxRef, err := executableReference(*tmux)
	if err != nil {
		return err
	}
	spec := terminalactivation.ConsoleSpec{Schema: "zeo.operator-console-spec/v2", ID: *id, Mode: "OPERATOR_CONSOLE", Session: *session, ProfileFile: *profilePath, ProfileDigest: profile.Digest, Workspace: snapshot, Tmux: tmuxRef, Provider: providerRef, Arguments: flags.Args()}
	if _, _, err := spec.Verify(ctx); err != nil {
		return err
	}
	data, err := json.Marshal(spec)
	if err != nil {
		return errors.New("terminal.spec_encoding_failed")
	}
	file, err := os.OpenFile(*output, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0o600)
	if err != nil {
		return errors.New("terminal.spec_output_exists_or_unavailable")
	}
	if _, err := file.Write(data); err != nil {
		file.Close()
		return errors.New("terminal.spec_write_failed")
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return errors.New("terminal.spec_write_failed")
	}
	if err := file.Close(); err != nil {
		return errors.New("terminal.spec_write_failed")
	}
	parent, err := os.Open(filepath.Dir(*output))
	if err != nil {
		return errors.New("terminal.spec_sync_failed")
	}
	err = parent.Sync()
	parent.Close()
	if err != nil {
		return errors.New("terminal.spec_sync_failed")
	}
	digest := sha256.Sum256(data)
	return json.NewEncoder(os.Stdout).Encode(map[string]string{"id": spec.ID, "spec_digest": hex.EncodeToString(digest[:]), "authority": "NONE"})
}

func executableReference(path string) (seatprofile.FileReference, error) {
	if !filepath.IsAbs(path) || filepath.Clean(path) != path {
		return seatprofile.FileReference{}, errors.New("terminal.executable_path_invalid")
	}
	file, err := os.Open(path)
	if err != nil {
		return seatprofile.FileReference{}, errors.New("terminal.executable_unavailable")
	}
	hasher := sha256.New()
	n, err := io.Copy(hasher, io.LimitReader(file, 1024*1024*1024+1))
	file.Close()
	if err != nil || n > 1024*1024*1024 {
		return seatprofile.FileReference{}, errors.New("terminal.executable_unavailable")
	}
	ref := seatprofile.FileReference{Path: path, SHA256: hex.EncodeToString(hasher.Sum(nil))}
	if err := seatprofile.ValidateExecutable(ref); err != nil {
		return seatprofile.FileReference{}, err
	}
	return ref, nil
}
```

### Source: `cmd/zeo/terminal_profile.go`

SHA-256: `0bb28e4cc7bca7ec75e2d7071323fc660014df4916aee7e5e4d71e862b829de3`. Original lines: 1–45.

```go
package main

import (
	"context"
	"encoding/json"
	"errors"
	"flag"
	"os"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

func terminalProfileCheck(args []string) error {
	flags := flag.NewFlagSet("terminal profile-check", flag.ContinueOnError)
	path := flags.String("profile", "", "private host profile manifest")
	workspace := flags.String("workspace", "", "exact canonical worktree to verify")
	branch := flags.String("branch", "", "expected worktree branch")
	head := flags.String("head", "", "optional expected worktree commit")
	if err := flags.Parse(args); err != nil {
		return err
	}
	if flags.NArg() != 0 || *path == "" || ((*workspace == "") != (*branch == "")) || (*head != "" && *workspace == "") {
		return errors.New("terminal.profile_check_options_invalid")
	}
	loaded, err := seatprofile.Load(*path)
	if err != nil {
		return err
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	if *workspace != "" {
		if err := loaded.Profile.VerifyWorkspace(ctx, seatprofile.ExecRunner{}, seatprofile.Workspace{Path: *workspace, Branch: *branch, Head: *head}, true); err != nil {
			return err
		}
	}
	verification, err := loaded.Verify(ctx, seatprofile.ExecRunner{}, time.Now().UTC())
	if err != nil {
		return err
	}
	if *workspace != "" {
		verification.Authorship = "GIT_IDENT_VERIFIED"
	}
	return json.NewEncoder(os.Stdout).Encode(verification)
}
```

### Source: `cmd/zeo/terminal_test.go`

SHA-256: `ce8e6815f38e02eb982c6c980d0dcb209e424ce7ebdc3bbf0eaca8ba76db2248`. Original lines: 1–140.

```go
package main

import (
	"bytes"
	"context"
	"encoding/json"
	"fmt"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/terminal"
)

type terminalCLIRunner struct {
	t      *testing.T
	socket string
	pid    int
	calls  int
}

func (r *terminalCLIRunner) Run(_ context.Context, name string, args ...string) ([]byte, error) {
	r.calls++
	if name != "tmux" || len(args) < 3 || args[0] != "-S" || args[1] != r.socket {
		r.t.Fatalf("unscoped execution: %s %v", name, args)
	}
	switch args[2] {
	case "display-message":
		return []byte("700\x1f1788780000\n"), nil
	case "list-sessions":
		return []byte("$0\x1freview\n"), nil
	case "list-panes":
		var lines []string
		for n, seat := range []string{"master", "principal", "sparring", "steward"} {
			lines = append(lines, fmt.Sprintf("$0\x1freview\x1f@0\x1f%%%d\x1f%s\x1f0\x1f%d\x1f\x1f/dev/ttys%d\x1fzsh\x1f/work\x1fteam", n, seat, r.pid+n, n))
		}
		return []byte(strings.Join(lines, "\n") + "\n"), nil
	default:
		r.t.Fatalf("tmux mutation: %v", args)
		return nil, nil
	}
}

func (r *terminalCLIRunner) ProcessStartedAt(_ context.Context, _ int) (time.Time, error) {
	return time.Unix(1788780000, 0).UTC(), nil
}

func terminalCLIFixture(t *testing.T) (terminal.Inspector, *terminalCLIRunner, string) {
	t.Helper()
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	runner := &terminalCLIRunner{t: t, socket: filepath.Join(root, "tmux.sock"), pid: 800}
	return terminal.Inspector{
		Runner: runner, Now: func() time.Time { return time.Unix(1788780060, 0).UTC() },
		BuildIdentitySource: buildidentity.SourceFunc(func() buildidentity.Identity {
			return buildidentity.Identity{Revision: strings.Repeat("a", 40), Available: true}
		}),
	}, runner, root
}

func TestTerminalCLIPlanStatusAndChangedPaneRefusal(t *testing.T) {
	inspector, runner, root := terminalCLIFixture(t)
	var out bytes.Buffer
	base := []string{"--socket", runner.socket, "--runtime-root", root}
	args := append([]string{"plan"}, base...)
	args = append(args, "--sessions", "review")
	if err := runTerminalCommand(args, inspector, &out); err != nil {
		t.Fatal(err)
	}
	var plan terminal.AdoptionPlan
	if err := json.Unmarshal(out.Bytes(), &plan); err != nil {
		t.Fatal(err)
	}
	if len(plan.Entries) != 4 || plan.ProcessDisposition != terminal.ProcessPreserve {
		t.Fatalf("unexpected plan: %+v", plan)
	}
	for _, entry := range plan.Entries {
		if entry.Disposition != terminal.DispositionAdopt || entry.CredentialState != terminal.CredentialUnknown || entry.ControlState != terminal.ControlUnknown {
			t.Fatalf("invented activation: %+v", entry)
		}
	}
	args = append([]string{"status"}, base...)
	args = append(args, "--plan", plan.PlanID)
	out.Reset()
	if err := runTerminalCommand(args, inspector, &out); err != nil {
		t.Fatal(err)
	}
	runner.pid++
	out.Reset()
	if err := runTerminalCommand(args, inspector, &out); err == nil || out.Len() != 0 {
		t.Fatalf("changed pane accepted: %v %s", err, out.String())
	}
	entries, err := os.ReadDir(root)
	if err != nil || len(entries) != 1 || entries[0].Name() != "terminal" {
		t.Fatalf("unexpected non-terminal effect: %v %v", entries, err)
	}
}

func TestTerminalCLIRefusesBeforeQuery(t *testing.T) {
	for _, args := range [][]string{
		nil, {"launch"}, {"inspect"}, {"inspect", "--socket", "relative"},
		{"plan", "--socket", "/canonical/socket"},
		{"status", "--socket", "/canonical/socket", "--runtime-root", "/canonical/root"},
		{"inspect", "--socket", "/canonical/socket", "extra"},
		{"inspect", "--socket", "/canonical/socket", "--max-age", "1ns"},
	} {
		t.Run(strings.Join(args, " "), func(t *testing.T) {
			inspector, runner, _ := terminalCLIFixture(t)
			var out bytes.Buffer
			if err := runTerminalCommand(args, inspector, &out); err == nil || runner.calls != 0 || out.Len() != 0 {
				t.Fatalf("invalid input queried tmux: %v %d %s", err, runner.calls, out.String())
			}
		})
	}
}

func TestTerminalCLIInspectWithoutRootHasNoJournalEffect(t *testing.T) {
	inspector, runner, root := terminalCLIFixture(t)
	var out bytes.Buffer
	if err := runTerminalCommand([]string{"inspect", "--socket", runner.socket}, inspector, &out); err != nil {
		t.Fatal(err)
	}
	entries, err := os.ReadDir(root)
	if err != nil || len(entries) != 0 {
		t.Fatalf("inspect wrote files: %v %v", entries, err)
	}
	inspector.BuildIdentitySource = buildidentity.SourceFunc(func() buildidentity.Identity {
		return buildidentity.Identity{Revision: strings.Repeat("a", 40), Available: true, Modified: true}
	})
	runner.calls = 0
	out.Reset()
	if err := runTerminalCommand([]string{"inspect", "--socket", runner.socket}, inspector, &out); err == nil || runner.calls != 0 || out.Len() != 0 {
		t.Fatalf("dirty executable queried tmux: %v %d", err, runner.calls)
	}
}
```

### Source: `cmd/zeo/terminal_tool.go`

SHA-256: `11edce6abe0a7a93cd66e49c23fdbddd32cd349fd9724e90f5b9618faad66a75`. Original lines: 1–162.

```go
package main

import (
	"context"
	"errors"
	"os"
	"path/filepath"
	"strings"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

// Called only when the runtime binary is invoked through its generated git/gh
// tool entry points. Environment selects a record, never supplies authority.
func terminalTool(tool string, args []string) error {
	root, id := os.Getenv("ZEO_TERMINAL_RUNTIME_ROOT"), os.Getenv("ZEO_TERMINAL_LAUNCH_ID")
	if !filepath.IsAbs(root) || filepath.Clean(root) != root || id == "" || strings.ContainsAny(id, "/\\.\x00\r\n") {
		return errors.New("terminal.tool_context_required")
	}
	store, err := terminalactivation.NewStore(filepath.Join(root, "terminal-activation"))
	if err != nil {
		return err
	}
	defer store.Close()
	event, err := store.Status(id)
	if err != nil {
		return err
	}
	build := (buildidentity.ExecutableSource{}).Current()
	if build.Validate() != nil || build.Revision != event.Intent.RuntimeReleaseSHA {
		return errors.New("terminal.tool_runtime_mismatch")
	}
	if event.State != terminalactivation.Activated && event.State != terminalactivation.ProviderStarted {
		return errors.New("terminal.tool_activation_required")
	}
	spec, digest, err := terminalactivation.LoadSpec(filepath.Join(root, "terminal-activation", id+".spec"))
	if err != nil || digest != event.Intent.SpecDigest {
		return errors.New("terminal.tool_spec_changed")
	}
	provider := event.Binding.Child
	provider.Executable = spec.Provider.Path
	if processidentity.Verify(provider) != nil || !descendsFrom(provider) {
		return errors.New("terminal.tool_process_unbound")
	}
	cwd, err := os.Getwd()
	if err != nil {
		return errors.New("terminal.tool_workspace_unavailable")
	}
	loaded, err := seatprofile.Load(spec.ProfileFile)
	if err != nil || loaded.Digest != spec.ProfileDigest {
		return errors.New("terminal.tool_profile_changed")
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	directory, err := loaded.Profile.OpenActionDirectory(ctx, seatprofile.ExecRunner{}, spec.Workspace, cwd)
	if err != nil {
		return err
	}
	defer directory.Close()
	if err := loaded.VerifyAction(ctx, seatprofile.ExecRunner{}, spec.Workspace, tool, args); err != nil {
		return err
	}
	if tool == "gh" || args[0] == "fetch" || args[0] == "push" {
		if _, err := loaded.Verify(ctx, seatprofile.ExecRunner{}, time.Now().UTC()); err != nil {
			return err
		}
		// Network observation cannot make an earlier workspace check fresh.
		if err := loaded.VerifyAction(ctx, seatprofile.ExecRunner{}, spec.Workspace, tool, args); err != nil {
			return err
		}
	}
	path := loaded.Profile.Git.Path
	if tool == "gh" {
		path = loaded.Profile.GH.Path
	}
	confirmed, err := loaded.Profile.OpenActionDirectory(ctx, seatprofile.ExecRunner{}, spec.Workspace, cwd)
	if err != nil {
		return err
	}
	defer confirmed.Close()
	before, e1 := directory.Stat()
	after, e2 := confirmed.Stat()
	if e1 != nil || e2 != nil || !os.SameFile(before, after) || directory.Chdir() != nil {
		return errors.New("terminal.tool_workspace_changed")
	}
	env := consoleEnvironment(loaded.Profile, root, id)
	if tool == "gh" {
		repository, err := loaded.Profile.ActionRepository(ctx, seatprofile.ExecRunner{}, cwd)
		if err != nil {
			return err
		}
		env = append(env, "GH_REPO=github.com/"+repository, "GH_HOST=github.com")
	}
	if err := syscall.Exec(path, append([]string{path}, args...), env); err != nil {
		return errors.New("terminal.tool_exec_failed")
	}
	return nil
}

func descendsFrom(expected processidentity.Identity) bool {
	pid := os.Getppid()
	for n := 0; n < 64 && pid > 1; n++ {
		current, err := processidentity.Observe(pid)
		if err != nil {
			return false
		}
		if current.PID == expected.PID {
			return current == expected
		}
		if current.ParentPID == pid {
			return false
		}
		pid = current.ParentPID
	}
	return false
}

func consoleEnvironment(profile seatprofile.Profile, root, id string) []string {
	env := profile.Environment()
	for n, value := range env {
		if strings.HasPrefix(value, "PATH=") {
			env[n] = "PATH=" + filepath.Join(root, "terminal-tools", id) + ":/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin" + ":" + filepath.Join(profile.Home, ".local", "bin")
		}
	}
	return append(env, "ZEO_TERMINAL_RUNTIME_ROOT="+root, "ZEO_TERMINAL_LAUNCH_ID="+id)
}

func installConsoleTools(root, id string) error {
	parent := filepath.Join(root, "terminal-tools")
	if err := os.Mkdir(parent, 0700); err != nil && !errors.Is(err, os.ErrExist) {
		return errors.New("terminal.tools_unavailable")
	}
	if seatprofile.ValidatePrivateDirectory(parent) != nil {
		return errors.New("terminal.tools_unsafe")
	}
	dir := filepath.Join(parent, id)
	if err := os.Mkdir(dir, 0700); err != nil && !errors.Is(err, os.ErrExist) {
		return errors.New("terminal.tools_unavailable")
	}
	if seatprofile.ValidatePrivateDirectory(dir) != nil {
		return errors.New("terminal.tools_unsafe")
	}
	executable, err := os.Executable()
	if err != nil {
		return errors.New("terminal.tools_unavailable")
	}
	for _, tool := range []string{"git", "gh"} {
		path := filepath.Join(dir, tool)
		if err := os.Symlink(executable, path); err != nil {
			target, readErr := os.Readlink(path)
			if readErr != nil || target != executable {
				return errors.New("terminal.tools_conflict")
			}
		}
	}
	return nil
}
```

### Source: `contracts/contracts_test.go`

SHA-256: `b3e7d47892fa4ee9912edba661adbb9daf270bc5da929e8abde0433759ff770c`. Original lines: 1–452.

```go
package contracts

import (
	"bytes"
	"encoding/json"
	"os"
	"path/filepath"
	"reflect"
	"strings"
	"testing"

	"github.com/santhosh-tekuri/jsonschema/v6"
	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/governance"
	"github.com/zeroemployeeorg/zero-employee/internal/migrate"
	"github.com/zeroemployeeorg/zero-employee/internal/organization"
	"github.com/zeroemployeeorg/zero-employee/internal/providers"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/terminal"
)

func TestSchemasAndFixturesAreValidJSON(t *testing.T) {
	matches, err := filepath.Glob("*.schema.json")
	if err != nil {
		t.Fatal(err)
	}
	if len(matches) != 35 {
		t.Fatalf("schema count=%d, want 35", len(matches))
	}
	fixtures, err := filepath.Glob("fixtures/*.json")
	if err != nil {
		t.Fatal(err)
	}
	if len(fixtures) != 36 {
		t.Fatalf("fixture count=%d, want 36", len(fixtures))
	}
	for _, path := range append(matches, fixtures...) {
		data, err := os.ReadFile(path)
		if err != nil {
			t.Fatal(err)
		}
		if !json.Valid(data) {
			t.Fatalf("%s is not valid JSON", path)
		}
	}
}

func TestFixturesConformToGoContractSurface(t *testing.T) {
	decodeFixture(t, "execution-request-v1.json", &domain.ExecutionRequest{})
	decodeFixture(t, "execution-receipt-v1.json", &domain.ExecutionReceipt{})
	decodeFixture(t, "capability-probe-v1.json", &providers.Capabilities{})
	decodeFixture(t, "unix-api-request-v1.json", &service.RequestEnvelope{})
	decodeFixture(t, "governance-receipt-v1.json", &governance.Receipt{})
	decodeFixture(t, "governance-session-v1.json", &governance.Session{})
	decodeFixture(t, "governance-policy-v1.json", &governance.Policy{})
	decodeFixture(t, "governance-merge-settings-evidence-v1.json", &governance.MergeSettingsEvidence{})
	decodeFixture(t, "governance-prepare-merge-record-v1.json", &governance.PrepareMergeRecord{})
	decodeFixture(t, "governance-review-evidence-v1.json", &governance.ReviewEvidence{})
	decodeFixture(t, "governance-post-merge-evidence-v1.json", &governance.PostMergeEvidence{})
	decodeFixture(t, "governance-post-merge-record-v1.json", &governance.PostMergeRecord{})
	decodeFixture(t, "governance-authorization-v1.json", &governance.Authorization{})
	decodeFixture(t, "organization-project-v1.json", &organization.Project{})
	decodeFixture(t, "organization-binding-event-v1.json", &organization.BindingEvent{})
	decodeFixture(t, "organization-binding-receipt-v1.json", &organization.Receipt{})
	decodeFixture(t, "organization-cutover-receipt-v1.json", &organization.CutoverReceipt{})
	decodeFixture(t, "organization-work-packet-v1.json", &organization.WorkPacket{})
	decodeFixture(t, "organization-delivery-session-v1.json", &organization.DeliverySession{})
	decodeFixture(t, "organization-attempt-v1.json", &organization.Attempt{})
	decodeFixture(t, "organization-occupancy-event-v1.json", &organization.OccupancyEvent{})
	decodeFixture(t, "terminal-observation-v2.json", &terminal.Observation{})
	decodeFixture(t, "terminal-adoption-plan-v2.json", &terminal.AdoptionPlan{})
}

func TestFixturesValidateAgainstJSONSchemas(t *testing.T) {
	pairs := map[string]string{
		"execution-request.schema.json":                  "execution-request-v1.json",
		"execution-receipt.schema.json":                  "execution-receipt-v1.json",
		"capability-probe.schema.json":                   "capability-probe-v1.json",
		"coordinator-lease.schema.json":                  "coordinator-lease-v1.json",
		"unix-api-envelope.schema.json":                  "unix-api-request-v1.json",
		"migrate_inspect.schema.json":                    "migrate-inspect-ready-v1.json",
		"migrate_apply_result.schema.json":               "migrate-apply-result-v1.json",
		"migrate_rollback_result.schema.json":            "migrate-rollback-result-v1.json",
		"migrate_generation_manifest.schema.json":        "migrate-generation-manifest-v1.json",
		"migrate_generation_receipt.schema.json":         "migrate-generation-receipt-v1.json",
		"migrate_governance_index.schema.json":           "migrate-governance-index-v1.json",
		"migrate_authority_bundle.schema.json":           "migrate-authority-bundle-v1.json",
		"migrate_projection_rebuild_result.schema.json":  "migrate-projection-rebuild-result-v1.json",
		"migrate_gc_result.schema.json":                  "migrate-gc-result-v1.json",
		"governance_receipt.schema.json":                 "governance-receipt-v1.json",
		"governance_session.schema.json":                 "governance-session-v1.json",
		"governance_policy.schema.json":                  "governance-policy-v1.json",
		"governance_merge_settings_evidence.schema.json": "governance-merge-settings-evidence-v1.json",
		"governance_prepare_merge_record.schema.json":    "governance-prepare-merge-record-v1.json",
		"governance_review_evidence.schema.json":         "governance-review-evidence-v1.json",
		"governance_post_merge_evidence.schema.json":     "governance-post-merge-evidence-v1.json",
		"governance_post_merge_record.schema.json":       "governance-post-merge-record-v1.json",
		"governance_authorization.schema.json":           "governance-authorization-v1.json",
		"organization_project.schema.json":               "organization-project-v1.json",
		"organization_binding_event.schema.json":         "organization-binding-event-v1.json",
		"organization_binding_receipt.schema.json":       "organization-binding-receipt-v1.json",
		"organization_cutover_receipt.schema.json":       "organization-cutover-receipt-v1.json",
		"organization_work_packet.schema.json":           "organization-work-packet-v1.json",
		"organization_delivery_session.schema.json":      "organization-delivery-session-v1.json",
		"organization_attempt.schema.json":               "organization-attempt-v1.json",
		"organization_occupancy_event.schema.json":       "organization-occupancy-event-v1.json",
		"terminal_observation.schema.json":               "terminal-observation-v2.json",
		"terminal_adoption_plan.schema.json":             "terminal-adoption-plan-v2.json",
		"terminal_observation_v1.schema.json":            "terminal-observation-v1.json",
		"terminal_adoption_plan_v1.schema.json":          "terminal-adoption-plan-v1.json",
	}
	for schemaPath, fixturePath := range pairs {
		schemaData, err := os.ReadFile(schemaPath)
		if err != nil {
			t.Fatal(err)
		}
		var schemaDocument any
		if err := json.Unmarshal(schemaData, &schemaDocument); err != nil {
			t.Fatal(err)
		}
		compiler := jsonschema.NewCompiler()
		compiler.AssertFormat()
		if err := compiler.AddResource(schemaPath, schemaDocument); err != nil {
			t.Fatalf("add schema %s: %v", schemaPath, err)
		}
		schema, err := compiler.Compile(schemaPath)
		if err != nil {
			t.Fatalf("compile schema %s: %v", schemaPath, err)
		}
		fixtureData, err := os.ReadFile(filepath.Join("fixtures", fixturePath))
		if err != nil {
			t.Fatal(err)
		}
		var fixture any
		if err := json.Unmarshal(fixtureData, &fixture); err != nil {
			t.Fatal(err)
		}
		if err := schema.Validate(fixture); err != nil {
			t.Fatalf("%s does not validate against %s: %v", fixturePath, schemaPath, err)
		}
	}
	for _, fixturePath := range []string{"migrate-inspect-ready-v1.json", "migrate-inspect-blocked-v1.json"} {
		assertFixtureValidates(t, "migrate_inspect.schema.json", fixturePath)
	}
	assertFixtureMutationRejected(t, "migrate_inspect.schema.json", "migrate-inspect-ready-v1.json", func(document map[string]any) {
		document["unexpected"] = true
	})
	assertFixtureMutationRejected(t, "migrate_inspect.schema.json", "migrate-inspect-ready-v1.json", func(document map[string]any) {
		document["readiness"].(map[string]any)["result"] = "MAYBE"
	})
	assertFixtureMutationRejected(t, "migrate_inspect.schema.json", "migrate-inspect-ready-v1.json", func(document map[string]any) {
		document["seats"].([]any)[0].(map[string]any)["unexpected"] = true
	})
	assertFixtureMutationRejected(t, "migrate_apply_result.schema.json", "migrate-apply-result-v1.json", func(document map[string]any) {
		document["target_state"] = "MAYBE"
	})
	assertFixtureMutationRejected(t, "migrate_rollback_result.schema.json", "migrate-rollback-result-v1.json", func(document map[string]any) {
		document["target_state"] = "CURRENT"
	})
	assertFixtureMutationRejected(t, "migrate_generation_receipt.schema.json", "migrate-generation-receipt-v1.json", func(document map[string]any) {
		document["state"] = "CLOSED"
	})
	assertFixtureMutationRejected(t, "migrate_authority_bundle.schema.json", "migrate-authority-bundle-v1.json", func(document map[string]any) {
		document["unexpected"] = true
	})
	assertFixtureMutationRejected(t, "governance_receipt.schema.json", "governance-receipt-v1.json", func(document map[string]any) {
		document["diagnostics"].([]any)[0].(map[string]any)["detail"] = "/Users/operator/secret"
	})
	assertFixtureMutationRejected(t, "governance_session.schema.json", "governance-session-v1.json", func(document map[string]any) {
		document["author"].(map[string]any)["credential_path"] = "/Users/operator/.config/gh"
	})
	assertFixtureMutationRejected(t, "governance_policy.schema.json", "governance-policy-v1.json", func(document map[string]any) {
		document["allow_dirty"] = true
	})
	assertFixtureMutationRejected(t, "governance_review_evidence.schema.json", "governance-review-evidence-v1.json", func(document map[string]any) {
		document["raw_api_payload"] = "token"
	})
	assertFixtureMutationRejected(t, "governance_review_evidence.schema.json", "governance-review-evidence-v1.json", func(document map[string]any) {
		delete(document, "submitted_at")
	})
	assertFixtureMutationRejected(t, "governance_review_evidence.schema.json", "governance-review-evidence-v1.json", func(document map[string]any) {
		document["submitted_at"] = "not-a-timestamp"
	})
	assertFixtureMutationRejected(t, "governance_post_merge_evidence.schema.json", "governance-post-merge-evidence-v1.json", func(document map[string]any) {
		document["default_branch_head"] = "/Users/operator/private"
	})
	assertFixtureMutationRejected(t, "governance_post_merge_record.schema.json", "governance-post-merge-record-v1.json", func(document map[string]any) {
		document["receipt"].(map[string]any)["diagnostics"] = []any{map[string]any{"code": "provider.token"}}
	})
	assertFixtureMutationRejected(t, "governance_authorization.schema.json", "governance-authorization-v1.json", func(document map[string]any) {
		document["git"].(map[string]any)["repository_path"] = "/Users/operator/private"
	})
	assertFixtureMutationRejected(t, "organization_project.schema.json", "organization-project-v1.json", func(document map[string]any) {
		document["seats"].([]any)[0] = "integrator"
	})
	assertFixtureMutationRejected(t, "terminal_observation.schema.json", "terminal-observation-v2.json", func(document map[string]any) {
		document["panes"].([]any)[0].(map[string]any)["provider"] = "codex"
	})
	assertFixtureMutationRejected(t, "terminal_adoption_plan.schema.json", "terminal-adoption-plan-v2.json", func(document map[string]any) {
		document["entries"].([]any)[0].(map[string]any)["credential_state"] = "VERIFIED"
	})
	assertFixtureMutationRejected(t, "governance_authorization.schema.json", "governance-authorization-v1.json", func(document map[string]any) {
		delete(document["review"].(map[string]any), "submitted_at")
	})
	assertFixtureMutationRejected(t, "governance_authorization.schema.json", "governance-authorization-v1.json", func(document map[string]any) {
		document["review"].(map[string]any)["submitted_at"] = "not-a-timestamp"
	})
}

func assertFixtureValidates(t *testing.T, schemaPath string, fixturePath string) {
	t.Helper()
	schemaData, err := os.ReadFile(schemaPath)
	if err != nil {
		t.Fatal(err)
	}
	var schemaDocument any
	if err := json.Unmarshal(schemaData, &schemaDocument); err != nil {
		t.Fatal(err)
	}
	compiler := jsonschema.NewCompiler()
	compiler.AssertFormat()
	if err := compiler.AddResource(schemaPath, schemaDocument); err != nil {
		t.Fatalf("add schema %s: %v", schemaPath, err)
	}
	schema, err := compiler.Compile(schemaPath)
	if err != nil {
		t.Fatalf("compile schema %s: %v", schemaPath, err)
	}
	fixtureData, err := os.ReadFile(filepath.Join("fixtures", fixturePath))
	if err != nil {
		t.Fatal(err)
	}
	var fixture any
	if err := json.Unmarshal(fixtureData, &fixture); err != nil {
		t.Fatal(err)
	}
	if err := schema.Validate(fixture); err != nil {
		t.Fatalf("%s does not validate against %s: %v", fixturePath, schemaPath, err)
	}
}

func assertFixtureMutationRejected(t *testing.T, schemaPath string, fixturePath string, mutate func(map[string]any)) {
	t.Helper()
	schemaData, err := os.ReadFile(schemaPath)
	if err != nil {
		t.Fatal(err)
	}
	var schemaDocument any
	if err := json.Unmarshal(schemaData, &schemaDocument); err != nil {
		t.Fatal(err)
	}
	compiler := jsonschema.NewCompiler()
	compiler.AssertFormat()
	if err := compiler.AddResource(schemaPath, schemaDocument); err != nil {
		t.Fatalf("add schema %s: %v", schemaPath, err)
	}
	schema, err := compiler.Compile(schemaPath)
	if err != nil {
		t.Fatalf("compile schema %s: %v", schemaPath, err)
	}
	fixtureData, err := os.ReadFile(filepath.Join("fixtures", fixturePath))
	if err != nil {
		t.Fatal(err)
	}
	var fixture map[string]any
	if err := json.Unmarshal(fixtureData, &fixture); err != nil {
		t.Fatal(err)
	}
	mutate(fixture)
	if err := schema.Validate(fixture); err == nil {
		t.Fatalf("mutated %s unexpectedly validated against %s", fixturePath, schemaPath)
	}
}

func TestGoJSONFieldsMatchSchemaProperties(t *testing.T) {
	assertSchemaFields(t, "execution-request.schema.json", domain.ExecutionRequest{}, true)
	assertSchemaFields(t, "execution-receipt.schema.json", domain.ExecutionReceipt{}, true)
	assertSchemaFields(t, "capability-probe.schema.json", providers.Capabilities{}, true)
	assertSchemaFields(t, "unix-api-envelope.schema.json", service.RequestEnvelope{}, false)
	assertSchemaFields(t, "migrate_inspect.schema.json", migrate.Snapshot{}, false)
	assertSchemaFields(t, "migrate_apply_result.schema.json", migrate.ApplyResult{}, true)
	assertSchemaFields(t, "migrate_rollback_result.schema.json", migrate.RollbackResult{}, true)
	assertSchemaFields(t, "migrate_generation_manifest.schema.json", migrate.GenerationManifest{}, true)
	assertSchemaFields(t, "migrate_generation_receipt.schema.json", migrate.ApplyReceipt{}, true)
	assertSchemaFields(t, "migrate_governance_index.schema.json", migrate.GovernanceIndex{}, true)
	assertSchemaFields(t, "migrate_authority_bundle.schema.json", migrate.AuthorityBundle{}, true)
	assertSchemaFields(t, "governance_receipt.schema.json", governance.Receipt{}, true)
	assertSchemaFields(t, "governance_session.schema.json", governance.Session{}, true)
	assertSchemaFields(t, "governance_policy.schema.json", governance.Policy{}, true)
	assertSchemaFields(t, "governance_merge_settings_evidence.schema.json", governance.MergeSettingsEvidence{}, true)
	assertSchemaFields(t, "governance_prepare_merge_record.schema.json", governance.PrepareMergeRecord{}, true)
	assertSchemaFields(t, "governance_review_evidence.schema.json", governance.ReviewEvidence{}, true)
	assertSchemaFields(t, "governance_post_merge_evidence.schema.json", governance.PostMergeEvidence{}, true)
	assertSchemaFields(t, "governance_post_merge_record.schema.json", governance.PostMergeRecord{}, true)
	assertSchemaFields(t, "governance_authorization.schema.json", governance.Authorization{}, true)
	assertSchemaFields(t, "organization_project.schema.json", organization.Project{}, true)
	assertSchemaFields(t, "organization_binding_event.schema.json", organization.BindingEvent{}, false)
	assertSchemaFields(t, "organization_binding_receipt.schema.json", organization.Receipt{}, true)
	assertSchemaFields(t, "organization_cutover_receipt.schema.json", organization.CutoverReceipt{}, true)
	assertSchemaFields(t, "organization_work_packet.schema.json", organization.WorkPacket{}, true)
	assertSchemaFields(t, "organization_delivery_session.schema.json", organization.DeliverySession{}, false)
	assertSchemaFields(t, "organization_attempt.schema.json", organization.Attempt{}, false)
	assertSchemaFields(t, "organization_occupancy_event.schema.json", organization.OccupancyEvent{}, false)
	assertSchemaFields(t, "terminal_observation.schema.json", terminal.Observation{}, true)
	assertSchemaFields(t, "terminal_adoption_plan.schema.json", terminal.AdoptionPlan{}, true)
	if service.APIVersion != 1 {
		t.Fatalf("Go APIVersion=%d drifted from schemas", service.APIVersion)
	}
}

func TestGovernanceNestedGoJSONFieldsMatchSchemaDefinitions(t *testing.T) {
	assertSchemaDefinitionFields(t, "governance_receipt.schema.json", "diagnostic", governance.Diagnostic{})
	assertSchemaDefinitionFields(t, "governance_session.schema.json", "identity", governance.ReviewIdentity{})
	assertSchemaDefinitionFields(t, "governance_authorization.schema.json", "git", governance.GitState{})
	assertSchemaDefinitionFields(t, "governance_authorization.schema.json", "merge_settings", governance.MergeSettingsEvidence{})
	assertSchemaDefinitionFields(t, "governance_post_merge_record.schema.json", "evidence", governance.PostMergeEvidence{})
	assertSchemaDefinitionFields(t, "governance_post_merge_record.schema.json", "receipt", governance.Receipt{})
}

func TestMigrateNestedGoJSONFieldsMatchSchemaDefinitions(t *testing.T) {
	for name, model := range map[string]any{
		"readiness":            migrate.Readiness{},
		"corpus":               migrate.CorpusIdentity{},
		"git":                  migrate.GitFacts{},
		"git_governance":       migrate.GitGovernanceFacts{},
		"counts":               migrate.Counts{},
		"document":             migrate.Document{},
		"identity":             migrate.Identity{},
		"status":               migrate.StatusFacts{},
		"relations":            migrate.Relations{},
		"governance":           migrate.GovernanceFields{},
		"presence_string":      migrate.StringValue{},
		"presence_any":         migrate.AnyValue{},
		"document_git":         migrate.DocumentGitFacts{},
		"seat":                 migrate.SeatIdentity{},
		"session":              migrate.SessionIdentity{},
		"collision":            migrate.Collision{},
		"tombstone":            migrate.Tombstone{},
		"reference_validation": migrate.ReferenceCheck{},
		"unknown_artifact":     migrate.UnknownArtifact{},
		"excluded_local_state": migrate.ExcludedLocalState{},
		"diagnostic":           migrate.Diagnostic{},
	} {
		assertSchemaDefinitionFields(t, "migrate_inspect.schema.json", name, model)
	}
}

func TestTerminalNestedGoJSONFieldsMatchSchemaDefinitions(t *testing.T) {
	assertSchemaDefinitionFields(t, "terminal_observation.schema.json", "server", terminal.ServerIdentity{})
	assertSchemaDefinitionFields(t, "terminal_observation.schema.json", "session", terminal.SessionObservation{})
	assertSchemaDefinitionFields(t, "terminal_observation.schema.json", "pane", terminal.PaneObservation{})
	assertSchemaDefinitionFields(t, "terminal_adoption_plan.schema.json", "server", terminal.ServerIdentity{})
	assertSchemaDefinitionFields(t, "terminal_adoption_plan.schema.json", "pane_reference", terminal.PaneReference{})
	assertSchemaDefinitionFields(t, "terminal_adoption_plan.schema.json", "entry", terminal.AdoptionPlanEntry{})
}

func assertSchemaDefinitionFields(t *testing.T, schemaPath string, definitionName string, model any) {
	t.Helper()
	data, err := os.ReadFile(schemaPath)
	if err != nil {
		t.Fatal(err)
	}
	var schema struct {
		Definitions map[string]struct {
			Properties map[string]json.RawMessage `json:"properties"`
			Required   []string                   `json:"required"`
		} `json:"$defs"`
	}
	if err := json.Unmarshal(data, &schema); err != nil {
		t.Fatal(err)
	}
	definition, ok := schema.Definitions[definitionName]
	if !ok {
		t.Fatalf("%s lacks $defs.%s", schemaPath, definitionName)
	}
	assertJSONFieldsMatchProperties(t, schemaPath+"#/$defs/"+definitionName, model, definition.Properties, definition.Required)
}

func assertSchemaFields(t *testing.T, schemaPath string, model any, exact bool) {
	t.Helper()
	data, err := os.ReadFile(schemaPath)
	if err != nil {
		t.Fatal(err)
	}
	var schema struct {
		Properties map[string]json.RawMessage `json:"properties"`
		Required   []string                   `json:"required"`
	}
	if err := json.Unmarshal(data, &schema); err != nil {
		t.Fatal(err)
	}
	if exact {
		assertJSONFieldsMatchProperties(t, schemaPath, model, schema.Properties, schema.Required)
		return
	}
	modelType := reflect.TypeOf(model)
	for index := 0; index < modelType.NumField(); index++ {
		tag := modelType.Field(index).Tag.Get("json")
		name := bytes.Split([]byte(tag), []byte(","))[0]
		if len(name) == 0 || string(name) == "-" {
			continue
		}
		if _, ok := schema.Properties[string(name)]; !ok {
			t.Errorf("%s lacks property for Go field %s", schemaPath, name)
		}
	}
}

func assertJSONFieldsMatchProperties(t *testing.T, label string, model any, properties map[string]json.RawMessage, requiredNames []string) {
	t.Helper()
	modelType := reflect.TypeOf(model)
	goFields := make(map[string]bool)
	for index := 0; index < modelType.NumField(); index++ {
		tag := modelType.Field(index).Tag.Get("json")
		name := bytes.Split([]byte(tag), []byte(","))[0]
		if len(name) == 0 || string(name) == "-" {
			continue
		}
		if _, ok := properties[string(name)]; !ok {
			t.Errorf("%s lacks property for Go field %s", label, name)
		}
		goFields[string(name)] = !strings.Contains(tag, ",omitempty")
	}
	for property := range properties {
		if _, ok := goFields[property]; !ok {
			t.Errorf("%s property %s has no Go field", label, property)
		}
	}
	required := make(map[string]bool, len(requiredNames))
	for _, name := range requiredNames {
		required[name] = true
		if _, ok := goFields[name]; !ok {
			t.Errorf("%s requires %s without a Go field", label, name)
		}
	}
	for name, goRequired := range goFields {
		if goRequired && !required[name] {
			t.Errorf("%s does not require non-optional Go field %s", label, name)
		}
	}
}

func decodeFixture(t *testing.T, name string, target any) {
	t.Helper()
	data, err := os.ReadFile(filepath.Join("fixtures", name))
	if err != nil {
		t.Fatal(err)
	}
	if err := json.Unmarshal(data, target); err != nil {
		t.Fatalf("%s: %v", name, err)
	}
}
```

### Source: `contracts/fixtures/terminal-adoption-plan-v2.json`

SHA-256: `fa18f885cdf5263bb58eccc25329d22d6d58681028caaea27e816eee84c1266c`. Original lines: 1–74.

```text
{
  "schema": "zeo.terminal-adoption-plan/v2",
  "plan_id": "adoptionplan_90f89dca578860351266b8c9be311644243134cd09f27b9679350b16f182776e",
  "observation_id": "observation_46792c3a96556e12ba601c50deae9bc6ea7140c2a6b9bb2e07d845d4ce2c2048",
  "source": {
    "socket": "/private/tmp/tmux-501/default",
    "pid": 37351,
    "server_started_at": "2026-05-28T20:26:40Z"
  },
  "planned_at": "2026-09-07T10:01:00Z",
  "maximum_age_seconds": 300,
  "expected_sessions": ["zeoruntime"],
  "process_disposition": "PRESERVE",
  "entries": [
    {
      "session_name": "zeoruntime",
      "seat_tag": "master",
      "seat_tag_authority": "OBSERVED_METADATA",
      "disposition": "CREATE_REQUIRED",
      "reason": "expected tagged pane is absent",
      "panes": [],
      "lifecycle_state": "OBSERVED_UNMANAGED",
      "identity_assurance": "TMUX_PANE_PID_AND_OS_START_SECONDS",
      "credential_state": "UNKNOWN",
      "control_state": "UNKNOWN"
    },
    {
      "session_name": "zeoruntime",
      "seat_tag": "principal",
      "seat_tag_authority": "OBSERVED_METADATA",
      "disposition": "ADOPT",
      "reason": "live inherited pane identity is observable; preserve without control",
      "panes": [
        {
          "session_id": "$9",
          "window_id": "@9",
          "window_name": "team",
          "pane_id": "%33",
          "pane_pid": 26991,
          "pane_process_started_at": "2026-09-07T09:00:00Z",
          "pane_tty": "/dev/ttys037"
        }
      ],
      "lifecycle_state": "OBSERVED_UNMANAGED",
      "identity_assurance": "TMUX_PANE_PID_AND_OS_START_SECONDS",
      "credential_state": "UNKNOWN",
      "control_state": "UNKNOWN"
    },
    {
      "session_name": "zeoruntime",
      "seat_tag": "sparring",
      "seat_tag_authority": "OBSERVED_METADATA",
      "disposition": "CREATE_REQUIRED",
      "reason": "expected tagged pane is absent",
      "panes": [],
      "lifecycle_state": "OBSERVED_UNMANAGED",
      "identity_assurance": "TMUX_PANE_PID_AND_OS_START_SECONDS",
      "credential_state": "UNKNOWN",
      "control_state": "UNKNOWN"
    },
    {
      "session_name": "zeoruntime",
      "seat_tag": "steward",
      "seat_tag_authority": "OBSERVED_METADATA",
      "disposition": "CREATE_REQUIRED",
      "reason": "expected tagged pane is absent",
      "panes": [],
      "lifecycle_state": "OBSERVED_UNMANAGED",
      "identity_assurance": "TMUX_PANE_PID_AND_OS_START_SECONDS",
      "credential_state": "UNKNOWN",
      "control_state": "UNKNOWN"
    }
  ]
}
```

### Source: `contracts/fixtures/terminal-observation-v2.json`

SHA-256: `3a2c6ccf03c2486b53d1fbfb702755993a7d95a7f2b33a6371d937fde5e5da24`. Original lines: 1–33.

```text
{
  "schema": "zeo.terminal-observation/v2",
  "observation_id": "observation_46792c3a96556e12ba601c50deae9bc6ea7140c2a6b9bb2e07d845d4ce2c2048",
  "observing_runtime_release_sha": "8fb65ba8b7750fe7b1114e7cdbc3ffdcce2f95ef",
  "observed_at": "2026-09-07T10:00:00Z",
  "source": {
    "socket": "/private/tmp/tmux-501/default",
    "pid": 37351,
    "server_started_at": "2026-05-28T20:26:40Z"
  },
  "sessions": [
    {
      "session_id": "$9",
      "session_name": "zeoruntime"
    }
  ],
  "panes": [
    {
      "session_id": "$9",
      "session_name": "zeoruntime",
      "window_id": "@9",
      "window_name": "team",
      "pane_id": "%33",
      "seat_tag": "principal",
      "dead": false,
      "pane_pid": 26991,
      "pane_process_started_at": "2026-09-07T09:00:00Z",
      "pane_tty": "/dev/ttys037",
      "current_command": "codex",
      "current_path": "/workspace/org"
    }
  ]
}
```

### Source: `contracts/terminal_adoption_plan.schema.json`

SHA-256: `fee8db1f17d2439dd97b8f3b713e27ecda822f696cdd8b471685cd4686468085`. Original lines: 1–62.

```text
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zeroemployee.org/contracts/terminal_adoption_plan.schema.json",
  "title": "TerminalAdoptionPlan",
  "type": "object",
  "required": ["schema", "plan_id", "observation_id", "source", "planned_at", "maximum_age_seconds", "expected_sessions", "process_disposition", "entries"],
  "properties": {
    "schema": { "const": "zeo.terminal-adoption-plan/v2" },
    "plan_id": { "type": "string", "pattern": "^adoptionplan_[0-9a-f]{64}$" },
    "observation_id": { "type": "string", "pattern": "^observation_[0-9a-f]{64}$" },
    "source": { "$ref": "#/$defs/server" },
    "planned_at": { "type": "string", "format": "date-time" },
    "maximum_age_seconds": { "type": "integer", "minimum": 1 },
    "expected_sessions": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "type": "string", "minLength": 1 } },
    "process_disposition": { "const": "PRESERVE" },
    "entries": { "type": "array", "minItems": 1, "items": { "$ref": "#/$defs/entry" } }
  },
  "$defs": {
    "server": {
      "type": "object",
      "required": ["socket", "pid", "server_started_at"],
      "properties": {
        "socket": { "type": "string", "pattern": "^/", "minLength": 2 },
        "pid": { "type": "integer", "minimum": 1 },
        "server_started_at": { "type": "string", "format": "date-time" }
      },
      "additionalProperties": false
    },
    "pane_reference": {
      "type": "object",
      "required": ["session_id", "window_id", "window_name", "pane_id", "pane_pid", "pane_process_started_at", "pane_tty"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "window_id": { "type": "string", "pattern": "^@[0-9]+$" },
        "window_name": { "type": "string" },
        "pane_id": { "type": "string", "pattern": "^%[0-9]+$" },
        "pane_pid": { "type": "integer", "minimum": 1 },
        "pane_process_started_at": { "type": "string", "format": "date-time" },
        "pane_tty": { "type": "string", "minLength": 1 }
      },
      "additionalProperties": false
    },
    "entry": {
      "type": "object",
      "required": ["session_name", "seat_tag", "seat_tag_authority", "disposition", "reason", "panes", "lifecycle_state", "identity_assurance", "credential_state", "control_state"],
      "properties": {
        "session_name": { "type": "string", "minLength": 1 },
        "seat_tag": { "type": "string" },
        "seat_tag_authority": { "const": "OBSERVED_METADATA" },
        "disposition": { "enum": ["ADOPT", "CREATE_REQUIRED", "CONFLICT", "UNVERIFIABLE"] },
        "reason": { "type": "string", "minLength": 1 },
        "panes": { "type": "array", "items": { "$ref": "#/$defs/pane_reference" } },
        "lifecycle_state": { "const": "OBSERVED_UNMANAGED" },
        "identity_assurance": { "const": "TMUX_PANE_PID_AND_OS_START_SECONDS" },
        "credential_state": { "const": "UNKNOWN" },
        "control_state": { "const": "UNKNOWN" }
      },
      "additionalProperties": false
    }
  },
  "additionalProperties": false
}
```

### Source: `contracts/terminal_adoption_plan_v1.schema.json`

SHA-256: `82ff0eb03fbebb9519c5f194246f025f6b95a01cb0bccd77ad40d15aff8bcb50`. Original lines: 1–62.

```text
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zeroemployee.org/contracts/terminal_adoption_plan_v1.schema.json",
  "title": "TerminalAdoptionPlan",
  "type": "object",
  "required": ["schema", "plan_id", "observation_id", "source", "planned_at", "maximum_age_seconds", "expected_sessions", "process_disposition", "entries"],
  "properties": {
    "schema": { "const": "zeo.terminal-adoption-plan/v1" },
    "plan_id": { "type": "string", "pattern": "^adoptionplan_[0-9a-f]{64}$" },
    "observation_id": { "type": "string", "pattern": "^observation_[0-9a-f]{64}$" },
    "source": { "$ref": "#/$defs/server" },
    "planned_at": { "type": "string", "format": "date-time" },
    "maximum_age_seconds": { "type": "integer", "minimum": 1 },
    "expected_sessions": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "type": "string", "minLength": 1 } },
    "process_disposition": { "const": "PRESERVE" },
    "entries": { "type": "array", "minItems": 1, "items": { "$ref": "#/$defs/entry" } }
  },
  "$defs": {
    "server": {
      "type": "object",
      "required": ["socket", "pid", "server_started_at"],
      "properties": {
        "socket": { "type": "string", "pattern": "^/", "minLength": 2 },
        "pid": { "type": "integer", "minimum": 1 },
        "server_started_at": { "type": "string", "format": "date-time" }
      },
      "additionalProperties": false
    },
    "pane_reference": {
      "type": "object",
      "required": ["session_id", "window_id", "window_name", "pane_id", "pane_pid", "pane_created_at", "pane_tty"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "window_id": { "type": "string", "pattern": "^@[0-9]+$" },
        "window_name": { "type": "string" },
        "pane_id": { "type": "string", "pattern": "^%[0-9]+$" },
        "pane_pid": { "type": "integer", "minimum": 1 },
        "pane_created_at": { "type": "string", "format": "date-time" },
        "pane_tty": { "type": "string", "minLength": 1 }
      },
      "additionalProperties": false
    },
    "entry": {
      "type": "object",
      "required": ["session_name", "seat_tag", "seat_tag_authority", "disposition", "reason", "panes", "lifecycle_state", "identity_assurance", "credential_state", "control_state"],
      "properties": {
        "session_name": { "type": "string", "minLength": 1 },
        "seat_tag": { "type": "string" },
        "seat_tag_authority": { "const": "OBSERVED_METADATA" },
        "disposition": { "enum": ["ADOPT", "CREATE_REQUIRED", "CONFLICT", "UNVERIFIABLE"] },
        "reason": { "type": "string", "minLength": 1 },
        "panes": { "type": "array", "items": { "$ref": "#/$defs/pane_reference" } },
        "lifecycle_state": { "const": "OBSERVED_UNMANAGED" },
        "identity_assurance": { "const": "TMUX_PANE_PID_AND_START" },
        "credential_state": { "const": "UNKNOWN" },
        "control_state": { "const": "UNKNOWN" }
      },
      "additionalProperties": false
    }
  },
  "additionalProperties": false
}
```

### Source: `contracts/terminal_observation.schema.json`

SHA-256: `1f5612f8f709a7f5b8ba5bd5cf9e88ec74b5da1276b589a1d87568d8ce414a68`. Original lines: 1–57.

```text
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zeroemployee.org/contracts/terminal_observation.schema.json",
  "title": "TerminalObservation",
  "type": "object",
  "required": ["schema", "observation_id", "observing_runtime_release_sha", "observed_at", "source", "sessions", "panes"],
  "properties": {
    "schema": { "const": "zeo.terminal-observation/v2" },
    "observation_id": { "type": "string", "pattern": "^observation_[0-9a-f]{64}$" },
    "observing_runtime_release_sha": { "type": "string", "pattern": "^[0-9a-f]{40}$" },
    "observed_at": { "type": "string", "format": "date-time" },
    "source": { "$ref": "#/$defs/server" },
    "sessions": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "$ref": "#/$defs/session" } },
    "panes": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "$ref": "#/$defs/pane" } }
  },
  "$defs": {
    "server": {
      "type": "object",
      "required": ["socket", "pid", "server_started_at"],
      "properties": {
        "socket": { "type": "string", "pattern": "^/", "minLength": 2 },
        "pid": { "type": "integer", "minimum": 1 },
        "server_started_at": { "type": "string", "format": "date-time" }
      },
      "additionalProperties": false
    },
    "session": {
      "type": "object",
      "required": ["session_id", "session_name"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "session_name": { "type": "string", "minLength": 1 }
      },
      "additionalProperties": false
    },
    "pane": {
      "type": "object",
      "required": ["session_id", "session_name", "window_id", "window_name", "pane_id", "seat_tag", "dead", "pane_pid", "pane_process_started_at", "pane_tty", "current_command", "current_path"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "session_name": { "type": "string", "minLength": 1 },
        "window_id": { "type": "string", "pattern": "^@[0-9]+$" },
        "window_name": { "type": "string" },
        "pane_id": { "type": "string", "pattern": "^%[0-9]+$" },
        "seat_tag": { "type": "string" },
        "dead": { "type": "boolean" },
        "pane_pid": { "type": "integer", "minimum": 1 },
        "pane_process_started_at": { "type": "string", "format": "date-time" },
        "pane_tty": { "type": "string", "minLength": 1 },
        "current_command": { "type": "string", "minLength": 1 },
        "current_path": { "type": "string", "pattern": "^/", "minLength": 1 }
      },
      "additionalProperties": false
    }
  },
  "additionalProperties": false
}
```

### Source: `contracts/terminal_observation_v1.schema.json`

SHA-256: `374643f883c2b278f85bc39fa36e6ae429ec13d9bf2db10978d4459eeaa6180d`. Original lines: 1–57.

```text
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zeroemployee.org/contracts/terminal_observation_v1.schema.json",
  "title": "TerminalObservation",
  "type": "object",
  "required": ["schema", "observation_id", "observing_runtime_release_sha", "observed_at", "source", "sessions", "panes"],
  "properties": {
    "schema": { "const": "zeo.terminal-observation/v1" },
    "observation_id": { "type": "string", "pattern": "^observation_[0-9a-f]{64}$" },
    "observing_runtime_release_sha": { "type": "string", "pattern": "^[0-9a-f]{40}$" },
    "observed_at": { "type": "string", "format": "date-time" },
    "source": { "$ref": "#/$defs/server" },
    "sessions": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "$ref": "#/$defs/session" } },
    "panes": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "$ref": "#/$defs/pane" } }
  },
  "$defs": {
    "server": {
      "type": "object",
      "required": ["socket", "pid", "server_started_at"],
      "properties": {
        "socket": { "type": "string", "pattern": "^/", "minLength": 2 },
        "pid": { "type": "integer", "minimum": 1 },
        "server_started_at": { "type": "string", "format": "date-time" }
      },
      "additionalProperties": false
    },
    "session": {
      "type": "object",
      "required": ["session_id", "session_name"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "session_name": { "type": "string", "minLength": 1 }
      },
      "additionalProperties": false
    },
    "pane": {
      "type": "object",
      "required": ["session_id", "session_name", "window_id", "window_name", "pane_id", "seat_tag", "dead", "pane_pid", "pane_created_at", "pane_tty", "current_command", "current_path"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "session_name": { "type": "string", "minLength": 1 },
        "window_id": { "type": "string", "pattern": "^@[0-9]+$" },
        "window_name": { "type": "string" },
        "pane_id": { "type": "string", "pattern": "^%[0-9]+$" },
        "seat_tag": { "type": "string" },
        "dead": { "type": "boolean" },
        "pane_pid": { "type": "integer", "minimum": 1 },
        "pane_created_at": { "type": "string", "format": "date-time" },
        "pane_tty": { "type": "string", "minLength": 1 },
        "current_command": { "type": "string", "minLength": 1 },
        "current_path": { "type": "string", "pattern": "^/", "minLength": 1 }
      },
      "additionalProperties": false
    }
  },
  "additionalProperties": false
}
```

### Source: `docs/console-action-boundary-20260907.md`

SHA-256: `b79118f17bcbd5ebbd39066d649567b1479805bdb0143ea7ebbda0a4805ecbcd`. Original lines: 1–38.

```text
# Console action identity — 2026-09-07

Status: IMPLEMENTATION UNDER TEST. Continues operator-console-launch-20260907.md;
full TMUX-ID-A restoration acceptance and legacy cutover remain open.

The runtime installs private per-console git and gh entry points before provider
exec. Each invocation requires an activated live provider ancestor, the recorded
spec/profile and the assigned checkout. Branch and filesystem identities remain
fixed while normal edits and commits may change HEAD and status. Spec v2 pins a
separate digest of repository and worktree remote configuration. Remote mutation
requires explicit replanning; automatic upstream configuration from a normal push
does not change that remote digest. Earlier v1 specs are refused, not upgraded by
inference. Existing providers are never stopped by a failed tool check.

Every invocation reconstructs its environment from the verified profile. Network
Git and gh operations refresh actual API and SSH account observations, then repeat
local checks before executing the pinned tool. HTTPS Git uses the explicitly
selected gh credential helper; a separate real transport test is still required.
The entry point rejects global Git -c/-C/config-env and alternate worktree selectors,
auth overrides, arbitrary aliases, different command-line remotes, force push,
branch/worktree mutation, hook bypass and author override. Fetch/push address the
pinned origin with explicit refs. Commit amend requires reset-author. Git signing
configuration has no approved profile contract yet and refuses when enabled; this
is not a claim of signed commits. Existing project hooks remain enabled.

This is a cooperative action boundary for ordinary tool calls, not a sandbox.
A same-UID process can invoke another executable by absolute path, rewrite its own
files or credentials, or alter shell configuration. The runtime does not claim
those paths are contained or that authenticated tools confer organizational
permission. Seat authority, repository permission and approval remain separate.
Private entry points preserve access to the installed toolchain for normal work;
pinning every development tool is outside this identity increment.

The live fixture now runs a compiled disposable console probe, checks actual Git
author identity and a commit through the entry point, and attempts a command-scope
identity override that must fail. It also checks that activation nonce and inherited
token variables did not reach the provider. Real coding-provider, GitHub transport,
launchd context and the full crash/cutover matrix remain separately required.
```

### Source: `docs/console-review-corrections-20260907-v1.md`

SHA-256: `ecfd4ac7972d55e1d182c29655f7540706b9a6f149fe616bb30e0d96e86e761c`. Original lines: 1–80.

```text
# Console implementation review corrections

Created 2026-09-07. Status: FINDING. Continues the implementation described in
console-action-boundary-20260907.md and operator-console-launch-20260907.md.
This dated correction controls where those historical descriptions differ.
No full-restoration, managed admission or production-cutover acceptance is claimed.

## Command and workspace behavior

Generated Git and gh entry points now use exact per-command option grammars.
Unknown options and long-option abbreviations refuse. Option values are consumed
before parsing subsequent flags; a literal path after -- cannot satisfy a required
flag such as --reset-author. Git push requires explicit refs to origin and refuses
prune, tag bulk operations, deletion/force refspec syntax, configured remote push
refspecs and enabled mirror mode. Digest equality alone is not policy validation.
The supported subset is enumerated in action_arguments.go. Unsupported operations
fail explicitly; full Master merge/rebase and multiple assignments remain open.

The actual cwd must resolve to the assigned top-level, common Git directory and
registered Git directory. Ordinary subdirectories retain their path semantics.
Nested repositories and initialized submodules require separate assignments and
refuse here. A checked cwd descriptor is used for exec after revalidation.
Linked worktrees read worktree-local configuration only when worktreeConfig is
enabled. Two registrations on the same branch refuse.

gh is restricted to the enumerated read operations for issues, PRs and runs, plus
GET-only API reads for user or the assigned origin repository. Arbitrary methods,
GraphQL, input/fields/headers, repo overrides, URL item selectors, merge/cancel and
other mutation commands refuse. The execution environment pins GH_REPO to origin.
This does not create an authority grant. Ordinary Git commits/pushes remain within
the declared cooperative boundary, with existing repository hooks still trusted.

Configured filters, external diff/text conversion, editors/pagers, merge drivers
and remote program/proxy settings now refuse. This prevents those configured
programs from executing during the status audit or allowed command paths. Existing
hooks and hooksPath remain an explicit trusted-code boundary; this is not hostile
same-UID or hostile-repository containment. HTTPS transport and ambient netrc
behavior remain unverified; helper configuration is not transport evidence.

## Activation and process behavior

Launch retains its authentication proof in coordinator memory under the nonce
mutex. Activation checks the recorded runtime, exact kernel child, nonce hash,
expiry and fresh proof before local spec/workspace verification. It performs no
network verification. Restart cannot manufacture the missing proof or challenge.
Redeem still enforces proof validity atomically. The activation handler has an
8-second context budget and refuses before redemption if its remaining budget is
under one second. Request reading no longer consumes the server reply-write budget;
launch has a bounded 30-second handler and 40-second client deadline. Disk stalls,
client disappearance and crash-induced lost receipts remain recovery obligations.

The child checks the recorded runtime revision before challenge delivery. Tool
entry points also require the recorded clean build. A bounded re-observation handles
the tmux fork/exec interval only while the same child/server birth is unchanged.
The shared tmux server receives a minimal environment, not the first seat profile.
Provider status still requires a native executable image matching the pinned path;
script wrappers/interpreter launch parity is not implemented or claimed.

The earlier transition document is a design record: there is no separate durable
provider-start intent before exec, and exec replaces the process memory rather than
an explicit nonce-memory scrub. Repeated launch handling is in the coordinator;
fresh Intent values are not a stable public idempotency key.

## Evidence and remaining work

The canary requires an explicit expected runtime SHA and compares it with the
journal. It logs binary/tmux hashes, exact author/committer readback, optional
Principal-root preservation and wrapper regressions. Env values and argv elements
are hashed and compared with the actual nonce hash. The full Go gate disables test
caching. Fixture local authentication tests prove local verification does not
invoke GH or SSH, while socket tests discriminate non-child and invalid-nonce
refusal before spec loading. Live host tests remain opt-in and are not implied by CI.

Still open from review: explicit reservation release, the full external crash
matrix and fault injection beyond Redeem, native/script provider parity, actual
SSH/HTTPS repository transport and netrc precedence, trusted-hook policy, pinned
read-only inventory executable selection, file-protocol/submodule policy, and
remaining nondiscriminating/circular legacy tests. Darwin's executable-path string
is not an immutable image handle. These stay visible in SOW-01 acceptance; none
is silently treated as fixed by the present corrections.
```

### Source: `docs/operator-console-launch-20260907.md`

SHA-256: `1825812a162edde4eb0c9c2eb68d32c1e77dfde1c7c851689e722590271d35bc`. Original lines: 1–63.

```text
# Operator console launch — 2026-09-07

Status: IMPLEMENTATION UNDER TEST. This increments terminal restoration; it does
not close TMUX-ID-A SOW-01 or authorize legacy bridge retirement. It implements
the Operator's attach-first product direction without bypassing managed admission.
The full restoration acceptance remains outstanding until the host canary,
action-time Git controls and effective transport matrix have been evidenced.

An operator console provides a live terminal with a configured credential profile.
Its status always reports authority NONE. It creates no ActorEndpoint, binding,
incarnation, production admission or work acceptance record. The current Principal
and inherited tmux server are outside its launch targets. The initial console
launcher uses a dedicated runtime socket and only creates new sessions; collisions
or ambiguous creation never authorize respawn, send-keys, kill or worktree cleanup.

## State and challenge

INTENDED -> TARGET_RESERVED -> CHILD_STARTED -> ACTIVATED -> PROVIDER_STARTED.
The first two transitions are durable before tmux is invoked. Child binding comes
from tmux server/pane metadata and kernel process birth, executable, UID and parent.
The authenticated child obtains its random challenge exactly once via the runtime
Unix socket. Raw nonce bytes never enter tmux argv, pane_start_command, environment
or the journal. They exist transiently in coordinator/child memory and socket data.
A lost challenge reply or coordinator death before delivery prevents activation;
there is no reconstructed challenge or blind re-launch. Redemption is single-use
and atomic. The receipt binds profile, spec, runtime revision and process identity.
The child validates the receipt and final workspace identity, enters its directory
through a checked descriptor, and execs the provider without passing the nonce.

Activation is not proof that exec completed. Status observes the same process birth
with the pinned provider image before recording PROVIDER_STARTED, including after
a coordinator restart. This observation can occur after launch expiry: the earlier
activation had to be timely, and reconciliation cannot execute anything. Provider
absence or replacement is displayed separately. Credential evidence expires; a
running process never refreshes account evidence by itself. A reserved intent with
no conclusively recorded child remains unresolved and cannot automatically respawn.

## Interface

`zeo terminal prepare-console` requires explicit profile, workspace, branch,
provider, tmux, launch ID, session and new output path. It checks clean Git state,
registered worktree/common-directory filesystem identities and actual API/SSH
accounts before writing a private spec. Trailing arguments configure the provider.
`zeo terminal launch --runtime-root ROOT --spec FILE` requests the coordinator.
`zeo terminal console-status --runtime-root ROOT --id ID` reconciles and reports
process, credential and authority evidence separately. A repeated launch of the
same spec returns recorded status; a different spec for the ID is refused.

A closed client leaves tmux-backed execution running. A lost tmux server or machine
does not have that guarantee. Automatic replacement and bridge cutover are absent.

## Trust and remaining acceptance

Private host manifests reference existing provider-owned stores without copying
secrets into the organization corpus. API account and SSH greeting are verified;
HTTPS Git transport, repository permissions, push-time checks, signing and reviewer
independence require their own proof. Provider execution is not an OS sandbox.
Same-UID writers with access to these private resources remain in the host trust
boundary; path/hash checks do not make mutable files immutable against that actor.
An organizational authority boundary requires existing managed admission and stronger
credential custody, not a terminal receipt. No VERIFIED_ACTIVE authority label is
issued. Production bridge retirement and unattended actor restoration remain gated
by the full charter's separate parity and ownership-transfer proof.
```

### Source: `docs/seat-profile-verification.md`

SHA-256: `f6d69aea41537fd030a56ccea6e02b96e2aec7a3adb234c087ff3dfa6b7b1f2b`. Original lines: 1–53.

```text
# Host credential profile verification

`zeo terminal profile-check --profile /canonical/private/profile.json` loads a
host-owned manifest and checks its pinned files, GitHub API numeric/login identity
and SSH greeting. Optional `--workspace /canonical/worktree --branch branch/name
--head <commit>` also verifies a clean checkout and Git author/committer identities.
This operation never launches a provider or grants organizational authority.

The manifest schema is `zeo.seat-profile/v1`. Its fields are `id`, `seat`,
`enabled`, `account`, `account_id`, `home`, `gh_directory`, `gh_files`, `gh`, `git`,
`ssh`, `ssh_key`, `known_hosts`, `ssh_remote_host`, `author_name`, `author_email`
and `maximum_age_seconds` (1–300). File references contain `path` and `sha256`.
`gh_files` pins both `hosts.yml` and `config.yml` in the provider-owned directory.
The host manifest includes private reference paths: keep it outside the corpus.
Do not paste it into an issue, prompt or receipt. Product constants contain no
operator account or private paths. A disabled profile fails before credentials
are used. No enabled Steward profile is provisioned by this feature.

Paths must be absolute, canonical and nonsymlinked through every ancestor.
Owners must be the current UID or root; group/other-writable ancestors are refused
except root-owned sticky temporary directories. The manifest, credential files
and provider directory additionally require private modes and the current UID.
Executables require execute bits and matching SHA-256 bytes. Homebrew installations
under a group-writable prefix therefore require a separately accepted installation
path; a matching executable digest alone does not waive the ancestor policy.
SSH key/known-host paths containing whitespace, expansion tokens or quoting syntax
are refused because OpenSSH interprets these paths after command argument parsing.

The fresh child environment omits ambient tokens, SSH-agent sockets, proxy values,
dynamic-loader controls, shell startup overrides and Git configuration variables.
It explicitly selects the provider-owned gh directory, fixed GitHub host, SSH key,
strict host-key checking and noninteractive behavior. System/global Git config is
excluded. Local and worktree configuration is inspected before status can invoke
fsmonitor; credential overrides, includes, URL rewrites, HTTP overrides and unsafe
remotes are refused. The checkout's expected branch and optional commit are checked.
No global account selection or repository configuration is modified.

Git's environment configuration still yields to explicit `git -c` arguments, and
an arbitrary program running as the same OS user can read that user's files. This
package is a launch/configuration verification boundary, not OS sandboxing or a
complete action authorization system. Wiring per-action enforcement, managed
admission, child activation, process fencing and revocation remains required before
the complete restoration charter can pass. Provider credentials stay in the existing
provider-owned store; verification does not establish Keychain custody.

The output contains only profile identity/digest, account identity, timestamps and
separate checks. API and SSH success leave HTTPS `UNVERIFIED`; Git identity checks
do not prove provider-side commit attribution or repository push permission. Every
receipt keeps authority `NONE`. Failed subprocess output is suppressed and a failed
authentication is not retried. Credential/configuration/executable drift fails closed.

Reference semantics: [Git configuration](https://git-scm.com/docs/git-config) and
[OpenSSH client configuration](https://man.openbsd.org/ssh_config).
```

### Source: `docs/terminal-activation-journal.md`

SHA-256: `63e7e2002360e121a6709a87a32e80c5f6ef8d1cb71cafb2ea69d5f13c7b4bd4`. Original lines: 1–45.

```text
# Launcher activation journal

`internal/terminalactivation` owns an append-only local activation journal, separate
from lifecycle endpoints and organization bindings. Every record fixes authority
to `NONE`. It is not a provider startup or admission API on its own.

An intent reserves a target and workspace identity exclusively across store instances.
Its spec/profile digests and nonce hash are immutable. The raw nonce is returned to
the caller once and is never journaled. Each transition creates a new canonical file
linked to the previous record's SHA-256. A process-shared flock covers inspection and
append; single-use redemption and the resulting state are one record commit.

The journal directory must already exist, be canonical, private and owned by the
current user. Files are accessed through an open directory handle, with no-follow
reads and private-mode checks. A renamed/replaced root is refused. New records use
exclusive temporary files, file fsync, an exclusive hard link and directory fsync.
Existing event bytes are never replaced. Missing or altered chain records fail closed.

Transitions are INTENDED → TARGET_RESERVED → CHILD_STARTED → ACTIVATED →
PROVIDER_STARTED. The reservation must precede external creation. The exact
server/pane/child binding is recorded before redemption. Unresolved creation may
transition to RECOVERY_REQUIRED and cannot automatically return to a spawnable state.
STOPPED also does not release the reservation for reuse: explicit resource transfer
and release remains a separate operation.

Redemption requires the nonce, pinned profile digest, current controller-observed
target binding and a kernel-authenticated Unix-socket peer matching the recorded
child. Neither peer nor current binding is accepted from client JSON. Replay is
refused even by the same peer after a coordinator restart. If the acknowledgement
is lost after commit, that child must not interpret a refused retry as permission to
exec; the outcome must be reconciled.

`internal/processidentity` reads Darwin kernel process birth with microsecond
precision and boot-session UUID, or Linux start ticks with boot ID. It observes the
kernel executable path and UID and authenticates the Unix peer via LOCAL_PEERPID /
LOCAL_PEERCRED on Darwin or SO_PEERCRED on Linux. This is distinct from the
second-precision, non-authoritative ps evidence used for inherited terminal inventory.
Unsupported platforms fail closed. Darwin behavior has real process/socket tests;
Linux uses the same tests in Linux CI.

The API wiring must independently revalidate profile/workspace, current terminal
generation, kernel process identity and any required organizational binding before
redeeming. It must scrub the nonce before exec, establish provider startup separately
from activation, and use the existing admission/incarnation contracts for authority.
These requirements are not satisfied merely by importing this store.
```

### Source: `docs/terminal-adoption.md`

SHA-256: `5a045ca09d001c93ac204ddfc60d7885bc653c3be9eb6b0c170ccaa2c83e6c4c`. Original lines: 1–90.

```text
# Provider-free terminal observation and adoption planning

`internal/terminal` is the read-only boundary for inventorying an inherited
tmux topology before the runtime has provider, credential, or lifecycle proof.
It deliberately does not import or write lifecycle or organization state.

The production inspector receives a runner and one canonical tmux socket. It
prefixes every invocation with `tmux -S <socket>`, derives the server PID and
server start time from that same server, and obtains its clean runtime release
SHA through `internal/buildidentity.ExecutableSource` (with a test-injectable
source). It never accepts a caller-asserted PID or arbitrary SHA as inspection
truth. Pure parsing and journal replay still accept and validate historical
identity fields; that syntax-validation path is not a live inspection.
The inspector invokes only read-only `display-message`, `list-sessions`, and
`list-panes` commands. The resulting
`zeo.terminal-observation/v2` record binds session, window, and pane identifiers
and the window name to the pane PID, OS process start time, terminal, current command,
and current working directory. tmux does not expose the `pane_created` format
assumed by the original v1 inspector. The v2 inspector obtains each pane process's
start time from the OS through `/bin/ps`, with a fixed UTC locale, and repeats both
the tmux snapshot and process observations to reject changes during collection.
The timestamp has second precision and is observation evidence, not an activation
or authority fence. The v1 schemas/fixtures remain archived; existing v1 records
are preserved and must be re-observed as v2 before current planning. No historical
timestamp is silently relabeled as OS evidence.

`zeo.terminal-adoption-plan/v2` compares a fresh observation with an expected
session and four-role topology. Every expected slot receives exactly one of:

- `ADOPT`: one live pane has observable PID and pane-start identity;
- `CREATE_REQUIRED`: a fresh observation has no pane for the expected slot;
- `CONFLICT`: duplicated, reused, extra, or unexpected identity was observed;
- `UNVERIFIABLE`: the observation is stale or the pane is dead/incomplete.

An observed `@zeo_seat` value is marked `OBSERVED_METADATA`; it is never a seat
binding. Every plan fixes the inherited process disposition to `PRESERVE` and
both credential and control knowledge to `UNKNOWN`.

Each expected session must contain its four tagged roles in exactly one shared
window named `team`. Repeating that window ID across the four panes is normal.
A fresh expected session with no panes, whether absent from the session list or
observed pane-less, produces four `CREATE_REQUIRED` entries; when the same
observation is stale those entries are `UNVERIFIABLE`.
A window ID crossing session identity is rejected by `Observation.Validate`, so
no observation or plan is produced. In an otherwise valid observation, multiple
`team` window IDs, an unexpected window name, or an untagged/extra pane is
retained and yields `CONFLICT`; empty metadata is never trimmed out of the
protocol.

The store writes canonical, content-addressed records only below
`<root>/terminal/observations` and `<root>/terminal/adoption-plans`. Identical
replay is idempotent, changed bytes cannot replace an identity, and a plan is
accepted only after its exact observation is already durable. Inspecting or
persisting these records cannot create an actor endpoint, endpoint-run claim,
binding, allocation, assignment, credential claim, or authority.

JSON Schema validates the structural wire format. Cross-record uniqueness,
cross-session window identity conflicts, pane/process alias refusal, canonical
ordering, filename/content ID equality, continuity, and current-state freshness
are semantic checks enforced by the Go validator and store.

The repository has no shared portable UID/owner validation contract for these
journals. This increment therefore enforces canonical nonsymlink paths and
private modes on newly created directories/files, but does not invent a
platform-specific owner rule. Establishing such a policy remains an explicit
store-hardening follow-on.

The Go CLI exposes `terminal inspect --socket <canonical absolute socket>`.
Add `--runtime-root <canonical absolute root>` to persist the observation.
`terminal plan --socket <socket> --runtime-root <root> --sessions <name,name>`
observes fresh state and persists its observation and plan before printing the
plan. `--max-age 30s` sets the whole-second observation freshness window.
`terminal status --socket <socket> --runtime-root <root> --plan <plan_id>`
validates a recorded plan against another live observation before printing it.
All operations require a clean executable build identity; use a built binary
from a clean commit. There is no implicit socket, inferred session list, or
coordinator registration. These commands never mutate tmux. Promotion into
managed lifecycle state remains a separate admission with its own provider,
credential, binding, and control evidence.

Continuity validation rejects both pane-ID reuse with a changed PID/start
identity and disappearance of any previously observed pane. Reading current
status requires a caller-supplied fresh observation and validation time, and
refuses server generation, runtime provenance, pane liveness, seat tag, TTY,
command, path, identity, or topology drift. Canonical session lists are also
continuity evidence: adding, removing, or remapping even a pane-less session
is refused. Historical plans cannot remain
`ADOPT` merely because their journal bytes are valid. This does not
change first-observation planning: a desired slot absent from a fresh initial
observation remains `CREATE_REQUIRED`.
```

### Source: `docs/terminal-restoration-design-20260907.md`

SHA-256: `8fb4609583a42da2271cc817d9e43c487f4f7564ba9cfcb73e39d8262527151f`. Original lines: 1–57.

```text
# Terminal restoration design — 2026-09-07

Status: ACTIVE. Operator authorization: implement, test, publish for external review,
and restore Master and Sparring. This is an implementation sequence within the full
TMUX seat identity charter, not a replacement for its acceptance criteria.

## Ground

Runtime main is 9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7. Its recovered
internal/terminal package observes an explicitly selected tmux server and persists
immutable plans but has no CLI. docs/terminal-adoption.md documents this limitation.
internal/lifecycle/controller.go RegisterEndpoint refuses unmanaged interactive
endpoints and verifies organization bindings for active managed endpoints.
The installed production daemon returned an empty endpoint list on 2026-09-07.
An empty endpoint list is not evidence of empty historical bindings or reservations.
The inherited Master and Sparring panes were idle shells; Principal is live and must
be preserved. Pane metadata supplies no account or organizational authority.

## Implementation sequence

1. Expose inspect, plan, and status using the existing terminal package. Require an
explicit canonical socket and store root. Obtain provenance from the executable.
Never register a lifecycle endpoint, mutate tmux, or upgrade UNKNOWN credentials.
2. Maintain host-configured credential profiles with explicit account, provider,
workspace and executable references. Construct a child environment from a bounded
allowlist. Validate ownership, modes, symlinks and executable digests. Verify GitHub
API, SSH, HTTPS and authorship separately; suppress secret-bearing error output.
3. Add durable launch intent, nonce-bound child activation and idempotent recovery.
Bind socket/server generation, pane/process identity, profile and workspace before
provider startup. Refuse occupied or changed targets. Preserve unknown resources.
Closing or disconnecting the terminal client must leave the actor running.
4. Integrate managed provider launch with existing admission, binding and incarnation
fences. A verified terminal activation is never an organizational admission. Preserve
current Principal until a separately evidenced checkpoint and cutover.
5. Run fault tests and a dedicated real tmux canary, then restore the intended seats.
Retire the local bridge only after parity and rollback evidence. External review and
GitHub branch protection remain real gates; implementation may continue during review.

## Review requests

- Is the separation between terminal evidence and managed actor authority preserved
at every operation? Can a tag, stale nonce, or restarted process bypass admission?
- Can interrupted provisioning duplicate a provider process or reclaim an unowned
pane? Does every mutation have prior durable intent and an unambiguous recovery state?
- Can inherited Git configuration, credential helpers, URL rewrites, executable or
filesystem drift change the effective account? Are each transport and authorship
checked independently without printing secrets?
- Are worktree and seat mappings explicit and recoverable, including occupied,
dirty, detached and moved worktrees? Are account observations kept separate from
repository permission and independent review evidence?

## Acceptance

The full original charter remains open until all automated gates, real canary,
transport/attribution receipts, controlled cutover and bridge rollback criteria pass.
No independent approval is inferred from the implementer reviewing their own code.
No test push uses a production repository; credentials remain in approved host stores.
```

### Source: `docs/terminal-restoration-transitions-20260907.md`

SHA-256: `ae9fc1b9c077ab2c95034236c3b80fa45cd150e591075a005dbfe186fb790bce`. Original lines: 1–88.

```text
# Terminal restoration transitions — 2026-09-07

Status: ACTIVE design, not implemented restoration evidence. Supplements
terminal-restoration-design-20260907.md after the two design reviews in org issue
602, comments 5570911400 and 5570959714. Both reviews were relayed by the Operator;
neither claims to have inspected the implementation. Their approval is not an
exact-code review or a production admission receipt.

## Authority and trust

Pane tags are metadata. A private journal is not by itself authenticated child
identity: redemption requires a Unix-socket peer PID/UID and kernel process birth
identity matching the intended launcher, plus a single-use nonce consumed under
the coordinator fence. The nonce is scrubbed before exec. Provider startup must
not precede successful redemption. Organizational binding/incarnation admission
remains a separate operation in the existing lifecycle controller.

The old production endpoint list was empty, but bindings/reservations still require
reconciliation. No existing Principal pane, process, binding, worktree or credentials
may be replaced during the canary or Master/Sparring restoration work.

## Per-operation transitions

| Operation | Prerequisite and authority | Durable record before effect | External effect and completion evidence | Crash recovery |
| --- | --- | --- | --- | --- |
| Reserve target | Operator-commissioned launch; explicit repo/worktree/profile; no conflicting reservation | Unique target and workspace reservation under the runtime fence, with snapshot and spec digest | None; journal receipt is completion | Replay identical intent; refuse different intent for same reservation |
| Provision terminal | Current reservation and selected server generation; use a runtime-owned new target when existing-pane replacement cannot be atomic | TARGET_RESERVED with exact topology and owner token | Create selected target with inert launcher; authenticated child discovery supplies server/pane identity | Missing completion never means no child; discover authenticated redemption or remain RECOVERY_REQUIRED, with no blind respawn |
| Activate launcher | Peer UID/PID and kernel birth match expected launcher; profile/workspace/executable revalidated | Atomic single-use redemption bound to intent, server generation, pane, process birth, profile digest and workspace identity | Nonce removed; child receives activation acknowledgement | Replayed redemption cannot authorize another provider, including after restart |
| Start provider | Activated launcher and valid current admission requirements | Provider-start intent bound to that activation and existing provider allocation | Launcher exec preserves PID; provider protocol/session and observed executable establish successful start | Failure before exec is unresolved until process/protocol evidence establishes disposition; never infer startup from activation alone |
| Admit actor | Existing lifecycle reservation, binding, capsule, incarnation, external subject and allocation checks | Existing admission journal, not a terminal record | Existing admission applies and supplies its receipt | Existing lifecycle recovery rules; terminal record cannot bypass revocation |
| Retire bridge | Accepted parity/canary/cutover and no unresolved intents | Exclusive ownership transfer record; predecessor future-launch fence | Disable legacy launch path after verifying affected providers and Principal preservation | Restore only after successor launch ownership is fenced and running/unresolved work is reconciled |
| Roll back | Explicit ownership and exact live resources match recorded generation | Scoped rollback intent and fenced launch paths | Reverse only owned resources with verified completion | Ambiguity preserves resources and remains RECOVERY_REQUIRED; no global tmux kill or automatic worktree pruning |

An idle shell observation does not make replacing that shell atomic. The first
controlled launch should use newly created runtime-owned targets on a dedicated
socket, preserving inherited panes. Name collision never authorizes reclamation.
A future existing-pane cutover requires an independently evidenced stop/transfer.
Closing/detaching a client must preserve its server-backed processes. Losing the
tmux server or machine is a recovery event, not a promise that its processes survive.

## Workspace identity

Launch reservations bind canonical repository common directory, registered worktree
Git directory and filesystem identity, canonical checkout path, branch, HEAD and
porcelain-status digest. A pathname alone is insufficient. A replacement repository
at the same path must fail. Moves require explicit remapping from preserved Git
registration evidence; no automatic prune, reset, clean or branch switching.
Dirty or detached adoption requires an explicit recorded exception; launch defaults
refuse both. Another reservation or live use of the workspace prevents automatic
assignment to a different seat.

## Credentials and effective configuration

The current profile verifier retains the real HOME for provider-owned credential
and Keychain discovery. It drops inherited token, agent, tracing, proxy, shell and
Git configuration variables; fixes Git system/global config to /dev/null; checks
local/worktree config without includes; uses a pinned SSH key with IdentitiesOnly
and no SSH agent; and pins executable and store bytes. These are initial checks,
not yet a complete long-lived action boundary. Explicit git -c options, signing
configuration, transport overrides, provider discovery and push-time verification
must also be governed before full restoration acceptance.

API account, SSH account, HTTPS transport account, author/committer/signing,
repository permission, independent review and organizational authority are separate
columns. gh api user alone never proves the HTTPS Git transport used that identity.
A second account does not establish a separate reviewer: reviewer provenance must
be explicit. Diagnostics and durable receipts allowlist fields instead of persisting
raw subprocess output. Existing provider-owned plaintext storage is not described
as Keychain custody.

Filesystem checks bracket reads and pin content and identities, but checking a
path and later executing it is not atomic against a concurrent writer. Production
launch must either hold a proven immutable resolution or refuse where substitution
cannot be excluded. Same-user ambient processes are not made hostile-proof by a
private file or nonce alone. The launch design must establish its actual peer and
process fence before marking VERIFIED_ACTIVE.

## New live finding and validation

The recovered inspector used tmux pane_created, which tmux 3.7b returns empty.
The first actual CLI inspection refused before journaling. The repair uses OS
process-start observation, brackets metadata/process reads and emits v2 rather
than relabeling old evidence. Its ps timestamp is second precision and is unsuitable
as the sole activation fence above. The real canary runs on its own socket; it
must also cover daemon death at every transition, server replacement, process death,
nonce replay/wrong-peer attempts and Principal non-interference before restoration.
Executable provenance means clean Go VCS revision plus available/unmodified build
metadata. Credential executables additionally have pinned SHA-256 bytes.
```

### Source: `go.mod`

SHA-256: `8e492b97264d4c553dc8e95184bd0caf2c81d1bb90c70927389843202e08ff98`. Original lines: 1–25.

```text
module github.com/zeroemployeeorg/zero-employee

go 1.27

toolchain go1.27.0

require (
	github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
	golang.org/x/sys v0.47.0
	modernc.org/sqlite v1.57.0
)

require (
	github.com/dustin/go-humanize v1.0.1 // indirect
	github.com/google/uuid v1.6.0 // indirect
	github.com/mattn/go-isatty v0.0.24 // indirect
	github.com/ncruces/go-strftime v1.0.0 // indirect
	github.com/pelletier/go-toml/v2 v2.2.3 // indirect
	github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec // indirect
	golang.org/x/text v0.14.0 // indirect
	gopkg.in/yaml.v3 v3.0.1 // indirect
	modernc.org/libc v1.74.4 // indirect
	modernc.org/mathutil v1.7.1 // indirect
	modernc.org/memory v1.11.0 // indirect
)
```

### Source: `go.sum`

SHA-256: `dc28342a2cc3799617c5ec722c6b083132225cafcca5c112bd0dc9db47f65ad9`. Original lines: 1–61.

```text
github.com/dlclark/regexp2 v1.11.0 h1:G/nrcoOa7ZXlpoa/91N3X7mM3r8eIlMBBJZvsz/mxKI=
github.com/dlclark/regexp2 v1.11.0/go.mod h1:DHkYz0B9wPfa6wondMfaivmHpzrQ3v9q8cnmRbL6yW8=
github.com/dustin/go-humanize v1.0.1 h1:GzkhY7T5VNhEkwH0PVJgjz+fX1rhBrR7pRT3mDkpeCY=
github.com/dustin/go-humanize v1.0.1/go.mod h1:Mu1zIs6XwVuF/gI1OepvI0qD18qycQx+mFykh5fBlto=
github.com/google/pprof v0.0.0-20260802141513-ef3492d7dac3 h1:LMLX+LgTNWpfvCBdFebv6EsYotImrt/Ppc5cXIriCSo=
github.com/google/pprof v0.0.0-20260802141513-ef3492d7dac3/go.mod h1:jl5iWTm0/hd5PjEYEOuwAJ57L/CibdZfrqZ5XA5GrCk=
github.com/google/uuid v1.6.0 h1:NIvaJDMOsjHA8n1jAhLSgzrAzy1Hgr+hNrb57e+94F0=
github.com/google/uuid v1.6.0/go.mod h1:TIyPZe4MgqvfeYDBFedMoGGpEw/LqOeaOT+nhxU+yHo=
github.com/hashicorp/golang-lru/v2 v2.0.7 h1:a+bsQ5rvGLjzHuww6tVxozPZFVghXaHOwFs4luLUK2k=
github.com/hashicorp/golang-lru/v2 v2.0.7/go.mod h1:QeFd9opnmA6QUJc5vARoKUSoFhyfM2/ZepoAG6RGpeM=
github.com/mattn/go-isatty v0.0.24 h1:tGZZoVgT/KiqK1c8ocVLeDS8BSWMRd47J3Lbz7vsReI=
github.com/mattn/go-isatty v0.0.24/go.mod h1:nMCL3Zebbrt45jsMDgnfIwz6ydEQApk5oEI3HqDio6A=
github.com/ncruces/go-strftime v1.0.0 h1:HMFp8mLCTPp341M/ZnA4qaf7ZlsbTc+miZjCLOFAw7w=
github.com/ncruces/go-strftime v1.0.0/go.mod h1:Fwc5htZGVVkseilnfgOVb9mKy6w1naJmn9CehxcKcls=
github.com/pelletier/go-toml/v2 v2.2.3 h1:YmeHyLY8mFWbdkNWwpr+qIL2bEqT0o95WSdkNHvL12M=
github.com/pelletier/go-toml/v2 v2.2.3/go.mod h1:MfCQTFTvCcUyyvvwm1+G6H/jORL20Xlb6rzQu9GuUkc=
github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec h1:W09IVJc94icq4NjY3clb7Lk8O1qJ8BdBEF8z0ibU0rE=
github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec/go.mod h1:qqbHyh8v60DhA7CoWK5oRCqLrMHRGoxYCSS9EjAz6Eo=
github.com/santhosh-tekuri/jsonschema/v6 v6.0.3 h1:1EYB5IzjZawrrnELUi78f9fPu57HuXjmddZPjrls/28=
github.com/santhosh-tekuri/jsonschema/v6 v6.0.3/go.mod h1:JXeL+ps8p7/KNMjDQk3TCwPpBy0wYklyWTfbkIzdIFU=
golang.org/x/mod v0.37.0 h1:vF1DjpVEshcIqoEaauuHebaLk1O1forxjxBaVn884JQ=
golang.org/x/mod v0.37.0/go.mod h1:m8S8VeM9r4dzDwjrKO0a1sZP3YjeMamRRlD+fmR2Q/0=
golang.org/x/sync v0.21.0 h1:HLII4xRRTtCRkxYp4HNFF0Js/Og6q2i++KXbg0gHCwM=
golang.org/x/sync v0.21.0/go.mod h1:9xrNwdLfx4jkKbNva9FpL6vEN7evnE43NNNJQ2LF3+0=
golang.org/x/sys v0.47.0 h1:o7XGOvZQCADBQQ4Y7VNq2dRWQR7JmOUW8Kxx4ZsNgWs=
golang.org/x/sys v0.47.0/go.mod h1:4GL1E5IUh+htKOUEOaiffhrAeqysfVGipDYzABqnCmw=
golang.org/x/text v0.14.0 h1:ScX5w1eTa3QqT8oi6+ziP7dTV1S2+ALU0bI+0zXKWiQ=
golang.org/x/text v0.14.0/go.mod h1:18ZOQIKpY8NJVqYksKHtTdi31H5itFRjB5/qKTNYzSU=
golang.org/x/tools v0.47.0 h1:7Kn5x/d1svx/PzryTsqeoZN4TZwqeH5pGWjefhLi/1Q=
golang.org/x/tools v0.47.0/go.mod h1:dFHnyTvFWY212G+h7ZY4Vsp/K3U4/7W9TyVaAul8uCA=
gopkg.in/check.v1 v0.0.0-20161208181325-20d25e280405/go.mod h1:Co6ibVJAznAaIkqp8huTwlJQCZ016jof/cbN4VW5Yz0=
gopkg.in/yaml.v3 v3.0.1 h1:fxVm/GzAzEWqLHuvctI91KS9hhNmmWOoWu0XTYJS7CA=
gopkg.in/yaml.v3 v3.0.1/go.mod h1:K4uyk7z7BCEPqu6E+C64Yfv1cQ7kz7rIZviUmN+EgEM=
modernc.org/cc/v4 v4.29.1 h1:MKgdCV3WykTSPqpVrnxdEDS0HEd2FHpKZDzxzU5LyeI=
modernc.org/cc/v4 v4.29.1/go.mod h1:OnovgIhbbMXMu1aISnJ0wvVD1KnW+cAUJkIrAWh+kVI=
modernc.org/ccgo/v4 v4.34.6 h1:sBgfIwyN0TQ9C5hwIeuqyeAKyMWnbvj2fvpF4L11uzU=
modernc.org/ccgo/v4 v4.34.6/go.mod h1:SZ8YcN9NG7XVsQYdm6jYBvi8PQP1qi+kqB6OhjqI3Fk=
modernc.org/fileutil v1.4.0 h1:j6ZzNTftVS054gi281TyLjHPp6CPHr2KCxEXjEbD6SM=
modernc.org/fileutil v1.4.0/go.mod h1:EqdKFDxiByqxLk8ozOxObDSfcVOv/54xDs/DUHdvCUU=
modernc.org/gc/v2 v2.6.5 h1:nyqdV8q46KvTpZlsw66kWqwXRHdjIlJOhG6kxiV/9xI=
modernc.org/gc/v2 v2.6.5/go.mod h1:YgIahr1ypgfe7chRuJi2gD7DBQiKSLMPgBQe9oIiito=
modernc.org/gc/v3 v3.1.4 h1:2g65LGVSmFQrXeITAw97x7hCRvZFcyE1uDP+7Vng7JI=
modernc.org/gc/v3 v3.1.4/go.mod h1:HFK/6AGESC7Ex+EZJhJ2Gni6cTaYpSMmU/cT9RmlfYY=
modernc.org/goabi0 v0.2.0 h1:HvEowk7LxcPd0eq6mVOAEMai46V+i7Jrj13t4AzuNks=
modernc.org/goabi0 v0.2.0/go.mod h1:CEFRnnJhKvWT1c1JTI3Avm+tgOWbkOu5oPA8eH8LnMI=
modernc.org/libc v1.74.4 h1:fX1Omw4o2/1C2iRkkIsrQTasJQldLhRmuPreXLoWs9k=
modernc.org/libc v1.74.4/go.mod h1:eeQAS9W3sZeKYMFubydxJpII9ybHWshk+7or7bLG9co=
modernc.org/mathutil v1.7.1 h1:GCZVGXdaN8gTqB1Mf/usp1Y/hSqgI2vAGGP4jZMCxOU=
modernc.org/mathutil v1.7.1/go.mod h1:4p5IwJITfppl0G4sUEDtCr4DthTaT47/N3aT6MhfgJg=
modernc.org/memory v1.11.0 h1:o4QC8aMQzmcwCK3t3Ux/ZHmwFPzE6hf2Y5LbkRs+hbI=
modernc.org/memory v1.11.0/go.mod h1:/JP4VbVC+K5sU2wZi9bHoq2MAkCnrt2r98UGeSK7Mjw=
modernc.org/opt v0.2.0 h1:tGyef5ApycA7FSEOMraay9SaTk5zmbx7Tu+cJs4QKZg=
modernc.org/opt v0.2.0/go.mod h1:03fq9lsNfvkYSfxrfUhZCWPk1lm4cq4N+Bh//bEtgns=
modernc.org/sortutil v1.2.1 h1:+xyoGf15mM3NMlPDnFqrteY07klSFxLElE2PVuWIJ7w=
modernc.org/sortutil v1.2.1/go.mod h1:7ZI3a3REbai7gzCLcotuw9AC4VZVpYMjDzETGsSMqJE=
modernc.org/sqlite v1.57.0 h1:qNQP6xnx5M0ISNtlnxoOX0+cD5bJ0/gr9aMmndFczzg=
modernc.org/sqlite v1.57.0/go.mod h1:yCJ2cmAaIkHQ25oXWrF8H4O1lIfPYPR26yCEDj2P3pQ=
modernc.org/strutil v1.2.1 h1:UneZBkQA+DX2Rp35KcM69cSsNES9ly8mQWD71HKlOA0=
modernc.org/strutil v1.2.1/go.mod h1:EHkiggD70koQxjVdSBM3JKM7k6L0FbGE5eymy9i3B9A=
modernc.org/token v1.1.0 h1:Xl7Ap9dKaEs5kLoOQeQmPWevfnk/DM5qcLcYlA8ys6Y=
modernc.org/token v1.1.0/go.mod h1:UGzOrNV1mAFSEB63lOFHIpNRUVMvYTc6yu1SMY/XTDM=
```

### Source: `internal/buildidentity/buildidentity.go`

SHA-256: `06097da8819eee9511843edb0b0df99f1403131a3ac2a7e3c9f05de91b09509b`. Original lines: 1–85.

```go
package buildidentity

import (
	"errors"
	"regexp"
	"runtime/debug"
)

var revisionPattern = regexp.MustCompile(`^[0-9a-f]{40}$`)

type Identity struct {
	Revision  string `json:"runtime_release_sha,omitempty"`
	Available bool   `json:"build_identity_available"`
	Modified  bool   `json:"build_identity_modified"`
}

func (i Identity) Validate() error {
	if !i.Available || i.Revision == "" {
		return errors.New("build_identity.unavailable")
	}
	if i.Modified {
		return errors.New("build_identity.dirty")
	}
	if err := ValidateRevision(i.Revision); err != nil {
		return errors.New("build_identity.revision_invalid")
	}
	return nil
}

func ValidateRevision(revision string) error {
	if !revisionPattern.MatchString(revision) {
		return errors.New("build_identity.revision_invalid")
	}
	return nil
}

type Source interface {
	Current() Identity
}

type SourceFunc func() Identity

func (f SourceFunc) Current() Identity {
	if f == nil {
		return Identity{}
	}
	return f()
}

type ExecutableSource struct {
	Read func() (*debug.BuildInfo, bool)
}

func (s ExecutableSource) Current() Identity {
	read := s.Read
	if read == nil {
		read = debug.ReadBuildInfo
	}
	info, ok := read()
	if !ok || info == nil {
		return Identity{}
	}
	var revision, modified string
	var revisionSeen, modifiedSeen bool
	for _, setting := range info.Settings {
		switch setting.Key {
		case "vcs.revision":
			if revisionSeen {
				return Identity{}
			}
			revisionSeen = true
			revision = setting.Value
		case "vcs.modified":
			if modifiedSeen {
				return Identity{}
			}
			modifiedSeen = true
			modified = setting.Value
		}
	}
	if revision == "" || (modified != "true" && modified != "false") {
		return Identity{Revision: revision}
	}
	return Identity{Revision: revision, Available: true, Modified: modified == "true"}
}
```

### Source: `internal/buildidentity/buildidentity_test.go`

SHA-256: `a54a422d4add820216360e3b2ba418a2262cad317306bbcc4dcd9afa02238a31`. Original lines: 1–38.

```go
package buildidentity

import (
	"runtime/debug"
	"testing"
)

func TestExecutableSourceDerivesCleanVCSRevision(t *testing.T) {
	const revision = "1111111111111111111111111111111111111111"
	source := ExecutableSource{Read: func() (*debug.BuildInfo, bool) {
		return &debug.BuildInfo{Settings: []debug.BuildSetting{{Key: "vcs.revision", Value: revision}, {Key: "vcs.modified", Value: "false"}}}, true
	}}
	identity := source.Current()
	if err := identity.Validate(); err != nil || identity.Revision != revision {
		t.Fatalf("identity=%+v err=%v", identity, err)
	}
}

func TestExecutableSourceRefusesUnavailableDirtyAndMalformedProvenance(t *testing.T) {
	for _, test := range []struct {
		name     string
		settings []debug.BuildSetting
		ok       bool
	}{
		{"unavailable", nil, false},
		{"missing modified", []debug.BuildSetting{{Key: "vcs.revision", Value: "1111111111111111111111111111111111111111"}}, true},
		{"dirty", []debug.BuildSetting{{Key: "vcs.revision", Value: "1111111111111111111111111111111111111111"}, {Key: "vcs.modified", Value: "true"}}, true},
		{"malformed revision", []debug.BuildSetting{{Key: "vcs.revision", Value: "not-a-sha"}, {Key: "vcs.modified", Value: "false"}}, true},
		{"duplicate revision", []debug.BuildSetting{{Key: "vcs.revision", Value: "1111111111111111111111111111111111111111"}, {Key: "vcs.revision", Value: "2222222222222222222222222222222222222222"}, {Key: "vcs.modified", Value: "false"}}, true},
	} {
		t.Run(test.name, func(t *testing.T) {
			source := ExecutableSource{Read: func() (*debug.BuildInfo, bool) { return &debug.BuildInfo{Settings: test.settings}, test.ok }}
			if err := source.Current().Validate(); err == nil {
				t.Fatal("invalid provenance admitted")
			}
		})
	}
}
```

### Source: `internal/domain/id.go`

SHA-256: `7e7baca2f4edf93f4dab69a6ef6b9a40faabf1df07523d65c2d1a278fc61225d`. Original lines: 1–62.

```go
package domain

import (
	"crypto/rand"
	"encoding/hex"
	"fmt"
	"regexp"
	"strings"
)

var idPattern = regexp.MustCompile(`^[a-z][a-z0-9]*_[0-9a-z]{16,}$`)

const (
	OrganizationPrefix = "org"
	ExecutionPrefix    = "ex"
	ReceiptPrefix      = "rec"
	LeasePrefix        = "lease"
	TurnPrefix         = "turn"
	RuntimePrefix      = "rt"
)

// ReservedPrefixes is intentionally non-exhaustive. Later units introduce
// typed IDs together with the domain models that own them.
var ReservedPrefixes = []string{
	"out", "msn", "act", "inst", "seat", "cell", "prj", "role", "room",
	"cap", "commitment", "approval", "message", "artifact", "channel", "account",
}

type (
	OrganizationID string
	ExecutionID    string
	ReceiptID      string
	LeaseID        string
	TurnID         string
	RuntimeID      string
)

func ValidateID(value, prefix string) error {
	if !idPattern.MatchString(value) {
		return fmt.Errorf("invalid %s id %q", prefix, value)
	}
	if !strings.HasPrefix(value, prefix+"_") {
		return fmt.Errorf("id %q does not use %s_ prefix", value, prefix)
	}
	return nil
}

func NewID(prefix string) (string, error) {
	var raw [10]byte
	if _, err := rand.Read(raw[:]); err != nil {
		return "", fmt.Errorf("generate %s id: %w", prefix, err)
	}
	return prefix + "_" + hex.EncodeToString(raw[:]), nil
}

func MustNewID(prefix string) string {
	id, err := NewID(prefix)
	if err != nil {
		panic(err)
	}
	return id
}
```

### Source: `internal/processidentity/identity.go`

SHA-256: `5b952fb7cfb331855327102eba4082e54af3bcad2483d95d1ec1cc5a25cb810c`. Original lines: 1–38.

```go
// Package processidentity obtains process birth and peer identity from the kernel.
// A process identity is an execution fence, not organizational authorization.
package processidentity

import (
	"errors"
	"net"
)

type Identity struct {
	PID        int    `json:"pid"`
	UID        uint32 `json:"uid"`
	ParentPID  int    `json:"parent_pid"`
	Birth      string `json:"birth"`
	Executable string `json:"executable"`
}

// Peer observes the kernel-authenticated connecting process, not a PID supplied
// in a request, then checks that the observed process has the socket's owner UID.
func Peer(conn *net.UnixConn) (Identity, error) {
	pid, uid, err := peerCredentials(conn)
	if err != nil {
		return Identity{}, errors.New("processidentity.peer_unavailable")
	}
	identity, err := Observe(pid)
	if err != nil || identity.UID != uid {
		return Identity{}, errors.New("processidentity.peer_changed")
	}
	return identity, nil
}

func Verify(expected Identity) error {
	current, err := Observe(expected.PID)
	if err != nil || current != expected {
		return errors.New("processidentity.incarnation_changed")
	}
	return nil
}
```

### Source: `internal/processidentity/identity_darwin.go`

SHA-256: `b89cbd4b78b1312ad5c9d60cc9e2e3b0f3815452b2ba1b5e64f7433e0d50c92a`. Original lines: 1–75.

```go
//go:build darwin

package processidentity

import (
	"bytes"
	"errors"
	"fmt"
	"net"
	"path/filepath"
	"strings"

	"golang.org/x/sys/unix"
)

func Observe(pid int) (Identity, error) {
	if pid < 1 {
		return Identity{}, errors.New("processidentity.pid_invalid")
	}
	before, err := unix.SysctlKinfoProc("kern.proc.pid", pid)
	if err != nil || before.Proc.P_pid != int32(pid) || before.Proc.P_starttime.Sec <= 0 {
		return Identity{}, errors.New("processidentity.process_unavailable")
	}
	boot, err := unix.Sysctl("kern.bootsessionuuid")
	if err != nil || strings.TrimSpace(boot) == "" {
		return Identity{}, errors.New("processidentity.boot_unavailable")
	}
	// KERN_PROCARGS2 starts with argc, then the kernel executable path. Remaining
	// argv/environment bytes may contain secrets and are never exposed or logged.
	args, err := unix.SysctlRaw("kern.procargs2", pid)
	if err != nil || len(args) < 5 {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	end := bytes.IndexByte(args[4:], 0)
	if end <= 0 {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	path := string(args[4 : 4+end])
	if !filepath.IsAbs(path) {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	after, err := unix.SysctlKinfoProc("kern.proc.pid", pid)
	if err != nil || before.Proc.P_pid != after.Proc.P_pid || before.Proc.P_starttime != after.Proc.P_starttime || before.Eproc.Ucred.Uid != after.Eproc.Ucred.Uid || before.Eproc.Ppid != after.Eproc.Ppid {
		return Identity{}, errors.New("processidentity.process_changed")
	}
	return Identity{PID: pid, UID: before.Eproc.Ucred.Uid, ParentPID: int(before.Eproc.Ppid), Birth: fmt.Sprintf("darwin:%s:%d:%d", boot, before.Proc.P_starttime.Sec, before.Proc.P_starttime.Usec), Executable: path}, nil
}

func peerCredentials(conn *net.UnixConn) (int, uint32, error) {
	if conn == nil {
		return 0, 0, errors.New("processidentity.peer_unavailable")
	}
	raw, err := conn.SyscallConn()
	if err != nil {
		return 0, 0, err
	}
	var pid int
	var uid uint32
	var socketErr error
	err = raw.Control(func(fd uintptr) {
		pid, socketErr = unix.GetsockoptInt(int(fd), unix.SOL_LOCAL, unix.LOCAL_PEERPID)
		if socketErr != nil {
			return
		}
		var credential *unix.Xucred
		credential, socketErr = unix.GetsockoptXucred(int(fd), unix.SOL_LOCAL, unix.LOCAL_PEERCRED)
		if socketErr == nil {
			uid = credential.Uid
		}
	})
	if err != nil {
		return 0, 0, err
	}
	return pid, uid, socketErr
}
```

### Source: `internal/processidentity/identity_linux.go`

SHA-256: `a9a2cc944b7c871d0588e0d9930112f15cf0f1c4ceae3dd0e5fdd4a1e1cddefb`. Original lines: 1–91.

```go
//go:build linux

package processidentity

import (
	"errors"
	"net"
	"os"
	"strconv"
	"strings"
	"syscall"

	"golang.org/x/sys/unix"
)

func Observe(pid int) (Identity, error) {
	if pid < 1 {
		return Identity{}, errors.New("processidentity.pid_invalid")
	}
	root := "/proc/" + strconv.Itoa(pid)
	read := func() (string, int, error) {
		data, err := os.ReadFile(root + "/stat")
		if err != nil {
			return "", 0, errors.New("processidentity.process_unavailable")
		}
		// comm is parenthesized and may itself contain spaces and parentheses.
		end := strings.LastIndexByte(string(data), ')')
		if end < 0 {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		fields := strings.Fields(string(data[end+1:]))
		if len(fields) < 20 {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		parent, err := strconv.Atoi(fields[1])
		if err != nil {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		if _, err := strconv.ParseUint(fields[19], 10, 64); err != nil {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		return fields[19], parent, nil
	}
	start, parent, err := read()
	if err != nil {
		return Identity{}, err
	}
	boot, err := os.ReadFile("/proc/sys/kernel/random/boot_id")
	if err != nil || strings.TrimSpace(string(boot)) == "" {
		return Identity{}, errors.New("processidentity.boot_unavailable")
	}
	info, err := os.Stat(root)
	if err != nil {
		return Identity{}, errors.New("processidentity.process_unavailable")
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	if !ok {
		return Identity{}, errors.New("processidentity.owner_unavailable")
	}
	path, err := os.Readlink(root + "/exe")
	if err != nil || strings.HasSuffix(path, " (deleted)") {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	confirmed, confirmedParent, err := read()
	if err != nil || start != confirmed || parent != confirmedParent {
		return Identity{}, errors.New("processidentity.process_changed")
	}
	return Identity{PID: pid, UID: stat.Uid, ParentPID: parent, Birth: "linux:" + strings.TrimSpace(string(boot)) + ":" + start, Executable: path}, nil
}

func peerCredentials(conn *net.UnixConn) (int, uint32, error) {
	if conn == nil {
		return 0, 0, errors.New("processidentity.peer_unavailable")
	}
	raw, err := conn.SyscallConn()
	if err != nil {
		return 0, 0, err
	}
	var credentials *unix.Ucred
	var socketErr error
	err = raw.Control(func(fd uintptr) {
		credentials, socketErr = unix.GetsockoptUcred(int(fd), unix.SOL_SOCKET, unix.SO_PEERCRED)
	})
	if err != nil {
		return 0, 0, err
	}
	if socketErr != nil {
		return 0, 0, socketErr
	}
	return int(credentials.Pid), credentials.Uid, nil
}
```

### Source: `internal/processidentity/identity_other.go`

SHA-256: `465e7b40154efa0bab64c3f2c88dccc6e9bb00be3e84a5592b5794619d4290b6`. Original lines: 1–15.

```go
//go:build !darwin && !linux

package processidentity

import (
	"errors"
	"net"
)

func Observe(int) (Identity, error) {
	return Identity{}, errors.New("processidentity.platform_unsupported")
}
func peerCredentials(*net.UnixConn) (int, uint32, error) {
	return 0, 0, errors.New("processidentity.platform_unsupported")
}
```

### Source: `internal/processidentity/identity_test.go`

SHA-256: `f386b4a68c880f2a624925217e15c12ce3fabf537001db742126122cb27a1583`. Original lines: 1–91.

```go
//go:build darwin || linux

package processidentity

import (
	"net"
	"os"
	"os/exec"
	"path/filepath"
	"testing"
	"time"
)

func TestKernelProcessIdentityAndBirthRefusal(t *testing.T) {
	identity, err := Observe(os.Getpid())
	if err != nil {
		t.Fatal(err)
	}
	if identity.PID != os.Getpid() || identity.UID != uint32(os.Getuid()) || identity.Birth == "" || !filepath.IsAbs(identity.Executable) || identity.ParentPID != os.Getppid() {
		t.Fatalf("incorrect kernel identity: %+v", identity)
	}
	if err := Verify(identity); err != nil {
		t.Fatal(err)
	}
	identity.Birth += "-different"
	if Verify(identity) == nil {
		t.Fatal("changed process birth accepted")
	}
	if _, err := Observe(-1); err == nil {
		t.Fatal("invalid pid accepted")
	}
}

func TestUnixPeerIdentityComesFromConnectingChild(t *testing.T) {
	root, err := os.MkdirTemp("/tmp", "zeo-peer-")
	if err != nil {
		t.Fatal(err)
	}
	defer os.RemoveAll(root)
	socket := filepath.Join(root, "peer.sock")
	listener, err := net.ListenUnix("unix", &net.UnixAddr{Name: socket, Net: "unix"})
	if err != nil {
		t.Fatal(err)
	}
	defer listener.Close()
	if err := listener.SetDeadline(time.Now().Add(10 * time.Second)); err != nil {
		t.Fatal(err)
	}
	child := exec.Command(os.Args[0], "-test.run=^TestProcessPeerChild$")
	child.Env = []string{"ZEO_TEST_PROCESS_PEER=" + socket}
	if err := child.Start(); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = child.Process.Kill() })
	conn, err := listener.AcceptUnix()
	if err != nil {
		t.Fatal(err)
	}
	identity, err := Peer(conn)
	if err != nil {
		conn.Close()
		t.Fatal(err)
	}
	if identity.PID != child.Process.Pid || identity.PID == os.Getpid() || identity.UID != uint32(os.Getuid()) || identity.ParentPID != os.Getpid() {
		conn.Close()
		t.Fatalf("peer was not connecting child: %+v", identity)
	}
	conn.Close()
	if err := child.Wait(); err != nil {
		t.Fatal(err)
	}
	if Verify(identity) == nil {
		t.Fatal("dead peer still verified")
	}
}

func TestProcessPeerChild(t *testing.T) {
	socket := os.Getenv("ZEO_TEST_PROCESS_PEER")
	if socket == "" {
		return
	}
	conn, err := net.DialUnix("unix", nil, &net.UnixAddr{Name: socket, Net: "unix"})
	if err != nil {
		t.Fatal(err)
	}
	defer conn.Close()
	if err := conn.SetReadDeadline(time.Now().Add(10 * time.Second)); err != nil {
		t.Fatal(err)
	}
	_, _ = conn.Read(make([]byte, 1))
}
```

### Source: `internal/seatprofile/action.go`

SHA-256: `975d6a903f620e191d96c38d1a0decc1ceb9afd0d3b7b42646b0e4678254f0be`. Original lines: 1–70.

```go
package seatprofile

import (
	"context"
	"errors"
	"strings"
)

// ValidateToolArguments limits the identity-preserving command surface. It is a
// cooperative tool boundary, not an OS sandbox or an effect authorization grant.
func ValidateToolArguments(tool string, args []string) error {
	refuse := errors.New("seatprofile.tool_arguments_refused")
	if len(args) == 0 || len(args) > 256 {
		return refuse
	}
	for _, arg := range args {
		if strings.ContainsAny(arg, "\x00\r\n") {
			return refuse
		}
	}
	if tool == "git" {
		return validateGitArguments(args)
	}
	if tool == "gh" {
		return validateGHArguments(args)
	}
	return refuse
}

// VerifyAction permits ordinary edits and commits while preserving the assigned
// branch and exact repository/worktree identities. It rebuilds the environment
// for every command and rechecks actual authentication for network operations.
func (l Loaded) VerifyAction(ctx context.Context, runner Runner, expected WorkspaceSnapshot, tool string, args []string) error {
	if err := ValidateToolArguments(tool, args); err != nil {
		return err
	}
	if err := l.Profile.Validate(); err != nil {
		return err
	}
	current, err := l.Profile.CaptureWorkspace(ctx, runner, Workspace{Path: expected.Worktree.Path, Branch: expected.Branch}, false)
	if err != nil {
		return err
	}
	if current.Worktree != expected.Worktree || current.Repository != expected.Repository || current.Registration != expected.Registration || current.Branch != expected.Branch || current.RoutingDigest != expected.RoutingDigest {
		return errors.New("seatprofile.action_workspace_changed")
	}
	// Resolve the effective origin at the mutation boundary. The earlier local
	// config audit has already refused includes, rewrites and auth overrides.
	if tool == "gh" || tool == "git" && (args[0] == "push" || args[0] == "fetch") {
		query := []string{"remote", "get-url", "--all", "origin"}
		if args[0] == "push" {
			query = []string{"remote", "get-url", "--push", "--all", "origin"}
		}
		result := runner.Run(ctx, l.Profile.Git.Path, query, l.Profile.Environment(), expected.Worktree.Path)
		if result.Code != 0 {
			return errors.New("seatprofile.action_remote_unavailable")
		}
		urls := strings.Split(strings.TrimSuffix(string(result.Stdout), "\n"), "\n")
		if len(urls) != 1 || !l.Profile.allowedRemote(urls[0]) {
			return errors.New("seatprofile.action_remote_refused")
		}
		if tool == "gh" && args[0] == "api" && args[1] != "user" {
			parts := strings.Split(args[1], "/")
			if parts[1]+"/"+parts[2] != remoteRepository(urls[0]) {
				return errors.New("seatprofile.action_remote_refused")
			}
		}
	}
	return nil
}
```

### Source: `internal/seatprofile/action_arguments.go`

SHA-256: `edbef6ef5a4e6a9a0dce9c77188eb720203d1872c19a4c9f54d9507d1d49b533`. Original lines: 1–202.

```go
package seatprofile

import (
	"errors"
	"regexp"
	"strings"
)

// Exact spellings only: Git accepts abbreviated long options, so unknown tokens
// must never reach its parser. Values are consumed before interpreting flags.
type argumentGrammar struct{ flags, values string }

func parseArguments(args []string, grammar argumentGrammar) ([]string, map[string]bool, error) {
	flags, values := map[string]bool{}, map[string]bool{}
	for _, key := range strings.Fields(grammar.flags) {
		flags[key] = true
	}
	for _, key := range strings.Fields(grammar.values) {
		values[key] = true
	}
	seen := map[string]bool{}
	var positional []string
	literal := false
	for i := 0; i < len(args); i++ {
		arg := args[i]
		if literal {
			positional = append(positional, arg)
			continue
		}
		if arg == "--" {
			literal = true
			continue
		}
		if !strings.HasPrefix(arg, "-") || arg == "-" {
			positional = append(positional, arg)
			continue
		}
		name, _, equal := strings.Cut(arg, "=")
		if flags[name] && !equal {
			seen[name] = true
			continue
		}
		if values[name] {
			seen[name] = true
			if !equal {
				i++
				if i == len(args) {
					return nil, nil, errors.New("seatprofile.tool_arguments_refused")
				}
			}
			continue
		}
		// Only a known one-letter value option may have an attached value. No clusters.
		if !strings.HasPrefix(arg, "--") && len(arg) > 2 && values[arg[:2]] {
			seen[arg[:2]] = true
			continue
		}
		return nil, nil, errors.New("seatprofile.tool_arguments_refused")
	}
	return positional, seen, nil
}

var gitGrammars = map[string]argumentGrammar{
	"status":       {flags: "--short -s --branch -b --porcelain --long -z --ignored", values: "--untracked-files --ignore-submodules"},
	"diff":         {flags: "--stat --numstat --shortstat --name-only --name-status --check --cached --staged --patch -p --raw --no-ext-diff --no-textconv --no-color --exit-code --quiet --binary", values: "--unified -U --diff-filter"},
	"show":         {flags: "--stat --name-only --name-status --patch -p --no-patch -s --no-ext-diff --no-textconv --no-color", values: "--format --pretty --unified -U"},
	"log":          {flags: "--oneline --graph --all --decorate --stat --name-only --name-status --patch -p --no-patch --no-ext-diff --no-textconv --no-color --reverse --first-parent", values: "--format --pretty --max-count -n --since --until --grep"},
	"rev-parse":    {flags: "--verify --short --show-toplevel --absolute-git-dir --git-common-dir --is-inside-work-tree --show-prefix --abbrev-ref --symbolic-full-name --quiet -q"},
	"ls-files":     {flags: "--stage -s --cached --modified --deleted --others --exclude-standard -z"},
	"ls-tree":      {flags: "-r -t -l -z --name-only --name-status --full-tree"},
	"cat-file":     {flags: "-p -t -s -e"},
	"check-ignore": {flags: "-v --verbose -n --non-matching -z"},
	"check-attr":   {flags: "--all -a --cached -z"},
	"for-each-ref": {values: "--format --sort --count"},
	"describe":     {flags: "--always --tags --all --long", values: "--match --exclude --abbrev"},
	"blame":        {flags: "--line-porcelain --porcelain --show-email -e -w", values: "-L"},
	"shortlog":     {flags: "-s -n -e --summary --numbered --email --all"},
	"add":          {flags: "--all -A --update -u --dry-run -n --verbose -v --intent-to-add -N --force -f"},
	"rm":           {flags: "--cached --dry-run -n --recursive -r --force -f --ignore-unmatch"},
	"mv":           {flags: "--dry-run -n --verbose -v --force -f -k"},
	"commit":       {flags: "--allow-empty --allow-empty-message --amend --reset-author --signoff -s --all -a --verbose -v --quiet -q --dry-run --no-edit", values: "--message -m --file -F"},
	"branch":       {flags: "--list --show-current -a --all"},
	"worktree":     {flags: "--porcelain -z --verbose -v"},
	"config":       {flags: "--get --get-all --get-regexp --list -l"},
	"var":          {},
	"fetch":        {flags: "--dry-run --prune --tags --no-tags"},
	"push":         {flags: "--set-upstream -u --dry-run --porcelain"},
}

var explicitRef = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9._/-]*$`)

func validateGitArguments(args []string) error {
	refuse := errors.New("seatprofile.tool_arguments_refused")
	grammar, ok := gitGrammars[args[0]]
	if !ok {
		return refuse
	}
	positional, seen, err := parseArguments(args[1:], grammar)
	if err != nil {
		return err
	}
	switch args[0] {
	case "commit":
		if seen["--amend"] && !seen["--reset-author"] {
			return refuse
		}
	case "branch":
		if len(positional) != 0 {
			return refuse
		}
	case "worktree":
		if len(positional) != 1 || positional[0] != "list" {
			return refuse
		}
	case "config":
		if len(seen) != 1 {
			return refuse
		}
		if seen["--list"] || seen["-l"] {
			if len(positional) != 0 {
				return refuse
			}
		} else if len(positional) != 1 {
			return refuse
		}
	case "var":
		if len(positional) != 1 || (positional[0] != "GIT_AUTHOR_IDENT" && positional[0] != "GIT_COMMITTER_IDENT") {
			return refuse
		}
	case "push", "fetch":
		if len(args) < 2 || args[1] != "origin" || len(positional) < 1 || positional[0] != "origin" {
			return refuse
		}
		if args[0] == "push" && len(positional) < 2 {
			return refuse
		}
		for _, ref := range positional[1:] {
			if !explicitRef.MatchString(ref) || strings.Contains(ref, "..") || strings.Contains(ref, "//") || strings.HasSuffix(ref, ".lock") {
				return refuse
			}
		}
	}
	return nil
}

var ghGrammars = map[string]argumentGrammar{
	"issue list": {values: "--state --label --assignee --author --search --limit --json --jq"},
	"issue view": {flags: "--comments", values: "--json --jq"},
	"pr list":    {values: "--state --base --head --label --author --assignee --search --limit --json --jq"},
	"pr view":    {flags: "--comments", values: "--json --jq"},
	"pr diff":    {flags: "--patch --name-only", values: "--color"},
	"pr checks":  {flags: "--required", values: "--json --jq"},
	"run list":   {flags: "--all", values: "--branch --commit --event --status --workflow --limit --json --jq"},
	"run view":   {flags: "--log --log-failed --exit-status", values: "--job --json --jq"},
}
var apiSegment = regexp.MustCompile(`^[A-Za-z0-9_.-]+$`)

func validateGHArguments(args []string) error {
	refuse := errors.New("seatprofile.tool_arguments_refused")
	if len(args) < 2 {
		return refuse
	}
	if args[0] == "api" {
		parts := strings.Split(args[1], "/")
		if args[1] != "user" && (len(parts) < 3 || parts[0] != "repos" || !safeRepositoryPath(parts[1]+"/"+parts[2])) {
			return refuse
		}
		for _, part := range parts {
			if !apiSegment.MatchString(part) || part == "." || part == ".." {
				return refuse
			}
		}
		positional, _, err := parseArguments(args[2:], argumentGrammar{flags: "--paginate --slurp --include --silent", values: "--jq"})
		if err != nil || len(positional) != 0 {
			return refuse
		}
		return nil
	}
	grammar, ok := ghGrammars[args[0]+" "+args[1]]
	if !ok {
		return refuse
	}
	positional, _, err := parseArguments(args[2:], grammar)
	if err != nil || len(positional) > 1 {
		return refuse
	}
	if args[1] == "list" && len(positional) != 0 {
		return refuse
	}
	// URLs and branch selectors can retarget commands. Only a numeric item id.
	for _, id := range positional {
		for _, char := range id {
			if char < '0' || char > '9' {
				return refuse
			}
		}
		if id == "" {
			return refuse
		}
	}
	return nil
}
```

### Source: `internal/seatprofile/action_test.go`

SHA-256: `2bce0949beededc2b343c0ae07820b6d579d9f6b27f039d77be6581a18530f49`. Original lines: 1–101.

```go
package seatprofile

import (
	"context"
	"os"
	"path/filepath"
	"testing"
)

func TestActionArgumentsRefuseIdentityAndTransportEscapes(t *testing.T) {
	for _, args := range [][]string{
		{"-c", "credential.helper=foreign", "push", "origin"},
		{"-C", "/another/checkout", "status"},
		{"--config-env=user.name=FOREIGN", "status"},
		{"push", "https://github.com/owner/other"},
		{"push", "origin", "--receive-pack=foreign"},
		{"push", "origin", "--force"},
		{"push", "origin", ":main"},
		{"commit", "--author=Foreign"},
		{"commit", "-C", "foreign-commit"},
		{"commit", "-Cforeign-commit"},
		{"commit", "-cforeign-commit"},
		{"commit", "-aCforeign-commit"},
		{"commit", "--reuse-message=foreign-commit"},
		{"commit", "-Sforeign-key"},
		{"commit", "--amend"},
		{"commit", "--no-verify"},
		{"config", "--global", "user.name", "Foreign"},
		{"worktree", "add", "another"},
		{"branch", "-D", "other"},
		{"reset", "--hard"},
	} {
		if ValidateToolArguments("git", args) == nil {
			t.Errorf("accepted git escape %q", args)
		}
	}
	for _, args := range [][]string{{"auth", "token"}, {"api", "https://foreign.invalid"}, {"api", "user", "-HAuthorization: foreign"}, {"api", "user", "--hostname=foreign.invalid"}, {"pr", "checkout", "1"}} {
		if ValidateToolArguments("gh", args) == nil {
			t.Errorf("accepted gh escape %q", args)
		}
	}
	for _, args := range [][]string{{"status", "--short"}, {"push", "origin", "seat/test", "--set-upstream"}, {"fetch", "origin", "seat/test"}, {"commit", "-m", "Flat commit"}, {"var", "GIT_AUTHOR_IDENT"}, {"worktree", "list", "--porcelain"}} {
		if err := ValidateToolArguments("git", args); err != nil {
			t.Errorf("ordinary operation refused %q: %v", args, err)
		}
	}
}

func TestActionRechecksConfigBranchAndProfileAfterOrdinaryCommit(t *testing.T) {
	loaded, _ := fixture(t)
	p := loaded.Profile
	runner := ExecRunner{}
	ctx := context.Background()
	work := filepath.Join(p.Home, "work")
	if err := os.Mkdir(work, 0700); err != nil {
		t.Fatal(err)
	}
	git := func(args ...string) {
		t.Helper()
		if runner.Run(ctx, p.Git.Path, args, p.Environment(), work).Code != 0 {
			t.Fatalf("fixture git failed %q", args)
		}
	}
	git("init", "-b", "seat/test")
	git("commit", "--allow-empty", "-m", "Initial")
	git("remote", "add", "origin", "https://github.com/fixture/original.git")
	expected, err := p.CaptureWorkspace(ctx, runner, Workspace{Path: work, Branch: "seat/test"}, true)
	if err != nil {
		t.Fatal(err)
	}
	git("commit", "--allow-empty", "-m", "Ordinary work")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"status"}); err != nil {
		t.Fatal("normal commit broke assignment", err)
	}
	git("config", "core.sshCommand", "foreign")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"push", "origin", "seat/test"}); err == nil || err.Error() != "seatprofile.git_auth_override_refused" {
		t.Fatal("late authentication override accepted", err)
	}
	git("config", "--unset", "core.sshCommand")
	git("checkout", "-b", "seat/wrong")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"status"}); err == nil {
		t.Fatal("late branch switch accepted")
	}
	git("checkout", "seat/test")
	git("remote", "set-url", "origin", "https://github.com/fixture/changed.git")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"push", "origin", "seat/test"}); err == nil {
		t.Fatal("remote routing drift accepted")
	}
	git("remote", "remove", "origin")
	git("config", "commit.gpgSign", "true")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"commit", "-m", "Signed"}); err == nil {
		t.Fatal("unapproved signing policy accepted")
	}
	git("config", "--unset", "commit.gpgSign")
	if err := os.WriteFile(p.GHFiles[0].Path, []byte("changed store"), 0600); err != nil {
		t.Fatal(err)
	}
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"status"}); err == nil {
		t.Fatal("late profile-store drift accepted")
	}
}
```

### Source: `internal/seatprofile/action_workspace.go`

SHA-256: `926c6d32b1f98ed7810cb2a174ad2bec818fc342b80524d8850330d5b12570e8`. Original lines: 1–92.

```go
package seatprofile

import (
	"context"
	"errors"
	"net/url"
	"os"
	"path/filepath"
	"strings"
)

func (p Profile) gitConfigScopes(ctx context.Context, runner Runner, cwd string) ([]string, error) {
	r := runner.Run(ctx, p.Git.Path, []string{"config", "--local", "--no-includes", "--bool", "--get", "extensions.worktreeConfig"}, p.Environment(), cwd)
	if r.Code == 1 {
		return []string{"--local"}, nil
	}
	if r.Code != 0 {
		return nil, errors.New("seatprofile.workspace_query_failed")
	}
	switch strings.TrimSpace(string(r.Stdout)) {
	case "true":
		return []string{"--local", "--worktree"}, nil
	case "false":
		return []string{"--local"}, nil
	default:
		return nil, errors.New("seatprofile.workspace_query_failed")
	}
}

// Resolve Git from the actual caller directory, then pin that directory without
// changing relative path semantics. A nested repo/submodule is another assignment.
func (p Profile) OpenActionDirectory(ctx context.Context, runner Runner, expected WorkspaceSnapshot, cwd string) (*os.File, error) {
	refuse := errors.New("seatprofile.action_directory_unassigned")
	relative, err := filepath.Rel(expected.Worktree.Path, cwd)
	if err != nil || relative == ".." || strings.HasPrefix(relative, ".."+string(filepath.Separator)) {
		return nil, refuse
	}
	root, err := expected.OpenDirectory()
	if err != nil {
		return nil, err
	}
	root.Close()
	identity, err := directoryIdentity(cwd)
	if err != nil {
		return nil, err
	}
	for _, q := range []struct {
		arg  string
		want DirectoryIdentity
	}{
		{"--show-toplevel", expected.Worktree}, {"--git-common-dir", expected.Repository}, {"--absolute-git-dir", expected.Registration},
	} {
		result := runner.Run(ctx, p.Git.Path, []string{"rev-parse", q.arg}, p.Environment(), cwd)
		if result.Code != 0 {
			return nil, refuse
		}
		path := strings.TrimSuffix(string(result.Stdout), "\n")
		if !filepath.IsAbs(path) {
			path = filepath.Join(cwd, path)
		}
		got, err := directoryIdentity(path)
		if err != nil || got != q.want {
			return nil, refuse
		}
	}
	// OpenDirectory also verifies the expected repository and registration identities.
	view := expected
	view.Worktree = identity
	return view.OpenDirectory()
}

func remoteRepository(remote string) string {
	if strings.HasPrefix(remote, "git@") {
		_, remote, _ = strings.Cut(remote, ":")
	} else {
		u, err := url.Parse(remote)
		if err != nil {
			return ""
		}
		remote = strings.TrimPrefix(u.Path, "/")
	}
	return strings.TrimSuffix(remote, ".git")
}

func (p Profile) ActionRepository(ctx context.Context, runner Runner, cwd string) (string, error) {
	r := runner.Run(ctx, p.Git.Path, []string{"remote", "get-url", "--all", "origin"}, p.Environment(), cwd)
	remote := strings.TrimSuffix(string(r.Stdout), "\n")
	if r.Code != 0 || !p.allowedRemote(remote) {
		return "", errors.New("seatprofile.action_remote_refused")
	}
	return remoteRepository(remote), nil
}
```

### Source: `internal/seatprofile/profile.go`

SHA-256: `1aa0160cbde4083951717597cbe7a1d2bcd5f87da4a2354d4542d572d6b39b51`. Original lines: 1–387.

```go
// Package seatprofile verifies host-owned credential references and constructs
// process-local Git identity. Authentication evidence grants no actor authority.
package seatprofile

import (
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"syscall"
	"time"
)

const Schema = "zeo.seat-profile/v1"

// ValidatePrivateDirectory is shared by host activation stores. It never creates
// or chmods an existing directory to make a failed ownership check pass.
func ValidatePrivateDirectory(path string) error {
	return validatePath(path, true, true, false)
}

var digestPattern = regexp.MustCompile(`^[0-9a-f]{64}$`)
var namePattern = regexp.MustCompile(`^[a-zA-Z0-9][a-zA-Z0-9_-]{0,63}$`)

// FileReference contains host-local paths only. Never serialize a Profile into
// corpus documents, prompts, verification receipts or diagnostic errors.
type FileReference struct {
	Path   string `json:"path"`
	SHA256 string `json:"sha256"`
}

type Profile struct {
	Schema        string          `json:"schema"`
	ID            string          `json:"id"`
	Seat          string          `json:"seat"`
	Enabled       bool            `json:"enabled"`
	Account       string          `json:"account"`
	AccountID     int64           `json:"account_id"`
	Home          string          `json:"home"`
	GHDirectory   string          `json:"gh_directory"`
	GHFiles       []FileReference `json:"gh_files"`
	GH            FileReference   `json:"gh"`
	Git           FileReference   `json:"git"`
	SSH           FileReference   `json:"ssh"`
	SSHKey        FileReference   `json:"ssh_key"`
	KnownHosts    FileReference   `json:"known_hosts"`
	SSHRemoteHost string          `json:"ssh_remote_host"`
	AuthorName    string          `json:"author_name"`
	AuthorEmail   string          `json:"author_email"`
	MaximumAge    int64           `json:"maximum_age_seconds"`
}

type Loaded struct {
	Profile Profile
	Digest  string
}

// Load returns only bounded error codes, never paths, file contents or subprocess
// output. Digests pin executable and provider-owned configuration bytes at use.
func Load(path string) (Loaded, error) {
	data, err := privateRead(path, true, false)
	if err != nil {
		return Loaded{}, errors.New("seatprofile.manifest_unsafe")
	}
	var p Profile
	decoder := json.NewDecoder(bytes.NewReader(data))
	decoder.DisallowUnknownFields()
	if err := decoder.Decode(&p); err != nil {
		return Loaded{}, errors.New("seatprofile.manifest_invalid")
	}
	if err := decoder.Decode(new(any)); err != io.EOF {
		return Loaded{}, errors.New("seatprofile.manifest_invalid")
	}
	if err := p.Validate(); err != nil {
		return Loaded{}, err
	}
	return Loaded{Profile: p, Digest: digest(data)}, nil
}

func (p Profile) Validate() error {
	if p.Schema != Schema || !namePattern.MatchString(p.ID) || !namePattern.MatchString(p.Seat) {
		return errors.New("seatprofile.identity_invalid")
	}
	if !p.Enabled {
		return errors.New("seatprofile.disabled")
	}
	if !namePattern.MatchString(p.Account) || p.AccountID < 1 || p.MaximumAge < 1 || p.MaximumAge > 300 || !singleLine(p.AuthorName) || !singleLine(p.AuthorEmail) || !strings.Contains(p.AuthorEmail, "@") || !namePattern.MatchString(p.SSHRemoteHost) {
		return errors.New("seatprofile.policy_invalid")
	}
	// The canonical GitHub hostname contains dots; SSHRemoteHost is an optional
	// host alias used in existing Git remotes, not a network destination.
	if err := validatePath(p.Home, true, false, false); err != nil {
		return errors.New("seatprofile.home_unsafe")
	}
	if err := validatePath(p.GHDirectory, true, true, false); err != nil {
		return errors.New("seatprofile.provider_store_unsafe")
	}
	if len(p.GHFiles) != 2 {
		return errors.New("seatprofile.provider_store_unpinned")
	}
	wanted := map[string]bool{"hosts.yml": true, "config.yml": true}
	for _, ref := range p.GHFiles {
		if filepath.Dir(ref.Path) != p.GHDirectory || !wanted[filepath.Base(ref.Path)] {
			return errors.New("seatprofile.provider_store_unpinned")
		}
		delete(wanted, filepath.Base(ref.Path))
		if err := checkReference(ref, true, false); err != nil {
			return errors.New("seatprofile.provider_store_changed")
		}
	}
	for _, ref := range []FileReference{p.GH, p.Git, p.SSH} {
		if err := checkReference(ref, false, true); err != nil {
			return errors.New("seatprofile.executable_changed")
		}
	}
	if err := checkReference(p.SSHKey, true, false); err != nil {
		return errors.New("seatprofile.ssh_key_changed")
	}
	if err := checkReference(p.KnownHosts, false, false); err != nil {
		return errors.New("seatprofile.known_hosts_changed")
	}
	for _, path := range []string{p.SSHKey.Path, p.KnownHosts.Path} {
		// OpenSSH expands tokens and parses option values after argv handling.
		// Refuse paths whose interpretation could differ from the pinned file.
		if strings.ContainsAny(path, "%$\"'\\ \t\r\n") {
			return errors.New("seatprofile.ssh_path_syntax_unsupported")
		}
	}
	return nil
}

func (p Profile) Environment() []string {
	// Deliberately do not copy os.Environ: tokens, askpass, SSH agents, dynamic
	// loaders, shell startup files and GIT_CONFIG_* cannot cross this boundary.
	values := map[string]string{
		"HOME": p.Home, "PATH": "/usr/bin:/bin", "LANG": "en_US.UTF-8",
		"GH_CONFIG_DIR": p.GHDirectory, "GH_HOST": "github.com", "GH_PROMPT_DISABLED": "1",
		"GIT_CONFIG_NOSYSTEM": "1", "GIT_CONFIG_SYSTEM": "/dev/null", "GIT_CONFIG_GLOBAL": "/dev/null",
		"GIT_TERMINAL_PROMPT": "0", "GIT_SSH_VARIANT": "ssh", "GIT_ALLOW_PROTOCOL": "file:https:ssh",
		"GIT_AUTHOR_NAME": p.AuthorName, "GIT_COMMITTER_NAME": p.AuthorName,
		"GIT_AUTHOR_EMAIL": p.AuthorEmail, "GIT_COMMITTER_EMAIL": p.AuthorEmail,
	}
	values["GIT_SSH_COMMAND"] = shellJoin(append([]string{p.SSH.Path}, p.sshOptions()...))
	pairs := [][2]string{
		{"user.name", p.AuthorName}, {"user.email", p.AuthorEmail},
		{"credential.helper", ""}, {"credential.https://github.com.helper", "!" + shellJoin([]string{p.GH.Path, "auth", "git-credential"})},
		{"credential.interactive", "false"}, {"http.extraHeader", ""},
		{"http.followRedirects", "false"}, {"http.sslVerify", "true"},
		{"core.fsmonitor", "false"},
	}
	values["GIT_CONFIG_COUNT"] = strconv.Itoa(len(pairs))
	for n, pair := range pairs {
		values["GIT_CONFIG_KEY_"+strconv.Itoa(n)] = pair[0]
		values["GIT_CONFIG_VALUE_"+strconv.Itoa(n)] = pair[1]
	}
	keys := make([]string, 0, len(values))
	for key := range values {
		keys = append(keys, key)
	}
	sort.Strings(keys)
	env := make([]string, 0, len(keys))
	for _, key := range keys {
		env = append(env, key+"="+values[key])
	}
	return env
}

func (p Profile) sshOptions() []string {
	return []string{"-F", "/dev/null", "-i", p.SSHKey.Path,
		"-o", "HostName=github.com", "-o", "User=git", "-o", "IdentitiesOnly=yes",
		"-o", "IdentityAgent=none", "-o", "BatchMode=yes", "-o", "ConnectTimeout=10",
		"-o", "IgnoreUnknown=UseKeychain", "-o", "UseKeychain=yes",
		"-o", "StrictHostKeyChecking=yes", "-o", "UserKnownHostsFile=" + p.KnownHosts.Path,
		"-o", "GlobalKnownHostsFile=/dev/null"}
}

type Result struct {
	Stdout []byte
	Stderr []byte
	Code   int
}

type Runner interface {
	Run(context.Context, string, []string, []string, string) Result
}

type ExecRunner struct{}

func (ExecRunner) Run(ctx context.Context, path string, args, env []string, cwd string) Result {
	command := exec.CommandContext(ctx, path, args...)
	command.Env, command.Dir = env, cwd
	var stdout, stderr bytes.Buffer
	command.Stdout, command.Stderr = &stdout, &stderr
	err := command.Run()
	code := 0
	if err != nil {
		code = -1
		var exit *exec.ExitError
		if errors.As(err, &exit) {
			code = exit.ExitCode()
		}
	}
	return Result{Stdout: stdout.Bytes(), Stderr: stderr.Bytes(), Code: code}
}

type Verification struct {
	Schema        string    `json:"schema"`
	ProfileID     string    `json:"profile_id"`
	ProfileDigest string    `json:"profile_digest"`
	Seat          string    `json:"seat"`
	Account       string    `json:"account"`
	AccountID     int64     `json:"account_id"`
	ObservedAt    time.Time `json:"observed_at"`
	ExpiresAt     time.Time `json:"expires_at"`
	API           string    `json:"api"`
	SSH           string    `json:"ssh"`
	HTTPS         string    `json:"https"`
	Authorship    string    `json:"authorship"`
	Authority     string    `json:"authority"`
}

func (l Loaded) Verify(ctx context.Context, runner Runner, now time.Time) (Verification, error) {
	p := l.Profile
	if err := p.Validate(); err != nil {
		return Verification{}, err
	}
	if runner == nil || now.IsZero() || !digestPattern.MatchString(l.Digest) {
		return Verification{}, errors.New("seatprofile.verifier_invalid")
	}
	env := p.Environment()
	api := runner.Run(ctx, p.GH.Path, []string{"api", "--hostname", "github.com", "user"}, env, p.Home)
	if api.Code != 0 {
		return Verification{}, errors.New("seatprofile.api_unavailable")
	}
	var user struct {
		Login string `json:"login"`
		ID    int64  `json:"id"`
	}
	if json.Unmarshal(api.Stdout, &user) != nil || user.Login != p.Account || user.ID != p.AccountID {
		return Verification{}, errors.New("seatprofile.api_identity_mismatch")
	}
	ssh := runner.Run(ctx, p.SSH.Path, append(p.sshOptions(), "-T", "git@github.com"), env, p.Home)
	greeting := string(ssh.Stdout) + string(ssh.Stderr)
	if ssh.Code != 1 || !strings.Contains(greeting, "Hi "+p.Account+"! You've successfully authenticated, but GitHub does not provide shell access.") {
		return Verification{}, errors.New("seatprofile.ssh_identity_unverified")
	}
	// Detect configuration/executable changes during the observations too.
	if err := p.Validate(); err != nil {
		return Verification{}, err
	}
	return Verification{
		Schema: "zeo.seat-profile-verification/v1", ProfileID: p.ID, ProfileDigest: l.Digest,
		Seat: p.Seat, Account: user.Login, AccountID: user.ID, ObservedAt: now.UTC(),
		ExpiresAt: now.UTC().Add(time.Duration(p.MaximumAge) * time.Second),
		API:       "AUTHENTICATED", SSH: "AUTHENTICATED", HTTPS: "UNVERIFIED",
		Authorship: "CONFIGURED_UNVERIFIED", Authority: "NONE",
	}, nil
}

func checkReference(ref FileReference, private, executable bool) error {
	if !digestPattern.MatchString(ref.SHA256) {
		return errors.New("seatprofile.digest_invalid")
	}
	if err := validatePath(ref.Path, false, private, executable); err != nil {
		return errors.New("seatprofile.reference_unsafe")
	}
	before, err := os.Lstat(ref.Path)
	if err != nil {
		return errors.New("seatprofile.reference_unavailable")
	}
	file, err := os.Open(ref.Path)
	if err != nil {
		return errors.New("seatprofile.reference_unavailable")
	}
	defer file.Close()
	opened, err := file.Stat()
	if err != nil || !os.SameFile(before, opened) {
		return errors.New("seatprofile.reference_changed")
	}
	hasher := sha256.New()
	n, err := io.Copy(hasher, io.LimitReader(file, 1024*1024*1024+1))
	if err != nil || n > 1024*1024*1024 || hex.EncodeToString(hasher.Sum(nil)) != ref.SHA256 {
		return errors.New("seatprofile.reference_changed")
	}
	after, err := os.Lstat(ref.Path)
	if err != nil || !os.SameFile(before, after) || before.Size() != after.Size() || !before.ModTime().Equal(after.ModTime()) || before.Mode() != after.Mode() {
		return errors.New("seatprofile.reference_changed")
	}
	return nil
}

func ValidateExecutable(ref FileReference) error { return checkReference(ref, false, true) }

// ReadPrivateDocument is for host manifests only. Callers must decode a bounded,
// strict schema and must never log these bytes or a decoder's raw error context.
func ReadPrivateDocument(path string) ([]byte, error) {
	data, err := privateRead(path, true, false)
	if err != nil || len(data) > 1024*1024 {
		return nil, errors.New("seatprofile.document_unavailable")
	}
	return data, nil
}

func privateRead(path string, private, executable bool) ([]byte, error) {
	if err := validatePath(path, false, private, executable); err != nil {
		return nil, err
	}
	before, err := os.Lstat(path)
	if err != nil {
		return nil, errors.New("seatprofile.file_unavailable")
	}
	file, err := os.Open(path)
	if err != nil {
		return nil, errors.New("seatprofile.file_unavailable")
	}
	defer file.Close()
	opened, err := file.Stat()
	if err != nil || !os.SameFile(before, opened) {
		return nil, errors.New("seatprofile.file_changed")
	}
	data, err := io.ReadAll(io.LimitReader(file, 256*1024*1024+1))
	if err != nil || len(data) > 256*1024*1024 {
		return nil, errors.New("seatprofile.file_read_failed")
	}
	after, err := os.Lstat(path)
	if err != nil || !os.SameFile(before, after) || before.Size() != after.Size() || !before.ModTime().Equal(after.ModTime()) {
		return nil, errors.New("seatprofile.file_changed")
	}
	return data, nil
}

func validatePath(path string, directory, private, executable bool) error {
	if !filepath.IsAbs(path) || filepath.Clean(path) != path {
		return errors.New("seatprofile.path_invalid")
	}
	for current := path; ; current = filepath.Dir(current) {
		info, err := os.Lstat(current)
		if err != nil || info.Mode()&os.ModeSymlink != 0 {
			return errors.New("seatprofile.path_unsafe")
		}
		stat, ok := info.Sys().(*syscall.Stat_t)
		if !ok || (stat.Uid != 0 && int(stat.Uid) != os.Getuid()) {
			return errors.New("seatprofile.owner_unsafe")
		}
		if info.Mode().Perm()&0o022 != 0 && !(info.IsDir() && info.Mode()&os.ModeSticky != 0 && stat.Uid == 0) {
			return errors.New("seatprofile.permissions_unsafe")
		}
		if current == path {
			if info.IsDir() != directory || (!directory && !info.Mode().IsRegular()) || (private && (int(stat.Uid) != os.Getuid() || info.Mode().Perm()&0o077 != 0)) || (executable && info.Mode().Perm()&0o111 == 0) {
				return errors.New("seatprofile.file_type_or_mode_unsafe")
			}
		} else if !info.IsDir() {
			return errors.New("seatprofile.ancestor_invalid")
		}
		if current == filepath.Dir(current) {
			break
		}
	}
	return nil
}

func singleLine(value string) bool {
	return value != "" && strings.TrimSpace(value) == value && !strings.ContainsFunc(value, func(r rune) bool { return r < 32 || r == 127 })
}

func digest(data []byte) string {
	value := sha256.Sum256(data)
	return hex.EncodeToString(value[:])
}

func shellJoin(args []string) string {
	quoted := make([]string, len(args))
	for n, arg := range args {
		quoted[n] = "'" + strings.ReplaceAll(arg, "'", "'\\''") + "'"
	}
	return strings.Join(quoted, " ")
}
```

### Source: `internal/seatprofile/profile_test.go`

SHA-256: `4a0cc31c3545f011bd9a9dbcc55370e6acf7491862684f3ba6b87d144c55bd4f`. Original lines: 1–233.

```go
package seatprofile

import (
	"context"
	"encoding/json"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

func fixture(t *testing.T) (Loaded, string) {
	t.Helper()
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0o700); err != nil {
		t.Fatal(err)
	}
	file := func(name, body string, mode os.FileMode) FileReference {
		path := filepath.Join(root, name)
		if err := os.WriteFile(path, []byte(body), mode); err != nil {
			t.Fatal(err)
		}
		if err := os.Chmod(path, mode); err != nil {
			t.Fatal(err)
		}
		return FileReference{Path: path, SHA256: digest([]byte(body))}
	}
	git, err := exec.LookPath("git")
	if err != nil {
		t.Fatal(err)
	}
	// Prefer the system installation: a package-manager prefix may deliberately
	// have group-writable ancestors and is correctly refused by production policy.
	if _, err := os.Stat("/usr/bin/git"); err == nil {
		git = "/usr/bin/git"
	}
	git, err = filepath.EvalSymlinks(git)
	if err != nil {
		t.Fatal(err)
	}
	gitBytes, err := os.ReadFile(git)
	if err != nil {
		t.Fatal(err)
	}
	p := Profile{
		Schema: Schema, ID: "review-profile", Seat: "review", Enabled: true,
		Account: "expected-account", AccountID: 42, Home: root, GHDirectory: root,
		GHFiles: []FileReference{file("hosts.yml", "fixture-provider-store", 0o600), file("config.yml", "fixture-provider-config", 0o600)},
		GH:      file("gh", "#!/bin/sh\nexit 0\n", 0o700), SSH: file("ssh", "#!/bin/sh\nexit 0\n", 0o700),
		Git: FileReference{Path: git, SHA256: digest(gitBytes)}, SSHKey: file("key", "fixture-key-reference", 0o600),
		KnownHosts: file("known_hosts", "fixture-known-host", 0o600), SSHRemoteHost: "github-review",
		AuthorName: "Expected Author", AuthorEmail: "42+expected-account@users.noreply.github.com", MaximumAge: 30,
	}
	data, err := json.Marshal(p)
	if err != nil {
		t.Fatal(err)
	}
	manifest := file("profile.json", string(data), 0o600)
	loaded, err := Load(manifest.Path)
	if err != nil {
		t.Fatal(err)
	}
	return loaded, manifest.Path
}

func TestEnvironmentDropsInheritedIdentityAndShellControls(t *testing.T) {
	l, _ := fixture(t)
	for _, key := range []string{"GH_TOKEN", "GITHUB_TOKEN", "SSH_AUTH_SOCK", "GIT_CONFIG_PARAMETERS", "GIT_CONFIG_COUNT", "GIT_ASKPASS", "SSH_ASKPASS", "BASH_ENV", "ZDOTDIR", "DYLD_INSERT_LIBRARIES", "HTTPS_PROXY"} {
		t.Setenv(key, "foreign-secret")
	}
	env := strings.Join(l.Profile.Environment(), "\n")
	if strings.Contains(env, "foreign-secret") {
		t.Fatal("ambient identity leaked")
	}
	for _, pair := range []string{"GH_PROMPT_DISABLED=1", "GIT_CONFIG_GLOBAL=/dev/null", "GIT_AUTHOR_NAME=Expected Author", "GIT_COMMITTER_EMAIL=42+expected-account@users.noreply.github.com", "IdentityAgent=none"} {
		if !strings.Contains(env, pair) {
			t.Fatalf("missing explicit policy: %s", pair)
		}
	}
}

type verifyRunner struct {
	login string
	id    int
	code  int
	calls int
}

func (r *verifyRunner) Run(_ context.Context, _ string, args, env []string, _ string) Result {
	r.calls++
	if strings.Contains(strings.Join(env, "\n"), "foreign-secret") {
		panic("ambient secret reached child")
	}
	if args[0] == "api" {
		data, _ := json.Marshal(map[string]any{"login": r.login, "id": r.id})
		return Result{Stdout: data, Stderr: []byte("foreign-secret"), Code: r.code}
	}
	return Result{Stderr: []byte("Hi expected-account! You've successfully authenticated, but GitHub does not provide shell access.\n"), Code: 1}
}

func TestVerificationDoesNotOverclaimTransportsOrAuthority(t *testing.T) {
	l, _ := fixture(t)
	now := time.Now().UTC()
	r := &verifyRunner{login: "expected-account", id: 42}
	v, err := l.Verify(context.Background(), r, now)
	if err != nil {
		t.Fatal(err)
	}
	if r.calls != 2 || v.API != "AUTHENTICATED" || v.SSH != "AUTHENTICATED" || v.HTTPS != "UNVERIFIED" || v.Authorship != "CONFIGURED_UNVERIFIED" || v.Authority != "NONE" || !v.ExpiresAt.Equal(now.Add(30*time.Second)) {
		t.Fatalf("incorrect evidence: %+v", v)
	}
	data, _ := json.Marshal(v)
	if strings.Contains(string(data), l.Profile.Home) || strings.Contains(string(data), "foreign-secret") {
		t.Fatal("private reference or secret in receipt")
	}
}

func TestFailedAuthenticationDoesNotRetryOrExposeOutput(t *testing.T) {
	for _, r := range []*verifyRunner{{login: "other-account", id: 42}, {login: "expected-account", id: 43}, {code: 1}} {
		l, _ := fixture(t)
		_, err := l.Verify(context.Background(), r, time.Now().UTC())
		if err == nil || strings.Contains(err.Error(), "foreign-secret") || r.calls != 1 {
			t.Fatalf("failure was retried or leaked: %v calls=%d", err, r.calls)
		}
	}
}

func TestProfileDriftAndUnsafeFilesystemRefuse(t *testing.T) {
	for _, test := range []string{"disabled", "manifest-mode", "provider-mode", "provider-content", "executable-content", "symlink", "ancestor-mode"} {
		t.Run(test, func(t *testing.T) {
			l, path := fixture(t)
			switch test {
			case "disabled":
				l.Profile.Enabled = false
				if err := l.Profile.Validate(); err == nil {
					t.Fatal("disabled profile admitted")
				}
				return
			case "manifest-mode":
				if err := os.Chmod(path, 0o644); err != nil {
					t.Fatal(err)
				}
			case "provider-mode":
				if err := os.Chmod(l.Profile.GHFiles[0].Path, 0o644); err != nil {
					t.Fatal(err)
				}
			case "provider-content":
				if err := os.WriteFile(l.Profile.GHFiles[0].Path, []byte("changed"), 0o600); err != nil {
					t.Fatal(err)
				}
			case "executable-content":
				if err := os.WriteFile(l.Profile.GH.Path, []byte("changed"), 0o700); err != nil {
					t.Fatal(err)
				}
			case "symlink":
				link := filepath.Join(l.Profile.Home, "linked-profile.json")
				if err := os.Symlink(path, link); err != nil {
					t.Fatal(err)
				}
				path = link
			case "ancestor-mode":
				if err := os.Chmod(l.Profile.Home, 0o777); err != nil {
					t.Fatal(err)
				}
			}
			if _, err := Load(path); err == nil {
				t.Fatal("unsafe or changed profile admitted")
			}
		})
	}
}

func TestWorkspaceVerifiesRealGitAndRejectsOverrides(t *testing.T) {
	l, _ := fixture(t)
	root := filepath.Join(l.Profile.Home, "worktree")
	if err := os.Mkdir(root, 0o700); err != nil {
		t.Fatal(err)
	}
	runner := ExecRunner{}
	git := func(args ...string) {
		t.Helper()
		if result := runner.Run(context.Background(), l.Profile.Git.Path, args, l.Profile.Environment(), root); result.Code != 0 {
			t.Fatalf("fixture git failed: %v", args)
		}
	}
	git("init", "-b", "principal/review")
	git("commit", "--allow-empty", "-m", "Initial fixture")
	git("remote", "add", "origin", "https://github.com/example/review.git")
	w := Workspace{Path: root, Branch: "principal/review"}
	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err != nil {
		t.Fatal(err)
	}
	git("config", "url.https://github.com/.insteadOf", "https://elsewhere/")
	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err == nil || err.Error() != "seatprofile.git_auth_override_refused" {
		t.Fatalf("rewrite not refused: %v", err)
	}
	git("config", "--unset", "url.https://github.com/.insteadOf")
	w.Branch = "principal/other"
	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err == nil {
		t.Fatal("wrong branch accepted")
	}
	w.Branch = "principal/review"
	if err := os.WriteFile(filepath.Join(root, "unsaved"), []byte("work"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err == nil {
		t.Fatal("dirty launch accepted")
	}
}

func TestRemoteAndConfigurationRefusals(t *testing.T) {
	p := Profile{SSHRemoteHost: "github-review"}
	for _, value := range []string{"https://github.com/example/repo.git", "git@github-review:example/repo.git", "ssh://git@github.com/example/repo"} {
		if !p.allowedRemote(value) {
			t.Fatalf("valid remote refused: %s", value)
		}
	}
	for _, value := range []string{"https://token@github.com/example/repo", "https://github.com/../repo", "https://github.com/example/repo?token=secret", "https://github.com/example/%72epo", "https://evil.example/example/repo", "ext::run", "file:///tmp/repo", "git@evil.example:example/repo", "ssh://git:password@github.com/example/repo"} {
		if p.allowedRemote(value) {
			t.Fatalf("unsafe remote admitted: %s", value)
		}
	}
	for _, key := range []string{"include.path", "includeIf.gitdir:/work.path", "http.https://github.com/.extraheader", "credential.helper", "core.askpass", "core.sshcommand", "protocol.ext.allow"} {
		if p.validateGitConfig(key+"\nforeign-secret\x00") == nil {
			t.Fatalf("unsafe config admitted: %s", key)
		}
	}
}
```

### Source: `internal/seatprofile/review_regression_test.go`

SHA-256: `f882e745692f821274fdcdd94220142759a1c0fd1a1887241206b2ccfd258101`. Original lines: 1–125.

```go
package seatprofile

import (
	"context"
	"os"
	"path/filepath"
	"testing"
)

func TestReviewExactArgumentGrammar(t *testing.T) {
	for _, args := range [][]string{
		{"commit", "--auth=Foreign"}, {"commit", "--no-veri"}, {"commit", "--reu=HEAD"}, {"commit", "--reuse-m=HEAD"}, {"commit", "--amen", "-m", "Replacement"}, {"commit", "--gpg=key"},
		{"commit", "-m", "--reset-author", "--amend"}, {"commit", "-m", "x", "--amend", "--", "--reset-author"},
		{"diff", "--outp=result"}, {"log", "--ext"}, {"show", "--textc"},
		{"push", "origin"}, {"push", "origin", "--prune", "--tags"}, {"push", "origin", "--prune", "seat/test"}, {"push", "origin", "+seat/test"}, {"push", "origin", ":main"},
	} {
		if ValidateToolArguments("git", args) == nil {
			t.Errorf("git escape accepted %q", args)
		}
	}
	for _, args := range [][]string{
		{"api", "-X", "PUT", "repos/o/r/pulls/1/merge"}, {"api", "repos/o/r/pulls/1/merge", "-X", "PUT"},
		{"api", "user/keys", "-f", "key=x"}, {"api", "graphql", "-f", "query=mutation{}"},
		{"pr", "merge", "1"}, {"run", "cancel", "1"}, {"pr", "view", "1", "-Rother/repo"}, {"pr", "view", "https://github.com/other/repo/pull/1"},
		{"api", "repos/o/r/../../user/keys"}, {"api", "repos/o/r", "--method=DELETE"}, {"api", "repos/o/r", "--input", "body"},
	} {
		if ValidateToolArguments("gh", args) == nil {
			t.Errorf("gh escape accepted %q", args)
		}
	}
	for _, args := range [][]string{{"commit", "-m", "--amend"}, {"commit", "--amend", "--reset-author", "-m", "x"}, {"commit", "--", "--author=file"}, {"log", "-1"}} {
		// -1 is deliberately not in the bounded grammar; use -n 1.
		if len(args) == 2 && args[1] == "-1" {
			continue
		}
		if err := ValidateToolArguments("git", args); err != nil {
			t.Errorf("valid git refused %q: %v", args, err)
		}
	}
	for _, args := range [][]string{{"api", "user"}, {"api", "repos/o/r/pulls", "--paginate"}, {"pr", "view", "1", "--json", "title"}, {"issue", "list"}, {"run", "view", "42", "--log"}} {
		if err := ValidateToolArguments("gh", args); err != nil {
			t.Errorf("valid gh refused %q: %v", args, err)
		}
	}
}

func TestReviewWorkspaceConfigurationsBeforeCapture(t *testing.T) {
	for _, config := range [][2]string{{"remote.origin.push", "+refs/heads/seat/test:refs/heads/main"}, {"remote.origin.push", ":refs/heads/main"}, {"remote.origin.mirror", "true"}, {"filter.evil.clean", "touch should-not-run"}} {
		t.Run(config[0]+config[1], func(t *testing.T) {
			l, _ := fixture(t)
			p := l.Profile
			ctx := context.Background()
			r := ExecRunner{}
			work := filepath.Join(p.Home, "work")
			if err := os.Mkdir(work, 0700); err != nil {
				t.Fatal(err)
			}
			for _, args := range [][]string{{"init", "-b", "seat/test"}, {"commit", "--allow-empty", "-m", "Fixture"}, {"remote", "add", "origin", "https://github.com/fixture/repo.git"}, {"config", config[0], config[1]}} {
				if result := r.Run(ctx, p.Git.Path, args, p.Environment(), work); result.Code != 0 {
					t.Fatalf("fixture failed %q", args)
				}
			}
			if _, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true); err == nil {
				t.Fatal("unsafe preexisting configuration captured")
			}
		})
	}
}

func TestReviewLinkedWorktreesAndActualDirectory(t *testing.T) {
	l, _ := fixture(t)
	p := l.Profile
	ctx := context.Background()
	r := ExecRunner{}
	main := filepath.Join(p.Home, "main")
	if err := os.Mkdir(main, 0700); err != nil {
		t.Fatal(err)
	}
	git := func(dir string, args ...string) {
		t.Helper()
		if x := r.Run(ctx, p.Git.Path, args, p.Environment(), dir); x.Code != 0 {
			t.Fatalf("git %q: %s", args, x.Stderr)
		}
	}
	git(main, "init", "-b", "seat/main")
	git(main, "commit", "--allow-empty", "-m", "Fixture")
	work := filepath.Join(p.Home, "linked")
	git(main, "worktree", "add", "-b", "seat/test", work)
	for _, enabled := range []bool{false, true} {
		if enabled {
			git(main, "config", "extensions.worktreeConfig", "true")
			git(work, "config", "--worktree", "user.name", "ignored local author")
		}
		snapshot, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true)
		if err != nil {
			t.Fatal(err)
		}
		sub := filepath.Join(work, "ordinary")
		if err := os.MkdirAll(sub, 0700); err != nil {
			t.Fatal(err)
		}
		fd, err := p.OpenActionDirectory(ctx, r, snapshot, sub)
		if err != nil {
			t.Fatal("ordinary subdirectory refused", err)
		}
		fd.Close()
		nested := filepath.Join(work, "nested")
		if err := os.MkdirAll(nested, 0700); err != nil {
			t.Fatal(err)
		}
		git(nested, "init", "-b", "seat/test")
		if fd, err := p.OpenActionDirectory(ctx, r, snapshot, nested); err == nil {
			fd.Close()
			t.Fatal("nested repository accepted")
		}
		if err := os.RemoveAll(nested); err != nil {
			t.Fatal(err)
		}
	}
	duplicate := filepath.Join(p.Home, "duplicate")
	git(main, "worktree", "add", "-f", duplicate, "seat/test")
	if _, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true); err == nil || err.Error() != "seatprofile.workspace_branch_shared" {
		t.Fatalf("shared branch accepted: %v", err)
	}
}
```

### Source: `internal/seatprofile/workspace.go`

SHA-256: `fcff89a0bf412b4992250ef42e60b29ae880b2dd6547276bcb0b373f0b68df89`. Original lines: 1–162.

```go
package seatprofile

import (
	"context"
	"errors"
	"net/url"
	"path/filepath"
	"regexp"
	"strings"
)

var repositoryPath = regexp.MustCompile(`^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$`)

type Workspace struct {
	Path   string `json:"path"`
	Branch string `json:"branch"`
	Head   string `json:"head,omitempty"`
}

// VerifyWorkspace checks the actual checkout and local/worktree Git configuration
// with the same environment used by the child. An optional Head pins launch to a
// reviewed revision; later explicit actions may omit Head but still bind Branch.
func (p Profile) VerifyWorkspace(ctx context.Context, runner Runner, workspace Workspace, clean bool) error {
	if runner == nil || workspace.Branch == "" || workspace.Branch == "main" || workspace.Branch == "master" || !singleLine(workspace.Branch) {
		return errors.New("seatprofile.workspace_branch_invalid")
	}
	if err := validatePath(workspace.Path, true, false, false); err != nil {
		return errors.New("seatprofile.workspace_unsafe")
	}
	git := func(args ...string) (string, error) {
		result := runner.Run(ctx, p.Git.Path, args, p.Environment(), workspace.Path)
		if result.Code != 0 {
			return "", errors.New("seatprofile.workspace_query_failed")
		}
		return string(result.Stdout), nil
	}
	// Audit before status: a local fsmonitor command could otherwise execute
	// while merely checking whether the checkout is clean.
	scopes, err := p.gitConfigScopes(ctx, runner, workspace.Path)
	if err != nil {
		return err
	}
	for _, scope := range scopes {
		config, err := git("config", scope, "--no-includes", "--null", "--list")
		if err != nil {
			return err
		}
		if err := p.validateGitConfig(config); err != nil {
			return err
		}
	}
	top, err := git("rev-parse", "--show-toplevel")
	if err != nil || strings.TrimSuffix(top, "\n") != workspace.Path {
		return errors.New("seatprofile.workspace_root_mismatch")
	}
	branch, err := git("symbolic-ref", "--quiet", "--short", "HEAD")
	if err != nil || strings.TrimSuffix(branch, "\n") != workspace.Branch {
		return errors.New("seatprofile.workspace_branch_mismatch")
	}
	registrations, err := git("worktree", "list", "--porcelain", "-z")
	if err != nil {
		return err
	}
	matches := 0
	for _, registration := range strings.Split(registrations, "\x00\x00") {
		fields := strings.Split(registration, "\x00")
		for _, field := range fields {
			if field == "branch refs/heads/"+workspace.Branch && fields[0] != "worktree "+workspace.Path {
				return errors.New("seatprofile.workspace_branch_shared")
			}
		}
		if len(fields) > 0 && fields[0] == "worktree "+workspace.Path {
			registeredBranch := ""
			for _, field := range fields {
				if strings.HasPrefix(field, "branch ") {
					registeredBranch = strings.TrimPrefix(field, "branch ")
				}
			}
			if registeredBranch != "refs/heads/"+workspace.Branch {
				return errors.New("seatprofile.workspace_registration_mismatch")
			}
			matches++
		}
	}
	if matches != 1 {
		return errors.New("seatprofile.workspace_registration_mismatch")
	}
	if workspace.Head != "" {
		head, err := git("rev-parse", "--verify", "HEAD")
		if err != nil || strings.TrimSuffix(head, "\n") != workspace.Head {
			return errors.New("seatprofile.workspace_head_mismatch")
		}
	}
	if clean {
		status, err := git("status", "--porcelain", "--untracked-files=all")
		if err != nil || status != "" {
			return errors.New("seatprofile.workspace_dirty")
		}
	}
	for _, kind := range []string{"GIT_AUTHOR_IDENT", "GIT_COMMITTER_IDENT"} {
		ident, err := git("var", kind)
		if err != nil || !strings.HasPrefix(ident, p.AuthorName+" <"+p.AuthorEmail+"> ") {
			return errors.New("seatprofile.authorship_mismatch")
		}
	}
	return nil
}

func (p Profile) validateGitConfig(config string) error {
	for _, record := range strings.Split(config, "\x00") {
		if record == "" {
			continue
		}
		key, value, _ := strings.Cut(record, "\n")
		key = strings.ToLower(key)
		// Includes and authentication-affecting local values are refused, even if
		// command-scope settings would currently mask them. No value enters errors.
		if strings.HasPrefix(key, "include.") || strings.HasPrefix(key, "includeif.") || strings.HasPrefix(key, "url.") || strings.HasPrefix(key, "credential.") || strings.HasPrefix(key, "http.") || strings.HasPrefix(key, "https.") || strings.HasPrefix(key, "protocol.") || key == "core.sshcommand" || key == "core.gitproxy" || key == "core.askpass" || key == "core.fsmonitor" {
			return errors.New("seatprofile.git_auth_override_refused")
		}
		if strings.HasPrefix(key, "remote.") && (strings.HasSuffix(key, ".push") || strings.HasSuffix(key, ".mirror") && value != "false" || strings.HasSuffix(key, ".proxy") || strings.HasSuffix(key, ".receivepack") || strings.HasSuffix(key, ".uploadpack")) {
			return errors.New("seatprofile.git_push_configuration_refused")
		}
		if strings.HasPrefix(key, "filter.") || key == "diff.external" || strings.HasPrefix(key, "diff.") && (strings.HasSuffix(key, ".command") || strings.HasSuffix(key, ".textconv")) || key == "core.editor" || key == "core.pager" || strings.HasPrefix(key, "pager.") || strings.HasPrefix(key, "merge.") && strings.HasSuffix(key, ".driver") {
			return errors.New("seatprofile.git_program_configuration_refused")
		}
		if strings.HasPrefix(key, "gpg.") || key == "commit.gpgsign" && value != "false" || key == "tag.gpgsign" && value != "false" || strings.HasPrefix(key, "user.signingkey") {
			return errors.New("seatprofile.signing_policy_unsupported")
		}
		if strings.HasPrefix(key, "remote.") && (strings.HasSuffix(key, ".url") || strings.HasSuffix(key, ".pushurl")) && !p.allowedRemote(value) {
			return errors.New("seatprofile.git_remote_refused")
		}
	}
	return nil
}

func (p Profile) allowedRemote(value string) bool {
	if !singleLine(value) {
		return false
	}
	for _, host := range []string{"github.com", p.SSHRemoteHost} {
		prefix := "git@" + host + ":"
		if strings.HasPrefix(value, prefix) {
			return safeRepositoryPath(strings.TrimPrefix(value, prefix))
		}
	}
	u, err := url.Parse(value)
	if err != nil || u.RawQuery != "" || u.Fragment != "" || u.RawPath != "" || u.Opaque != "" {
		return false
	}
	if u.Scheme == "https" {
		return u.Host == "github.com" && u.User == nil && safeRepositoryPath(strings.TrimPrefix(u.Path, "/"))
	}
	if u.Scheme == "ssh" {
		return (u.Host == "github.com" || u.Host == p.SSHRemoteHost) && u.User != nil && u.User.String() == "git" && safeRepositoryPath(strings.TrimPrefix(u.Path, "/"))
	}
	return false
}

func safeRepositoryPath(path string) bool {
	return repositoryPath.MatchString(path) && filepath.Clean(path) == path && !strings.HasPrefix(path, "../") && !strings.HasSuffix(path, "/..") && !strings.HasPrefix(path, "./") && !strings.HasSuffix(path, "/.")
}
```

### Source: `internal/seatprofile/workspace_identity.go`

SHA-256: `682e83aa104b95902e6c5aa036a429d8f731b5aeb848f1decf1ff9e1a24c1b7f`. Original lines: 1–170.

```go
package seatprofile

import (
	"context"
	"encoding/json"
	"errors"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"syscall"
)

type DirectoryIdentity struct {
	Path   string `json:"path"`
	Device uint64 `json:"device"`
	Inode  uint64 `json:"inode"`
}

type WorkspaceSnapshot struct {
	Worktree      DirectoryIdentity `json:"worktree"`
	Repository    DirectoryIdentity `json:"repository"`
	Registration  DirectoryIdentity `json:"registration"`
	Branch        string            `json:"branch"`
	Head          string            `json:"head"`
	StatusDigest  string            `json:"status_digest"`
	RoutingDigest string            `json:"routing_digest"`
}

func (w WorkspaceSnapshot) Digest() string {
	data, _ := json.Marshal(w)
	return digest(data)
}

func (w WorkspaceSnapshot) ReservationKey() string {
	// Worktree directory identity survives a path rename, but a new repository
	// copied into the old path has a different filesystem identity.
	identity := struct {
		Device uint64
		Inode  uint64
	}{w.Worktree.Device, w.Worktree.Inode}
	data, _ := json.Marshal(identity)
	return digest(data)
}

func (p Profile) CaptureWorkspace(ctx context.Context, runner Runner, workspace Workspace, clean bool) (WorkspaceSnapshot, error) {
	if err := p.VerifyWorkspace(ctx, runner, workspace, clean); err != nil {
		return WorkspaceSnapshot{}, err
	}
	read := func() (WorkspaceSnapshot, error) {
		query := func(args ...string) (string, error) {
			r := runner.Run(ctx, p.Git.Path, args, p.Environment(), workspace.Path)
			if r.Code != 0 {
				return "", errors.New("seatprofile.workspace_query_failed")
			}
			return strings.TrimSuffix(string(r.Stdout), "\n"), nil
		}
		work, err := directoryIdentity(workspace.Path)
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		common, err := query("rev-parse", "--git-common-dir")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		if !filepath.IsAbs(common) {
			common = filepath.Join(workspace.Path, common)
		}
		repo, err := directoryIdentity(common)
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		gitdir, err := query("rev-parse", "--absolute-git-dir")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		registration, err := directoryIdentity(gitdir)
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		branch, err := query("symbolic-ref", "--quiet", "--short", "HEAD")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		head, err := query("rev-parse", "--verify", "HEAD")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		status, err := query("status", "--porcelain", "--untracked-files=all")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		if branch != workspace.Branch || (workspace.Head != "" && head != workspace.Head) || (clean && status != "") {
			return WorkspaceSnapshot{}, errors.New("seatprofile.workspace_changed")
		}
		routes := []string{}
		scopes, err := p.gitConfigScopes(ctx, runner, workspace.Path)
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		for _, scope := range scopes {
			config, err := query("config", scope, "--no-includes", "--null", "--list")
			if err != nil {
				return WorkspaceSnapshot{}, err
			}
			if err := p.validateGitConfig(config); err != nil {
				return WorkspaceSnapshot{}, err
			}
			for _, record := range strings.Split(config, "\x00") {
				key, _, _ := strings.Cut(record, "\n")
				key = strings.ToLower(key)
				if strings.HasPrefix(key, "remote.") {
					routes = append(routes, scope+"\x00"+record)
				}
			}
		}
		sort.Strings(routes)
		return WorkspaceSnapshot{Worktree: work, Repository: repo, Registration: registration, Branch: branch, Head: head, StatusDigest: digest([]byte(status)), RoutingDigest: digest([]byte(strings.Join(routes, "\x00")))}, nil
	}
	before, err := read()
	if err != nil {
		return WorkspaceSnapshot{}, err
	}
	after, err := read()
	if err != nil || before != after {
		return WorkspaceSnapshot{}, errors.New("seatprofile.workspace_changed_during_observation")
	}
	return after, nil
}

func directoryIdentity(path string) (DirectoryIdentity, error) {
	if err := validatePath(path, true, false, false); err != nil {
		return DirectoryIdentity{}, errors.New("seatprofile.workspace_identity_unsafe")
	}
	info, err := os.Stat(path)
	if err != nil {
		return DirectoryIdentity{}, errors.New("seatprofile.workspace_identity_unavailable")
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	if !ok {
		return DirectoryIdentity{}, errors.New("seatprofile.workspace_identity_unavailable")
	}
	return DirectoryIdentity{Path: path, Device: uint64(stat.Dev), Inode: uint64(stat.Ino)}, nil
}

// OpenDirectory pins the final cwd to a checked descriptor. It does not turn
// same-UID writers into an OS security boundary or lock repository contents.
func (w WorkspaceSnapshot) OpenDirectory() (*os.File, error) {
	for _, expected := range []DirectoryIdentity{w.Worktree, w.Repository, w.Registration} {
		current, err := directoryIdentity(expected.Path)
		if err != nil || current != expected {
			return nil, errors.New("seatprofile.workspace_identity_changed")
		}
	}
	file, err := os.Open(w.Worktree.Path)
	if err != nil {
		return nil, errors.New("seatprofile.workspace_identity_unavailable")
	}
	info, err := file.Stat()
	if err != nil {
		file.Close()
		return nil, errors.New("seatprofile.workspace_identity_unavailable")
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	if !ok || !info.IsDir() || uint64(stat.Dev) != w.Worktree.Device || uint64(stat.Ino) != w.Worktree.Inode {
		file.Close()
		return nil, errors.New("seatprofile.workspace_identity_changed")
	}
	return file, nil
}
```

### Source: `internal/seatprofile/workspace_identity_test.go`

SHA-256: `e513c4cb223ab7592ef250e5d439bdf5abfd8bb7b584f3b247a6297c523f98bf`. Original lines: 1–56.

```go
package seatprofile

import (
	"context"
	"os"
	"path/filepath"
	"testing"
)

func TestWorkspaceSnapshotRejectsSamePathReplacementIdentity(t *testing.T) {
	l, _ := fixture(t)
	p := l.Profile
	runner := ExecRunner{}
	ctx := context.Background()
	root := filepath.Join(p.Home, "checkout")
	if err := os.Mkdir(root, 0o700); err != nil {
		t.Fatal(err)
	}
	git := func(cwd string, args ...string) {
		t.Helper()
		if r := runner.Run(ctx, p.Git.Path, args, p.Environment(), cwd); r.Code != 0 {
			t.Fatalf("git fixture failed: %v", args)
		}
	}
	git(root, "init", "-b", "principal/test")
	git(root, "commit", "--allow-empty", "-m", "Initial snapshot")
	w := Workspace{Path: root, Branch: "principal/test"}
	before, err := p.CaptureWorkspace(ctx, runner, w, true)
	if err != nil {
		t.Fatal(err)
	}
	again, err := p.CaptureWorkspace(ctx, runner, w, true)
	if err != nil || before != again {
		t.Fatal("stable snapshot changed", err)
	}
	moved := filepath.Join(p.Home, "moved")
	if err := os.Rename(root, moved); err != nil {
		t.Fatal(err)
	}
	git(p.Home, "clone", moved, root)
	git(root, "remote", "remove", "origin")
	after, err := p.CaptureWorkspace(ctx, runner, w, true)
	if err != nil {
		t.Fatal(err)
	}
	if before.Head != after.Head || before.Branch != after.Branch || before.StatusDigest != after.StatusDigest {
		t.Fatal("fixture did not preserve branch/head/status")
	}
	if file, err := before.OpenDirectory(); err == nil {
		file.Close()
		t.Fatal("replaced directory opened by stale snapshot")
	}
	if before.Digest() == after.Digest() || before.ReservationKey() == after.ReservationKey() {
		t.Fatal("replacement checkout inherited original identity")
	}
}
```

### Source: `internal/service/activation_review_test.go`

SHA-256: `27c2b595fa1acccd6832b727d95ecaf5077c6a7237c75d55dd5ddf83c8630b01`. Original lines: 1–91.

```go
package service

import (
	"context"
	"encoding/json"
	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

func TestActivationRejectsSocketNonChildAndWrongNonceBeforeSpecOrNetwork(t *testing.T) {
	shortRoot, err := os.MkdirTemp("/tmp", "zeo-activation-review-")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { os.RemoveAll(shortRoot) })
	root, err := filepath.EvalSymlinks(shortRoot)
	if err != nil {
		t.Fatal(err)
	}
	os.Chmod(root, 0700)
	dir := filepath.Join(root, "terminal-activation")
	os.Mkdir(dir, 0700)
	store, err := terminalactivation.NewStore(dir)
	if err != nil {
		t.Fatal(err)
	}
	defer store.Close()
	parent, err := processidentity.Observe(os.Getppid())
	if err != nil {
		t.Fatal(err)
	}
	nonce, hash, err := terminalactivation.Nonce()
	if err != nil {
		t.Fatal(err)
	}
	now := time.Now().UTC()
	sha := strings.Repeat("c", 40)
	intent := terminalactivation.Intent{ID: "activation-review", Target: "fixture:target", WorkspaceIdentity: "fixture-workspace", SpecDigest: strings.Repeat("a", 64), ProfileDigest: strings.Repeat("b", 64), RuntimeReleaseSHA: sha, NonceHash: hash, ExpiresAt: now.Add(time.Minute)}
	if _, err := store.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	if _, err := store.Advance(intent.ID, terminalactivation.Intended, terminalactivation.Reserved, terminalactivation.Binding{}, now); err != nil {
		t.Fatal(err)
	}
	// Recorded child is another real live kernel process. A socket request from
	// this test must not inherit the caller-supplied binding or reach spec loading.
	child := parent
	server := parent
	server.PID = parent.ParentPID
	child.ParentPID = server.PID
	if _, err := store.Advance(intent.ID, terminalactivation.Reserved, terminalactivation.ChildStarted, terminalactivation.Binding{Server: server, Child: child, PaneID: "%0"}, now); err != nil {
		t.Fatal(err)
	}
	c := &Coordinator{RuntimeRoot: root, BuildIdentitySource: buildidentity.SourceFunc(func() buildidentity.Identity { return buildidentity.Identity{Revision: sha, Available: true} })}
	api := NewAPIServer(root, c.handle)
	if err := api.Listen(); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	done := make(chan error, 1)
	go func() { done <- api.Serve(ctx) }()
	defer func() { cancel(); api.Close(); <-done }()
	params, _ := json.Marshal(TerminalRequest{ID: intent.ID, Nonce: nonce})
	response, err := Call(ctx, api.SocketPath(), RequestEnvelope{APIVersion: APIVersion, Method: "terminal.activate", Params: params})
	if err != nil || response.Error == nil || response.Error.Code != "terminal.activation_peer_or_nonce_refused" {
		t.Fatalf("non-child socket request: %+v %v", response, err)
	}
	// Wrong nonce from the exact bound live child must also refuse before the
	// deliberately absent spec. A no-check mutation would return spec_changed.
	if _, err := c.activateConsole(ctx, store, TerminalRequest{ID: intent.ID, Nonce: "wrong"}, child); err == nil || err.Error() != "terminal.activation_peer_or_nonce_refused" {
		t.Fatalf("nonce was not checked first: %v", err)
	}
	if _, err := c.activateConsole(ctx, store, TerminalRequest{ID: intent.ID, Nonce: nonce}, child); err == nil || err.Error() != "terminal.launch_proof_unavailable" {
		t.Fatalf("restart without proof not refused: %v", err)
	}
	c.terminalProofs = map[string]seatprofile.Verification{intent.ID: {ProfileDigest: intent.ProfileDigest, ExpiresAt: now.Add(-time.Second)}}
	if _, err := c.activateConsole(ctx, store, TerminalRequest{ID: intent.ID, Nonce: nonce}, child); err == nil || err.Error() != "terminal.launch_proof_unavailable" {
		t.Fatalf("expired proof not refused: %v", err)
	}
	state, err := store.Status(intent.ID)
	if err != nil || state.State != terminalactivation.ChildStarted {
		t.Fatal("refused request consumed activation")
	}
}
```

### Source: `internal/service/api.go`

SHA-256: `8624bda97c597d51869eeb08379a43ed8688a95485831d9db5f88c874208a6d3`. Original lines: 1–222.

```go
package service

import (
	"context"
	"encoding/binary"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"os"
	"path/filepath"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
)

const (
	APIVersion   = 1
	MaxFrameSize = 1 << 20
)

type RequestEnvelope struct {
	APIVersion int             `json:"api_version"`
	RequestID  string          `json:"request_id"`
	Method     string          `json:"method"`
	Params     json.RawMessage `json:"params,omitempty"`
}

type ErrorEnvelope struct {
	Code    string `json:"code"`
	Message string `json:"message"`
}

type ResponseEnvelope struct {
	APIVersion int            `json:"api_version"`
	RequestID  string         `json:"request_id"`
	Result     any            `json:"result,omitempty"`
	Error      *ErrorEnvelope `json:"error,omitempty"`
}

type Handler func(context.Context, RequestEnvelope) ResponseEnvelope

type APIServer struct {
	socketPath string
	handler    Handler
	listener   *net.UnixListener
}

func NewAPIServer(runtimeRoot string, handler Handler) *APIServer {
	return &APIServer{socketPath: filepath.Join(runtimeRoot, "service", "zeo.sock"), handler: handler}
}

func (s *APIServer) SocketPath() string { return s.socketPath }

func (s *APIServer) Listen() error {
	if err := os.MkdirAll(filepath.Dir(s.socketPath), 0o700); err != nil {
		return err
	}
	if err := os.Chmod(filepath.Dir(s.socketPath), 0o700); err != nil {
		return err
	}
	// The coordinator fence must already be held, so an existing socket is a
	// stale crash artifact and can be removed safely.
	if err := os.Remove(s.socketPath); err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	address := &net.UnixAddr{Name: s.socketPath, Net: "unix"}
	listener, err := net.ListenUnix("unix", address)
	if err != nil {
		return err
	}
	if err := os.Chmod(s.socketPath, 0o600); err != nil {
		listener.Close()
		return err
	}
	s.listener = listener
	return nil
}

func (s *APIServer) Serve(ctx context.Context) error {
	if s.listener == nil {
		return errors.New("API server is not listening")
	}
	go func() {
		<-ctx.Done()
		s.listener.Close()
	}()
	for {
		conn, err := s.listener.AcceptUnix()
		if err != nil {
			if ctx.Err() != nil || errors.Is(err, net.ErrClosed) {
				return nil
			}
			return err
		}
		go s.serveConn(ctx, conn)
	}
}

func (s *APIServer) Close() error {
	if s.listener == nil {
		return nil
	}
	err := s.listener.Close()
	_ = os.Remove(s.socketPath)
	return err
}

func (s *APIServer) serveConn(ctx context.Context, conn *net.UnixConn) {
	defer conn.Close()
	if err := verifyPeerOwner(conn); err != nil {
		return
	}
	_ = conn.SetDeadline(time.Now().Add(10 * time.Second))
	payload, err := readFrame(conn)
	if err != nil {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, Error: &ErrorEnvelope{Code: "invalid_frame", Message: err.Error()}}))
		return
	}
	var request RequestEnvelope
	if err := json.Unmarshal(payload, &request); err != nil {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, Error: &ErrorEnvelope{Code: "invalid_json", Message: err.Error()}}))
		return
	}
	if request.APIVersion != APIVersion {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "unsupported_version", Message: "unsupported api_version"}}))
		return
	}
	if strings.HasPrefix(request.Method, "terminal.") {
		peer, err := processidentity.Peer(conn)
		if err != nil {
			_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "terminal.peer_unavailable", Message: "kernel peer identity unavailable"}}))
			return
		}
		ctx = context.WithValue(ctx, terminalPeerKey{}, peer)
	}
	if strings.HasPrefix(request.Method, "terminal.") {
		budget := 30 * time.Second
		if request.Method == "terminal.activate" {
			budget = 8 * time.Second
		}
		var cancel context.CancelFunc
		ctx, cancel = context.WithTimeout(ctx, budget)
		defer cancel()
	}
	response := s.handler(ctx, request)
	// Request-read time and handler work must not consume the reply write budget.
	_ = conn.SetWriteDeadline(time.Now().Add(10 * time.Second))
	response.APIVersion = APIVersion
	response.RequestID = request.RequestID
	_ = writeFrame(conn, mustJSON(response))
}

func Call(ctx context.Context, socketPath string, request RequestEnvelope) (ResponseEnvelope, error) {
	dialer := net.Dialer{Timeout: 2 * time.Second}
	raw, err := dialer.DialContext(ctx, "unix", socketPath)
	if err != nil {
		return ResponseEnvelope{}, err
	}
	defer raw.Close()
	conn := raw.(*net.UnixConn)
	if request.Method == "terminal.activate" || request.Method == "terminal.challenge" {
		server, err := processidentity.Peer(conn)
		executable, exeErr := os.Executable()
		if err != nil || exeErr != nil || server.UID != uint32(os.Getuid()) || server.Executable != executable {
			return ResponseEnvelope{}, errors.New("terminal.coordinator_identity_mismatch")
		}
	}
	budget := 10 * time.Second
	if request.Method == "terminal.launch" {
		budget = 40 * time.Second
	}
	deadline := time.Now().Add(budget)
	if parent, ok := ctx.Deadline(); ok && parent.Before(deadline) {
		deadline = parent
	}
	_ = conn.SetDeadline(deadline)
	if err := writeFrame(conn, mustJSON(request)); err != nil {
		return ResponseEnvelope{}, err
	}
	payload, err := readFrame(conn)
	if err != nil {
		return ResponseEnvelope{}, err
	}
	var response ResponseEnvelope
	err = json.Unmarshal(payload, &response)
	return response, err
}

func readFrame(reader io.Reader) ([]byte, error) {
	var length uint32
	if err := binary.Read(reader, binary.BigEndian, &length); err != nil {
		return nil, err
	}
	if length == 0 || length > MaxFrameSize {
		return nil, fmt.Errorf("frame size %d outside 1..%d", length, MaxFrameSize)
	}
	payload := make([]byte, length)
	_, err := io.ReadFull(reader, payload)
	return payload, err
}

func writeFrame(writer io.Writer, payload []byte) error {
	if len(payload) == 0 || len(payload) > MaxFrameSize {
		return fmt.Errorf("frame size %d outside 1..%d", len(payload), MaxFrameSize)
	}
	if err := binary.Write(writer, binary.BigEndian, uint32(len(payload))); err != nil {
		return err
	}
	_, err := writer.Write(payload)
	return err
}

func mustJSON(value any) []byte {
	data, err := json.Marshal(value)
	if err != nil {
		panic(err)
	}
	return data
}
```

### Source: `internal/service/coordinator.go`

SHA-256: `ef1326abf111309cf31d01935a5c79e2c31e3c1b679876446e040e2f315f4ff1`. Original lines: 1–1379.

```go
package service

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"log/slog"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/autonomy"
	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/capabilities"
	"github.com/zeroemployeeorg/zero-employee/internal/contextledger"
	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
	"github.com/zeroemployeeorg/zero-employee/internal/memory"
	"github.com/zeroemployeeorg/zero-employee/internal/providers"
	"github.com/zeroemployeeorg/zero-employee/internal/providers/fake"
	"github.com/zeroemployeeorg/zero-employee/internal/reconcile"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/store"
)

type Coordinator struct {
	RuntimeRoot            string
	Debug                  bool
	Executable             string
	Logger                 *slog.Logger
	RuntimeFactory         func(fake.Mode) providers.IntelligenceRuntime
	LifecycleTick          time.Duration
	ClaudePermissionMode   string
	BuildIdentitySource    buildidentity.Source
	DocumentChangeProvider delivery.DocumentChangeProvider

	store                   *store.Store
	fence                   *Fence
	api                     *APIServer
	lifecycle               *lifecycle.Controller
	rotation                *lifecycle.RotationController
	supervision             *lifecycle.Supervisor
	autonomy                *autonomy.Engine
	autonomyQueue           *reconcile.Queue
	capabilities            *capabilities.Store
	contexts                *contextledger.Store
	memories                *memory.Store
	meetings                *meetings.Store
	claude                  *lifecycle.ClaudeDriver
	codex                   *lifecycle.CodexDriver
	controllerInstanceID    string
	projectionMu            sync.Mutex
	allocationMu            sync.Mutex
	admissionMu             sync.Mutex
	terminalNonceMu         sync.Mutex
	terminalNonces          map[string]string
	terminalProofs          map[string]seatprofile.Verification
	endpointStarter         func(context.Context, lifecycle.ActorEndpoint) error
	afterAdmissionStep      func(string) error
	beforeAdmissionTerminal func(string) error
	afterCodexAllocate      func(lifecycle.CodexAllocationIntent) error
	afterReservationCommit  func()
}

func (c *Coordinator) Run(ctx context.Context) error {
	if c.Logger == nil {
		c.Logger = slog.New(slog.NewJSONHandler(os.Stderr, nil))
	}
	if c.Executable == "" {
		executable, err := os.Executable()
		if err != nil {
			return err
		}
		c.Executable = executable
	}
	if c.RuntimeFactory == nil {
		c.RuntimeFactory = func(mode fake.Mode) providers.IntelligenceRuntime {
			runtime := fake.New(mode)
			runtime.Events = []providers.Event{{Kind: "fake.started", Payload: json.RawMessage(`{"source":"fake"}`)}}
			return runtime
		}
	}
	recordStore, err := store.New(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.store = recordStore
	fence, err := AcquireFence(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.fence = fence
	c.controllerInstanceID = fence.IncarnationID()
	defer fence.Close()
	lifecycleStore, err := lifecycle.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.claude = lifecycle.NewClaudeDriver("claude")
	c.claude.PermissionMode = c.ClaudePermissionMode
	c.codex = lifecycle.NewCodexDriver("codex")
	c.lifecycle = &lifecycle.Controller{Store: lifecycleStore, Drivers: map[lifecycle.Provider]lifecycle.Driver{lifecycle.ProviderClaude: c.claude, lifecycle.ProviderCodex: c.codex}, Bindings: lifecycle.OrganizationBindingVerifier{}, Handovers: lifecycle.GitHandoverVerifier{}, ControllerInstanceID: c.controllerInstanceID}
	c.rotation = &lifecycle.RotationController{Store: lifecycleStore, Control: c.lifecycle, Provisioner: c, Cutover: lifecycle.OrganizationCutover{}, Stopper: c}
	c.supervision = &lifecycle.Supervisor{Store: lifecycleStore, Control: c.lifecycle, Rotation: c.rotation}
	autonomyStore, err := autonomy.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.capabilities = capabilities.NewStore(c.RuntimeRoot)
	c.meetings, err = meetings.NewStore(c.RuntimeRoot, c.capabilities)
	if err != nil {
		return err
	}
	c.contexts, err = contextledger.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.memories, err = memory.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.autonomy = &autonomy.Engine{Store: autonomyStore, Observers: map[string]autonomy.Observer{}, Dispatcher: autonomyDispatcher{lifecycle: c.lifecycle, capabilities: c.capabilities}, Now: func() time.Time { return time.Now().UTC() }}
	c.autonomyQueue, err = reconcile.New(4, time.Second, time.Minute, func(ctx context.Context, key string) error { return c.autonomy.Reconcile(ctx, key) })
	if err != nil {
		return err
	}
	defer c.autonomyQueue.Close()
	if err := c.restoreLifecycleEndpoints(ctx); err != nil {
		return err
	}
	if c.LifecycleTick <= 0 {
		c.LifecycleTick = time.Second
	}
	if err := c.store.CleanupReservations(); err != nil {
		return err
	}
	if err := c.Recover(); err != nil {
		return err
	}
	c.api = NewAPIServer(c.RuntimeRoot, c.handle)
	if err := c.api.Listen(); err != nil {
		return err
	}
	defer c.api.Close()
	defer func() { c.claude.CloseAll(); c.codex.CloseAll(); c.releaseOwnedEndpointRuns() }()
	go c.runLifecycleSupervisor(ctx)
	c.Logger.Info("coordinator ready", "socket", c.api.SocketPath())
	return c.api.Serve(ctx)
}

func (c *Coordinator) Recover() error {
	ids, err := c.store.ExecutionIDs()
	if err != nil {
		return err
	}
	processes := ProcessManager{Executable: c.Executable, Store: c.store}
	for _, id := range ids {
		quarantined, err := c.store.Quarantined(id)
		if err != nil {
			return fmt.Errorf("inspect quarantine for %s: %w", id, err)
		}
		if quarantined {
			continue
		}
		_, requestBytes, err := c.store.LoadRequest(id)
		if err != nil {
			if quarantineErr := c.store.Quarantine(id, "immutable request is corrupt", "request.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load request %s: %w", id, err), fmt.Errorf("quarantine request %s: %w", id, quarantineErr))
			}
			continue
		}
		receiptPath := filepath.Join(c.store.ExecutionDir(id), "receipt.json")
		if _, err := os.Stat(receiptPath); err == nil {
			if _, err := c.store.LoadAndValidateReceipt(id, requestBytes); err != nil {
				if quarantineErr := c.store.Quarantine(id, "existing receipt conflicts with immutable execution", "request.json", "receipt.json"); quarantineErr != nil {
					return errors.Join(fmt.Errorf("validate receipt %s: %w", id, err), fmt.Errorf("quarantine receipt %s: %w", id, quarantineErr))
				}
			}
			// A valid receipt is immutable terminal truth.
			continue
		} else if !errors.Is(err, os.ErrNotExist) {
			return fmt.Errorf("stat receipt for %s: %w", id, err)
		}
		state, err := c.store.CurrentState(id)
		if err != nil {
			if quarantineErr := c.store.Quarantine(id, "state event journal is corrupt", "request.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load events %s: %w", id, err), fmt.Errorf("quarantine events %s: %w", id, quarantineErr))
			}
			continue
		}
		if state == domain.StateQuarantined {
			if quarantineErr := c.store.Quarantine(id, "quarantined journal state was missing its reason record", "request.json"); quarantineErr != nil {
				return fmt.Errorf("restore quarantine reason for %s: %w", id, quarantineErr)
			}
			continue
		}
		if state.Terminal() {
			if quarantineErr := c.store.Quarantine(id, "terminal execution is missing its immutable receipt", "request.json"); quarantineErr != nil {
				return fmt.Errorf("quarantine receiptless terminal execution %s: %w", id, quarantineErr)
			}
			continue
		}
		processIdentity, processErr := c.store.LoadProcess(id)
		reason := "nonterminal execution cannot be resumed by Unit 1"
		if processErr == nil {
			owned, err := processes.ExactOwner(processIdentity)
			if err != nil {
				return err
			}
			if owned {
				if err := processes.TerminateOwned(processIdentity); err != nil {
					return err
				}
				reason += "; provably owned child terminated"
			} else {
				reason += "; child ownership unprovable and process was not signaled"
			}
		} else if !errors.Is(processErr, os.ErrNotExist) {
			if quarantineErr := c.store.Quarantine(id, "persisted process identity is corrupt", "request.json", "process.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load process identity %s: %w", id, processErr), fmt.Errorf("quarantine process identity %s: %w", id, quarantineErr))
			}
			continue
		}
		if err := c.store.Quarantine(id, reason, "request.json", "process.json"); err != nil {
			return err
		}
		if err := c.store.ReplaceState(id, domain.StateQuarantined); err != nil {
			return fmt.Errorf("project quarantined state for %s: %w", id, err)
		}
	}
	_, err = c.repairIndex()
	return err
}

func (c *Coordinator) handle(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
	if strings.HasPrefix(request.Method, "terminal.") {
		return c.handleTerminal(ctx, request)
	}
	switch request.Method {
	case "status":
		identity := c.servingBuildIdentity()
		return ResponseEnvelope{Result: map[string]any{"ready": true, "debug": c.Debug, "runtime_release_sha": identity.Revision, "build_identity_available": identity.Available, "build_identity_modified": identity.Modified}}
	case "repair.index":
		rows, err := c.repairIndex()
		if err != nil {
			return responseError("repair_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"executions": len(rows)}}
	case "lifecycle.endpoint.register":
		var endpoint lifecycle.ActorEndpoint
		if err := json.Unmarshal(request.Params, &endpoint); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.admitAndStartLifecycleEndpoint(ctx, endpoint); err != nil {
			return responseError("endpoint_launch_failed", err)
		}
		return ResponseEnvelope{Result: endpoint}
	case "lifecycle.admission.reserve":
		request, err := lifecycle.DecodeProductionReservationRequest(bytes.NewReader(request.Params))
		if err != nil {
			return responseError("invalid_params", err)
		}
		if request.RuntimeRoot != c.RuntimeRoot {
			return responseError("production_reservation_failed", errors.New("lifecycle.production_reservation_runtime_root_mismatch"))
		}
		receipt, err := c.lifecycle.Store.ReserveProductionAdmission(request, c.servingBuildIdentity())
		if err != nil {
			return responseError("production_reservation_failed", err)
		}
		if c.afterReservationCommit != nil {
			c.afterReservationCommit()
		}
		return ResponseEnvelope{Result: receipt}
	case "lifecycle.codex.allocate":
		intent, err := lifecycle.DecodeCodexAllocationIntent(request.Params)
		if err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.allocateCodexSession(ctx, intent)
		if err != nil {
			return responseError("codex_allocation_failed", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.admission.apply":
		plan, err := lifecycle.DecodeProductionAdmissionPlan(bytes.NewReader(request.Params))
		if err != nil {
			return responseError("invalid_params", err)
		}
		endpoints, err := c.applyProductionAdmission(ctx, plan)
		if err != nil {
			return responseError("production_admission_failed", err)
		}
		return ResponseEnvelope{Result: endpoints}
	case "lifecycle.endpoint.list":
		endpoints, err := c.lifecycle.Store.Endpoints()
		if err != nil {
			return responseError("endpoint_list_failed", err)
		}
		return ResponseEnvelope{Result: endpoints}
	case "lifecycle.roster":
		roster, err := c.lifecycle.Roster()
		if err != nil {
			return responseError("roster_failed", err)
		}
		return ResponseEnvelope{Result: roster}
	case "lifecycle.context.observe":
		var params struct {
			EndpointID string `json:"endpoint_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		observation, err := c.lifecycle.ObserveContext(ctx, params.EndpointID)
		if err != nil {
			return responseError("context_observation_failed", err)
		}
		return ResponseEnvelope{Result: observation}
	case "lifecycle.control.issue":
		var params struct {
			EndpointID   string                `json:"endpoint_id"`
			Kind         lifecycle.CommandKind `json:"kind"`
			AuthorityRef string                `json:"authority_ref"`
			Instruction  string                `json:"instruction"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		endpoint, err := c.lifecycle.Store.Endpoint(params.EndpointID)
		if err != nil {
			return responseError("endpoint_not_found", err)
		}
		command := lifecycle.NewCommand(endpoint, params.Kind, params.AuthorityRef, params.Instruction, time.Now().UTC())
		status, err := c.lifecycle.Issue(command)
		if err != nil {
			return responseError("control_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.control.status":
		var params struct {
			CommandID string `json:"command_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.lifecycle.Status(params.CommandID)
		if err != nil {
			return responseError("control_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.control.list":
		statuses, err := c.lifecycle.List()
		if err != nil {
			return responseError("lifecycle_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "lifecycle.rotation.create":
		var plan lifecycle.RotationPlan
		if err := json.Unmarshal(request.Params, &plan); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.rotation.Create(plan)
		if err != nil {
			return responseError("rotation_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.rotation.status":
		var params struct {
			RotationID string `json:"rotation_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.rotation.Status(params.RotationID)
		if err != nil {
			return responseError("rotation_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.rotation.list":
		statuses, err := c.rotation.List()
		if err != nil {
			return responseError("rotation_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "lifecycle.supervision.create":
		var policy lifecycle.SupervisionPolicy
		if err := json.Unmarshal(request.Params, &policy); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.supervision.Create(policy)
		if err != nil {
			return responseError("supervision_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.supervision.status":
		var params struct {
			PolicyID string `json:"policy_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.supervision.Status(params.PolicyID)
		if err != nil {
			return responseError("supervision_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.supervision.list":
		statuses, err := c.supervision.List()
		if err != nil {
			return responseError("supervision_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "autonomy.loop.create":
		var loop autonomy.OutcomeLoop
		if err := json.Unmarshal(request.Params, &loop); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.autonomy.Store.PutLoop(loop); err != nil {
			return responseError("autonomy_loop_refused", err)
		}
		return ResponseEnvelope{Result: loop}
	case "autonomy.loop.list":
		loops, err := c.autonomy.Store.Loops()
		if err != nil {
			return responseError("autonomy_list_failed", err)
		}
		return ResponseEnvelope{Result: loops}
	case "autonomy.loop.status":
		var params struct {
			LoopID string `json:"loop_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		loop, err := c.autonomy.Store.Loop(params.LoopID)
		if err != nil {
			return responseError("autonomy_loop_not_found", err)
		}
		occurrences, err := c.autonomy.Store.Occurrences(params.LoopID)
		if err != nil {
			return responseError("autonomy_status_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"loop": loop, "occurrences": occurrences}}
	case "autonomy.tick":
		if err := c.autonomy.Tick(ctx); err != nil {
			return responseError("autonomy_tick_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"reconciled": true}}
	case "autonomy.attention.list":
		items, err := c.autonomy.Store.Attention()
		if err != nil {
			return responseError("attention_list_failed", err)
		}
		return ResponseEnvelope{Result: items}
	case "capability.lease.create":
		var lease capabilities.Lease
		if err := json.Unmarshal(request.Params, &lease); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.capabilities.Put(lease); err != nil {
			return responseError("capability_lease_refused", err)
		}
		return ResponseEnvelope{Result: lease}
	case "capability.lease.revoke":
		var params struct {
			LeaseID string `json:"lease_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.capabilities.Revoke(params.LeaseID); err != nil {
			return responseError("capability_revoke_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"revoked": true}}
	case "meeting.artifact.admit":
		var params meetings.AdmitTranscriptRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		artifact, err := c.meetings.AdmitTranscript(params)
		if err != nil {
			return responseError("meeting_artifact_refused", err)
		}
		return ResponseEnvelope{Result: artifact}
	case "meeting.snapshot":
		var params meetings.SnapshotRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		snapshot, err := c.meetings.Snapshot(params)
		if err != nil {
			return responseError("meeting_snapshot_failed", err)
		}
		return ResponseEnvelope{Result: snapshot}
	case "meeting.interpretation.admit":
		var params meetings.MeetingInterpretation
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		interpretation, err := c.meetings.AdmitInterpretation(params)
		if err != nil {
			return responseError("meeting_interpretation_refused", err)
		}
		return ResponseEnvelope{Result: interpretation}
	case "meeting.action.decide":
		var params meetings.DecideActionRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		decision, err := c.meetings.Decide(params)
		if err != nil {
			return responseError("meeting_action_decision_refused", err)
		}
		return ResponseEnvelope{Result: decision}
	case "meeting.capability.authorize":
		var params meetings.InvocationAuthorization
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		authorization, err := c.meetings.AuthorizeInvocation(params)
		if err != nil {
			return responseError("meeting_capability_refused", err)
		}
		return ResponseEnvelope{Result: authorization}
	case "meeting.capability.receipt.admit":
		var params meetings.InvocationReceipt
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.meetings.RecordInvocationReceipt(params); err != nil {
			return responseError("meeting_capability_receipt_refused", err)
		}
		return ResponseEnvelope{Result: params}
	case "meeting.capability.reconcile":
		var params meetings.InvocationReconciliation
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.meetings.ReconcileInvocation(params); err != nil {
			return responseError("meeting_capability_reconciliation_refused", err)
		}
		return ResponseEnvelope{Result: params}
	case "meeting.action.release":
		var params meetings.ReleaseActionRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		packet, receipt, err := c.meetings.ReleaseAction(params)
		if err != nil {
			return responseError("meeting_action_release_refused", err)
		}
		return ResponseEnvelope{Result: map[string]any{"packet": packet, "receipt": receipt}}
	case "meeting.document-change.propose":
		var params meetings.ProposeDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		proposal, err := c.meetings.ProposeDocumentChange(params)
		if err != nil {
			return responseError("meeting_document_change_refused", err)
		}
		return ResponseEnvelope{Result: proposal}
	case "meeting.document-change.get":
		var params meetings.GetDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		material, err := c.meetings.GetDocumentChange(params)
		if err != nil {
			return responseError("meeting_document_change_not_available", err)
		}
		return ResponseEnvelope{Result: material}
	case "meeting.document-change.authorize":
		var params meetings.ReviewDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		result, err := c.meetings.AuthorizeDocumentChangeReview(params)
		if err != nil {
			return responseError("meeting_document_change_authorization_refused", err)
		}
		return ResponseEnvelope{Result: result}
	case "meeting.document-change.submit":
		var params delivery.DocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.submitDocumentChange(ctx, params)
		if err != nil {
			return responseError("meeting_document_change_submission_failed", err)
		}
		return ResponseEnvelope{Result: status}
	case "knowledge.source.append":
		var source contextledger.SourceMessage
		if err := json.Unmarshal(request.Params, &source); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.contexts.AddSource(source); err != nil {
			return responseError("context_source_refused", err)
		}
		return ResponseEnvelope{Result: source}
	case "knowledge.summary.admit":
		var summary contextledger.Summary
		if err := json.Unmarshal(request.Params, &summary); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.contexts.AdmitSummary(summary); err != nil {
			return responseError("context_summary_refused", err)
		}
		return ResponseEnvelope{Result: summary}
	case "knowledge.context.manifest":
		var params struct {
			OrganizationID string `json:"organization_id"`
			ProjectID      string `json:"project_id"`
			SessionID      string `json:"session_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		manifest, err := c.contexts.Manifest(params.OrganizationID, params.ProjectID, params.SessionID)
		if err != nil {
			return responseError("context_manifest_failed", err)
		}
		return ResponseEnvelope{Result: manifest}
	case "knowledge.memory.put":
		var item memory.Item
		if err := json.Unmarshal(request.Params, &item); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.memories.Put(item); err != nil {
			return responseError("memory_put_refused", err)
		}
		return ResponseEnvelope{Result: item}
	case "knowledge.memory.search":
		var params struct {
			OrganizationID string `json:"organization_id"`
			ProjectID      string `json:"project_id"`
			AccessScope    string `json:"access_scope"`
			Query          string `json:"query"`
			Limit          int    `json:"limit"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		items, err := c.memories.Items(params.OrganizationID, params.ProjectID, params.AccessScope)
		if err != nil {
			return responseError("memory_load_failed", err)
		}
		index := memory.Index{Items: items}
		result, err := index.Search(ctx, params.OrganizationID, params.ProjectID, params.AccessScope, params.Query, params.Limit)
		if err != nil {
			return responseError("memory_search_failed", err)
		}
		return ResponseEnvelope{Result: result}
	case "debug.seed":
		if !c.Debug {
			return responseError("debug_disabled", errors.New("coordinator was not started with --debug"))
		}
		var params struct {
			State      domain.ExecutionState `json:"state"`
			SpawnChild bool                  `json:"spawn_child"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		id, err := c.seed(params.State, params.SpawnChild)
		if err != nil {
			return responseError("seed_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"execution_id": id}}
	case "debug.execute":
		if !c.Debug {
			return responseError("debug_disabled", errors.New("coordinator was not started with --debug"))
		}
		var params struct {
			Mode fake.Mode `json:"mode"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		id, err := c.execute(ctx, params.Mode)
		if err != nil {
			return responseError("execute_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"execution_id": id}}
	default:
		return responseError("method_not_found", fmt.Errorf("unknown method %q", request.Method))
	}
}

func (c *Coordinator) servingBuildIdentity() buildidentity.Identity {
	source := c.BuildIdentitySource
	if source == nil {
		source = buildidentity.ExecutableSource{}
	}
	return source.Current()
}

func (c *Coordinator) startLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	run, err := c.lifecycle.Store.ClaimEndpointRun(endpoint, c.controllerInstanceID)
	if err != nil {
		return err
	}
	endpoint.ControllerInstanceID = run.ControllerInstanceID
	endpoint.ProcessIncarnation = run.ProcessIncarnation
	var startErr error
	if c.endpointStarter != nil {
		startErr = c.endpointStarter(ctx, endpoint)
	} else {
		switch endpoint.Provider {
		case lifecycle.ProviderClaude:
			startErr = c.claude.Start(ctx, endpoint)
		case lifecycle.ProviderCodex:
			startErr = c.codex.Start(ctx, endpoint)
		default:
			startErr = errors.New("lifecycle provider unsupported")
		}
	}
	if startErr != nil {
		_ = c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
	}
	return startErr
}

func (c *Coordinator) applyProductionAdmission(ctx context.Context, plan lifecycle.ProductionAdmissionPlan) ([]lifecycle.ActorEndpoint, error) {
	c.admissionMu.Lock()
	defer c.admissionMu.Unlock()
	if c.lifecycle == nil || c.lifecycle.Store == nil || c.lifecycle.Bindings == nil {
		return nil, errors.New("lifecycle.production_admission_unavailable")
	}
	serving := c.servingBuildIdentity()
	if err := serving.Validate(); err != nil {
		return nil, fmt.Errorf("lifecycle.production_admission_serving_build_invalid: %w", err)
	}
	if plan.RuntimeReleaseSHA != serving.Revision {
		return nil, errors.New("lifecycle.production_admission_runtime_release_mismatch")
	}
	if plan.RuntimeRoot != c.RuntimeRoot {
		return nil, errors.New("lifecycle.production_admission_runtime_root_mismatch")
	}
	if plan.ClaudePermissionMode != c.ClaudePermissionMode {
		return nil, errors.New("lifecycle.production_admission_claude_permission_mismatch")
	}
	if err := plan.VerifyReservation(); err != nil {
		return nil, err
	}
	if err := plan.VerifyCodexAllocation(); err != nil {
		return nil, err
	}
	endpoints, err := plan.ActorEndpoints(time.Now().UTC())
	if err != nil {
		return nil, err
	}
	recorded, err := c.lifecycle.Store.ProductionAdmissionRecorded(plan)
	if err != nil {
		return nil, err
	}
	storedEndpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return nil, err
	}
	for _, expected := range endpoints {
		if err := c.lifecycle.Bindings.VerifyBinding(expected); err != nil {
			return nil, err
		}
		for _, stored := range storedEndpoints {
			if stored.OrganizationID == expected.OrganizationID && stored.ProjectID == expected.ProjectID && stored.Seat == expected.Seat && stored.State == lifecycle.EndpointActive && stored.EndpointID != expected.EndpointID {
				return nil, errors.New("lifecycle.production_admission_active_endpoint_conflict")
			}
			if stored.EndpointID != expected.EndpointID {
				continue
			}
			if !recorded {
				return nil, errors.New("lifecycle.production_admission_preexisting_endpoint")
			}
			if !sameProductionEndpointIdentity(stored, expected) {
				return nil, lifecycle.ErrIdentityConflict
			}
			if run, runErr := c.lifecycle.Store.LatestEndpointRun(expected.EndpointID); runErr == nil && (run.EndpointID != expected.EndpointID || run.ControllerID != expected.ControllerID || run.ProviderSessionID != expected.ProviderSessionID) {
				return nil, errors.New("lifecycle.production_admission_run_identity_mismatch")
			}
		}
	}
	if err := c.lifecycle.Store.RecordProductionAdmission(plan); err != nil {
		return nil, err
	}
	if err := c.lifecycle.Store.AppendProductionAdmissionEvent(lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: plan.AdmissionID, State: lifecycle.ProductionAdmissionIntentRecorded, OccurredAt: time.Now().UTC()}); err != nil {
		return nil, err
	}
	result := make([]lifecycle.ActorEndpoint, 0, len(endpoints))
	for _, expected := range endpoints {
		stored, storedErr := c.lifecycle.Store.Endpoint(expected.EndpointID)
		if errors.Is(storedErr, os.ErrNotExist) {
			if err := c.admitAndStartProductionLifecycleEndpoint(ctx, expected); err != nil {
				return nil, err
			}
			if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, expected)); err != nil {
				return nil, err
			}
			if c.afterAdmissionStep != nil {
				if err := c.afterAdmissionStep(expected.Seat); err != nil {
					return nil, err
				}
			}
			result = append(result, expected)
			continue
		}
		if storedErr != nil {
			return nil, storedErr
		}
		if run, runErr := c.lifecycle.Store.LatestEndpointRun(stored.EndpointID); runErr == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID && run.ControllerID == stored.ControllerID && run.ProviderSessionID == stored.ProviderSessionID {
			if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, stored)); err != nil {
				return nil, err
			}
			result = append(result, stored)
			continue
		}
		if stored.State != lifecycle.EndpointActive && stored.State != lifecycle.EndpointDisconnected && stored.State != lifecycle.EndpointProvisional {
			return nil, errors.New("lifecycle.production_admission_endpoint_not_restartable")
		}
		if err := c.startLifecycleEndpoint(ctx, stored); err != nil {
			return nil, err
		}
		if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, stored)); err != nil {
			return nil, err
		}
		if c.afterAdmissionStep != nil {
			if err := c.afterAdmissionStep(stored.Seat); err != nil {
				return nil, err
			}
		}
		result = append(result, stored)
	}
	for i := range result {
		from := result[i].State
		if from == lifecycle.EndpointProvisional || from == lifecycle.EndpointDisconnected {
			if err := c.lifecycle.Store.TransitionEndpoint(result[i].EndpointID, from, lifecycle.EndpointActive, "reviewed production triad fully started"); err != nil {
				return nil, err
			}
			result[i].State = lifecycle.EndpointActive
		}
	}
	if c.beforeAdmissionTerminal != nil {
		if err := c.beforeAdmissionTerminal(plan.AdmissionID); err != nil {
			return nil, err
		}
	}
	if err := c.lifecycle.Store.AppendProductionAdmissionEvent(lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: plan.AdmissionID, State: lifecycle.ProductionAdmissionTriadActivated, OccurredAt: time.Now().UTC()}); err != nil {
		return nil, err
	}
	return result, nil
}

func productionAdmissionStartedEvent(admissionID string, endpoint lifecycle.ActorEndpoint) lifecycle.ProductionAdmissionEvent {
	return lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: admissionID, State: lifecycle.ProductionAdmissionProviderStarted, Seat: endpoint.Seat, BindingID: endpoint.BindingID, EndpointID: endpoint.EndpointID, ControllerID: endpoint.ControllerID, ProviderSessionID: endpoint.ProviderSessionID, OccurredAt: time.Now().UTC()}
}

func sameProductionEndpointIdentity(stored, expected lifecycle.ActorEndpoint) bool {
	return stored.SchemaVersion == expected.SchemaVersion && stored.AdmissionID == expected.AdmissionID && stored.EndpointID == expected.EndpointID && stored.OrganizationID == expected.OrganizationID && stored.ProjectID == expected.ProjectID && stored.Seat == expected.Seat && stored.BindingID == expected.BindingID && stored.LeaseEpoch == expected.LeaseEpoch && stored.RuntimeID == expected.RuntimeID && stored.BindingRoot == expected.BindingRoot && strings.Join(stored.DeclaredSeats, ",") == strings.Join(expected.DeclaredSeats, ",") && stored.CapsuleID == expected.CapsuleID && stored.CapsuleRef == expected.CapsuleRef && stored.CapsuleSHA256 == expected.CapsuleSHA256 && stored.ExternalSubjectID == expected.ExternalSubjectID && stored.ExternalSubject == expected.ExternalSubject && stored.Provider == expected.Provider && stored.ProviderSessionID == expected.ProviderSessionID && stored.Mode == expected.Mode && stored.ControllerID == expected.ControllerID && stored.Generation == expected.Generation && stored.Worktree == expected.Worktree && stored.Agent == expected.Agent && stored.Capabilities == expected.Capabilities
}

func (c *Coordinator) allocateCodexSession(ctx context.Context, intent lifecycle.CodexAllocationIntent) (lifecycle.CodexAllocationStatus, error) {
	c.allocationMu.Lock()
	defer c.allocationMu.Unlock()
	if c.lifecycle == nil || c.lifecycle.Store == nil || c.codex == nil {
		return lifecycle.CodexAllocationStatus{}, errors.New("lifecycle.codex_allocator_unavailable")
	}
	status, err := c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
	if err == nil {
		if status.Intent != intent {
			return status, lifecycle.ErrIdentityConflict
		}
		if status.Terminal == nil {
			if holdErr := c.lifecycle.Store.HoldCodexAllocation(intent.AllocationID, "prior thread/start outcome is unresolved; blind retry refused", time.Now().UTC()); holdErr != nil {
				return status, holdErr
			}
			return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
		}
		return status, nil
	}
	if !errors.Is(err, os.ErrNotExist) {
		return lifecycle.CodexAllocationStatus{}, err
	}
	if _, err := c.lifecycle.Store.BeginCodexAllocation(intent); err != nil {
		return lifecycle.CodexAllocationStatus{}, err
	}
	providerSessionID, allocationErr := c.codex.Allocate(ctx, intent)
	if allocationErr != nil {
		reason := "provider refused fresh Codex thread allocation before a session id was observed"
		terminal := c.lifecycle.Store.RefuseCodexAllocation
		if lifecycle.IsCodexAllocationAmbiguous(allocationErr) {
			reason = "thread/start outcome is uncertain; blind retry refused and no binding or endpoint may be recorded"
			terminal = c.lifecycle.Store.HoldCodexAllocation
		}
		if err := terminal(intent.AllocationID, reason, time.Now().UTC()); err != nil {
			return lifecycle.CodexAllocationStatus{}, errors.Join(allocationErr, err)
		}
		return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
	}
	if c.afterCodexAllocate != nil {
		if err := c.afterCodexAllocate(intent); err != nil {
			return lifecycle.CodexAllocationStatus{}, err
		}
	}
	if err := c.lifecycle.Store.CompleteCodexAllocation(intent.AllocationID, providerSessionID, time.Now().UTC()); err != nil {
		return lifecycle.CodexAllocationStatus{}, err
	}
	return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
}

func (c *Coordinator) closeLifecycleEndpoint(endpoint lifecycle.ActorEndpoint) error {
	run, runErr := c.lifecycle.Store.LatestEndpointRun(endpoint.EndpointID)
	if runErr == nil {
		endpoint.ControllerInstanceID = run.ControllerInstanceID
		endpoint.ProcessIncarnation = run.ProcessIncarnation
	}
	var err error
	switch endpoint.Provider {
	case lifecycle.ProviderClaude:
		err = c.claude.Close(endpoint.EndpointID)
	case lifecycle.ProviderCodex:
		err = c.codex.Close(endpoint.EndpointID)
	}
	if err != nil {
		return err
	}
	if runErr == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID {
		return c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
	}
	return nil
}

func (c *Coordinator) Provision(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	if endpoint.State != lifecycle.EndpointProvisional {
		return errors.New("lifecycle successor must be provisional")
	}
	return c.admitAndStartLifecycleEndpoint(ctx, endpoint)
}

func (c *Coordinator) Stop(_ context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.closeLifecycleEndpoint(endpoint)
}

func (c *Coordinator) admitAndStartLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.admitAndStartLifecycleEndpointWithRegistration(ctx, endpoint, false)
}

func (c *Coordinator) admitAndStartProductionLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.admitAndStartLifecycleEndpointWithRegistration(ctx, endpoint, true)
}

func (c *Coordinator) admitAndStartLifecycleEndpointWithRegistration(ctx context.Context, endpoint lifecycle.ActorEndpoint, production bool) error {
	prior, priorErr := c.lifecycle.Store.Endpoint(endpoint.EndpointID)
	var registerErr error
	if production {
		registerErr = c.lifecycle.RegisterProductionEndpoint(endpoint)
	} else {
		registerErr = c.lifecycle.RegisterEndpoint(endpoint)
	}
	if registerErr != nil {
		return registerErr
	}
	if err := c.startLifecycleEndpoint(ctx, endpoint); err != nil {
		if endpoint.State == lifecycle.EndpointActive {
			_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "managed provider failed to start")
		} else {
			_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider failed to start")
		}
		return err
	}
	if priorErr == nil && prior.State == lifecycle.EndpointDisconnected {
		if err := c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointDisconnected, lifecycle.EndpointActive, "managed provider reconnected"); err != nil {
			_ = c.closeLifecycleEndpoint(endpoint)
			return err
		}
	}
	return nil
}

func (c *Coordinator) restoreLifecycleEndpoints(ctx context.Context) error {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return err
	}
	for _, endpoint := range endpoints {
		if (endpoint.State != lifecycle.EndpointActive && endpoint.State != lifecycle.EndpointProvisional) || endpoint.OwnershipExpiresAt.Before(time.Now().UTC()) {
			continue
		}
		if required, requirementErr := c.lifecycle.Store.ProductionAdmissionRequired(endpoint); requirementErr != nil {
			return requirementErr
		} else if required {
			if err := c.lifecycle.Store.VerifyProductionEndpointAdmission(endpoint, true); err != nil {
				if c.Logger != nil {
					c.Logger.Error("production admission endpoint restore refused", "endpoint_id", endpoint.EndpointID, "error", err)
				}
				continue
			}
		}
		if endpoint.State == lifecycle.EndpointActive {
			if err := c.lifecycle.Bindings.VerifyBinding(endpoint); err != nil {
				c.Logger.Error("lifecycle endpoint binding restore refused", "endpoint_id", endpoint.EndpointID, "error", err)
				_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "binding verification failed before provider restore")
				continue
			}
		}
		switch endpoint.Provider {
		case lifecycle.ProviderClaude:
			hasConversation, evidenceErr := c.lifecycleEndpointHasInjection(endpoint.EndpointID)
			if evidenceErr != nil {
				return evidenceErr
			}
			var restoreErr error
			if hasConversation {
				restoreErr = c.claude.Restore(ctx, endpoint)
			} else {
				// Claude does not persist a --session-id until the first turn.
				// Starting a zero-injection endpoint is safe; attempting --resume
				// would create a decorative process that fails on first control.
				restoreErr = c.claude.Start(ctx, endpoint)
			}
			if restoreErr != nil {
				c.Logger.Error("restore Claude lifecycle endpoint failed", "endpoint_id", endpoint.EndpointID, "error", restoreErr)
				if endpoint.State == lifecycle.EndpointActive {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "provider restore failed")
				} else {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider restore failed")
				}
				continue
			}
		case lifecycle.ProviderCodex:
			if err := c.codex.Start(ctx, endpoint); err != nil {
				c.Logger.Error("restore Codex lifecycle endpoint failed", "endpoint_id", endpoint.EndpointID, "error", err)
				if endpoint.State == lifecycle.EndpointActive {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "provider restore failed")
				} else {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider restore failed")
				}
				continue
			}
		}
	}
	return nil
}

func (c *Coordinator) lifecycleEndpointHasInjection(endpointID string) (bool, error) {
	commands, err := c.lifecycle.List()
	if err != nil {
		return false, err
	}
	for _, command := range commands {
		if command.Command.EndpointID == endpointID && len(command.Injections) > 0 {
			return true, nil
		}
	}
	return false, nil
}

func (c *Coordinator) runLifecycleSupervisor(ctx context.Context) {
	ticker := time.NewTicker(c.LifecycleTick)
	defer ticker.Stop()
	for {
		select {
		case <-ctx.Done():
			return
		case <-ticker.C:
			if err := c.renewOwnedLifecycleEndpoints(time.Now().UTC()); err != nil && c.Logger != nil {
				c.Logger.Error("endpoint ownership renewal failed", "error", err)
			}
			if err := c.lifecycle.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("lifecycle reconciliation failed", "error", err)
			}
			if err := c.rotation.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("rotation reconciliation failed", "error", err)
			}
			if err := c.supervision.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("standing supervision reconciliation failed", "error", err)
			}
			loops, loopErr := c.autonomy.Store.Loops()
			if loopErr != nil && c.Logger != nil {
				c.Logger.Error("outcome-loop census failed", "error", loopErr)
			}
			for _, loop := range loops {
				if loop.Enabled {
					_ = c.autonomyQueue.Add(loop.LoopID)
				}
			}
			c.reconcileOutcomeReceipts()
		}
	}
}

func (c *Coordinator) renewOwnedLifecycleEndpoints(now time.Time) error {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return err
	}
	var failures []error
	for _, endpoint := range endpoints {
		if endpoint.State != lifecycle.EndpointActive || endpoint.OwnershipExpiresAt.Sub(now) > lifecycle.EndpointRenewalLeadTime {
			continue
		}
		request := lifecycle.EndpointOwnershipRenewalRequest{SchemaVersion: lifecycle.SchemaVersion, RenewalID: domain.MustNewID("renewal"), EndpointID: endpoint.EndpointID, ControllerID: endpoint.ControllerID, BindingID: endpoint.BindingID, LeaseEpoch: endpoint.LeaseEpoch, Generation: endpoint.Generation, TTLSeconds: int64(lifecycle.DefaultEndpointOwnershipTTL / time.Second), RequestedAt: now}
		if _, err := c.lifecycle.RenewEndpointOwnership(request); err != nil {
			failures = append(failures, fmt.Errorf("%s: %w", endpoint.EndpointID, err))
		}
	}
	return errors.Join(failures...)
}

type autonomyDispatcher struct {
	lifecycle    *lifecycle.Controller
	capabilities *capabilities.Store
}

func (d autonomyDispatcher) Dispatch(_ context.Context, loop autonomy.OutcomeLoop, occurrence autonomy.Occurrence) (string, error) {
	if !loop.Isolation.ReadyAt(time.Now().UTC()) {
		return "", errors.New("autonomy.isolation_not_enforced")
	}
	if err := d.capabilities.Authorize(loop.CapabilityLeaseID, loop.OrganizationID, loop.ProjectID, loop.LoopID, loop.RequiredOperation, loop.RequiredResource); err != nil {
		return "", err
	}
	endpoint, err := d.lifecycle.Store.Endpoint(loop.ExecutorEndpointID)
	if err != nil {
		return "", err
	}
	command := lifecycle.NewCommand(endpoint, lifecycle.CommandOutcomeOccurrence, loop.AuthorityRef, loop.Instruction+"\nOccurrence: "+occurrence.OccurrenceID+"\nIdempotency key: "+occurrence.IdempotencyKey, time.Now().UTC())
	command.CausationRef = occurrence.OccurrenceID
	status, err := d.lifecycle.Issue(command)
	if err != nil {
		return "", err
	}
	return status.Command.CommandID, nil
}

func (c *Coordinator) reconcileOutcomeReceipts() {
	loops, err := c.autonomy.Store.Loops()
	if err != nil {
		return
	}
	for _, loop := range loops {
		occurrences, _ := c.autonomy.Store.Occurrences(loop.LoopID)
		for _, occurrence := range occurrences {
			if occurrence.State != autonomy.OccurrenceDispatched || occurrence.CommandID == "" {
				continue
			}
			status, err := c.lifecycle.Status(occurrence.CommandID)
			if err != nil {
				continue
			}
			if status.State == lifecycle.StateCompleted {
				_ = c.autonomy.Complete(occurrence.OccurrenceID, true, "binding-fenced receipt admitted")
			}
			if status.State == lifecycle.StateHeld || status.State == lifecycle.StateRefused || status.State == lifecycle.StateExpired {
				_ = c.autonomy.Complete(occurrence.OccurrenceID, false, string(status.State))
			}
		}
	}
}

func (c *Coordinator) releaseOwnedEndpointRuns() {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return
	}
	for _, endpoint := range endpoints {
		run, err := c.lifecycle.Store.LatestEndpointRun(endpoint.EndpointID)
		if err == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID {
			_ = c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
		}
	}
}

func responseError(code string, err error) ResponseEnvelope {
	return ResponseEnvelope{Error: &ErrorEnvelope{Code: code, Message: err.Error()}}
}

func (c *Coordinator) seed(target domain.ExecutionState, spawn bool) (domain.ExecutionID, error) {
	executionID := domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix))
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    executionID,
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
	}
	if _, err := c.store.CreateRequest(request); err != nil {
		return "", err
	}
	path, err := statePath(target)
	if err != nil {
		return "", err
	}
	var previous domain.ExecutionState
	for _, next := range path {
		if previous != "" {
			if err := domain.ValidateTransition(previous, next); err != nil {
				return "", err
			}
		}
		if err := c.store.AppendEvent(domain.ExecutionEvent{SchemaVersion: 1, ExecutionID: executionID, From: previous, To: next, Reason: "debug fault-injection seed"}); err != nil {
			return "", err
		}
		previous = next
	}
	if err := c.store.ReplaceState(executionID, target); err != nil {
		return "", err
	}
	if spawn {
		if target != domain.StateRunning {
			return "", errors.New("synthetic child may only be spawned for RUNNING")
		}
		manager := ProcessManager{Executable: c.Executable, Store: c.store}
		if _, err := manager.StartSynthetic(executionID); err != nil {
			return "", err
		}
	}
	_, err = c.repairIndex()
	return executionID, err
}

func (c *Coordinator) execute(ctx context.Context, mode fake.Mode) (domain.ExecutionID, error) {
	switch mode {
	case fake.Complete, fake.Fail, fake.Block:
	default:
		return "", fmt.Errorf("unsupported fake runtime mode %q", mode)
	}
	executionID := domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix))
	payload, _ := json.Marshal(map[string]any{"runtime": "fake", "mode": mode})
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    executionID,
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
		Payload:        payload,
	}
	requestBytes, err := c.store.CreateRequest(request)
	if err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, "", domain.StateQueued, "debug execution created"); err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, domain.StateQueued, domain.StateAdmitted, "debug execution admitted"); err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, domain.StateAdmitted, domain.StatePreparing, "fake runtime preparing"); err != nil {
		return "", err
	}
	runtime := c.RuntimeFactory(mode)
	if _, err := runtime.Probe(ctx); err != nil {
		if finishErr := c.finishExecution(executionID, requestBytes, domain.StatePreparing, domain.StateFailed, "runtime probe failed: "+err.Error()); finishErr != nil {
			return "", errors.Join(err, finishErr)
		}
		return executionID, nil
	}
	handle, err := runtime.Start(ctx, providers.TurnRequest{
		ExecutionID: executionID,
		TurnID:      request.TurnID,
		Input:       payload,
	}, func(event providers.Event) error {
		data, err := json.Marshal(event)
		if err != nil {
			return err
		}
		return c.store.AppendRuntimeEvent(executionID, data)
	})
	if err != nil {
		if finishErr := c.finishExecution(executionID, requestBytes, domain.StatePreparing, domain.StateFailed, "runtime start failed: "+err.Error()); finishErr != nil {
			return "", errors.Join(err, finishErr)
		}
		return executionID, nil
	}
	if err := c.appendTransition(executionID, domain.StatePreparing, domain.StateRunning, "fake runtime started"); err != nil {
		return "", err
	}
	go func() {
		result, waitErr := runtime.Wait(ctx, handle)
		if ctx.Err() != nil {
			return
		}
		if waitErr != nil {
			if err := c.finishExecution(executionID, requestBytes, domain.StateRunning, domain.StateFailed, "runtime failed: "+waitErr.Error()); err != nil {
				c.Logger.Error("finish failed debug execution", "execution_id", executionID, "error", err)
			}
			return
		}
		if !result.Completed {
			if err := c.finishExecution(executionID, requestBytes, domain.StateRunning, domain.StateFailed, "runtime ended without completion"); err != nil {
				c.Logger.Error("finish incomplete debug execution", "execution_id", executionID, "error", err)
			}
			return
		}
		if err := c.appendTransition(executionID, domain.StateRunning, domain.StateVerifying, "fake result entered verification"); err != nil {
			c.Logger.Error("verify debug execution", "execution_id", executionID, "error", err)
			return
		}
		if err := c.finishExecution(executionID, requestBytes, domain.StateVerifying, domain.StateSucceeded, "fake runtime completed"); err != nil {
			c.Logger.Error("finish completed debug execution", "execution_id", executionID, "error", err)
		}
	}()
	return executionID, nil
}

func (c *Coordinator) appendTransition(id domain.ExecutionID, from, to domain.ExecutionState, reason string) error {
	if err := c.store.AppendEvent(domain.ExecutionEvent{
		SchemaVersion: 1,
		ExecutionID:   id,
		From:          from,
		To:            to,
		Reason:        reason,
	}); err != nil {
		return err
	}
	return c.store.ReplaceState(id, to)
}

func (c *Coordinator) finishExecution(
	id domain.ExecutionID,
	requestBytes []byte,
	from domain.ExecutionState,
	to domain.ExecutionState,
	reason string,
) error {
	c.projectionMu.Lock()
	defer c.projectionMu.Unlock()
	if err := c.appendTransition(id, from, to, reason); err != nil {
		return err
	}
	receipt := domain.ExecutionReceipt{
		SchemaVersion: 1,
		ReceiptID:     domain.ReceiptID(domain.MustNewID(domain.ReceiptPrefix)),
		ExecutionID:   id,
		RequestDigest: domain.Digest(requestBytes),
		State:         to,
		CompletedAt:   time.Now().UTC(),
		Reason:        reason,
	}
	if _, err := c.store.CreateReceipt(receipt, requestBytes); err != nil {
		return err
	}
	_, err := c.store.RepairIndex()
	return err
}

func (c *Coordinator) repairIndex() ([]store.IndexRow, error) {
	c.projectionMu.Lock()
	defer c.projectionMu.Unlock()
	return c.store.RepairIndex()
}

func statePath(target domain.ExecutionState) ([]domain.ExecutionState, error) {
	base := []domain.ExecutionState{domain.StateQueued}
	switch target {
	case domain.StateQueued:
		return base, nil
	case domain.StateAdmitted:
		return append(base, domain.StateAdmitted), nil
	case domain.StatePreparing:
		return append(base, domain.StateAdmitted, domain.StatePreparing), nil
	case domain.StateRunning:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning), nil
	case domain.StateWaitingApproval:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateWaitingApproval), nil
	case domain.StateVerifying:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateVerifying), nil
	case domain.StateCancelling:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateCancelling), nil
	default:
		return nil, fmt.Errorf("debug seed does not support state %s", target)
	}
}
```

### Source: `internal/service/fence.go`

SHA-256: `12cd2530b5cc4216cf22a63aad479e17568fed17dc08db9089516cf6059c7837`. Original lines: 1–89.

```go
package service

import (
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"time"

	"golang.org/x/sys/unix"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
)

var ErrCoordinatorOwned = errors.New("runtime root already has a coordinator owner")

type Fence struct {
	file    *os.File
	path    string
	leaseID domain.LeaseID
}

type leaseRecord struct {
	SchemaVersion int            `json:"schema_version"`
	LeaseID       domain.LeaseID `json:"lease_id"`
	PID           int            `json:"pid"`
	AcquiredAt    time.Time      `json:"acquired_at"`
}

func AcquireFence(runtimeRoot string) (*Fence, error) {
	dir := filepath.Join(runtimeRoot, "service")
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return nil, err
	}
	path := filepath.Join(dir, "coordinator.lock")
	file, err := os.OpenFile(path, os.O_CREATE|os.O_RDWR, 0o600)
	if err != nil {
		return nil, err
	}
	if err := unix.Flock(int(file.Fd()), unix.LOCK_EX|unix.LOCK_NB); err != nil {
		file.Close()
		if errors.Is(err, unix.EWOULDBLOCK) {
			return nil, ErrCoordinatorOwned
		}
		return nil, err
	}
	record := leaseRecord{
		SchemaVersion: 1,
		LeaseID:       domain.LeaseID(domain.MustNewID(domain.LeasePrefix)),
		PID:           os.Getpid(),
		AcquiredAt:    time.Now().UTC(),
	}
	data, _ := json.MarshalIndent(record, "", "  ")
	if err := file.Truncate(0); err != nil {
		file.Close()
		return nil, err
	}
	if _, err := file.Seek(0, 0); err != nil {
		file.Close()
		return nil, err
	}
	if _, err := file.Write(append(data, '\n')); err != nil {
		file.Close()
		return nil, err
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return nil, fmt.Errorf("sync coordinator lease: %w", err)
	}
	return &Fence{file: file, path: path, leaseID: record.LeaseID}, nil
}

func (f *Fence) IncarnationID() string {
	if f == nil {
		return ""
	}
	return string(f.leaseID)
}

func (f *Fence) Close() error {
	if f == nil || f.file == nil {
		return nil
	}
	if err := unix.Flock(int(f.file.Fd()), unix.LOCK_UN); err != nil {
		return err
	}
	return f.file.Close()
}
```

### Source: `internal/service/peer_darwin.go`

SHA-256: `f678a403e69826f6951451a0a97f9c4a55eec7c7d9912a016736b1dc64c33cde`. Original lines: 1–32.

```go
//go:build darwin

package service

import (
	"fmt"
	"net"
	"os"

	"golang.org/x/sys/unix"
)

func verifyPeerOwner(conn *net.UnixConn) error {
	raw, err := conn.SyscallConn()
	if err != nil {
		return err
	}
	var credential *unix.Xucred
	var socketErr error
	if err := raw.Control(func(fd uintptr) {
		credential, socketErr = unix.GetsockoptXucred(int(fd), unix.SOL_LOCAL, unix.LOCAL_PEERCRED)
	}); err != nil {
		return err
	}
	if socketErr != nil {
		return socketErr
	}
	if credential.Uid != uint32(os.Geteuid()) {
		return fmt.Errorf("peer uid %d does not match coordinator uid", credential.Uid)
	}
	return nil
}
```

### Source: `internal/service/peer_linux.go`

SHA-256: `24798ead67ff0693ead0838bb9be94e59205e5210cff5fac5b275dab15a6a618`. Original lines: 1–32.

```go
//go:build linux

package service

import (
	"fmt"
	"net"
	"os"

	"golang.org/x/sys/unix"
)

func verifyPeerOwner(conn *net.UnixConn) error {
	raw, err := conn.SyscallConn()
	if err != nil {
		return err
	}
	var credential *unix.Ucred
	var socketErr error
	if err := raw.Control(func(fd uintptr) {
		credential, socketErr = unix.GetsockoptUcred(int(fd), unix.SOL_SOCKET, unix.SO_PEERCRED)
	}); err != nil {
		return err
	}
	if socketErr != nil {
		return socketErr
	}
	if credential.Uid != uint32(os.Geteuid()) {
		return fmt.Errorf("peer uid %d does not match coordinator uid", credential.Uid)
	}
	return nil
}
```

### Source: `internal/service/peer_other.go`

SHA-256: `2d0955f45e2777ee67b2441f60fce56a42c538553b264baabd416d0c94f74ded`. Original lines: 1–9.

```go
//go:build !darwin && !linux

package service

import "net"

func verifyPeerOwner(*net.UnixConn) error {
	return nil
}
```

### Source: `internal/service/recovery_test.go`

SHA-256: `f88b862e78d1fe521d17275fcfcfc38a089e0c38643aaa033bc582906f8a4c6b`. Original lines: 1–650.

```go
package service

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"log/slog"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"strings"
	"sync"
	"syscall"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/providers"
	"github.com/zeroemployeeorg/zero-employee/internal/providers/fake"
	"github.com/zeroemployeeorg/zero-employee/internal/store"
)

var (
	buildOnce sync.Once
	zeoBinary string
	buildErr  error
)

type gatedRuntime struct {
	gate <-chan struct{}
}

func (r gatedRuntime) Probe(context.Context) (providers.Capabilities, error) {
	return providers.Capabilities{Runtime: "gated-fake", RuntimeVersion: "1", Streaming: true}, nil
}

func (r gatedRuntime) Start(_ context.Context, request providers.TurnRequest, emit providers.EventSink) (providers.TurnHandle, error) {
	if err := emit(providers.Event{Kind: "gated.started"}); err != nil {
		return providers.TurnHandle{}, err
	}
	return providers.TurnHandle{
		RuntimeID: domain.RuntimeID(domain.MustNewID(domain.RuntimePrefix)),
		TurnID:    request.TurnID,
	}, nil
}

func (r gatedRuntime) Resume(context.Context, providers.ResumeRequest, providers.EventSink) (providers.TurnHandle, error) {
	return providers.TurnHandle{}, errors.New("resume unsupported")
}

func (r gatedRuntime) Cancel(context.Context, providers.TurnHandle) error { return nil }

func (r gatedRuntime) Wait(ctx context.Context, _ providers.TurnHandle) (providers.TurnResult, error) {
	select {
	case <-r.gate:
		return providers.TurnResult{Completed: true}, nil
	case <-ctx.Done():
		return providers.TurnResult{}, ctx.Err()
	}
}

func testBinary(t *testing.T) string {
	t.Helper()
	if configured := os.Getenv("ZEO_TEST_BINARY"); configured != "" {
		return configured
	}
	buildOnce.Do(func() {
		dir, err := os.MkdirTemp("", "zeo-unit1-binary-*")
		if err != nil {
			buildErr = err
			return
		}
		zeoBinary = filepath.Join(dir, "zeo")
		command := exec.Command("go", "build", "-o", zeoBinary, "../../cmd/zeo")
		command.Env = os.Environ()
		output, err := command.CombinedOutput()
		if err != nil {
			buildErr = errors.New(string(output))
		}
	})
	if buildErr != nil {
		t.Fatal(buildErr)
	}
	return zeoBinary
}

func shortTempDir(t *testing.T) string {
	t.Helper()
	dir, err := os.MkdirTemp("/tmp", "zeo-u1-*")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(dir) })
	return dir
}

func startCoordinator(t *testing.T, binary, root string) *exec.Cmd {
	t.Helper()
	command := exec.Command(binary, "daemon", "run", "--runtime-root", root, "--debug")
	logFile, err := os.OpenFile(filepath.Join(root, "coordinator-test.log"), os.O_CREATE|os.O_APPEND|os.O_WRONLY, 0o600)
	if err != nil {
		t.Fatal(err)
	}
	command.Stdout = logFile
	command.Stderr = logFile
	if err := command.Start(); err != nil {
		logFile.Close()
		t.Fatal(err)
	}
	t.Cleanup(func() { logFile.Close() })
	waitReady(t, root)
	return command
}

func waitReady(t *testing.T, root string) {
	t.Helper()
	socket := filepath.Join(root, "service", "zeo.sock")
	deadline := time.Now().Add(5 * time.Second)
	for time.Now().Before(deadline) {
		response, err := Call(context.Background(), socket, RequestEnvelope{APIVersion: APIVersion, RequestID: "test_status", Method: "status"})
		if err == nil && response.Error == nil {
			return
		}
		time.Sleep(20 * time.Millisecond)
	}
	logData, _ := os.ReadFile(filepath.Join(root, "coordinator-test.log"))
	t.Fatalf("coordinator did not become ready at %s; log=%s", socket, logData)
}

func seed(t *testing.T, root string, state domain.ExecutionState, spawn bool) domain.ExecutionID {
	t.Helper()
	params, _ := json.Marshal(map[string]any{
		"state":       state,
		"spawn_child": spawn,
		"seed_secret": "ZEO_TEST_SECRET_NEVER_PERSIST",
	})
	response, err := Call(context.Background(), filepath.Join(root, "service", "zeo.sock"), RequestEnvelope{
		APIVersion: APIVersion,
		RequestID:  "test_seed",
		Method:     "debug.seed",
		Params:     params,
	})
	if err != nil {
		t.Fatal(err)
	}
	if response.Error != nil {
		t.Fatalf("seed failed: %+v", response.Error)
	}
	data, _ := json.Marshal(response.Result)
	var result struct {
		ExecutionID domain.ExecutionID `json:"execution_id"`
	}
	if err := json.Unmarshal(data, &result); err != nil {
		t.Fatal(err)
	}
	return result.ExecutionID
}

func executeDebug(t *testing.T, root, mode string) domain.ExecutionID {
	t.Helper()
	params, _ := json.Marshal(map[string]any{"mode": mode})
	response, err := Call(context.Background(), filepath.Join(root, "service", "zeo.sock"), RequestEnvelope{
		APIVersion: APIVersion,
		RequestID:  "test_execute",
		Method:     "debug.execute",
		Params:     params,
	})
	if err != nil {
		t.Fatal(err)
	}
	if response.Error != nil {
		t.Fatalf("execute failed: %+v", response.Error)
	}
	data, _ := json.Marshal(response.Result)
	var result struct {
		ExecutionID domain.ExecutionID `json:"execution_id"`
	}
	if err := json.Unmarshal(data, &result); err != nil {
		t.Fatal(err)
	}
	return result.ExecutionID
}

func stopProcess(t *testing.T, command *exec.Cmd, signal os.Signal) {
	t.Helper()
	if err := command.Process.Signal(signal); err != nil && !errors.Is(err, os.ErrProcessDone) {
		t.Fatal(err)
	}
	if err := command.Wait(); err != nil {
		var exit *exec.ExitError
		if !errors.As(err, &exit) {
			t.Fatal(err)
		}
	}
}

func TestCrashRecoveryMatrix(t *testing.T) {
	if runtime.GOOS == "windows" {
		t.Skip("Unix process and socket gate")
	}
	binary := testBinary(t)
	states := []domain.ExecutionState{
		domain.StateQueued,
		domain.StateAdmitted,
		domain.StatePreparing,
		domain.StateRunning,
		domain.StateWaitingApproval,
		domain.StateVerifying,
		domain.StateCancelling,
	}
	for _, state := range states {
		t.Run(string(state), func(t *testing.T) {
			root := shortTempDir(t)
			first := startCoordinator(t, binary, root)
			id := seed(t, root, state, state == domain.StateRunning)
			recordStore, err := store.New(root)
			if err != nil {
				t.Fatal(err)
			}
			var process domain.ProcessIdentity
			if state == domain.StateRunning {
				process, err = recordStore.LoadProcess(id)
				if err != nil {
					t.Fatal(err)
				}
			}
			stopProcess(t, first, syscall.SIGKILL)

			second := startCoordinator(t, binary, root)
			got, err := recordStore.CurrentState(id)
			if err != nil {
				t.Fatal(err)
			}
			if got != domain.StateQuarantined {
				t.Fatalf("recovered state=%s, want QUARANTINED", got)
			}
			eventsBefore, err := recordStore.Events(id)
			if err != nil {
				t.Fatal(err)
			}
			if state == domain.StateRunning {
				owned, err := (ProcessManager{Executable: binary, Store: recordStore}).ExactOwner(process)
				if err != nil {
					t.Fatal(err)
				}
				if owned {
					t.Fatalf("provably owned synthetic child %d leaked", process.PID)
				}
			}
			stopProcess(t, second, syscall.SIGTERM)

			third := startCoordinator(t, binary, root)
			stopProcess(t, third, syscall.SIGTERM)
			eventsAfter, err := recordStore.Events(id)
			if err != nil {
				t.Fatal(err)
			}
			if len(eventsAfter) != len(eventsBefore) {
				t.Fatalf("repeated recovery dispatched or mutated terminal execution: %d -> %d events", len(eventsBefore), len(eventsAfter))
			}
			reasons, err := filepath.Glob(filepath.Join(root, "quarantine", string(id), "*", "reason.json"))
			if err != nil {
				t.Fatal(err)
			}
			if len(reasons) != 1 {
				t.Fatalf("repeated recovery created %d quarantine records, want exactly one", len(reasons))
			}
			assertNoSecret(t, root, "ZEO_TEST_SECRET_NEVER_PERSIST")
		})
	}
}

func TestRecoveryPreservesValidReceiptBytes(t *testing.T) {
	binary := testBinary(t)
	root := shortTempDir(t)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix)),
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
	}
	requestBytes, err := recordStore.CreateRequest(request)
	if err != nil {
		t.Fatal(err)
	}
	states := []domain.ExecutionState{
		domain.StateQueued,
		domain.StateAdmitted,
		domain.StatePreparing,
		domain.StateRunning,
		domain.StateVerifying,
		domain.StateSucceeded,
	}
	var previous domain.ExecutionState
	for _, state := range states {
		if err := recordStore.AppendEvent(domain.ExecutionEvent{
			SchemaVersion: 1,
			ExecutionID:   request.ExecutionID,
			From:          previous,
			To:            state,
		}); err != nil {
			t.Fatal(err)
		}
		previous = state
	}
	receipt := domain.ExecutionReceipt{
		SchemaVersion: 1,
		ReceiptID:     domain.ReceiptID(domain.MustNewID(domain.ReceiptPrefix)),
		ExecutionID:   request.ExecutionID,
		RequestDigest: domain.Digest(requestBytes),
		State:         domain.StateSucceeded,
		CompletedAt:   time.Now().UTC(),
	}
	if _, err := recordStore.CreateReceipt(receipt, requestBytes); err != nil {
		t.Fatal(err)
	}
	path := filepath.Join(recordStore.ExecutionDir(request.ExecutionID), "receipt.json")
	before, _ := os.ReadFile(path)
	for range 2 {
		process := startCoordinator(t, binary, root)
		stopProcess(t, process, syscall.SIGTERM)
	}
	after, _ := os.ReadFile(path)
	if !bytes.Equal(before, after) {
		t.Fatal("recovery overwrote immutable valid receipt")
	}
}

func TestRecoveryQuarantinesReceiptThatContradictsJournal(t *testing.T) {
	binary := testBinary(t)
	root := shortTempDir(t)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix)),
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
	}
	requestBytes, err := recordStore.CreateRequest(request)
	if err != nil {
		t.Fatal(err)
	}
	if err := recordStore.AppendEvent(domain.ExecutionEvent{
		SchemaVersion: 1,
		ExecutionID:   request.ExecutionID,
		To:            domain.StateQueued,
	}); err != nil {
		t.Fatal(err)
	}
	contradictory := domain.ExecutionReceipt{
		SchemaVersion: 1,
		ReceiptID:     domain.ReceiptID(domain.MustNewID(domain.ReceiptPrefix)),
		ExecutionID:   request.ExecutionID,
		RequestDigest: domain.Digest(requestBytes),
		State:         domain.StateSucceeded,
		CompletedAt:   time.Now().UTC(),
	}
	data, err := json.MarshalIndent(contradictory, "", "  ")
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(recordStore.ExecutionDir(request.ExecutionID), "receipt.json"), append(data, '\n'), 0o600); err != nil {
		t.Fatal(err)
	}
	process := startCoordinator(t, binary, root)
	stopProcess(t, process, syscall.SIGTERM)
	if state, err := recordStore.CurrentState(request.ExecutionID); err != nil || state != domain.StateQuarantined {
		t.Fatalf("state=%s err=%v, want QUARANTINED", state, err)
	}
	rows, err := recordStore.RepairIndex()
	if err != nil {
		t.Fatal(err)
	}
	if len(rows) != 1 || rows[0].State != domain.StateQuarantined {
		t.Fatalf("contradictory receipt escaped into index: %+v", rows)
	}
}

func TestDebugExecuteRunsFakeRuntimeToTerminalReceipt(t *testing.T) {
	binary := testBinary(t)
	for _, test := range []struct {
		mode string
		want domain.ExecutionState
	}{
		{mode: "complete", want: domain.StateSucceeded},
		{mode: "fail", want: domain.StateFailed},
	} {
		t.Run(test.mode, func(t *testing.T) {
			root := shortTempDir(t)
			first := startCoordinator(t, binary, root)
			id := executeDebug(t, root, test.mode)
			recordStore, err := store.New(root)
			if err != nil {
				t.Fatal(err)
			}
			var receipt domain.ExecutionReceipt
			var requestBytes []byte
			deadline := time.Now().Add(5 * time.Second)
			for time.Now().Before(deadline) {
				_, requestBytes, err = recordStore.LoadRequest(id)
				if err == nil {
					receipt, err = recordStore.LoadAndValidateReceipt(id, requestBytes)
				}
				if err == nil {
					break
				}
				time.Sleep(20 * time.Millisecond)
			}
			if err != nil {
				t.Fatalf("terminal receipt did not appear: %v", err)
			}
			if receipt.State != test.want {
				t.Fatalf("receipt state=%s, want %s", receipt.State, test.want)
			}
			runtimeEvents, err := recordStore.RuntimeEvents(id)
			if err != nil || len(runtimeEvents) != 1 {
				t.Fatalf("runtime events=%d err=%v, want one emitted event", len(runtimeEvents), err)
			}
			receiptPath := filepath.Join(recordStore.ExecutionDir(id), "receipt.json")
			before, err := os.ReadFile(receiptPath)
			if err != nil {
				t.Fatal(err)
			}
			stopProcess(t, first, syscall.SIGKILL)
			second := startCoordinator(t, binary, root)
			stopProcess(t, second, syscall.SIGTERM)
			after, err := os.ReadFile(receiptPath)
			if err != nil {
				t.Fatal(err)
			}
			if !bytes.Equal(before, after) {
				t.Fatal("terminal fake-runtime receipt changed during recovery")
			}
		})
	}
}

func TestDebugExecuteBlockQuarantinesAfterCrash(t *testing.T) {
	binary := testBinary(t)
	root := shortTempDir(t)
	first := startCoordinator(t, binary, root)
	id := executeDebug(t, root, "block")
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	if state, err := recordStore.CurrentState(id); err != nil || state != domain.StateRunning {
		t.Fatalf("state=%s err=%v, want RUNNING", state, err)
	}
	stopProcess(t, first, syscall.SIGKILL)
	second := startCoordinator(t, binary, root)
	defer stopProcess(t, second, syscall.SIGTERM)
	if state, err := recordStore.CurrentState(id); err != nil || state != domain.StateQuarantined {
		t.Fatalf("state=%s err=%v, want QUARANTINED", state, err)
	}
}

func TestConcurrentExecutionCompletionAndIndexRepair(t *testing.T) {
	root := shortTempDir(t)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	gate := make(chan struct{})
	coordinator := &Coordinator{
		store:  recordStore,
		Logger: slog.New(slog.NewJSONHandler(io.Discard, nil)),
		RuntimeFactory: func(fake.Mode) providers.IntelligenceRuntime {
			return gatedRuntime{gate: gate}
		},
	}
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	const executionCount = 20
	ids := make([]domain.ExecutionID, 0, executionCount)
	for range executionCount {
		id, err := coordinator.execute(ctx, fake.Complete)
		if err != nil {
			t.Fatal(err)
		}
		ids = append(ids, id)
	}

	var wait sync.WaitGroup
	errorsSeen := make(chan error, executionCount)
	for index := range executionCount {
		wait.Add(1)
		go func(index int) {
			defer wait.Done()
			response := coordinator.handle(ctx, RequestEnvelope{
				APIVersion: APIVersion,
				RequestID:  fmt.Sprintf("repair_%d", index),
				Method:     "repair.index",
			})
			if response.Error != nil {
				errorsSeen <- errors.New(response.Error.Message)
			}
		}(index)
	}
	close(gate)
	wait.Wait()
	close(errorsSeen)
	for err := range errorsSeen {
		t.Errorf("concurrent repair failed: %v", err)
	}

	deadline := time.Now().Add(5 * time.Second)
	for _, id := range ids {
		for {
			_, requestBytes, requestErr := recordStore.LoadRequest(id)
			if requestErr == nil {
				_, requestErr = recordStore.LoadAndValidateReceipt(id, requestBytes)
			}
			if requestErr == nil {
				break
			}
			if time.Now().After(deadline) {
				t.Fatalf("execution %s did not finish: %v", id, requestErr)
			}
			time.Sleep(10 * time.Millisecond)
		}
	}
	rows, err := coordinator.repairIndex()
	if err != nil {
		t.Fatal(err)
	}
	if len(rows) != executionCount {
		t.Fatalf("index rows=%d, want %d", len(rows), executionCount)
	}
}

func TestRecoveryNeverKillsUnprovableProcessByPID(t *testing.T) {
	binary := testBinary(t)
	root := shortTempDir(t)
	first := startCoordinator(t, binary, root)
	id := seed(t, root, domain.StateRunning, false)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	unrelated := exec.Command("/bin/sleep", "30")
	if err := unrelated.Start(); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() {
		_ = unrelated.Process.Kill()
		_, _ = unrelated.Process.Wait()
	})
	identityFile := filepath.Join(recordStore.ExecutionDir(id), "unprovable-identity.json")
	if err := os.WriteFile(identityFile, []byte(`{"token":"different","pid":1}`), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := recordStore.WriteProcess(domain.ProcessIdentity{
		SchemaVersion: 1,
		ExecutionID:   id,
		Token:         "token_0123456789abcdef",
		PID:           unrelated.Process.Pid,
		StartedAt:     time.Now().UTC(),
		Executable:    "/bin/sleep",
		IdentityFile:  identityFile,
	}); err != nil {
		t.Fatal(err)
	}
	stopProcess(t, first, syscall.SIGKILL)
	second := startCoordinator(t, binary, root)
	defer stopProcess(t, second, syscall.SIGTERM)
	if err := unrelated.Process.Signal(syscall.Signal(0)); err != nil {
		t.Fatalf("unprovable process was signaled by PID alone: %v", err)
	}
	state, err := recordStore.CurrentState(id)
	if err != nil || state != domain.StateQuarantined {
		t.Fatalf("state=%s err=%v, want QUARANTINED", state, err)
	}
	matches, err := filepath.Glob(filepath.Join(root, "quarantine", string(id), "*", "reason.json"))
	if err != nil || len(matches) != 1 {
		t.Fatalf("quarantine reason matches=%v err=%v", matches, err)
	}
	reason, err := os.ReadFile(matches[0])
	if err != nil {
		t.Fatal(err)
	}
	if !bytes.Contains(reason, []byte("ownership unprovable")) {
		t.Fatalf("unprovable ownership was not reported: %s", reason)
	}
}

func TestRecoveryPropagatesQuarantineFailure(t *testing.T) {
	root := shortTempDir(t)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix)),
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
	}
	if _, err := recordStore.CreateRequest(request); err != nil {
		t.Fatal(err)
	}
	requestPath := filepath.Join(recordStore.ExecutionDir(request.ExecutionID), "request.json")
	if err := os.WriteFile(requestPath, []byte("{corrupt"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(root, "quarantine"), []byte("blocks directory creation"), 0o600); err != nil {
		t.Fatal(err)
	}
	coordinator := &Coordinator{store: recordStore, Executable: testBinary(t)}
	if err := coordinator.Recover(); err == nil || !strings.Contains(err.Error(), "inspect quarantine") {
		t.Fatalf("quarantine failure was discarded: %v", err)
	}
}

func assertNoSecret(t *testing.T, root, secret string) {
	t.Helper()
	err := filepath.WalkDir(root, func(path string, entry os.DirEntry, err error) error {
		if err != nil || entry.IsDir() || strings.HasSuffix(path, "index.db") || strings.HasSuffix(path, "index.db-wal") {
			return err
		}
		data, readErr := os.ReadFile(path)
		if readErr != nil {
			return readErr
		}
		if bytes.Contains(data, []byte(secret)) {
			t.Errorf("seeded secret leaked to %s", path)
		}
		return nil
	})
	if err != nil {
		t.Fatal(err)
	}
}
```

### Source: `internal/service/terminal.go`

SHA-256: `e4d3b0f4db79d8b9cdf8ecd88fb3bf2e1c11bb453a3a02daaabfb64e2f7aced4`. Original lines: 1–363.

```go
package service

import (
	"context"
	"crypto/sha256"
	"crypto/subtle"
	"encoding/hex"
	"encoding/json"
	"errors"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

type terminalPeerKey struct{}

type TerminalRequest struct {
	SpecFile string `json:"spec_file,omitempty"`
	ID       string `json:"id,omitempty"`
	Nonce    string `json:"nonce,omitempty"`
}

type TerminalStatus struct {
	ID         string                   `json:"id"`
	State      terminalactivation.State `json:"state"`
	Process    string                   `json:"process"`
	Credential string                   `json:"credential"`
	Authority  string                   `json:"authority"`
	Socket     string                   `json:"socket"`
	Session    string                   `json:"session"`
}

func (c *Coordinator) handleTerminal(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
	refuse := func(code string) ResponseEnvelope {
		return ResponseEnvelope{Error: &ErrorEnvelope{Code: code, Message: code}}
	}
	if _, ok := ctx.Value(terminalPeerKey{}).(processidentity.Identity); !ok {
		return refuse("terminal.authenticated_peer_required")
	}
	var params TerminalRequest
	if err := strictTerminalRequest(request.Params, &params); err != nil {
		return refuse("terminal.request_invalid")
	}
	root := filepath.Join(c.RuntimeRoot, "terminal-activation")
	if err := os.Mkdir(root, 0o700); err != nil && !errors.Is(err, os.ErrExist) {
		return refuse("terminal.store_unavailable")
	}
	store, err := terminalactivation.NewStore(root)
	if err != nil {
		return refuse("terminal.store_unsafe")
	}
	defer store.Close()
	var result any
	switch request.Method {
	case "terminal.launch":
		if params.SpecFile == "" || params.ID != "" || params.Nonce != "" {
			return refuse("terminal.request_invalid")
		}
		result, err = c.launchConsole(ctx, store, params.SpecFile)
	case "terminal.challenge":
		if params.ID == "" || params.Nonce != "" || params.SpecFile != "" {
			return refuse("terminal.request_invalid")
		}
		result, err = c.consoleChallenge(store, params.ID, ctx.Value(terminalPeerKey{}).(processidentity.Identity))
	case "terminal.activate":
		if params.ID == "" || params.Nonce == "" || params.SpecFile != "" {
			return refuse("terminal.request_invalid")
		}
		result, err = c.activateConsole(ctx, store, params, ctx.Value(terminalPeerKey{}).(processidentity.Identity))
	case "terminal.status":
		if params.ID == "" || params.Nonce != "" || params.SpecFile != "" {
			return refuse("terminal.request_invalid")
		}
		result, err = c.consoleStatus(ctx, store, params.ID)
	default:
		return refuse("terminal.method_unknown")
	}
	if err != nil {
		// Terminal functions return fixed diagnostic codes. Never forward raw
		// provider, filesystem, decoder or subprocess errors onto this socket.
		code := err.Error()
		if !strings.HasPrefix(code, "terminal.") && !strings.HasPrefix(code, "activation.") && !strings.HasPrefix(code, "seatprofile.") {
			code = "terminal.operation_failed"
		}
		return refuse(code)
	}
	return ResponseEnvelope{Result: result}
}

func strictTerminalRequest(data []byte, target any) error {
	decoder := json.NewDecoder(strings.NewReader(string(data)))
	decoder.DisallowUnknownFields()
	if err := decoder.Decode(target); err != nil {
		return err
	}
	if decoder.Decode(new(any)) != io.EOF {
		return errors.New("terminal.request_invalid")
	}
	return nil
}

func (c *Coordinator) launchConsole(ctx context.Context, store *terminalactivation.Store, path string) (TerminalStatus, error) {
	if err := c.servingBuildIdentity().Validate(); err != nil {
		return TerminalStatus{}, errors.New("terminal.clean_build_required")
	}
	spec, specDigest, err := terminalactivation.LoadSpec(path)
	if err != nil {
		return TerminalStatus{}, err
	}
	if existing, err := store.Status(spec.ID); err == nil {
		if existing.Intent.SpecDigest != specDigest {
			return TerminalStatus{}, errors.New("terminal.spec_conflict")
		}
		return c.consoleStatus(ctx, store, spec.ID)
	} else if err.Error() != "activation.intent_missing" {
		return TerminalStatus{}, err
	}
	profile, proof, err := spec.Verify(ctx)
	if err != nil {
		return TerminalStatus{}, err
	}
	data, err := seatprofile.ReadPrivateDocument(path)
	if err != nil {
		return TerminalStatus{}, err
	}
	dataDigest := sha256.Sum256(data)
	if hex.EncodeToString(dataDigest[:]) != specDigest {
		return TerminalStatus{}, errors.New("terminal.spec_changed")
	}
	// Re-load identity after the verification interval before preserving bytes.
	confirmed, confirmedDigest, err := terminalactivation.LoadSpec(path)
	if err != nil || confirmedDigest != specDigest || confirmed.ID != spec.ID {
		return TerminalStatus{}, errors.New("terminal.spec_changed")
	}
	if err := store.PutSpec(spec.ID, data); err != nil {
		return TerminalStatus{}, err
	}
	socket := filepath.Join(c.RuntimeRoot, "terminal.sock")
	if len(socket) > 100 {
		return TerminalStatus{}, errors.New("terminal.socket_path_too_long")
	}
	nonce, nonceHash, err := terminalactivation.Nonce()
	if err != nil {
		return TerminalStatus{}, err
	}
	now := time.Now().UTC()
	intent := terminalactivation.Intent{ID: spec.ID, Target: socket + ":" + spec.Session, WorkspaceIdentity: spec.Workspace.ReservationKey(), SpecDigest: specDigest, ProfileDigest: spec.ProfileDigest, RuntimeReleaseSHA: c.servingBuildIdentity().Revision, NonceHash: nonceHash, ExpiresAt: now.Add(2 * time.Minute)}
	if _, err := store.Begin(intent, now); err != nil {
		return TerminalStatus{}, err
	}
	if _, err := store.Advance(spec.ID, terminalactivation.Intended, terminalactivation.Reserved, terminalactivation.Binding{}, time.Now().UTC()); err != nil {
		return TerminalStatus{}, err
	}
	// New-session refuses an occupied name. All terminal commands use this
	// explicit dedicated socket and never respawn, send input to or kill a pane.
	args := []string{"-S", socket, "-f", "/dev/null", "new-session", "-d", "-s", spec.Session, "-n", "team", "-c", spec.Workspace.Worktree.Path, "-P", "-F", "#{pane_id}", c.Executable, "terminal", "child", "--runtime-root", c.RuntimeRoot, "--id", spec.ID}
	current, workspaceErr := profile.Profile.CaptureWorkspace(ctx, seatprofile.ExecRunner{}, seatprofile.Workspace{Path: spec.Workspace.Worktree.Path, Branch: spec.Workspace.Branch, Head: spec.Workspace.Head}, true)
	if workspaceErr != nil || current != spec.Workspace || profile.Profile.Validate() != nil || seatprofile.ValidateExecutable(spec.Tmux) != nil {
		_, _ = store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.RecoveryRequired, terminalactivation.Binding{}, time.Now().UTC())
		return TerminalStatus{}, errors.New("terminal.precreation_drift")
	}
	command := exec.CommandContext(ctx, spec.Tmux.Path, args...)
	command.Env = []string{"PATH=/usr/bin:/bin", "LC_ALL=C"}
	output, err := command.Output()
	if err != nil {
		_, _ = store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.RecoveryRequired, terminalactivation.Binding{}, time.Now().UTC())
		return TerminalStatus{}, errors.New("terminal.creation_unresolved")
	}
	pane := strings.TrimSpace(string(output))
	binding, err := consoleBinding(ctx, spec, socket, pane)
	// tmux may report the pane after fork but before exec. Re-observe only that
	// same child/server birth for a bounded interval; replacement never qualifies.
	initial := binding
	deadline := time.Now().Add(time.Second)
	for err == nil && binding.Child.Executable == spec.Tmux.Path && time.Now().Before(deadline) {
		select {
		case <-ctx.Done():
			return TerminalStatus{}, errors.New("terminal.creation_unresolved")
		case <-time.After(10 * time.Millisecond):
		}
		binding, err = consoleBinding(ctx, spec, socket, pane)
		previous := initial.Child
		previous.Executable = binding.Child.Executable
		if err == nil && (binding.Server != initial.Server || binding.Child != previous) {
			err = errors.New("terminal.child_changed")
		}
	}
	if err != nil || binding.Child.Executable != c.Executable {
		_, _ = store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.RecoveryRequired, terminalactivation.Binding{}, time.Now().UTC())
		return TerminalStatus{}, errors.New("terminal.child_identity_unresolved")
	}
	c.terminalNonceMu.Lock()
	if c.terminalNonces == nil {
		c.terminalNonces = make(map[string]string)
	}
	if c.terminalProofs == nil {
		c.terminalProofs = make(map[string]seatprofile.Verification)
	}
	c.terminalProofs[spec.ID] = proof
	c.terminalNonces[spec.ID] = nonce
	c.terminalNonceMu.Unlock()
	if _, err := store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.ChildStarted, binding, time.Now().UTC()); err != nil {
		c.terminalNonceMu.Lock()
		delete(c.terminalNonces, spec.ID)
		delete(c.terminalProofs, spec.ID)
		c.terminalNonceMu.Unlock()
		return TerminalStatus{}, err
	}
	return c.consoleStatus(ctx, store, spec.ID)
}

// The nonce never enters tmux argv, pane_start_command, environment or disk.
// Delivery is single-use to the already bound kernel peer. Lost acknowledgement
// or coordinator death loses the challenge and holds this intent for recovery.
func (c *Coordinator) consoleChallenge(store *terminalactivation.Store, id string, peer processidentity.Identity) (map[string]string, error) {
	state, err := store.Status(id)
	if err != nil {
		return nil, err
	}
	if state.State == terminalactivation.Reserved {
		return nil, errors.New("terminal.child_not_recorded")
	}
	if state.State != terminalactivation.ChildStarted || state.Binding.Child != peer || processidentity.Verify(peer) != nil || !state.Intent.ExpiresAt.After(time.Now().UTC()) {
		return nil, errors.New("terminal.challenge_refused")
	}
	c.terminalNonceMu.Lock()
	defer c.terminalNonceMu.Unlock()
	nonce, ok := c.terminalNonces[id]
	if !ok {
		return nil, errors.New("terminal.challenge_unavailable")
	}
	delete(c.terminalNonces, id)
	return map[string]string{"nonce": nonce}, nil
}

func (c *Coordinator) activateConsole(ctx context.Context, store *terminalactivation.Store, request TerminalRequest, peer processidentity.Identity) (terminalactivation.Event, error) {
	state, err := store.Status(request.ID)
	if err != nil {
		return terminalactivation.Event{}, err
	}
	if state.State == terminalactivation.Reserved {
		return terminalactivation.Event{}, errors.New("terminal.child_not_recorded")
	}
	if state.State != terminalactivation.ChildStarted {
		return terminalactivation.Event{}, errors.New("terminal.activation_replay_refused")
	}
	if c.servingBuildIdentity().Validate() != nil || state.Intent.RuntimeReleaseSHA != c.servingBuildIdentity().Revision {
		return terminalactivation.Event{}, errors.New("terminal.activation_runtime_changed")
	}
	nonceDigest := sha256.Sum256([]byte(request.Nonce))
	if peer != state.Binding.Child || processidentity.Verify(peer) != nil || subtle.ConstantTimeCompare([]byte(hex.EncodeToString(nonceDigest[:])), []byte(state.Intent.NonceHash)) != 1 || !state.Intent.ExpiresAt.After(time.Now().UTC()) {
		return terminalactivation.Event{}, errors.New("terminal.activation_peer_or_nonce_refused")
	}
	c.terminalNonceMu.Lock()
	proof, ok := c.terminalProofs[request.ID]
	c.terminalNonceMu.Unlock()
	if !ok || proof.ProfileDigest != state.Intent.ProfileDigest || !proof.ExpiresAt.After(time.Now().UTC()) {
		return terminalactivation.Event{}, errors.New("terminal.launch_proof_unavailable")
	}
	// No remote calls in the single-use step. Recheck pinned local bytes and the
	// workspace, then use only this coordinator's still-fresh launch observation.
	spec, digest, err := terminalactivation.LoadSpec(filepath.Join(c.RuntimeRoot, "terminal-activation", request.ID+".spec"))
	if err != nil || digest != state.Intent.SpecDigest {
		return terminalactivation.Event{}, errors.New("terminal.spec_changed")
	}
	_, err = spec.VerifyLocal(ctx)
	if err != nil {
		return terminalactivation.Event{}, err
	}
	live, err := consoleBinding(ctx, spec, filepath.Join(c.RuntimeRoot, "terminal.sock"), state.Binding.PaneID)
	if err != nil || processidentity.Verify(peer) != nil {
		return terminalactivation.Event{}, errors.New("terminal.child_changed")
	}
	if ctx.Err() != nil {
		return terminalactivation.Event{}, errors.New("terminal.activation_budget_exhausted")
	}
	if deadline, ok := ctx.Deadline(); ok && time.Until(deadline) < time.Second {
		return terminalactivation.Event{}, errors.New("terminal.activation_budget_exhausted")
	}
	event, err := store.Redeem(request.ID, request.Nonce, spec.ProfileDigest, peer, live, time.Now().UTC(), proof)
	if err == nil {
		c.terminalNonceMu.Lock()
		delete(c.terminalProofs, request.ID)
		c.terminalNonceMu.Unlock()
	}
	return event, err
}

func (c *Coordinator) consoleStatus(ctx context.Context, store *terminalactivation.Store, id string) (TerminalStatus, error) {
	event, err := store.Status(id)
	if err != nil {
		return TerminalStatus{}, err
	}
	spec, digest, err := terminalactivation.LoadSpec(filepath.Join(c.RuntimeRoot, "terminal-activation", id+".spec"))
	if err != nil || digest != event.Intent.SpecDigest {
		return TerminalStatus{}, errors.New("terminal.spec_changed")
	}
	// Reconcile only an already activated process; never launch while reading status.
	if event.State == terminalactivation.Activated {
		live, observeErr := consoleBinding(ctx, spec, filepath.Join(c.RuntimeRoot, "terminal.sock"), event.Binding.PaneID)
		expected := event.Binding.Child
		expected.Executable = spec.Provider.Path
		if observeErr == nil && live.Server == event.Binding.Server && live.Child == expected && seatprofile.ValidateExecutable(spec.Provider) == nil {
			event, err = store.RecordProvider(id, spec.Provider.Path, live.Child, time.Now().UTC())
			if err != nil {
				return TerminalStatus{}, err
			}
		}
	}
	status := TerminalStatus{ID: id, State: event.State, Process: "UNVERIFIED", Credential: "STALE", Authority: "NONE", Socket: filepath.Join(c.RuntimeRoot, "terminal.sock"), Session: spec.Session}
	if event.Verification.ExpiresAt.After(time.Now().UTC()) {
		profile, err := seatprofile.Load(spec.ProfileFile)
		if err == nil && profile.Digest == event.Intent.ProfileDigest {
			status.Credential = "LAUNCH_VERIFIED"
		} else {
			status.Credential = "PROFILE_CHANGED"
		}
	}
	if event.State == terminalactivation.ProviderStarted {
		live, err := consoleBinding(ctx, spec, status.Socket, event.Binding.PaneID)
		if err == nil && live.Server == event.Binding.Server && live.Child == event.Provider && live.PaneID == event.Binding.PaneID {
			status.Process = "VERIFIED_RUNNING"
		} else {
			status.Process = "UNAVAILABLE_OR_REPLACED"
		}
	}
	return status, nil
}

func consoleBinding(ctx context.Context, spec terminalactivation.ConsoleSpec, socket, pane string) (terminalactivation.Binding, error) {
	if seatprofile.ValidateExecutable(spec.Tmux) != nil {
		return terminalactivation.Binding{}, errors.New("terminal.tmux_executable_changed")
	}
	command := exec.CommandContext(ctx, spec.Tmux.Path, "-S", socket, "display-message", "-p", "-t", pane, "#{pid}|#{pane_id}|#{pane_pid}|#{session_name}")
	command.Env = []string{"PATH=/usr/bin:/bin", "LC_ALL=C"}
	data, err := command.Output()
	if err != nil {
		return terminalactivation.Binding{}, errors.New("terminal.pane_unavailable")
	}
	fields := strings.Split(strings.TrimSpace(string(data)), "|")
	if len(fields) != 4 || fields[1] != pane || fields[3] != spec.Session {
		return terminalactivation.Binding{}, errors.New("terminal.pane_changed")
	}
	serverPID, e1 := strconv.Atoi(fields[0])
	childPID, e2 := strconv.Atoi(fields[2])
	if e1 != nil || e2 != nil {
		return terminalactivation.Binding{}, errors.New("terminal.pane_identity_invalid")
	}
	server, e1 := processidentity.Observe(serverPID)
	child, e2 := processidentity.Observe(childPID)
	if e1 != nil || e2 != nil || server.Executable != spec.Tmux.Path || child.ParentPID != server.PID {
		return terminalactivation.Binding{}, errors.New("terminal.pane_process_unverified")
	}
	return terminalactivation.Binding{Server: server, PaneID: pane, Child: child}, nil
}
```

### Source: `internal/service/terminal_live_test.go`

SHA-256: `59f098b0420ce558c0dd7383854c002bb235d69e31c44edd433db10634347099`. Original lines: 1–370.

```go
package service

import (
	"bufio"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"syscall"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

// Requires an explicitly selected clean runtime binary, pinned private tmux and
// an operator-provided profile. Only the generated root/socket/repository are
// mutated; the probe is an interactive process, never a coding agent.
func TestLiveConsoleLaunchAndCoordinatorCrash(t *testing.T) {
	if os.Getenv("ZEO_RUN_CONSOLE_TEST") != "1" {
		t.Skip("explicit host profile and isolated tmux opt-in required")
	}
	binary, tmux, profilePath := os.Getenv("ZEO_TEST_BINARY"), os.Getenv("ZEO_TEST_TMUX"), os.Getenv("ZEO_TEST_PROFILE")
	if !filepath.IsAbs(binary) || !filepath.IsAbs(tmux) || !filepath.IsAbs(profilePath) {
		t.Fatal("explicit absolute canary inputs required")
	}
	expectedSHA := os.Getenv("ZEO_TEST_EXPECTED_SHA")
	if buildidentity.ValidateRevision(expectedSHA) != nil {
		t.Fatal("explicit expected runtime revision required")
	}
	t.Logf("CANARY_EXPECTED_RUNTIME_SHA=%s", expectedSHA)
	preservedSocket, preservedPane := os.Getenv("ZEO_TEST_PRESERVE_SOCKET"), os.Getenv("ZEO_TEST_PRESERVE_PANE")
	if preservedSocket != "" || preservedPane != "" {
		if !filepath.IsAbs(preservedSocket) || !strings.HasPrefix(preservedPane, "%") {
			t.Fatal("explicit preservation pair required")
		}
		observe := func() processidentity.Identity {
			t.Helper()
			output, err := exec.Command(tmux, "-S", preservedSocket, "display-message", "-p", "-t", preservedPane, "#{pane_pid}").Output()
			if err != nil {
				t.Fatal("preserved pane unavailable")
			}
			var pid int
			if _, err := fmt.Sscan(string(output), &pid); err != nil {
				t.Fatal("preserved pane PID invalid")
			}
			identity, err := processidentity.Observe(pid)
			if err != nil {
				t.Fatal("preserved pane identity unavailable")
			}
			return identity
		}
		original := observe()
		t.Log("CANARY_PRINCIPAL_PRESERVATION enabled=true")
		defer func() {
			if observe() != original {
				t.Error("protected existing pane changed during canary")
			} else {
				t.Log("CANARY_PRINCIPAL_PRESERVATION unchanged=true")
			}
		}()
	}
	if preservedSocket == "" {
		t.Log("CANARY_PRINCIPAL_PRESERVATION enabled=false")
	}
	root, err := os.MkdirTemp("/tmp", "zeo-console-")
	if err != nil {
		t.Fatal(err)
	}
	root, err = filepath.EvalSymlinks(root)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { os.RemoveAll(root) })
	profile, err := seatprofile.Load(profilePath)
	if err != nil {
		t.Fatal(err)
	}
	work := filepath.Join(root, "work")
	if err := os.Mkdir(work, 0700); err != nil {
		t.Fatal(err)
	}
	ctx := context.Background()
	runner := seatprofile.ExecRunner{}
	for _, args := range [][]string{{"init", "-b", "canary/console"}, {"commit", "--allow-empty", "-m", "Console canary"}} {
		if result := runner.Run(ctx, profile.Profile.Git.Path, args, profile.Profile.Environment(), work); result.Code != 0 {
			t.Fatal("canary repository preparation failed")
		}
	}
	snapshot, err := profile.Profile.CaptureWorkspace(ctx, runner, seatprofile.Workspace{Path: work, Branch: "canary/console"}, true)
	if err != nil {
		t.Fatal(err)
	}
	reference := func(path string) seatprofile.FileReference {
		t.Helper()
		data, err := os.ReadFile(path)
		if err != nil {
			t.Fatal(err)
		}
		hash := sha256.Sum256(data)
		return seatprofile.FileReference{Path: path, SHA256: hex.EncodeToString(hash[:])}
	}
	t.Logf("CANARY_BINARY_SHA256=%s TMUX_SHA256=%s", reference(binary).SHA256, reference(tmux).SHA256)
	provider := filepath.Join(root, "consoleprobe")
	build := exec.Command("go", "build", "-o", provider, "./testdata/consoleprobe")
	if output, err := build.CombinedOutput(); err != nil {
		t.Fatalf("canary probe build failed: %s %v", output, err)
	}
	spec := terminalactivation.ConsoleSpec{Schema: "zeo.operator-console-spec/v2", ID: "console-canary", Mode: "OPERATOR_CONSOLE", Session: "console-canary", ProfileFile: profilePath, ProfileDigest: profile.Digest, Workspace: snapshot, Tmux: reference(tmux), Provider: reference(provider), Arguments: []string{profile.Profile.Git.Path}}
	specFile := filepath.Join(root, "console.json")
	data, _ := json.Marshal(spec)
	if err := os.WriteFile(specFile, data, 0600); err != nil {
		t.Fatal(err)
	}
	coordinator := startCoordinator(t, binary, root)
	defer func() {
		if coordinator != nil {
			stopProcess(t, coordinator, syscall.SIGTERM)
		}
	}()
	call := func(method string, params TerminalRequest) ResponseEnvelope {
		t.Helper()
		data, _ := json.Marshal(params)
		response, err := Call(ctx, filepath.Join(root, "service", "zeo.sock"), RequestEnvelope{APIVersion: APIVersion, Method: method, Params: data})
		if err != nil {
			t.Fatal("canary RPC transport failed", err)
		}
		if response.Error != nil {
			t.Fatalf("canary %s refused: %s", method, response.Error.Code)
		}
		return response
	}
	call("terminal.launch", TerminalRequest{SpecFile: specFile})
	// Every destructive cleanup below is confined to this recorded canary server.
	journal, err := terminalactivation.NewStore(filepath.Join(root, "terminal-activation"))
	if err != nil {
		t.Fatal(err)
	}
	defer journal.Close()
	recorded, err := journal.Status(spec.ID)
	if err != nil {
		t.Fatal(err)
	}
	if recorded.State != terminalactivation.ChildStarted && recorded.State != terminalactivation.Activated && recorded.State != terminalactivation.ProviderStarted {
		t.Fatalf("unexpected launch state %s", recorded.State)
	}
	if recorded.Intent.RuntimeReleaseSHA != expectedSHA {
		t.Fatalf("runtime revision mismatch: got %s want %s", recorded.Intent.RuntimeReleaseSHA, expectedSHA)
	}
	t.Logf("CANARY_RECORDED_RUNTIME_SHA=%s", recorded.Intent.RuntimeReleaseSHA)
	server := recorded.Binding.Server
	defer func() {
		if processidentity.Verify(server) == nil {
			command := exec.Command(tmux, "-S", filepath.Join(root, "terminal.sock"), "kill-server")
			if err := command.Run(); err != nil {
				t.Error("owned canary cleanup failed")
			}
		}
	}()
	status := func() TerminalStatus {
		t.Helper()
		response := call("terminal.status", TerminalRequest{ID: spec.ID})
		data, _ := json.Marshal(response.Result)
		var result TerminalStatus
		if err := json.Unmarshal(data, &result); err != nil {
			t.Fatal(err)
		}
		return result
	}
	deadline := time.Now().Add(40 * time.Second)
	var current TerminalStatus
	for time.Now().Before(deadline) {
		current = status()
		if current.Process == "VERIFIED_RUNNING" {
			break
		}
		time.Sleep(100 * time.Millisecond)
	}
	if current.Process != "VERIFIED_RUNNING" || current.Authority != "NONE" {
		t.Fatalf("provider never verified: %+v", current)
	}
	// Kernel exec is not application readiness. Wait for the fixture's own
	// acknowledgement before exercising attachment and terminal input.
	deadline = time.Now().Add(5 * time.Second)
	ready := false
	for time.Now().Before(deadline) {
		output, err := exec.Command(tmux, "-S", current.Socket, "capture-pane", "-p", "-J", "-S", "-100", "-t", spec.Session).Output()
		if err != nil {
			t.Fatal("probe startup capture unavailable")
		}
		if strings.Contains(string(output), "nonce_and_ambient_tokens_absent=false") {
			t.Fatal("provider inherited unsafe activation environment")
		}
		if strings.Contains(string(output), "nonce_and_ambient_tokens_absent=true") {
			ready = true
			break
		}
		time.Sleep(50 * time.Millisecond)
	}
	if !ready {
		t.Fatal("probe did not produce its startup acknowledgement")
	}
	// A real control-mode client attaches, then exits on EOF without owning the
	// server-backed process lifetime. Only this disposable client is closed.
	client := exec.Command(tmux, "-S", current.Socket, "-C", "attach-session", "-t", current.Session)
	stdin, err := client.StdinPipe()
	if err != nil {
		t.Fatal(err)
	}
	stdout, err := client.StdoutPipe()
	if err != nil {
		t.Fatal(err)
	}
	if err := client.Start(); err != nil {
		t.Fatal("canary client attach failed")
	}
	attached := make(chan struct{}, 1)
	drained := make(chan struct{})
	go func() {
		defer close(drained)
		scanner := bufio.NewScanner(stdout)
		for scanner.Scan() {
			if strings.HasPrefix(scanner.Text(), "%session-changed ") && strings.HasSuffix(scanner.Text(), " "+current.Session) {
				select {
				case attached <- struct{}{}:
				default:
				}
			}
		}
	}()
	select {
	case <-attached:
	case <-time.After(5 * time.Second):
		client.Process.Kill()
		client.Wait()
		t.Fatal("client did not confirm attachment")
	}
	stdin.Close()
	if err := client.Wait(); err != nil {
		t.Fatal("canary client detach failed")
	}
	<-drained
	if got := status(); got.Process != "VERIFIED_RUNNING" {
		t.Fatal("closing client lost provider")
	}
	before, err := journal.Status(spec.ID)
	if err != nil {
		t.Fatal(err)
	}
	if before.Provider.PID != before.Binding.Child.PID || before.Provider.Birth != before.Binding.Child.Birth {
		t.Fatal("exec lost process identity")
	}
	command := exec.Command(tmux, "-S", current.Socket, "display-message", "-p", "-t", before.Binding.PaneID, "#{pane_start_command}")
	metadata, err := command.Output()
	if err != nil {
		t.Fatal("tmux metadata read failed")
	}
	for _, element := range strings.Fields(string(metadata)) {
		h := sha256.Sum256([]byte(strings.Trim(element, "\"'")))
		if hex.EncodeToString(h[:]) == before.Intent.NonceHash {
			t.Fatal("nonce appears in retained tmux command")
		}
	}
	if strings.Contains(string(metadata), "--nonce") {
		t.Fatal("challenge exposed through retained tmux command")
	}
	// Send only to this newly recorded canary, then inspect the actual terminal.
	command = exec.Command(tmux, "-S", current.Socket, "send-keys", "-t", before.Binding.PaneID, "zeo-console-canary-marker", "Enter")
	if err := command.Run(); err != nil {
		t.Fatal("canary terminal input failed")
	}
	time.Sleep(100 * time.Millisecond)
	command = exec.Command(tmux, "-S", current.Socket, "capture-pane", "-p", "-J", "-S", "-100", "-t", before.Binding.PaneID)
	screen, err := command.Output()
	if err != nil || !strings.Contains(string(screen), "zeo-console-canary-marker") {
		t.Fatal("interactive canary did not display input")
	}

	command = exec.Command(tmux, "-S", current.Socket, "send-keys", "-t", before.Binding.PaneID, "git-check", "Enter")
	if err := command.Run(); err != nil {
		t.Fatal("canary git trigger failed")
	}
	deadline = time.Now().Add(15 * time.Second)
	for time.Now().Before(deadline) {
		command = exec.Command(tmux, "-S", current.Socket, "capture-pane", "-p", "-J", "-S", "-100", "-t", before.Binding.PaneID)
		screen, err = command.Output()
		if err != nil {
			t.Fatal("canary git output unavailable")
		}
		if strings.Contains(string(screen), "CANARY_ACTION_REGRESSIONS=") {
			break
		}
		time.Sleep(100 * time.Millisecond)
	}
	expectedIdentity := profile.Profile.AuthorName + " <" + profile.Profile.AuthorEmail + ">"
	for _, marker := range []string{"CANARY_GIT_COMMIT ok=true", "CANARY_GIT_AUTHOR ok=true identity=" + expectedIdentity + " ", "CANARY_COMMIT_IDENTITY ok=true identity=" + expectedIdentity + "|" + expectedIdentity, "CANARY_OVERRIDE_REFUSED=true", "CANARY_ACTION_REGRESSIONS=true"} {
		if !strings.Contains(string(screen), marker) {
			t.Fatalf("guarded Git canary missing %s; output: %s", marker, screen)
		}
	}
	t.Logf("CANARY_COMMIT_READBACK=%s|%s", expectedIdentity, expectedIdentity)
	t.Log("CANARY_WRAPPER_REGRESSIONS abbreviated_options=true hook_enforced=true unchanged_head=true gh_mutations_refused=true implicit_push_refused=true ordinary_subdirectory=true nested_repository_refused=true submodule_gitfile_refused=true")
	// Compare hashes of every inherited env value and argv element to the actual
	// journal nonce hash, rather than searching for a flag this design never emits.
	startup, err := exec.Command(tmux, "-S", current.Socket, "capture-pane", "-p", "-J", "-S", "-10000", "-t", before.Binding.PaneID).Output()
	if err != nil {
		t.Fatal("startup hash evidence unavailable")
	}
	foundHashes := false
	for _, line := range strings.Split(string(startup), "\n") {
		if strings.HasPrefix(line, "CANARY_INPUT_HASHES=") {
			var hashes []string
			if json.Unmarshal([]byte(strings.TrimPrefix(line, "CANARY_INPUT_HASHES=")), &hashes) != nil || len(hashes) == 0 {
				t.Fatal("invalid input hashes")
			}
			for _, hash := range hashes {
				if hash == before.Intent.NonceHash {
					t.Fatal("provider inherited nonce")
				}
			}
			foundHashes = true
		}
	}
	if !foundHashes {
		t.Fatal("missing provider input hash evidence")
	}
	t.Log("CANARY_NONCE_INPUT_HASH_COMPARISON absent=true")
	stopProcess(t, coordinator, syscall.SIGKILL)
	coordinator = nil
	if processidentity.Verify(before.Provider) != nil {
		t.Fatal("provider died with coordinator")
	}
	coordinator = startCoordinator(t, binary, root)
	if got := status(); got.Process != "VERIFIED_RUNNING" {
		t.Fatalf("restart lost exact provider: %+v", got)
	}
	call("terminal.launch", TerminalRequest{SpecFile: specFile})
	after, err := journal.Status(spec.ID)
	if err != nil || after.Provider != before.Provider {
		t.Fatal("retry replaced provider", err)
	}
	// A lost owned tmux server is unavailable, never silently re-created.
	if processidentity.Verify(server) != nil {
		t.Fatal("canary server replaced before loss test")
	}
	command = exec.Command(tmux, "-S", current.Socket, "kill-server")
	if err := command.Run(); err != nil {
		t.Fatal("owned canary server loss failed")
	}
	if got := status(); got.Process != "UNAVAILABLE_OR_REPLACED" {
		t.Fatalf("server loss mislabeled: %+v", got)
	}
	call("terminal.launch", TerminalRequest{SpecFile: specFile})
	if processidentity.Verify(server) == nil {
		t.Fatal("server unexpectedly alive")
	}
	after, err = journal.Status(spec.ID)
	if err != nil || after.Provider != before.Provider {
		t.Fatal("server loss retry changed binding")
	}
	t.Log("real console input, single birth across exec and coordinator SIGKILL, repeat launch, and server-loss no-respawn passed")
}
```

### Source: `internal/service/terminal_test.go`

SHA-256: `074fafbf92db0b44297ad453143aff228695fec8de088a1de9b015f51a11eeef`. Original lines: 1–130.

```go
package service

import (
	"context"
	"encoding/json"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

func TestTerminalAPIAuthenticatesKernelPeerAndRejectsClaimedIdentity(t *testing.T) {
	root, err := os.MkdirTemp("/tmp", "zeo-console-api-")
	if err != nil {
		t.Fatal(err)
	}
	root, err = filepath.EvalSymlinks(root)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(root) })
	coordinator := &Coordinator{RuntimeRoot: root}
	if err := strictTerminalRequest([]byte(`{"id":"unknown"} {}`), new(TerminalRequest)); err == nil {
		t.Fatal("trailing JSON accepted")
	}
	direct := coordinator.handle(context.Background(), RequestEnvelope{Method: "terminal.status", Params: json.RawMessage(`{"id":"unknown"}`)})
	if direct.Error == nil || direct.Error.Code != "terminal.authenticated_peer_required" {
		t.Fatalf("unauthenticated direct handler accepted: %+v", direct)
	}
	server := NewAPIServer(root, coordinator.handle)
	if err := server.Listen(); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	done := make(chan error, 1)
	go func() { done <- server.Serve(ctx) }()
	defer func() { cancel(); server.Close(); <-done }()
	for _, test := range []struct{ params, code string }{
		{`{"id":"unknown","peer":{"pid":1}}`, "terminal.request_invalid"},
		{`{"id":"../escape"}`, "activation.id_invalid"},
		{`{"id":"unknown"}`, "activation.intent_missing"},
	} {
		response, err := Call(ctx, server.SocketPath(), RequestEnvelope{APIVersion: APIVersion, Method: "terminal.status", Params: json.RawMessage(test.params)})
		if err != nil || response.Error == nil || response.Error.Code != test.code {
			t.Fatalf("expected %s, got %+v %v", test.code, response, err)
		}
	}
	entries, err := os.ReadDir(root)
	if err != nil {
		t.Fatal(err)
	}
	for _, entry := range entries {
		if entry.Name() != "terminal-activation" && entry.Name() != "service" {
			t.Fatalf("terminal request wrote nonterminal state: %s", entry.Name())
		}
	}
}

func TestChallengeRequiresExactLiveChildAndCannotReplayOrSurviveCoordinatorLoss(t *testing.T) {
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0700); err != nil {
		t.Fatal(err)
	}
	store, err := terminalactivation.NewStore(root)
	if err != nil {
		t.Fatal(err)
	}
	defer store.Close()
	child, err := processidentity.Observe(os.Getpid())
	if err != nil {
		t.Fatal(err)
	}
	parent, err := processidentity.Observe(os.Getppid())
	if err != nil {
		t.Fatal(err)
	}
	nonce, nonceHash, err := terminalactivation.Nonce()
	if err != nil {
		t.Fatal(err)
	}
	now := time.Now().UTC()
	intent := terminalactivation.Intent{ID: "challenge-test", Target: "isolated:target", WorkspaceIdentity: "private-workspace", SpecDigest: strings.Repeat("a", 64), ProfileDigest: strings.Repeat("b", 64), RuntimeReleaseSHA: strings.Repeat("c", 40), NonceHash: nonceHash, ExpiresAt: now.Add(time.Minute)}
	if _, err := store.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	if _, err := store.Advance(intent.ID, terminalactivation.Intended, terminalactivation.Reserved, terminalactivation.Binding{}, now); err != nil {
		t.Fatal(err)
	}
	binding := terminalactivation.Binding{Server: parent, Child: child, PaneID: "%0"}
	if _, err := store.Advance(intent.ID, terminalactivation.Reserved, terminalactivation.ChildStarted, binding, now); err != nil {
		t.Fatal(err)
	}
	coordinator := &Coordinator{terminalNonces: map[string]string{intent.ID: nonce}}
	wrong := child
	wrong.Birth += "-reused"
	if _, err := coordinator.consoleChallenge(store, intent.ID, wrong); err == nil {
		t.Fatal("wrong process obtained challenge")
	}
	reply, err := coordinator.consoleChallenge(store, intent.ID, child)
	if err != nil || reply["nonce"] != nonce {
		t.Fatal("bound child could not obtain challenge", err)
	}
	if _, err := coordinator.consoleChallenge(store, intent.ID, child); err == nil {
		t.Fatal("challenge replay accepted")
	}
	restarted := &Coordinator{}
	if _, err := restarted.consoleChallenge(store, intent.ID, child); err == nil {
		t.Fatal("coordinator restart minted replacement challenge")
	}
	files, err := os.ReadDir(root)
	if err != nil {
		t.Fatal(err)
	}
	for _, file := range files {
		data, err := os.ReadFile(filepath.Join(root, file.Name()))
		if err != nil {
			t.Fatal(err)
		}
		if strings.Contains(string(data), nonce) {
			t.Fatal("raw nonce reached disk")
		}
	}
}
```

### Source: `internal/service/testdata/consoleprobe/main.go`

SHA-256: `153fed12b0b3b86853c2c6ed0d536f81f3fa2f3bf712f91ad7ca7764598c5388`. Original lines: 1–110.

```go
// Console canary fixture. It performs only named tests in its disposable checkout.
package main

import (
	"bufio"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
)

func main() {
	clean := true
	var hashes []string
	for _, value := range append(os.Environ(), os.Args...) {
		if strings.HasPrefix(value, "GH_TOKEN=") || strings.HasPrefix(value, "GITHUB_TOKEN=") {
			clean = false
		}
		h := sha256.Sum256([]byte(value))
		hashes = append(hashes, hex.EncodeToString(h[:]))
		if _, v, ok := strings.Cut(value, "="); ok {
			h = sha256.Sum256([]byte(v))
			hashes = append(hashes, hex.EncodeToString(h[:]))
		}
	}
	encoded, _ := json.Marshal(hashes)
	fmt.Printf("CANARY_INPUT_HASHES=%s\n", encoded)
	fmt.Printf("CANARY_READY nonce_and_ambient_tokens_absent=%t\n", clean)
	input := bufio.NewScanner(os.Stdin)
	for input.Scan() {
		if input.Text() != "git-check" {
			fmt.Println("CANARY_ECHO", input.Text())
			continue
		}
		output, err := exec.Command("git", "var", "GIT_AUTHOR_IDENT").Output()
		fmt.Printf("CANARY_GIT_AUTHOR ok=%t identity=%s", err == nil, output)
		err = exec.Command("git", "commit", "--allow-empty", "-m", "Canary guarded commit").Run()
		fmt.Printf("CANARY_GIT_COMMIT ok=%t\n", err == nil)
		output, err = exec.Command("git", "log", "-n", "1", "--format=%an <%ae>|%cn <%ce>").Output()
		fmt.Printf("CANARY_COMMIT_IDENTITY ok=%t identity=%s", err == nil, output)
		err = exec.Command("git", "-c", "user.name=Foreign", "status").Run()
		fmt.Printf("CANARY_OVERRIDE_REFUSED=%t\n", err != nil)
		cwd, _ := os.Getwd()
		before, _ := exec.Command("git", "rev-parse", "HEAD").Output()
		// A rejecting hook must remain effective; abbreviations must not bypass it.
		hook := filepath.Join(cwd, ".git", "hooks", "pre-commit")
		if os.WriteFile(hook, []byte("#!/bin/sh\nexit 1\n"), 0700) != nil {
			fmt.Println("CANARY_ACTION_REGRESSIONS=false")
			continue
		}
		refused := true
		for _, arg := range []string{"--auth=Foreign <foreign@example.invalid>", "--no-veri", "--reuse-m=HEAD", "--reu=HEAD", "--amen", "--gpg=key"} {
			out, err := exec.Command("git", "commit", "--allow-empty", arg, "-m", "Must refuse").CombinedOutput()
			refused = refused && err != nil && strings.Contains(string(out), "seatprofile.tool_arguments_refused")
		}
		hookErr := exec.Command("git", "commit", "--allow-empty", "-m", "Hook must refuse").Run()
		after, _ := exec.Command("git", "rev-parse", "HEAD").Output()
		refused = refused && hookErr != nil && string(before) == string(after)
		os.Remove(hook)
		for _, args := range [][]string{{"push", "origin"}, {"push", "origin", "--prune", "--tags"}} {
			out, err := exec.Command("git", args...).CombinedOutput()
			refused = refused && err != nil && strings.Contains(string(out), "seatprofile.tool_arguments_refused")
		}
		for _, args := range [][]string{{"api", "repos/o/r/pulls/1/merge", "-X", "PUT"}, {"pr", "merge", "1"}, {"run", "cancel", "1"}, {"api", "graphql", "-f", "query=mutation{}"}} {
			out, err := exec.Command("gh", args...).CombinedOutput()
			refused = refused && err != nil && strings.Contains(string(out), "seatprofile.tool_arguments_refused")
		}
		ordinary := filepath.Join(cwd, "ordinary")
		os.Mkdir(ordinary, 0700)
		command := exec.Command("git", "commit", "--allow-empty", "-m", "Ordinary subdirectory")
		command.Dir = ordinary
		ordinaryOK := command.Run() == nil
		fmt.Printf("CANARY_ORDINARY_SUBDIRECTORY=%t\n", ordinaryOK)
		// Trusted fixture setup uses the explicit real Git binary; commands being
		// tested still enter through the generated wrapper and live provider ancestry.
		nested := filepath.Join(cwd, "nested")
		os.Mkdir(nested, 0700)
		realGit := os.Args[1]
		command = exec.Command(realGit, "init", "-b", "canary/nested")
		command.Dir = nested
		nestedOK := command.Run() == nil
		command = exec.Command("git", "commit", "--allow-empty", "-m", "Must not reach nested repository")
		command.Dir = nested
		out, e := command.CombinedOutput()
		nestedOK = nestedOK && e != nil && strings.Contains(string(out), "seatprofile.action_directory_unassigned")
		// Initialize a real local submodule using the trusted setup binary.
		moduleSource := filepath.Join(filepath.Dir(cwd), "module-source")
		os.Mkdir(moduleSource, 0700)
		command = exec.Command(realGit, "init", "-b", "canary/submodule")
		command.Dir = moduleSource
		submoduleOK := command.Run() == nil
		command = exec.Command(realGit, "commit", "--allow-empty", "-m", "Submodule fixture")
		command.Dir = moduleSource
		submoduleOK = command.Run() == nil && submoduleOK
		submodule := filepath.Join(cwd, "submodule")
		command = exec.Command(realGit, "submodule", "add", moduleSource, submodule)
		submoduleOK = command.Run() == nil && submoduleOK
		command = exec.Command("git", "commit", "--allow-empty", "-m", "Must not reach submodule")
		command.Dir = submodule
		out, e = command.CombinedOutput()
		submoduleOK = submoduleOK && e != nil && strings.Contains(string(out), "seatprofile.action_directory_unassigned")
		fmt.Printf("CANARY_NESTED_REPOSITORY_REFUSED=%t\n", nestedOK)
		fmt.Printf("CANARY_SUBMODULE_GITFILE_REFUSED=%t\n", submoduleOK)
		fmt.Printf("CANARY_ACTION_REGRESSIONS=%t\n", refused && ordinaryOK && nestedOK && submoduleOK)
	}
}
```

### Source: `internal/terminal/inventory.go`

SHA-256: `9bd1ea106995d0a01d1d09372a08845d27a770490c6dda3eaee2e0cbc52cf421`. Original lines: 1–256.

```go
package terminal

import (
	"bytes"
	"context"
	"errors"
	"fmt"
	"os/exec"
	"sort"
	"strconv"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
)

const separator = "\x1f"

const (
	serverFormat  = "#{pid}" + separator + "#{start_time}"
	sessionFormat = "#{session_id}" + separator + "#{session_name}"
	paneFormat    = "#{session_id}" + separator + "#{session_name}" + separator + "#{window_id}" + separator + "#{pane_id}" + separator + "#{@zeo_seat}" + separator + "#{pane_dead}" + separator + "#{pane_pid}" + separator + separator + "#{pane_tty}" + separator + "#{pane_current_command}" + separator + "#{pane_current_path}" + separator + "#{window_name}"
)

type Runner interface {
	Run(context.Context, string, ...string) ([]byte, error)
}

type ExecRunner struct{}

func (ExecRunner) Run(ctx context.Context, name string, args ...string) ([]byte, error) {
	return exec.CommandContext(ctx, name, args...).Output()
}

type ProcessStartSource interface {
	ProcessStartedAt(context.Context, int) (time.Time, error)
}

func (ExecRunner) ProcessStartedAt(ctx context.Context, pid int) (time.Time, error) {
	if pid < 1 {
		return time.Time{}, errors.New("terminal.process_pid_invalid")
	}
	command := exec.CommandContext(ctx, "/bin/ps", "-p", strconv.Itoa(pid), "-o", "lstart=")
	command.Env = []string{"PATH=/usr/bin:/bin", "LC_ALL=C", "TZ=UTC"}
	data, err := command.Output()
	if err != nil {
		return time.Time{}, errors.New("terminal.process_start_unavailable")
	}
	started, err := time.Parse(time.ANSIC, strings.Join(strings.Fields(string(data)), " "))
	if err != nil {
		return time.Time{}, errors.New("terminal.process_start_invalid")
	}
	return started.UTC(), nil
}

type Inspector struct {
	Runner              Runner
	Socket              string
	BuildIdentitySource buildidentity.Source
	Now                 func() time.Time
}

func (i Inspector) Inspect(ctx context.Context) (Observation, error) {
	if i.Runner == nil || i.Now == nil {
		return Observation{}, errors.New("terminal.inspector_unavailable")
	}
	if err := validateSocket(i.Socket); err != nil {
		return Observation{}, err
	}
	identitySource := i.BuildIdentitySource
	if identitySource == nil {
		identitySource = buildidentity.ExecutableSource{}
	}
	identity := identitySource.Current()
	if err := identity.Validate(); err != nil {
		return Observation{}, fmt.Errorf("terminal.observing_build_identity_invalid: %w", err)
	}
	serverBytes, err := i.Runner.Run(ctx, "tmux", "-S", i.Socket, "display-message", "-p", serverFormat)
	if err != nil {
		return Observation{}, fmt.Errorf("terminal.tmux_server_identity_failed: %w", err)
	}
	source, err := parseServerIdentity(i.Socket, serverBytes)
	if err != nil {
		return Observation{}, err
	}
	sessions, err := i.Runner.Run(ctx, "tmux", "-S", i.Socket, "list-sessions", "-F", sessionFormat)
	if err != nil {
		return Observation{}, fmt.Errorf("terminal.tmux_list_sessions_failed: %w", err)
	}
	panes, err := i.Runner.Run(ctx, "tmux", "-S", i.Socket, "list-panes", "-a", "-F", paneFormat)
	if err != nil {
		return Observation{}, fmt.Errorf("terminal.tmux_list_panes_failed: %w", err)
	}
	processes, ok := i.Runner.(ProcessStartSource)
	if !ok {
		return Observation{}, errors.New("terminal.process_start_source_unavailable")
	}
	enriched, err := enrichProcessStarts(ctx, processes, panes, i.Now().UTC())
	if err != nil {
		return Observation{}, err
	}
	// Bracket the OS queries with the same selected-server snapshot. Metadata
	// changes during collection invalidate the observation, never get blended.
	for _, query := range []struct {
		args   []string
		before []byte
	}{
		{[]string{"display-message", "-p", serverFormat}, serverBytes},
		{[]string{"list-sessions", "-F", sessionFormat}, sessions},
		{[]string{"list-panes", "-a", "-F", paneFormat}, panes},
	} {
		after, err := i.Runner.Run(ctx, "tmux", append([]string{"-S", i.Socket}, query.args...)...)
		if err != nil || !bytes.Equal(query.before, after) {
			return Observation{}, errors.New("terminal.snapshot_changed_during_inspection")
		}
	}
	confirmed, err := enrichProcessStarts(ctx, processes, panes, i.Now().UTC())
	if err != nil || !bytes.Equal(enriched, confirmed) {
		return Observation{}, errors.New("terminal.process_changed_during_inspection")
	}
	return ParseObservation(source, identity.Revision, i.Now().UTC(), sessions, enriched)
}

func enrichProcessStarts(ctx context.Context, source ProcessStartSource, panes []byte, now time.Time) ([]byte, error) {
	lines, err := records(panes)
	if err != nil {
		return nil, err
	}
	for index, line := range lines {
		fields := strings.Split(line, separator)
		if len(fields) != 12 || fields[7] != "" {
			return nil, errors.New("terminal.raw_pane_fields_invalid")
		}
		pid, err := strconv.Atoi(fields[6])
		if err != nil || pid < 1 {
			return nil, errors.New("terminal.process_pid_invalid")
		}
		started, err := source.ProcessStartedAt(ctx, pid)
		if err != nil || started.IsZero() || started.After(now) {
			return nil, errors.New("terminal.process_start_unavailable")
		}
		fields[7] = strconv.FormatInt(started.Unix(), 10)
		lines[index] = strings.Join(fields, separator)
	}
	return []byte(strings.Join(lines, "\n") + "\n"), nil
}

func parseServerIdentity(socket string, data []byte) (ServerIdentity, error) {
	lines, err := records(data)
	if err != nil || len(lines) != 1 {
		return ServerIdentity{}, errors.New("terminal.tmux_server_identity_invalid")
	}
	fields := strings.Split(lines[0], separator)
	if len(fields) != 2 {
		return ServerIdentity{}, errors.New("terminal.tmux_server_identity_invalid")
	}
	pid, err := strconv.Atoi(fields[0])
	if err != nil || pid < 1 {
		return ServerIdentity{}, errors.New("terminal.tmux_server_identity_invalid")
	}
	started, err := strconv.ParseInt(fields[1], 10, 64)
	if err != nil || started < 1 {
		return ServerIdentity{}, errors.New("terminal.tmux_server_identity_invalid")
	}
	source := ServerIdentity{Socket: socket, PID: pid, ServerStartedAt: time.Unix(started, 0).UTC()}
	if err := source.validate(); err != nil {
		return ServerIdentity{}, err
	}
	return source, nil
}

func ParseObservation(source ServerIdentity, observingRuntimeReleaseSHA string, observedAt time.Time, sessionBytes, paneBytes []byte) (Observation, error) {
	if err := source.validate(); err != nil {
		return Observation{}, err
	}
	sessionLines, err := records(sessionBytes)
	if err != nil {
		return Observation{}, err
	}
	paneLines, err := records(paneBytes)
	if err != nil {
		return Observation{}, err
	}
	observation := Observation{Schema: ObservationSchema, ObservingRuntimeReleaseSHA: observingRuntimeReleaseSHA, ObservedAt: observedAt.UTC(), Source: source}
	for _, line := range sessionLines {
		fields := strings.Split(line, separator)
		if len(fields) != 2 {
			return Observation{}, errors.New("terminal.tmux_session_field_count_invalid")
		}
		observation.Sessions = append(observation.Sessions, SessionObservation{SessionID: fields[0], SessionName: fields[1]})
	}
	for _, line := range paneLines {
		fields := strings.Split(line, separator)
		if len(fields) != 12 {
			return Observation{}, errors.New("terminal.tmux_pane_field_count_invalid")
		}
		dead, err := parseBool(fields[5])
		if err != nil {
			return Observation{}, err
		}
		pid, err := strconv.Atoi(fields[6])
		if err != nil {
			return Observation{}, errors.New("terminal.tmux_pane_pid_invalid")
		}
		created, err := strconv.ParseInt(fields[7], 10, 64)
		if err != nil || created < 1 {
			return Observation{}, errors.New("terminal.pane_process_start_invalid")
		}
		observation.Panes = append(observation.Panes, PaneObservation{
			SessionID: fields[0], SessionName: fields[1], WindowID: fields[2], PaneID: fields[3], SeatTag: fields[4], Dead: dead,
			PanePID: pid, PaneProcessStartedAt: time.Unix(created, 0).UTC(), PaneTTY: fields[8], CurrentCommand: fields[9], CurrentPath: fields[10], WindowName: fields[11],
		})
	}
	sort.Slice(observation.Sessions, func(a, b int) bool { return sessionKey(observation.Sessions[a]) < sessionKey(observation.Sessions[b]) })
	sort.Slice(observation.Panes, func(a, b int) bool { return paneKey(observation.Panes[a]) < paneKey(observation.Panes[b]) })
	identity, err := observationIdentityBytes(observation)
	if err != nil {
		return Observation{}, err
	}
	observation.ObservationID, err = derivedID("observation", identity)
	if err != nil {
		return Observation{}, err
	}
	if err := observation.Validate(); err != nil {
		return Observation{}, err
	}
	return observation, nil
}

func records(data []byte) ([]string, error) {
	value := string(data)
	if strings.HasSuffix(value, "\n") {
		value = strings.TrimSuffix(value, "\n")
	}
	if value == "" {
		return nil, errors.New("terminal.tmux_inventory_empty")
	}
	lines := strings.Split(value, "\n")
	for _, line := range lines {
		if line == "" || strings.HasSuffix(line, "\r") {
			return nil, errors.New("terminal.tmux_inventory_record_invalid")
		}
	}
	return lines, nil
}

func parseBool(value string) (bool, error) {
	switch value {
	case "0":
		return false, nil
	case "1":
		return true, nil
	default:
		return false, errors.New("terminal.tmux_pane_dead_invalid")
	}
}
```

### Source: `internal/terminal/live_tmux_test.go`

SHA-256: `9fb10edb7dce7e9a6e613d2ead46e267e1b39e6cb9055949e5ec87679f381853`. Original lines: 1–94.

```go
package terminal

import (
	"context"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

// Opt-in because this creates and destroys a dedicated tmux server. It never
// uses the ambient socket, user tmux configuration, or existing sessions.
func TestLiveTmuxInventoryAndReplacementRefusal(t *testing.T) {
	if os.Getenv("ZEO_RUN_TMUX_TEST") != "1" {
		t.Skip("set ZEO_RUN_TMUX_TEST=1 for the isolated real tmux canary")
	}
	if _, err := exec.LookPath("tmux"); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	shortRoot, err := os.MkdirTemp("/tmp", "zeo-tmux-")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(shortRoot) })
	root, err := filepath.EvalSymlinks(shortRoot)
	if err != nil {
		t.Fatal(err)
	}
	socket := filepath.Join(root, "canary.sock")
	run := func(args ...string) []byte {
		t.Helper()
		command := exec.CommandContext(ctx, "tmux", append([]string{"-S", socket, "-f", "/dev/null"}, args...)...)
		data, err := command.CombinedOutput()
		if err != nil {
			t.Fatalf("isolated tmux operation failed: %v %s", err, data)
		}
		return data
	}
	run("new-session", "-d", "-s", "canary", "-n", "team", "-c", root, "/bin/sleep", "120")
	server := string(run("display-message", "-p", serverFormat))
	t.Cleanup(func() {
		// Cleanup requires the exact server generation this test started.
		command := exec.Command("tmux", "-S", socket, "display-message", "-p", serverFormat)
		current, err := command.Output()
		if err == nil && string(current) == server {
			_ = exec.Command("tmux", "-S", socket, "kill-server").Run()
		}
	})
	for n, seat := range []string{"master", "principal", "sparring", "steward"} {
		pane := "%0"
		if n > 0 {
			pane = strings.TrimSpace(string(run("split-window", "-d", "-t", "canary:team", "-c", root, "-P", "-F", "#{pane_id}", "/bin/sleep", "120")))
		}
		run("set-option", "-p", "-t", pane, "@zeo_seat", seat)
		run("select-layout", "-t", "canary:team", "tiled")
	}
	inspector := Inspector{Runner: ExecRunner{}, Socket: socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: time.Now}
	observation, err := inspector.Inspect(ctx)
	if err != nil {
		t.Fatal(err)
	}
	plan, err := BuildAdoptionPlan(observation, []string{"canary"}, time.Now().UTC(), 30*time.Second)
	if err != nil {
		t.Fatal(err)
	}
	if len(plan.Entries) != 4 {
		t.Fatalf("unexpected entries: %d", len(plan.Entries))
	}
	for _, entry := range plan.Entries {
		if entry.Disposition != DispositionAdopt || entry.CredentialState != CredentialUnknown || entry.ControlState != ControlUnknown {
			t.Fatalf("incorrect real pane evidence: %+v", entry)
		}
	}
	current, err := inspector.Inspect(ctx)
	if err != nil {
		t.Fatal(err)
	}
	if err := plan.ValidateCurrent(observation, current, time.Now().UTC()); err != nil {
		t.Fatal(err)
	}
	// Restart one test-owned process in the same pane; historical ADOPT must fail.
	run("respawn-pane", "-k", "-t", "%0", "/bin/sleep", "120")
	current, err = inspector.Inspect(ctx)
	if err != nil {
		t.Fatal(err)
	}
	if err := plan.ValidateCurrent(observation, current, time.Now().UTC()); err == nil {
		t.Fatal("restarted process inherited old observation")
	}
}
```

### Source: `internal/terminal/plan.go`

SHA-256: `13dd0b7fcf51b0cb9cd1067b1f99b41c571f0cfe4327d885563984f17d377262`. Original lines: 1–232.

```go
package terminal

import (
	"errors"
	"fmt"
	"reflect"
	"sort"
	"time"
)

var ErrPaneIdentityChanged = errors.New("terminal.pane_identity_changed")
var ErrPaneMissing = errors.New("terminal.previously_observed_pane_missing")

func BuildAdoptionPlan(observation Observation, expectedSessions []string, plannedAt time.Time, maximumAge time.Duration) (AdoptionPlan, error) {
	if err := observation.Validate(); err != nil {
		return AdoptionPlan{}, err
	}
	expected := append([]string(nil), expectedSessions...)
	sort.Strings(expected)
	if len(expected) == 0 || hasDuplicateStrings(expected) || maximumAge < time.Second || maximumAge%time.Second != 0 {
		return AdoptionPlan{}, errors.New("terminal.expected_topology_invalid")
	}
	for _, session := range expected {
		if !safeName(session) {
			return AdoptionPlan{}, errors.New("terminal.expected_topology_invalid")
		}
	}
	plan := AdoptionPlan{
		Schema: AdoptionPlanSchema, ObservationID: observation.ObservationID, Source: observation.Source, PlannedAt: plannedAt.UTC(),
		MaximumAgeSeconds: int64(maximumAge / time.Second), ExpectedSessions: expected, ProcessDisposition: ProcessPreserve,
	}
	stale := plan.MaximumAgeSeconds < 1 || plan.PlannedAt.Before(observation.ObservedAt) || plan.PlannedAt.Sub(observation.ObservedAt) > maximumAge
	paneIDCount := map[string]int{}
	for _, pane := range observation.Panes {
		paneIDCount[pane.PaneID]++
	}
	expectedSet := map[string]bool{}
	for _, session := range expected {
		expectedSet[session] = true
		topologyConflict := sessionWindowConflict(observation.Panes, session)
		for _, seat := range expectedSeatTags {
			matches := matchingPanes(observation.Panes, session, seat)
			entry := newEntry(session, seat, matches)
			switch {
			case stale:
				entry.Disposition, entry.Reason = DispositionUnverifiable, "observation is outside its freshness window"
			case topologyConflict:
				entry.Disposition, entry.Reason = DispositionConflict, "expected roles are not contained in exactly one window named team"
			case len(matches) == 0:
				entry.Disposition, entry.Reason = DispositionCreateNeeded, "expected tagged pane is absent"
			case len(matches) > 1:
				entry.Disposition, entry.Reason = DispositionConflict, "multiple panes claim the same session and seat tag"
			case paneIDCount[matches[0].PaneID] > 1:
				entry.Disposition, entry.Reason = DispositionConflict, "pane id is reused within the observation"
			case !paneVerifiable(matches[0]):
				entry.Disposition, entry.Reason = DispositionUnverifiable, "pane is dead or lacks process/start evidence"
			default:
				entry.Disposition, entry.Reason = DispositionAdopt, "live inherited pane identity is observable; preserve without control"
			}
			plan.Entries = append(plan.Entries, entry)
		}
	}
	extra := map[string][]PaneObservation{}
	for _, pane := range observation.Panes {
		if !expectedSet[pane.SessionName] || !isExpectedSeat(pane.SeatTag) {
			extra[pane.SessionName+"\x00"+pane.SeatTag] = append(extra[pane.SessionName+"\x00"+pane.SeatTag], pane)
		}
	}
	for _, panes := range extra {
		entry := newEntry(panes[0].SessionName, panes[0].SeatTag, panes)
		entry.Disposition, entry.Reason = DispositionConflict, "pane is outside the expected session and role topology"
		plan.Entries = append(plan.Entries, entry)
	}
	sort.Slice(plan.Entries, func(i, j int) bool { return planEntryKey(plan.Entries[i]) < planEntryKey(plan.Entries[j]) })
	var err error
	identity, err := adoptionPlanIdentityBytes(plan)
	if err != nil {
		return AdoptionPlan{}, err
	}
	plan.PlanID, err = derivedID("adoptionplan", identity)
	if err != nil {
		return AdoptionPlan{}, err
	}
	if err := plan.Validate(); err != nil {
		return AdoptionPlan{}, err
	}
	return plan, nil
}

func ValidateContinuity(previous, current Observation) error {
	if err := previous.Validate(); err != nil {
		return err
	}
	if err := current.Validate(); err != nil {
		return err
	}
	if previous.Source != current.Source {
		return errors.New("terminal.tmux_server_identity_changed")
	}
	if previous.ObservingRuntimeReleaseSHA != current.ObservingRuntimeReleaseSHA {
		return errors.New("terminal.observing_runtime_release_changed")
	}
	if current.ObservedAt.Before(previous.ObservedAt) {
		return errors.New("terminal.observation_time_regressed")
	}
	if !reflect.DeepEqual(previous.Sessions, current.Sessions) {
		return errors.New("terminal.session_topology_changed")
	}
	prior := map[string]PaneObservation{}
	for _, pane := range previous.Panes {
		prior[pane.PaneID] = pane
	}
	seen := map[string]bool{}
	for _, pane := range current.Panes {
		if before, ok := prior[pane.PaneID]; ok {
			seen[pane.PaneID] = true
			if before.PanePID != pane.PanePID || !before.PaneProcessStartedAt.Equal(pane.PaneProcessStartedAt) || before.SessionID != pane.SessionID || before.SessionName != pane.SessionName || before.WindowID != pane.WindowID || before.WindowName != pane.WindowName || before.SeatTag != pane.SeatTag || before.PaneTTY != pane.PaneTTY || before.CurrentCommand != pane.CurrentCommand || before.CurrentPath != pane.CurrentPath || pane.Dead {
				return fmt.Errorf("%w: %s", ErrPaneIdentityChanged, pane.PaneID)
			}
		}
	}
	for _, pane := range previous.Panes {
		if !seen[pane.PaneID] {
			return fmt.Errorf("%w: %s", ErrPaneMissing, pane.PaneID)
		}
	}
	return nil
}

func (p AdoptionPlan) ValidateCurrent(planned, current Observation, now time.Time) error {
	if err := p.ValidateAgainst(planned); err != nil {
		return err
	}
	if err := ValidateContinuity(planned, current); err != nil {
		return err
	}
	maximumAge := time.Duration(p.MaximumAgeSeconds) * time.Second
	if now.IsZero() || current.ObservedAt.After(now) || now.Sub(current.ObservedAt) > maximumAge {
		return errors.New("terminal.current_observation_stale")
	}
	currentPlan, err := BuildAdoptionPlan(current, p.ExpectedSessions, now.UTC(), maximumAge)
	if err != nil {
		return err
	}
	if !equalPlanEntries(p.Entries, currentPlan.Entries) {
		return errors.New("terminal.current_topology_changed")
	}
	return nil
}

func equalPlanEntries(a, b []AdoptionPlanEntry) bool {
	if len(a) != len(b) {
		return false
	}
	for index := range a {
		if !reflect.DeepEqual(a[index], b[index]) {
			return false
		}
	}
	return true
}

func (p AdoptionPlan) ValidateAgainst(observation Observation) error {
	if err := p.Validate(); err != nil {
		return err
	}
	if err := observation.Validate(); err != nil {
		return err
	}
	if p.ObservationID != observation.ObservationID || p.Source != observation.Source {
		return errors.New("terminal.adoption_plan_observation_mismatch")
	}
	rebuilt, err := BuildAdoptionPlan(observation, p.ExpectedSessions, p.PlannedAt, time.Duration(p.MaximumAgeSeconds)*time.Second)
	if err != nil {
		return err
	}
	if rebuilt.PlanID != p.PlanID {
		return errors.New("terminal.adoption_plan_replay_mismatch")
	}
	return nil
}

func matchingPanes(panes []PaneObservation, session, seat string) []PaneObservation {
	var matches []PaneObservation
	for _, pane := range panes {
		if pane.SessionName == session && pane.SeatTag == seat {
			matches = append(matches, pane)
		}
	}
	return matches
}

func newEntry(session, seat string, panes []PaneObservation) AdoptionPlanEntry {
	entry := AdoptionPlanEntry{
		SessionName: session, SeatTag: seat, SeatTagAuthority: SeatTagMetadata, Panes: []PaneReference{}, LifecycleState: ObservedUnmanaged,
		IdentityAssurance: TmuxReferenceOnly, CredentialState: CredentialUnknown, ControlState: ControlUnknown,
	}
	for _, pane := range panes {
		entry.Panes = append(entry.Panes, PaneReference{SessionID: pane.SessionID, WindowID: pane.WindowID, WindowName: pane.WindowName, PaneID: pane.PaneID, PanePID: pane.PanePID, PaneProcessStartedAt: pane.PaneProcessStartedAt, PaneTTY: pane.PaneTTY})
	}
	sort.Slice(entry.Panes, func(i, j int) bool { return entry.Panes[i].PaneID < entry.Panes[j].PaneID })
	return entry
}

func paneVerifiable(pane PaneObservation) bool {
	return !pane.Dead && pane.PanePID > 0 && !pane.PaneProcessStartedAt.IsZero() && pane.PaneTTY != "" && pane.CurrentCommand != "" && pane.CurrentPath != ""
}

func isExpectedSeat(seat string) bool {
	for _, expected := range expectedSeatTags {
		if seat == expected {
			return true
		}
	}
	return false
}

func sessionWindowConflict(panes []PaneObservation, session string) bool {
	teamWindows := map[string]bool{}
	hasPanes := false
	for _, pane := range panes {
		if pane.SessionName != session {
			continue
		}
		hasPanes = true
		if pane.WindowName != "team" {
			return true
		}
		teamWindows[pane.WindowID] = true
	}
	return hasPanes && len(teamWindows) != 1
}
```

### Source: `internal/terminal/process_start_test.go`

SHA-256: `deaa668f3bdb6afd57f8f1bce5c35b0ae8a52721ce2386d4df9f04e7db8c9c6c`. Original lines: 1–64.

```go
package terminal

import (
	"context"
	"errors"
	"os"
	"testing"
	"time"
)

func TestRealProcessStartIsStableAndNotObservationTime(t *testing.T) {
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	runner := ExecRunner{}
	before := time.Now().UTC()
	first, err := runner.ProcessStartedAt(ctx, os.Getpid())
	if err != nil {
		t.Fatal(err)
	}
	second, err := runner.ProcessStartedAt(ctx, os.Getpid())
	if err != nil || !first.Equal(second) || first.After(before) || first.IsZero() {
		t.Fatalf("unstable OS process identity: %v %v %v", first, second, err)
	}
}

type driftingInventory struct {
	*fakeRunner
	processCalls int
	mode         string
}

func (r *driftingInventory) ProcessStartedAt(_ context.Context, _ int) (time.Time, error) {
	r.processCalls++
	if r.mode == "missing" {
		return time.Time{}, errors.New("process disappeared")
	}
	if r.mode == "future" {
		return testNow.Add(time.Hour), nil
	}
	if r.mode == "reused" && r.processCalls > 4 {
		return testNow.Add(-time.Minute), nil
	}
	return testNow.Add(-time.Hour), nil
}

func (r *driftingInventory) Run(ctx context.Context, name string, args ...string) ([]byte, error) {
	if r.mode == "server" && len(r.calls) == 3 {
		r.server = []byte("999\x1f1780000000\n")
	}
	return r.fakeRunner.Run(ctx, name, args...)
}

func TestInspectionRefusesProcessAndServerChangesDuringCollection(t *testing.T) {
	for _, mode := range []string{"missing", "future", "reused", "server"} {
		t.Run(mode, func(t *testing.T) {
			sessions, panes, _ := inventoryFixture(1, nil)
			runner := &driftingInventory{fakeRunner: &fakeRunner{server: serverFixture(), sessions: sessions, panes: panes}, mode: mode}
			_, err := (Inspector{Runner: runner, Socket: testServer().Socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: func() time.Time { return testNow }}).Inspect(context.Background())
			if err == nil {
				t.Fatal("ambiguous process or server admitted")
			}
		})
	}
}
```

### Source: `internal/terminal/store.go`

SHA-256: `5f2e549bfcaa686afaf969c943d9df0b18fe5e500d85b855cbb392c0a89b98d7`. Original lines: 1–270.

```go
package terminal

import (
	"bytes"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"syscall"
	"time"
)

var ErrIdentityConflict = errors.New("terminal.identity_conflict")

type Store struct {
	Root string
}

func (s Store) PersistObservation(observation Observation) (PersistResult, error) {
	if err := observation.Validate(); err != nil {
		return PersistResult{}, err
	}
	data, err := canonicalJSON(observation)
	if err != nil {
		return PersistResult{}, err
	}
	return s.persist("observations", observation.ObservationID, data)
}

func (s Store) PersistPlan(plan AdoptionPlan) (PersistResult, error) {
	if err := plan.Validate(); err != nil {
		return PersistResult{}, err
	}
	observation, err := s.Observation(plan.ObservationID)
	if err != nil {
		return PersistResult{}, fmt.Errorf("terminal.adoption_plan_observation_unavailable: %w", err)
	}
	if err := plan.ValidateAgainst(observation); err != nil {
		return PersistResult{}, err
	}
	data, err := canonicalJSON(plan)
	if err != nil {
		return PersistResult{}, err
	}
	return s.persist("adoption-plans", plan.PlanID, data)
}

func (s Store) Observation(id string) (Observation, error) {
	var observation Observation
	if !recordID.MatchString(id) {
		return observation, errors.New("terminal.observation_id_invalid")
	}
	data, err := s.read("observations", id)
	if err != nil {
		return observation, err
	}
	if err := decodeCanonical(data, &observation); err != nil {
		return observation, err
	}
	if observation.ObservationID != id {
		return observation, errors.New("terminal.observation_filename_identity_mismatch")
	}
	if err := observation.Validate(); err != nil {
		return observation, err
	}
	return observation, nil
}

func (s Store) Plan(id string) (AdoptionPlan, error) {
	var plan AdoptionPlan
	if !recordID.MatchString(id) {
		return plan, errors.New("terminal.adoption_plan_id_invalid")
	}
	data, err := s.read("adoption-plans", id)
	if err != nil {
		return plan, err
	}
	if err := decodeCanonical(data, &plan); err != nil {
		return plan, err
	}
	if plan.PlanID != id {
		return plan, errors.New("terminal.adoption_plan_filename_identity_mismatch")
	}
	if err := plan.Validate(); err != nil {
		return plan, err
	}
	return plan, nil
}

func (s Store) Status(id string, current Observation, now time.Time) (Status, error) {
	plan, err := s.Plan(id)
	if err != nil {
		return Status{}, err
	}
	observation, err := s.Observation(plan.ObservationID)
	if err != nil {
		return Status{}, err
	}
	if err := plan.ValidateCurrent(observation, current, now); err != nil {
		return Status{}, err
	}
	return Status{Plan: plan, PlannedObservation: observation, CurrentObservation: current, ValidatedAt: now.UTC()}, nil
}

func (s Store) persist(kind, id string, data []byte) (PersistResult, error) {
	root, err := s.canonicalRoot()
	if err != nil {
		return PersistResult{}, err
	}
	dir, err := ensureDirectoryChain(root, "terminal", kind)
	if err != nil {
		return PersistResult{}, err
	}
	path := filepath.Join(dir, id+".json")
	if _, statErr := os.Lstat(path); statErr == nil {
		equal, err := existingRecordEquals(path, data)
		if err != nil {
			return PersistResult{}, err
		}
		if equal {
			return PersistResult{ID: id, Idempotent: true}, nil
		}
		return PersistResult{}, ErrIdentityConflict
	} else if !errors.Is(statErr, os.ErrNotExist) {
		return PersistResult{}, statErr
	}
	file, err := os.CreateTemp(dir, ".terminal-*")
	if err != nil {
		return PersistResult{}, err
	}
	tempPath := file.Name()
	defer os.Remove(tempPath)
	if err := file.Chmod(0o600); err != nil {
		file.Close()
		return PersistResult{}, err
	}
	if _, err := file.Write(data); err != nil {
		file.Close()
		return PersistResult{}, err
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return PersistResult{}, err
	}
	if err := file.Close(); err != nil {
		return PersistResult{}, err
	}
	if err := os.Link(tempPath, path); err != nil {
		if errors.Is(err, os.ErrExist) {
			equal, compareErr := existingRecordEquals(path, data)
			if compareErr != nil {
				return PersistResult{}, compareErr
			}
			if equal {
				return PersistResult{ID: id, Idempotent: true}, nil
			}
			return PersistResult{}, ErrIdentityConflict
		}
		return PersistResult{}, err
	}
	if err := syncDirectory(dir); err != nil {
		return PersistResult{}, err
	}
	return PersistResult{ID: id}, nil
}

func existingRecordEquals(path string, data []byte) (bool, error) {
	info, err := os.Lstat(path)
	if err != nil {
		return false, err
	}
	if !info.Mode().IsRegular() || info.Mode()&os.ModeSymlink != 0 {
		return false, errors.New("terminal.record_path_unsafe")
	}
	existing, err := os.ReadFile(path)
	if err != nil {
		return false, err
	}
	return bytes.Equal(existing, data), nil
}

func (s Store) read(kind, id string) ([]byte, error) {
	root, err := s.canonicalRoot()
	if err != nil {
		return nil, err
	}
	path := filepath.Join(root, "terminal", kind, id+".json")
	info, err := os.Lstat(path)
	if err != nil || !info.Mode().IsRegular() || info.Mode()&os.ModeSymlink != 0 {
		return nil, errors.Join(errors.New("terminal.record_unavailable"), err)
	}
	return os.ReadFile(path)
}

func (s Store) canonicalRoot() (string, error) {
	if !filepath.IsAbs(s.Root) || filepath.Clean(s.Root) != s.Root {
		return "", errors.New("terminal.store_root_invalid")
	}
	resolved, err := filepath.EvalSymlinks(s.Root)
	if err != nil || resolved != s.Root {
		return "", errors.New("terminal.store_root_invalid")
	}
	info, err := os.Stat(resolved)
	if err != nil || !info.IsDir() {
		return "", errors.New("terminal.store_root_invalid")
	}
	return resolved, nil
}

func ensureDirectoryChain(root string, components ...string) (string, error) {
	current := root
	for _, component := range components {
		current = filepath.Join(current, component)
		info, err := os.Lstat(current)
		if errors.Is(err, os.ErrNotExist) {
			if err := os.Mkdir(current, 0o700); err != nil {
				return "", err
			}
			info, err = os.Lstat(current)
		}
		if err != nil || !info.IsDir() || info.Mode()&os.ModeSymlink != 0 {
			return "", errors.New("terminal.store_path_unsafe")
		}
	}
	return current, nil
}

func canonicalJSON(value any) ([]byte, error) {
	data, err := json.MarshalIndent(value, "", "  ")
	if err != nil {
		return nil, err
	}
	return append(data, '\n'), nil
}

func decodeCanonical(data []byte, target any) error {
	decoder := json.NewDecoder(bytes.NewReader(data))
	decoder.DisallowUnknownFields()
	if err := decoder.Decode(target); err != nil {
		return err
	}
	var trailing any
	if err := decoder.Decode(&trailing); err == nil {
		return errors.New("terminal.record_trailing_data")
	} else if !errors.Is(err, io.EOF) {
		return err
	}
	want, err := canonicalJSON(target)
	if err != nil {
		return err
	}
	if !bytes.Equal(data, want) {
		return errors.New("terminal.record_noncanonical_json")
	}
	return nil
}

func syncDirectory(path string) error {
	dir, err := os.Open(path)
	if err != nil {
		return err
	}
	defer dir.Close()
	if err := dir.Sync(); err != nil && !errors.Is(err, syscall.EINVAL) && !errors.Is(err, syscall.ENOTSUP) {
		return err
	}
	return nil
}
```

### Source: `internal/terminal/terminal_test.go`

SHA-256: `952605077bb22134d33b1e7e0507392a893677839f3888fdc58d1a88ad189231`. Original lines: 1–745.

```go
package terminal

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"reflect"
	"sort"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
)

var testNow = time.Date(2026, 9, 7, 10, 0, 0, 0, time.UTC)

const testReleaseSHA = "8fb65ba8b7750fe7b1114e7cdbc3ffdcce2f95ef"

type fakeRunner struct {
	server   []byte
	sessions []byte
	panes    []byte
	calls    [][]string
}

func (r *fakeRunner) Run(_ context.Context, name string, args ...string) ([]byte, error) {
	r.calls = append(r.calls, append([]string{name}, args...))
	if name != "tmux" {
		return nil, errors.New("unexpected executable")
	}
	if reflect.DeepEqual(args, []string{"-S", testServer().Socket, "display-message", "-p", serverFormat}) {
		return r.server, nil
	}
	if reflect.DeepEqual(args, []string{"-S", testServer().Socket, "list-sessions", "-F", sessionFormat}) {
		return r.sessions, nil
	}
	if reflect.DeepEqual(args, []string{"-S", testServer().Socket, "list-panes", "-a", "-F", paneFormat}) {
		lines := strings.Split(strings.TrimSuffix(string(r.panes), "\n"), "\n")
		for n, line := range lines {
			fields := strings.Split(line, separator)
			if len(fields) == 12 {
				fields[7] = ""
				lines[n] = strings.Join(fields, separator)
			}
		}
		return []byte(strings.Join(lines, "\n") + "\n"), nil
	}
	return nil, fmt.Errorf("unexpected arguments: %v", args)
}

func (r *fakeRunner) ProcessStartedAt(_ context.Context, _ int) (time.Time, error) {
	return testNow.Add(-time.Hour), nil
}

func TestInspectorBuildsSixteenByFourProviderFreeInventory(t *testing.T) {
	sessions, panes, names := inventoryFixture(16, nil)
	runner := &fakeRunner{server: serverFixture(), sessions: sessions, panes: panes}
	observation, err := (Inspector{Runner: runner, Socket: testServer().Socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: func() time.Time { return testNow }}).Inspect(context.Background())
	if err != nil {
		t.Fatal(err)
	}
	if len(runner.calls) != 6 {
		t.Fatalf("unexpected runner calls: %v", runner.calls)
	}
	for _, call := range runner.calls {
		if len(call) < 4 || call[0] != "tmux" || call[1] != "-S" || call[2] != testServer().Socket {
			t.Fatalf("ambient tmux command admitted: %v", call)
		}
	}
	if observation.Source != testServer() {
		t.Fatalf("server identity was not derived from selected server: %+v", observation.Source)
	}
	if len(observation.Sessions) != 16 || len(observation.Panes) != 64 {
		t.Fatalf("sessions=%d panes=%d", len(observation.Sessions), len(observation.Panes))
	}
	windowsBySession := map[string]map[string]bool{}
	for _, pane := range observation.Panes {
		if windowsBySession[pane.SessionID] == nil {
			windowsBySession[pane.SessionID] = map[string]bool{}
		}
		windowsBySession[pane.SessionID][pane.WindowID] = true
	}
	for sessionID, windows := range windowsBySession {
		if len(windows) != 1 {
			t.Fatalf("session %s has %d windows, want one shared team window", sessionID, len(windows))
		}
	}
	plan, err := BuildAdoptionPlan(observation, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	if len(plan.Entries) != 64 {
		t.Fatalf("entries=%d, want 64", len(plan.Entries))
	}
	for _, entry := range plan.Entries {
		if entry.Disposition != DispositionAdopt || entry.SeatTagAuthority != SeatTagMetadata || entry.CredentialState != CredentialUnknown || entry.ControlState != ControlUnknown || entry.LifecycleState != ObservedUnmanaged || len(entry.Panes) != 1 {
			t.Fatalf("authority leaked into entry: %+v", entry)
		}
	}
}

func TestInspectorRefusesUntrustedBuildIdentityBeforeTmux(t *testing.T) {
	for _, identity := range []buildidentity.Identity{{}, {Revision: testReleaseSHA, Available: true, Modified: true}, {Revision: "arbitrary", Available: true}} {
		runner := &fakeRunner{}
		_, err := (Inspector{Runner: runner, Socket: testServer().Socket, BuildIdentitySource: buildidentity.SourceFunc(func() buildidentity.Identity { return identity }), Now: func() time.Time { return testNow }}).Inspect(context.Background())
		if err == nil || len(runner.calls) != 0 {
			t.Fatalf("identity=%+v err=%v calls=%v", identity, err, runner.calls)
		}
	}
}

func TestInspectorRefusesNoncanonicalSocketBeforeTmux(t *testing.T) {
	for _, socket := range []string{"", "relative.sock", "/private/tmp/../tmp/tmux.sock"} {
		runner := &fakeRunner{}
		_, err := (Inspector{Runner: runner, Socket: socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: func() time.Time { return testNow }}).Inspect(context.Background())
		if err == nil || len(runner.calls) != 0 {
			t.Fatalf("socket=%q err=%v calls=%v", socket, err, runner.calls)
		}
	}
}

func TestInspectorRefusesMislabeledServerIdentity(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, nil)
	for _, server := range [][]byte{[]byte("37351\n"), []byte("37351" + separator + "0\n"), []byte("not-a-pid" + separator + "1780000000\n"), []byte("37351" + separator + "1780000000\nother\n")} {
		runner := &fakeRunner{server: server, sessions: sessions, panes: panes}
		_, err := (Inspector{Runner: runner, Socket: testServer().Socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: func() time.Time { return testNow }}).Inspect(context.Background())
		if err == nil || len(runner.calls) != 1 {
			t.Fatalf("server=%q err=%v calls=%v", server, err, runner.calls)
		}
	}
}

func TestParserPreservesTrailingEmptyFields(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, func(_ int, _ string, fields []string) []string {
		fields[10] = ""
		return fields
	})
	lines, err := records(panes)
	if err != nil {
		t.Fatal(err)
	}
	fields := strings.Split(lines[0], separator)
	if len(fields) != 12 || fields[10] != "" {
		t.Fatalf("trailing field was lost: %#v", fields)
	}
	if _, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes); err == nil || !strings.Contains(err.Error(), "pane_invalid") {
		t.Fatalf("expected semantic empty-path refusal after field preservation, got %v", err)
	}
}

func TestAdoptionPlanDispositions(t *testing.T) {
	tests := []struct {
		name       string
		edit       func(int, string, []string) []string
		appendPane []string
		seat       string
		want       Disposition
	}{
		{name: "missing role", edit: func(_ int, seat string, fields []string) []string {
			if seat == "steward" {
				return nil
			}
			return fields
		}, seat: "steward", want: DispositionCreateNeeded},
		{name: "dead pane", edit: func(_ int, seat string, fields []string) []string {
			if seat == "master" {
				fields[5] = "1"
			}
			return fields
		}, seat: "master", want: DispositionUnverifiable},
		{name: "duplicate role", appendPane: paneFields(0, "master", 999), seat: "master", want: DispositionConflict},
		{name: "extra role", appendPane: paneFields(0, "operator", 999), seat: "operator", want: DispositionConflict},
		{name: "untagged extra pane", appendPane: paneFields(0, "", 999), seat: "", want: DispositionConflict},
		{name: "unexpected window name", edit: editSeat("master", 11, "ops"), seat: "master", want: DispositionConflict},
		{name: "multiple team windows", edit: editSeat("principal", 2, "@99"), seat: "principal", want: DispositionConflict},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			sessions, panes, names := inventoryFixture(1, tc.edit)
			if tc.appendPane != nil {
				panes = append(panes, []byte(strings.Join(tc.appendPane, separator)+"\n")...)
			}
			observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
			if err != nil {
				t.Fatal(err)
			}
			plan, err := BuildAdoptionPlan(observation, names, testNow.Add(time.Minute), 5*time.Minute)
			if err != nil {
				t.Fatal(err)
			}
			entry := findEntry(t, plan, "team-00", tc.seat)
			if entry.Disposition != tc.want {
				t.Fatalf("disposition=%s, want %s: %+v", entry.Disposition, tc.want, entry)
			}
		})
	}
}

func TestStaleObservationIsUnverifiableNotCreateRequired(t *testing.T) {
	sessions, panes, names := inventoryFixture(1, func(_ int, seat string, fields []string) []string {
		if seat == "sparring" {
			return nil
		}
		return fields
	})
	observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	plan, err := BuildAdoptionPlan(observation, names, testNow.Add(10*time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	for _, entry := range plan.Entries {
		if entry.Disposition != DispositionUnverifiable {
			t.Fatalf("stale absence inferred as %s: %+v", entry.Disposition, entry)
		}
	}
}

func TestExpectedSessionAbsencePreservesFreshStaleDistinction(t *testing.T) {
	baseSessions, panes, _ := inventoryFixture(1, nil)
	paneLessSessions := append(append([]byte(nil), baseSessions...), []byte("$99"+separator+"team-99\n")...)
	tests := []struct {
		name      string
		sessions  []byte
		plannedAt time.Time
		want      Disposition
	}{
		{name: "fresh completely absent expected session", sessions: baseSessions, plannedAt: testNow.Add(time.Minute), want: DispositionCreateNeeded},
		{name: "stale completely absent expected session", sessions: baseSessions, plannedAt: testNow.Add(10 * time.Minute), want: DispositionUnverifiable},
		{name: "fresh pane-less expected session", sessions: paneLessSessions, plannedAt: testNow.Add(time.Minute), want: DispositionCreateNeeded},
		{name: "stale pane-less expected session", sessions: paneLessSessions, plannedAt: testNow.Add(10 * time.Minute), want: DispositionUnverifiable},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, tc.sessions, panes)
			if err != nil {
				t.Fatal(err)
			}
			plan, err := BuildAdoptionPlan(observation, []string{"team-00", "team-99"}, tc.plannedAt, 5*time.Minute)
			if err != nil {
				t.Fatal(err)
			}
			for _, seat := range expectedSeatTags {
				if got := findEntry(t, plan, "team-99", seat).Disposition; got != tc.want {
					t.Fatalf("seat %s disposition=%s, want %s", seat, got, tc.want)
				}
			}
		})
	}
}

func TestPaneReuseRefusesContinuity(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, nil)
	previous, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	_, reusedPanes, _ := inventoryFixture(1, func(_ int, seat string, fields []string) []string {
		if seat == "principal" {
			fields[6] = "424242"
			fields[7] = "1800000000"
		}
		return fields
	})
	current, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(time.Minute), sessions, reusedPanes)
	if err != nil {
		t.Fatal(err)
	}
	if err := ValidateContinuity(previous, current); !errors.Is(err, ErrPaneIdentityChanged) {
		t.Fatalf("pane reuse not refused: %v", err)
	}
}

func TestMissingPreviouslyObservedPaneRefusesContinuity(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, nil)
	previous, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	_, missingPanes, _ := inventoryFixture(1, func(_ int, seat string, fields []string) []string {
		if seat == "steward" {
			return nil
		}
		return fields
	})
	current, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(time.Minute), sessions, missingPanes)
	if err != nil {
		t.Fatal(err)
	}
	if err := ValidateContinuity(previous, current); !errors.Is(err, ErrPaneMissing) {
		t.Fatalf("missing prior pane not refused: %v", err)
	}
	plan, err := BuildAdoptionPlan(current, []string{"team-00"}, testNow.Add(2*time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	if got := findEntry(t, plan, "team-00", "steward").Disposition; got != DispositionCreateNeeded {
		t.Fatalf("initial plan missing slot=%s, want CREATE_REQUIRED", got)
	}
}

func TestContinuityRefusesPaneLessSessionTopologyDrift(t *testing.T) {
	baseSessions, panes, _ := inventoryFixture(1, nil)
	extraSession := []byte("$99" + separator + "empty-session\n")
	remappedSession := []byte("$99" + separator + "renamed-session\n")
	tests := []struct {
		name             string
		previousSessions []byte
		currentSessions  []byte
	}{
		{name: "addition", previousSessions: baseSessions, currentSessions: append(append([]byte(nil), baseSessions...), extraSession...)},
		{name: "removal", previousSessions: append(append([]byte(nil), baseSessions...), extraSession...), currentSessions: baseSessions},
		{name: "remap", previousSessions: append(append([]byte(nil), baseSessions...), extraSession...), currentSessions: append(append([]byte(nil), baseSessions...), remappedSession...)},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			previous, err := ParseObservation(testServer(), testReleaseSHA, testNow, tc.previousSessions, panes)
			if err != nil {
				t.Fatal(err)
			}
			current, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(time.Minute), tc.currentSessions, panes)
			if err != nil {
				t.Fatal(err)
			}
			if err := ValidateContinuity(previous, current); err == nil || !strings.Contains(err.Error(), "session_topology_changed") {
				t.Fatalf("pane-less session %s admitted: %v", tc.name, err)
			}
		})
	}
}

func TestObservationRequiresCallerSuppliedCanonicalRuntimeRelease(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, nil)
	for _, release := range []string{"", "8FB65BA8B7750FE7B1114E7CDBC3FFDCCE2F95EF", "8fb65ba"} {
		if _, err := ParseObservation(testServer(), release, testNow, sessions, panes); err == nil || !strings.Contains(err.Error(), "identity_invalid") {
			t.Fatalf("release %q admitted: %v", release, err)
		}
	}
	observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	observation.ObservingRuntimeReleaseSHA = strings.Repeat("a", 40)
	if err := observation.Validate(); err == nil || !strings.Contains(err.Error(), "digest_invalid") {
		t.Fatalf("changed valid release did not invalidate observation identity: %v", err)
	}
}

func TestObservationRefusesAliasedPaneIdentities(t *testing.T) {
	tests := []struct {
		name string
		edit func(int, string, []string) []string
	}{
		{name: "duplicate pane id", edit: editSeat("principal", 3, "%1")},
		{name: "aliased process identity", edit: func(_ int, seat string, fields []string) []string {
			if seat == "principal" {
				master := paneFields(0, "master", 0)
				fields[6], fields[7], fields[8] = master[6], master[7], master[8]
			}
			return fields
		}},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			sessions, panes, _ := inventoryFixture(1, tc.edit)
			if _, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes); err == nil || !strings.Contains(err.Error(), "identity_aliased") {
				t.Fatalf("aliased identity admitted: %v", err)
			}
		})
	}
	sessions, panes, _ := inventoryFixture(1, nil)
	panes = append(panes, panes...)
	if _, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes); err == nil {
		t.Fatal("exact duplicate pane records admitted")
	}
}

func TestObservationRefusesWindowIDAcrossSessions(t *testing.T) {
	sessions, panes, _ := inventoryFixture(2, func(session int, _ string, fields []string) []string {
		if session == 1 {
			fields[2] = "@1"
		}
		return fields
	})
	if _, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes); err == nil || !strings.Contains(err.Error(), "window_identity_conflict") {
		t.Fatalf("cross-session window id admitted: %v", err)
	}
}

func TestStoreReplayIsImmutableAndLifecycleNonInterfering(t *testing.T) {
	root := canonicalTestRoot(t)
	sentinel := filepath.Join(root, "sentinel")
	if err := os.WriteFile(sentinel, []byte("unchanged"), 0o600); err != nil {
		t.Fatal(err)
	}
	sessions, panes, names := inventoryFixture(1, nil)
	observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	plan, err := BuildAdoptionPlan(observation, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	store := Store{Root: root}
	firstObservation, err := store.PersistObservation(observation)
	if err != nil || firstObservation.Idempotent {
		t.Fatalf("first observation persistence: %+v %v", firstObservation, err)
	}
	firstPlan, err := store.PersistPlan(plan)
	if err != nil || firstPlan.Idempotent {
		t.Fatalf("first plan persistence: %+v %v", firstPlan, err)
	}
	secondObservation, err := store.PersistObservation(observation)
	if err != nil || !secondObservation.Idempotent {
		t.Fatalf("observation replay: %+v %v", secondObservation, err)
	}
	secondPlan, err := store.PersistPlan(plan)
	if err != nil || !secondPlan.Idempotent {
		t.Fatalf("plan replay: %+v %v", secondPlan, err)
	}
	status, err := store.Status(plan.PlanID, observation, testNow.Add(time.Minute))
	if err != nil || status.Plan.PlanID != plan.PlanID || status.PlannedObservation.ObservationID != observation.ObservationID || status.CurrentObservation.ObservationID != observation.ObservationID {
		t.Fatalf("status: %+v %v", status, err)
	}
	for _, forbidden := range []string{"lifecycle", "endpoints", "endpoint-runs", "bindings", "allocations", "assignments", "credentials"} {
		if _, err := os.Lstat(filepath.Join(root, forbidden)); !errors.Is(err, os.ErrNotExist) {
			t.Fatalf("forbidden authority path %s exists: %v", forbidden, err)
		}
	}
	data, err := os.ReadFile(sentinel)
	if err != nil || string(data) != "unchanged" {
		t.Fatalf("sentinel changed: %q %v", data, err)
	}
	paths := []string{}
	if err := filepath.WalkDir(filepath.Join(root, "terminal"), func(path string, _ os.DirEntry, err error) error {
		if err == nil {
			paths = append(paths, strings.TrimPrefix(path, root+string(filepath.Separator)))
		}
		return err
	}); err != nil {
		t.Fatal(err)
	}
	want := []string{"terminal", "terminal/adoption-plans", "terminal/adoption-plans/" + plan.PlanID + ".json", "terminal/observations", "terminal/observations/" + observation.ObservationID + ".json"}
	if !reflect.DeepEqual(paths, want) {
		t.Fatalf("unexpected persistence surface:\n got %v\nwant %v", paths, want)
	}
}

func TestStatusRequiresFreshUnchangedCurrentObservation(t *testing.T) {
	sessions, panes, names := inventoryFixture(1, nil)
	planned, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	plan, err := BuildAdoptionPlan(planned, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	store := Store{Root: canonicalTestRoot(t)}
	if _, err := store.PersistObservation(planned); err != nil {
		t.Fatal(err)
	}
	if _, err := store.PersistPlan(plan); err != nil {
		t.Fatal(err)
	}
	valid, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(2*time.Minute), sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	if _, err := store.Status(plan.PlanID, valid, testNow.Add(3*time.Minute)); err != nil {
		t.Fatalf("valid current observation refused: %v", err)
	}
	tests := []struct {
		name    string
		source  ServerIdentity
		release string
		edit    func(int, string, []string) []string
		now     time.Time
	}{
		{name: "runtime provenance", source: testServer(), release: strings.Repeat("a", 40)},
		{name: "server pid", source: ServerIdentity{Socket: testServer().Socket, PID: 999, ServerStartedAt: testServer().ServerStartedAt}, release: testReleaseSHA},
		{name: "server generation", source: ServerIdentity{Socket: testServer().Socket, PID: testServer().PID, ServerStartedAt: testServer().ServerStartedAt.Add(time.Second)}, release: testReleaseSHA},
		{name: "missing", source: testServer(), release: testReleaseSHA, edit: removeSeat("master")},
		{name: "reused", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 6, "424242")},
		{name: "dead", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 5, "1")},
		{name: "seat tag", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 4, "operator")},
		{name: "tty", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 8, "/dev/ttys999")},
		{name: "command", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 9, "bash")},
		{name: "path", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 10, "/other")},
		{name: "window name", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 11, "ops")},
		{name: "stale", source: testServer(), release: testReleaseSHA, now: testNow.Add(8 * time.Minute)},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			source := tc.source
			if source.Socket == "" {
				source = testServer()
			}
			release := tc.release
			if release == "" {
				release = testReleaseSHA
			}
			_, changedPanes, _ := inventoryFixture(1, tc.edit)
			current, parseErr := ParseObservation(source, release, testNow.Add(2*time.Minute), sessions, changedPanes)
			if parseErr != nil {
				t.Fatal(parseErr)
			}
			now := tc.now
			if now.IsZero() {
				now = testNow.Add(3 * time.Minute)
			}
			if _, err := store.Status(plan.PlanID, current, now); err == nil {
				t.Fatal("changed or stale current observation admitted")
			}
		})
	}
}

func TestPlanPersistenceRequiresStoredExactObservation(t *testing.T) {
	root := canonicalTestRoot(t)
	sessions, panes, names := inventoryFixture(1, nil)
	observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	plan, err := BuildAdoptionPlan(observation, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	store := Store{Root: root}
	if _, err := store.PersistPlan(plan); err == nil {
		t.Fatal("plan persisted without its exact observation")
	}
	if _, err := os.Lstat(filepath.Join(root, "terminal")); !errors.Is(err, os.ErrNotExist) {
		t.Fatalf("refusal mutated store: %v", err)
	}
}

func TestStoreRefusesFilenameContentIdentityMismatch(t *testing.T) {
	root := canonicalTestRoot(t)
	sessions, panes, names := inventoryFixture(1, nil)
	observationA, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	observationB, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(time.Second), sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	planA, err := BuildAdoptionPlan(observationA, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	planB, err := BuildAdoptionPlan(observationB, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	store := Store{Root: root}
	if _, err := store.PersistObservation(observationB); err != nil {
		t.Fatal(err)
	}
	if _, err := store.PersistPlan(planB); err != nil {
		t.Fatal(err)
	}
	observationBData, _ := canonicalJSON(observationB)
	observationAPath := filepath.Join(root, "terminal", "observations", observationA.ObservationID+".json")
	if err := os.WriteFile(observationAPath, observationBData, 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := store.Observation(observationA.ObservationID); err == nil || !strings.Contains(err.Error(), "filename_identity_mismatch") {
		t.Fatalf("observation B at path A admitted: %v", err)
	}
	planBData, _ := canonicalJSON(planB)
	planAPath := filepath.Join(root, "terminal", "adoption-plans", planA.PlanID+".json")
	if err := os.WriteFile(planAPath, planBData, 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := store.Plan(planA.PlanID); err == nil || !strings.Contains(err.Error(), "filename_identity_mismatch") {
		t.Fatalf("plan B at path A admitted: %v", err)
	}
}

func TestStoreRefusesEqualContentSymlinkAsIdempotentRecord(t *testing.T) {
	root := canonicalTestRoot(t)
	sessions, panes, _ := inventoryFixture(1, nil)
	observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	store := Store{Root: root}
	if _, err := store.PersistObservation(observation); err != nil {
		t.Fatal(err)
	}
	path := filepath.Join(root, "terminal", "observations", observation.ObservationID+".json")
	target := filepath.Join(root, "equal-content.json")
	if err := os.Rename(path, target); err != nil {
		t.Fatal(err)
	}
	if err := os.Symlink(target, path); err != nil {
		t.Fatal(err)
	}
	if _, err := store.PersistObservation(observation); err == nil || !strings.Contains(err.Error(), "record_path_unsafe") {
		t.Fatalf("equal-content symlink admitted as idempotent: %v", err)
	}
}

func TestContractFixturesCarryExactDerivedIdentities(t *testing.T) {
	observationData, err := os.ReadFile("../../contracts/fixtures/terminal-observation-v2.json")
	if err != nil {
		t.Fatal(err)
	}
	var observation Observation
	if err := json.Unmarshal(observationData, &observation); err != nil {
		t.Fatal(err)
	}
	identity, err := observationIdentityBytes(observation)
	if err != nil {
		t.Fatal(err)
	}
	wantObservation, err := derivedID("observation", identity)
	if err != nil {
		t.Fatal(err)
	}
	if observation.ObservationID != wantObservation {
		t.Fatalf("observation fixture id=%s want=%s", observation.ObservationID, wantObservation)
	}
	if err := observation.Validate(); err != nil {
		t.Fatal(err)
	}

	planData, err := os.ReadFile("../../contracts/fixtures/terminal-adoption-plan-v2.json")
	if err != nil {
		t.Fatal(err)
	}
	var plan AdoptionPlan
	if err := json.Unmarshal(planData, &plan); err != nil {
		t.Fatal(err)
	}
	identity, err = adoptionPlanIdentityBytes(plan)
	if err != nil {
		t.Fatal(err)
	}
	wantPlan, err := derivedID("adoptionplan", identity)
	if err != nil {
		t.Fatal(err)
	}
	if plan.PlanID != wantPlan {
		t.Fatalf("plan fixture id=%s want=%s", plan.PlanID, wantPlan)
	}
	if err := plan.Validate(); err != nil {
		t.Fatal(err)
	}
	if err := plan.ValidateAgainst(observation); err != nil {
		t.Fatal(err)
	}
}

func inventoryFixture(count int, edit func(int, string, []string) []string) ([]byte, []byte, []string) {
	var sessions []string
	var panes []string
	var names []string
	for index := 0; index < count; index++ {
		name := fmt.Sprintf("team-%02d", index)
		names = append(names, name)
		sessions = append(sessions, strings.Join([]string{fmt.Sprintf("$%d", index+1), name}, separator))
		for seatIndex, seat := range expectedSeatTags {
			fields := paneFields(index, seat, seatIndex)
			if edit != nil {
				fields = edit(index, seat, fields)
			}
			if fields != nil {
				panes = append(panes, strings.Join(fields, separator))
			}
		}
	}
	sort.Strings(names)
	return []byte(strings.Join(sessions, "\n") + "\n"), []byte(strings.Join(panes, "\n") + "\n"), names
}

func paneFields(sessionIndex int, seat string, paneOffset int) []string {
	paneNumber := sessionIndex*10 + paneOffset + 1
	return []string{
		fmt.Sprintf("$%d", sessionIndex+1), fmt.Sprintf("team-%02d", sessionIndex), fmt.Sprintf("@%d", sessionIndex+1), fmt.Sprintf("%%%d", paneNumber), seat,
		"0", fmt.Sprint(10000 + paneNumber), fmt.Sprint(testNow.Add(-time.Hour).Unix()), fmt.Sprintf("/dev/ttys%03d", paneNumber), "zsh", fmt.Sprintf("/work/team-%02d", sessionIndex), "team",
	}
}

func testServer() ServerIdentity {
	return ServerIdentity{Socket: "/private/tmp/tmux-501/default", PID: 37351, ServerStartedAt: time.Unix(1780000000, 0).UTC()}
}

func serverFixture() []byte {
	return []byte(fmt.Sprintf("%d%s%d\n", testServer().PID, separator, testServer().ServerStartedAt.Unix()))
}

func cleanBuildIdentitySource() buildidentity.Source {
	return buildidentity.SourceFunc(func() buildidentity.Identity {
		return buildidentity.Identity{Revision: testReleaseSHA, Available: true}
	})
}

func editSeat(wantSeat string, field int, value string) func(int, string, []string) []string {
	return func(_ int, seat string, fields []string) []string {
		if seat == wantSeat {
			fields[field] = value
		}
		return fields
	}
}

func removeSeat(wantSeat string) func(int, string, []string) []string {
	return func(_ int, seat string, fields []string) []string {
		if seat == wantSeat {
			return nil
		}
		return fields
	}
}

func canonicalTestRoot(t *testing.T) string {
	t.Helper()
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	return root
}

func findEntry(t *testing.T, plan AdoptionPlan, session, seat string) AdoptionPlanEntry {
	t.Helper()
	for _, entry := range plan.Entries {
		if entry.SessionName == session && entry.SeatTag == seat {
			return entry
		}
	}
	t.Fatalf("missing entry %s/%s", session, seat)
	return AdoptionPlanEntry{}
}
```

### Source: `internal/terminal/types.go`

SHA-256: `85e5429b53613f0d2fcee10ea7ab86b280724bb34131bccdf6af42946b89fcf9`. Original lines: 1–301.

```go
// Package terminal records provider-free observations of inherited terminal
// processes. Its records are evidence only: they confer no lifecycle,
// credential, provider, binding, or control authority.
package terminal

import (
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"path/filepath"
	"regexp"
	"sort"
	"strings"
	"time"
)

const (
	ObservationSchema  = "zeo.terminal-observation/v2"
	AdoptionPlanSchema = "zeo.terminal-adoption-plan/v2"

	CredentialUnknown = "UNKNOWN"
	ControlUnknown    = "UNKNOWN"
	ProcessPreserve   = "PRESERVE"
	ObservedUnmanaged = "OBSERVED_UNMANAGED"
	TmuxReferenceOnly = "TMUX_PANE_PID_AND_OS_START_SECONDS"
	SeatTagMetadata   = "OBSERVED_METADATA"
)

type Disposition string

const (
	DispositionAdopt        Disposition = "ADOPT"
	DispositionCreateNeeded Disposition = "CREATE_REQUIRED"
	DispositionConflict     Disposition = "CONFLICT"
	DispositionUnverifiable Disposition = "UNVERIFIABLE"
)

var recordID = regexp.MustCompile(`^(observation|adoptionplan)_[0-9a-f]{64}$`)
var releaseSHA = regexp.MustCompile(`^[0-9a-f]{40}$`)

var expectedSeatTags = []string{"master", "principal", "sparring", "steward"}

type ServerIdentity struct {
	Socket          string    `json:"socket"`
	PID             int       `json:"pid"`
	ServerStartedAt time.Time `json:"server_started_at"`
}

type SessionObservation struct {
	SessionID   string `json:"session_id"`
	SessionName string `json:"session_name"`
}

type PaneObservation struct {
	SessionID            string    `json:"session_id"`
	SessionName          string    `json:"session_name"`
	WindowID             string    `json:"window_id"`
	WindowName           string    `json:"window_name"`
	PaneID               string    `json:"pane_id"`
	SeatTag              string    `json:"seat_tag"`
	Dead                 bool      `json:"dead"`
	PanePID              int       `json:"pane_pid"`
	PaneProcessStartedAt time.Time `json:"pane_process_started_at"`
	PaneTTY              string    `json:"pane_tty"`
	CurrentCommand       string    `json:"current_command"`
	CurrentPath          string    `json:"current_path"`
}

type Observation struct {
	Schema                     string               `json:"schema"`
	ObservationID              string               `json:"observation_id"`
	ObservingRuntimeReleaseSHA string               `json:"observing_runtime_release_sha"`
	ObservedAt                 time.Time            `json:"observed_at"`
	Source                     ServerIdentity       `json:"source"`
	Sessions                   []SessionObservation `json:"sessions"`
	Panes                      []PaneObservation    `json:"panes"`
}

type PaneReference struct {
	SessionID            string    `json:"session_id"`
	WindowID             string    `json:"window_id"`
	WindowName           string    `json:"window_name"`
	PaneID               string    `json:"pane_id"`
	PanePID              int       `json:"pane_pid"`
	PaneProcessStartedAt time.Time `json:"pane_process_started_at"`
	PaneTTY              string    `json:"pane_tty"`
}

type AdoptionPlanEntry struct {
	SessionName       string          `json:"session_name"`
	SeatTag           string          `json:"seat_tag"`
	SeatTagAuthority  string          `json:"seat_tag_authority"`
	Disposition       Disposition     `json:"disposition"`
	Reason            string          `json:"reason"`
	Panes             []PaneReference `json:"panes"`
	LifecycleState    string          `json:"lifecycle_state"`
	IdentityAssurance string          `json:"identity_assurance"`
	CredentialState   string          `json:"credential_state"`
	ControlState      string          `json:"control_state"`
}

type AdoptionPlan struct {
	Schema             string              `json:"schema"`
	PlanID             string              `json:"plan_id"`
	ObservationID      string              `json:"observation_id"`
	Source             ServerIdentity      `json:"source"`
	PlannedAt          time.Time           `json:"planned_at"`
	MaximumAgeSeconds  int64               `json:"maximum_age_seconds"`
	ExpectedSessions   []string            `json:"expected_sessions"`
	ProcessDisposition string              `json:"process_disposition"`
	Entries            []AdoptionPlanEntry `json:"entries"`
}

type PersistResult struct {
	ID         string `json:"id"`
	Idempotent bool   `json:"idempotent"`
}

type Status struct {
	Plan               AdoptionPlan `json:"plan"`
	PlannedObservation Observation  `json:"planned_observation"`
	CurrentObservation Observation  `json:"current_observation"`
	ValidatedAt        time.Time    `json:"validated_at"`
}

func (o Observation) Validate() error {
	if o.Schema != ObservationSchema || !releaseSHA.MatchString(o.ObservingRuntimeReleaseSHA) || o.ObservedAt.IsZero() || o.ObservedAt.Location() != time.UTC {
		return errors.New("terminal.observation_identity_invalid")
	}
	if err := o.Source.validate(); err != nil {
		return err
	}
	if len(o.Sessions) == 0 || len(o.Panes) == 0 || !sort.SliceIsSorted(o.Sessions, func(i, j int) bool {
		return sessionKey(o.Sessions[i]) < sessionKey(o.Sessions[j])
	}) || !sort.SliceIsSorted(o.Panes, func(i, j int) bool { return paneKey(o.Panes[i]) < paneKey(o.Panes[j]) }) {
		return errors.New("terminal.observation_noncanonical_order")
	}
	sessionIDs := map[string]string{}
	sessionNames := map[string]string{}
	windowSessions := map[string]string{}
	paneIDs := map[string]bool{}
	processIdentities := map[string]bool{}
	for _, session := range o.Sessions {
		if !opaqueID(session.SessionID, '$') || !safeName(session.SessionName) || sessionIDs[session.SessionID] != "" || sessionNames[session.SessionName] != "" {
			return errors.New("terminal.observation_session_invalid")
		}
		sessionIDs[session.SessionID] = session.SessionName
		sessionNames[session.SessionName] = session.SessionID
	}
	for _, pane := range o.Panes {
		if sessionIDs[pane.SessionID] != pane.SessionName || !opaqueID(pane.WindowID, '@') || !opaqueID(pane.PaneID, '%') || pane.PanePID < 1 || pane.PaneProcessStartedAt.IsZero() || pane.PaneProcessStartedAt.Location() != time.UTC || !safeOptionalText(pane.SeatTag) || !safeOptionalText(pane.WindowName) || !safeText(pane.PaneTTY) || !safeText(pane.CurrentCommand) || !filepath.IsAbs(pane.CurrentPath) {
			return errors.New("terminal.observation_pane_invalid")
		}
		processIdentity := fmt.Sprintf("%d\x00%s\x00%s", pane.PanePID, pane.PaneProcessStartedAt.Format(time.RFC3339Nano), pane.PaneTTY)
		windowSession := pane.SessionID + "\x00" + pane.SessionName
		if existing := windowSessions[pane.WindowID]; existing != "" && existing != windowSession {
			return errors.New("terminal.observation_window_identity_conflict")
		}
		if paneIDs[pane.PaneID] || processIdentities[processIdentity] {
			return errors.New("terminal.observation_pane_identity_aliased")
		}
		windowSessions[pane.WindowID] = windowSession
		paneIDs[pane.PaneID] = true
		processIdentities[processIdentity] = true
	}
	identity, err := observationIdentityBytes(o)
	if err != nil {
		return errors.New("terminal.observation_digest_invalid")
	}
	want, err := derivedID("observation", identity)
	if err != nil || !recordID.MatchString(o.ObservationID) || o.ObservationID != want {
		return errors.New("terminal.observation_digest_invalid")
	}
	return nil
}

func (p AdoptionPlan) Validate() error {
	if p.Schema != AdoptionPlanSchema || p.PlannedAt.IsZero() || p.PlannedAt.Location() != time.UTC || p.MaximumAgeSeconds < 1 || p.ProcessDisposition != ProcessPreserve || !recordID.MatchString(p.ObservationID) || len(p.ExpectedSessions) == 0 || len(p.Entries) == 0 {
		return errors.New("terminal.adoption_plan_identity_invalid")
	}
	if err := p.Source.validate(); err != nil {
		return err
	}
	if !sort.StringsAreSorted(p.ExpectedSessions) || hasDuplicateStrings(p.ExpectedSessions) || !sort.SliceIsSorted(p.Entries, func(i, j int) bool { return planEntryKey(p.Entries[i]) < planEntryKey(p.Entries[j]) }) {
		return errors.New("terminal.adoption_plan_noncanonical_order")
	}
	for _, session := range p.ExpectedSessions {
		if !safeName(session) {
			return errors.New("terminal.adoption_plan_session_invalid")
		}
	}
	for _, entry := range p.Entries {
		if !safeName(entry.SessionName) || !safeOptionalText(entry.SeatTag) || entry.SeatTagAuthority != SeatTagMetadata || !safeText(entry.Reason) || entry.LifecycleState != ObservedUnmanaged || entry.IdentityAssurance != TmuxReferenceOnly || entry.CredentialState != CredentialUnknown || entry.ControlState != ControlUnknown {
			return errors.New("terminal.adoption_plan_entry_invalid")
		}
		switch entry.Disposition {
		case DispositionAdopt:
			if len(entry.Panes) != 1 || entry.SeatTag == "" || entry.Panes[0].WindowName != "team" {
				return errors.New("terminal.adoption_plan_adopt_identity_invalid")
			}
		case DispositionCreateNeeded:
			if len(entry.Panes) != 0 {
				return errors.New("terminal.adoption_plan_create_identity_invalid")
			}
		case DispositionConflict, DispositionUnverifiable:
		default:
			return errors.New("terminal.adoption_plan_disposition_invalid")
		}
		if entry.SeatTag == "" && entry.Disposition != DispositionConflict {
			return errors.New("terminal.adoption_plan_entry_invalid")
		}
		for _, pane := range entry.Panes {
			if !opaqueID(pane.SessionID, '$') || !opaqueID(pane.WindowID, '@') || !safeOptionalText(pane.WindowName) || !opaqueID(pane.PaneID, '%') || pane.PanePID < 1 || pane.PaneProcessStartedAt.IsZero() || pane.PaneProcessStartedAt.Location() != time.UTC || !safeText(pane.PaneTTY) {
				return errors.New("terminal.adoption_plan_pane_invalid")
			}
		}
	}
	identity, err := adoptionPlanIdentityBytes(p)
	if err != nil {
		return errors.New("terminal.adoption_plan_digest_invalid")
	}
	want, err := derivedID("adoptionplan", identity)
	if err != nil || !recordID.MatchString(p.PlanID) || p.PlanID != want {
		return errors.New("terminal.adoption_plan_digest_invalid")
	}
	return nil
}

func (s ServerIdentity) validate() error {
	if err := validateSocket(s.Socket); err != nil || s.PID < 1 || s.ServerStartedAt.IsZero() || s.ServerStartedAt.Location() != time.UTC {
		return errors.New("terminal.tmux_server_identity_invalid")
	}
	return nil
}

func validateSocket(socket string) error {
	if !filepath.IsAbs(socket) || filepath.Clean(socket) != socket {
		return errors.New("terminal.tmux_socket_invalid")
	}
	return nil
}

func observationIdentityBytes(o Observation) ([]byte, error) {
	o.ObservationID = ""
	return json.Marshal(o)
}

func adoptionPlanIdentityBytes(p AdoptionPlan) ([]byte, error) {
	p.PlanID = ""
	return json.Marshal(p)
}

func derivedID(prefix string, data []byte) (string, error) {
	digest := sha256.Sum256(data)
	return prefix + "_" + hex.EncodeToString(digest[:]), nil
}

func sessionKey(s SessionObservation) string { return s.SessionName + "\x00" + s.SessionID }

func paneKey(p PaneObservation) string {
	return strings.Join([]string{p.SessionName, p.SeatTag, p.PaneID, fmt.Sprint(p.PanePID), p.PaneProcessStartedAt.Format(time.RFC3339Nano)}, "\x00")
}

func planEntryKey(e AdoptionPlanEntry) string {
	return e.SessionName + "\x00" + e.SeatTag + "\x00" + string(e.Disposition)
}

func safeName(value string) bool {
	return safeText(value) && value != "." && value != ".." && !strings.ContainsAny(value, "/\\")
}

func safeText(value string) bool {
	return value != "" && strings.TrimSpace(value) == value && !strings.ContainsAny(value, "\x00\n\r")
}

func safeOptionalText(value string) bool {
	return value == "" || safeText(value)
}

func opaqueID(value string, prefix byte) bool {
	if len(value) < 2 || value[0] != prefix {
		return false
	}
	for _, r := range value[1:] {
		if r < '0' || r > '9' {
			return false
		}
	}
	return true
}

func hasDuplicateStrings(values []string) bool {
	for i := 1; i < len(values); i++ {
		if values[i] == values[i-1] {
			return true
		}
	}
	return false
}
```

### Source: `internal/terminalactivation/local_verification_test.go`

SHA-256: `1afa072d60273368d273fa5b36f355e8247966622389a433f804fbe46de3e26d`. Original lines: 1–73.

```go
package terminalactivation

import (
	"context"
	"encoding/json"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"os"
	"path/filepath"
	"testing"
	"time"
)

func TestLocalVerificationDoesNotInvokeNetworkExecutables(t *testing.T) {
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0700); err != nil {
		t.Fatal(err)
	}
	file := func(name, body string, mode os.FileMode) seatprofile.FileReference {
		t.Helper()
		path := filepath.Join(root, name)
		if err := os.WriteFile(path, []byte(body), mode); err != nil {
			t.Fatal(err)
		}
		if err := os.Chmod(path, mode); err != nil {
			t.Fatal(err)
		}
		return seatprofile.FileReference{Path: path, SHA256: hash([]byte(body))}
	}
	git, err := filepath.EvalSymlinks("/usr/bin/git")
	if err != nil {
		t.Fatal(err)
	}
	data, err := os.ReadFile(git)
	if err != nil {
		t.Fatal(err)
	}
	network := file("network", "#!/bin/sh\necho invoked > "+filepath.Join(root, "network-called")+"\nexit 1\n", 0700)
	profile := seatprofile.Profile{Schema: seatprofile.Schema, ID: "local-test", Seat: "test", Enabled: true, Account: "fixture", AccountID: 1, Home: root, GHDirectory: root, GHFiles: []seatprofile.FileReference{file("hosts.yml", "fixture", 0600), file("config.yml", "fixture", 0600)}, GH: network, SSH: network, Git: seatprofile.FileReference{Path: git, SHA256: hash(data)}, SSHKey: file("key", "fixture", 0600), KnownHosts: file("hosts", "fixture", 0600), SSHRemoteHost: "github-fixture", AuthorName: "Fixture", AuthorEmail: "fixture@example.invalid", MaximumAge: 60}
	data, _ = json.Marshal(profile)
	manifest := file("profile.json", string(data), 0600)
	work := filepath.Join(root, "work")
	if err := os.Mkdir(work, 0700); err != nil {
		t.Fatal(err)
	}
	for _, args := range [][]string{{"init", "-b", "seat/test"}, {"commit", "--allow-empty", "-m", "Fixture"}} {
		if r := (seatprofile.ExecRunner{}).Run(context.Background(), git, args, profile.Environment(), work); r.Code != 0 {
			t.Fatal("git fixture failed")
		}
	}
	snapshot, err := profile.CaptureWorkspace(context.Background(), seatprofile.ExecRunner{}, seatprofile.Workspace{Path: work, Branch: "seat/test"}, true)
	if err != nil {
		t.Fatal(err)
	}
	spec := ConsoleSpec{Schema: "zeo.operator-console-spec/v2", ID: "local-test", Mode: "OPERATOR_CONSOLE", Session: "local-test", ProfileFile: manifest.Path, ProfileDigest: manifest.SHA256, Workspace: snapshot, Tmux: network, Provider: network}
	ctx, cancel := context.WithTimeout(context.Background(), time.Second)
	defer cancel()
	if _, err := spec.VerifyLocal(ctx); err != nil {
		t.Fatal(err)
	}
	if _, err := os.Stat(filepath.Join(root, "network-called")); !os.IsNotExist(err) {
		t.Fatal("local verification executed network tool")
	}
	// Positive control proves the same fixture detects an attempted remote check.
	if _, _, err := spec.Verify(context.Background()); err == nil {
		t.Fatal("fixture authentication should fail")
	}
	if _, err := os.Stat(filepath.Join(root, "network-called")); err != nil {
		t.Fatal("positive control did not invoke network tool")
	}
}
```

### Source: `internal/terminalactivation/spec.go`

SHA-256: `ed09db773594df986b80f8121997a25bf5533099450c9b8da02c7609486ea20a`. Original lines: 1–92.

```go
package terminalactivation

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"io"
	"path/filepath"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

// ConsoleSpec is private host launch configuration. Its seat is presentation and
// credential selection; an operator console is not an admitted ActorEndpoint.
type ConsoleSpec struct {
	Schema        string                        `json:"schema"`
	ID            string                        `json:"id"`
	Mode          string                        `json:"mode"`
	Session       string                        `json:"session"`
	ProfileFile   string                        `json:"profile_file"`
	ProfileDigest string                        `json:"profile_digest"`
	Workspace     seatprofile.WorkspaceSnapshot `json:"workspace"`
	Tmux          seatprofile.FileReference     `json:"tmux"`
	Provider      seatprofile.FileReference     `json:"provider"`
	Arguments     []string                      `json:"arguments"`
}

func LoadSpec(path string) (ConsoleSpec, string, error) {
	data, err := seatprofile.ReadPrivateDocument(path)
	if err != nil {
		return ConsoleSpec{}, "", errors.New("activation.spec_unavailable")
	}
	var spec ConsoleSpec
	decoder := json.NewDecoder(bytes.NewReader(data))
	decoder.DisallowUnknownFields()
	if decoder.Decode(&spec) != nil || decoder.Decode(new(any)) != io.EOF {
		return ConsoleSpec{}, "", errors.New("activation.spec_invalid")
	}
	if err := spec.Validate(); err != nil {
		return ConsoleSpec{}, "", err
	}
	return spec, hash(data), nil
}

func (s ConsoleSpec) Validate() error {
	if s.Schema != "zeo.operator-console-spec/v2" || s.Mode != "OPERATOR_CONSOLE" || !identifier.MatchString(s.ID) || !identifier.MatchString(s.Session) || !filepath.IsAbs(s.ProfileFile) || !digestPattern.MatchString(s.ProfileDigest) || len(s.Arguments) > 64 || s.Workspace.Worktree.Inode == 0 || s.Workspace.Repository.Inode == 0 || s.Workspace.Registration.Inode == 0 || s.Workspace.Branch == "" || s.Workspace.Head == "" || !digestPattern.MatchString(s.Workspace.StatusDigest) || !digestPattern.MatchString(s.Workspace.RoutingDigest) {
		return errors.New("activation.spec_invalid")
	}
	for _, arg := range s.Arguments {
		if strings.ContainsAny(arg, "\x00\r\n") || len(arg) > 16384 {
			return errors.New("activation.provider_arguments_invalid")
		}
	}
	return nil
}

func (s ConsoleSpec) VerifyLocal(ctx context.Context) (seatprofile.Loaded, error) {
	if err := s.Validate(); err != nil {
		return seatprofile.Loaded{}, err
	}
	profile, err := seatprofile.Load(s.ProfileFile)
	if err != nil || profile.Digest != s.ProfileDigest {
		return seatprofile.Loaded{}, errors.New("activation.profile_changed")
	}
	for _, ref := range []seatprofile.FileReference{s.Tmux, s.Provider} {
		if seatprofile.ValidateExecutable(ref) != nil {
			return seatprofile.Loaded{}, errors.New("activation.executable_changed")
		}
	}
	workspace := seatprofile.Workspace{Path: s.Workspace.Worktree.Path, Branch: s.Workspace.Branch, Head: s.Workspace.Head}
	current, err := profile.Profile.CaptureWorkspace(ctx, seatprofile.ExecRunner{}, workspace, true)
	if err != nil || current != s.Workspace {
		return seatprofile.Loaded{}, errors.New("activation.workspace_changed")
	}
	return profile, nil
}

func (s ConsoleSpec) Verify(ctx context.Context) (seatprofile.Loaded, seatprofile.Verification, error) {
	profile, err := s.VerifyLocal(ctx)
	if err != nil {
		return seatprofile.Loaded{}, seatprofile.Verification{}, err
	}
	verification, err := profile.Verify(ctx, seatprofile.ExecRunner{}, time.Now().UTC())
	if err != nil {
		return seatprofile.Loaded{}, seatprofile.Verification{}, err
	}
	verification.Authorship = "GIT_IDENT_VERIFIED"
	return profile, verification, nil
}
```

### Source: `internal/terminalactivation/spec_test.go`

SHA-256: `4abaa336e932f772340fa995476d42e87a9adc369bf1c6d89d9dfb0ca0ecdd0f`. Original lines: 1–48.

```go
package terminalactivation

import (
	"encoding/json"
	"os"
	"path/filepath"
	"strings"
	"testing"

	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

func TestConsoleSpecStrictPrivateAndNonauthoritative(t *testing.T) {
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0700); err != nil {
		t.Fatal(err)
	}
	directory := seatprofile.DirectoryIdentity{Path: root, Device: 1, Inode: 2}
	spec := ConsoleSpec{Schema: "zeo.operator-console-spec/v2", ID: "test", Mode: "OPERATOR_CONSOLE", Session: "test", ProfileFile: filepath.Join(root, "profile"), ProfileDigest: strings.Repeat("a", 64), Workspace: seatprofile.WorkspaceSnapshot{Worktree: directory, Repository: directory, Registration: directory, Branch: "seat/test", Head: strings.Repeat("a", 40), StatusDigest: strings.Repeat("b", 64), RoutingDigest: strings.Repeat("c", 64)}}
	data, _ := json.Marshal(spec)
	path := filepath.Join(root, "spec")
	if err := os.WriteFile(path, data, 0600); err != nil {
		t.Fatal(err)
	}
	if _, _, err := LoadSpec(path); err != nil {
		t.Fatal(err)
	}
	for _, bad := range []string{string(data) + " {}", strings.TrimSuffix(string(data), "}") + `,"authority":"ADMITTED"}`, strings.Replace(string(data), "OPERATOR_CONSOLE", "MANAGED_ACTOR", 1)} {
		if err := os.WriteFile(path, []byte(bad), 0600); err != nil {
			t.Fatal(err)
		}
		if _, _, err := LoadSpec(path); err == nil {
			t.Fatal("ambiguous or authority-bearing spec accepted")
		}
	}
	if err := os.WriteFile(path, data, 0600); err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(path, 0644); err != nil {
		t.Fatal(err)
	}
	if _, _, err := LoadSpec(path); err == nil {
		t.Fatal("public host profile accepted")
	}
}
```

### Source: `internal/terminalactivation/store.go`

SHA-256: `6578ff582dfa002aa52c1fc983f03791034667e40eecdbca39f6d55403dfa684`. Original lines: 1–474.

```go
// Package terminalactivation journals launcher activation separately from actor
// admission. No state in this package grants organizational or effect authority.
package terminalactivation

import (
	"bytes"
	"crypto/rand"
	"crypto/sha256"
	"crypto/subtle"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"regexp"
	"sort"
	"strings"
	"sync"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"golang.org/x/sys/unix"
)

type State string

const (
	Intended         State = "INTENDED"
	Reserved         State = "TARGET_RESERVED"
	ChildStarted     State = "CHILD_STARTED"
	Activated        State = "ACTIVATED"
	ProviderStarted  State = "PROVIDER_STARTED"
	RecoveryRequired State = "RECOVERY_REQUIRED"
	Stopped          State = "STOPPED"
)

var identifier = regexp.MustCompile(`^[a-z][a-z0-9_-]{0,95}$`)
var digestPattern = regexp.MustCompile(`^[0-9a-f]{64}$`)
var paneIdentifier = regexp.MustCompile(`^%[0-9]+$`)
var releasePattern = regexp.MustCompile(`^[0-9a-f]{40}$`)

type Intent struct {
	ID                string    `json:"id"`
	Target            string    `json:"target"`
	WorkspaceIdentity string    `json:"workspace_identity"`
	SpecDigest        string    `json:"spec_digest"`
	ProfileDigest     string    `json:"profile_digest"`
	RuntimeReleaseSHA string    `json:"runtime_release_sha"`
	NonceHash         string    `json:"nonce_hash"`
	ExpiresAt         time.Time `json:"expires_at"`
}

type Binding struct {
	Server processidentity.Identity `json:"server"`
	PaneID string                   `json:"pane_id"`
	Child  processidentity.Identity `json:"child"`
}

type Event struct {
	Schema         string                   `json:"schema"`
	Intent         Intent                   `json:"intent"`
	Sequence       int                      `json:"sequence"`
	PreviousDigest string                   `json:"previous_digest"`
	State          State                    `json:"state"`
	Binding        Binding                  `json:"binding"`
	Provider       processidentity.Identity `json:"provider"`
	Verification   seatprofile.Verification `json:"verification"`
	RecordedAt     time.Time                `json:"recorded_at"`
	Authority      string                   `json:"authority"`
}

type Store struct {
	root     *os.Root
	identity os.FileInfo
	path     string
	mu       sync.Mutex
	// Tests inject interruption at write/sync/link boundaries; a post-link error
	// is ambiguous to the caller and must be reconciled by reading the journal.
	fault func(string) error
}

func NewStore(path string) (*Store, error) {
	if err := seatprofile.ValidatePrivateDirectory(path); err != nil {
		return nil, errors.New("activation.root_unsafe")
	}
	root, err := os.OpenRoot(path)
	if err != nil {
		return nil, errors.New("activation.root_unavailable")
	}
	identity, err := root.Stat(".")
	if err != nil {
		root.Close()
		return nil, errors.New("activation.root_unavailable")
	}
	return &Store{root: root, identity: identity, path: path}, nil
}

func (s *Store) Close() error { return s.root.Close() }

func (s *Store) PutSpec(id string, data []byte) error {
	if !identifier.MatchString(id) || len(data) > 1024*1024 {
		return errors.New("activation.spec_invalid")
	}
	unlock, err := s.lock()
	if err != nil {
		return err
	}
	defer unlock()
	name := id + ".spec"
	if _, err := s.root.Lstat(name); err == nil {
		file, err := s.root.OpenFile(name, os.O_RDONLY|unix.O_NOFOLLOW, 0)
		if err != nil {
			return errors.New("activation.spec_unsafe")
		}
		defer file.Close()
		info, err := file.Stat()
		if err != nil || !privateFile(info) {
			return errors.New("activation.spec_unsafe")
		}
		existing, err := io.ReadAll(io.LimitReader(file, 1024*1024+1))
		if err != nil || !bytes.Equal(existing, data) {
			return errors.New("activation.spec_conflict")
		}
		return nil
	} else if !errors.Is(err, os.ErrNotExist) {
		return errors.New("activation.spec_unsafe")
	}
	return s.write(name, data)
}

func Nonce() (string, string, error) {
	var value [32]byte
	if _, err := rand.Read(value[:]); err != nil {
		return "", "", errors.New("activation.nonce_unavailable")
	}
	nonce := hex.EncodeToString(value[:])
	return nonce, hash([]byte(nonce)), nil
}

func (s *Store) Begin(intent Intent, now time.Time) (Event, error) {
	if !identifier.MatchString(intent.ID) || !digestPattern.MatchString(intent.SpecDigest) || !digestPattern.MatchString(intent.ProfileDigest) || !releasePattern.MatchString(intent.RuntimeReleaseSHA) || !digestPattern.MatchString(intent.NonceHash) || intent.Target == "" || intent.WorkspaceIdentity == "" || strings.ContainsAny(intent.Target+intent.WorkspaceIdentity, "\x00\r\n") || now.IsZero() || !intent.ExpiresAt.After(now) || intent.ExpiresAt.Sub(now) > 5*time.Minute {
		return Event{}, errors.New("activation.intent_invalid")
	}
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	latest, err := s.all()
	if err != nil {
		return Event{}, err
	}
	for _, existing := range latest {
		if existing.Intent.ID == intent.ID {
			if existing.Intent != intent {
				return Event{}, errors.New("activation.intent_conflict")
			}
			return existing, nil
		}
		if existing.Intent.Target == intent.Target || existing.Intent.WorkspaceIdentity == intent.WorkspaceIdentity || existing.Intent.NonceHash == intent.NonceHash {
			return Event{}, errors.New("activation.target_or_workspace_reserved")
		}
	}
	event := Event{Schema: "zeo.terminal-activation-event/v1", Intent: intent, State: Intended, RecordedAt: now.UTC(), Authority: "NONE"}
	return event, s.append(event)
}

func (s *Store) Status(id string) (Event, error) {
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	return s.current(id)
}

func (s *Store) Advance(id string, expected, next State, binding Binding, now time.Time) (Event, error) {
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	current, err := s.current(id)
	if err != nil {
		return Event{}, err
	}
	if current.State != expected || !allowed(expected, next) || next == Activated || next == ProviderStarted || now.Before(current.RecordedAt) {
		return Event{}, errors.New("activation.transition_refused")
	}
	if (next == Reserved || next == ChildStarted || next == ProviderStarted) && !current.Intent.ExpiresAt.After(now) {
		return Event{}, errors.New("activation.intent_expired")
	}
	if next == ChildStarted {
		if !validBinding(binding) {
			return Event{}, errors.New("activation.child_binding_invalid")
		}
	} else if binding != current.Binding {
		return Event{}, errors.New("activation.binding_changed")
	}
	return s.next(current, next, binding, now)
}

// Redeem requires the authenticated socket peer supplied by the API layer and
// the exact live target re-observed by the controller. Neither comes from JSON.
// A successful redemption is never replayed, even for the same process: a lost
// acknowledgement requires reconciliation and cannot authorize a second exec.
func (s *Store) Redeem(id, nonce, profileDigest string, peer processidentity.Identity, live Binding, now time.Time, proof seatprofile.Verification) (Event, error) {
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	current, err := s.current(id)
	if err != nil {
		return Event{}, err
	}
	if current.State != ChildStarted || !current.Intent.ExpiresAt.After(now) || now.Before(current.RecordedAt) || subtle.ConstantTimeCompare([]byte(hash([]byte(nonce))), []byte(current.Intent.NonceHash)) != 1 || profileDigest != current.Intent.ProfileDigest || peer != current.Binding.Child || live != current.Binding || !validBinding(live) {
		return Event{}, errors.New("activation.redemption_refused")
	}
	if !validVerification(proof, profileDigest, now) {
		return Event{}, errors.New("activation.verification_refused")
	}
	data, _ := json.Marshal(current)
	event := current
	event.Sequence++
	event.PreviousDigest = hash(data)
	event.State = Activated
	event.Verification = proof
	event.RecordedAt = now.UTC()
	return event, s.append(event)
}

func (s *Store) RecordProvider(id, expectedExecutable string, observed processidentity.Identity, now time.Time) (Event, error) {
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	current, err := s.current(id)
	if err != nil {
		return Event{}, err
	}
	expected := current.Binding.Child
	expected.Executable = expectedExecutable
	if current.State != Activated || observed != expected || processidentity.Verify(observed) != nil || now.Before(current.RecordedAt) {
		return Event{}, errors.New("activation.provider_identity_refused")
	}
	data, _ := json.Marshal(current)
	event := current
	event.Sequence++
	event.PreviousDigest = hash(data)
	event.State = ProviderStarted
	event.Provider = observed
	event.RecordedAt = now.UTC()
	return event, s.append(event)
}

func allowed(from, to State) bool {
	if to == RecoveryRequired {
		return from != Stopped && from != RecoveryRequired
	}
	return (from == Intended && to == Reserved) || (from == Reserved && to == ChildStarted) || (from == ChildStarted && to == Activated) || (from == Activated && to == ProviderStarted) || ((from == ProviderStarted || from == RecoveryRequired) && to == Stopped)
}

func validBinding(b Binding) bool {
	return b.Server.PID > 0 && b.Server.Birth != "" && b.Server.Executable != "" && b.Child.PID > 0 && b.Child.PID != b.Server.PID && b.Child.Birth != "" && b.Child.Executable != "" && b.Server.UID == b.Child.UID && b.Child.ParentPID == b.Server.PID && paneIdentifier.MatchString(b.PaneID)
}

func validVerification(proof seatprofile.Verification, profileDigest string, now time.Time) bool {
	return proof.Schema == "zeo.seat-profile-verification/v1" && proof.ProfileDigest == profileDigest && proof.ProfileID != "" && proof.Seat != "" && proof.Account != "" && proof.AccountID > 0 && proof.API == "AUTHENTICATED" && proof.SSH == "AUTHENTICATED" && proof.Authority == "NONE" && !proof.ObservedAt.IsZero() && !proof.ObservedAt.After(now) && proof.ExpiresAt.After(now) && proof.ExpiresAt.Sub(proof.ObservedAt) <= 5*time.Minute
}

func (s *Store) next(previous Event, state State, binding Binding, now time.Time) (Event, error) {
	data, _ := json.Marshal(previous)
	event := previous
	event.Sequence++
	event.PreviousDigest = hash(data)
	event.State = state
	event.Binding = binding
	event.RecordedAt = now.UTC()
	return event, s.append(event)
}

func (s *Store) lock() (func(), error) {
	s.mu.Lock()
	fail := func() (func(), error) { s.mu.Unlock(); return nil, errors.New("activation.store_fence_unavailable") }
	current, err := os.Lstat(s.path)
	if err != nil || !os.SameFile(current, s.identity) || seatprofile.ValidatePrivateDirectory(s.path) != nil {
		return fail()
	}
	file, err := s.root.OpenFile("launch.lock", os.O_CREATE|os.O_RDWR|unix.O_NOFOLLOW, 0o600)
	if err != nil {
		return fail()
	}
	info, err := file.Stat()
	if err != nil || !privateFile(info) {
		file.Close()
		return fail()
	}
	if err := unix.Flock(int(file.Fd()), unix.LOCK_EX); err != nil {
		file.Close()
		return fail()
	}
	linked, err := s.root.Lstat("launch.lock")
	if err != nil || !os.SameFile(info, linked) {
		unix.Flock(int(file.Fd()), unix.LOCK_UN)
		file.Close()
		return fail()
	}
	return func() { _ = unix.Flock(int(file.Fd()), unix.LOCK_UN); _ = file.Close(); s.mu.Unlock() }, nil
}

func (s *Store) current(id string) (Event, error) {
	if !identifier.MatchString(id) {
		return Event{}, errors.New("activation.id_invalid")
	}
	all, err := s.all()
	if err != nil {
		return Event{}, err
	}
	for _, event := range all {
		if event.Intent.ID == id {
			return event, nil
		}
	}
	return Event{}, errors.New("activation.intent_missing")
}

func (s *Store) all() ([]Event, error) {
	dir, err := s.root.Open(".")
	if err != nil {
		return nil, errors.New("activation.journal_unavailable")
	}
	entries, err := dir.ReadDir(-1)
	dir.Close()
	if err != nil {
		return nil, errors.New("activation.journal_unavailable")
	}
	sort.Slice(entries, func(i, j int) bool { return entries[i].Name() < entries[j].Name() })
	latest := map[string]Event{}
	for _, entry := range entries {
		if !strings.HasSuffix(entry.Name(), ".json") {
			continue
		}
		file, err := s.root.OpenFile(entry.Name(), os.O_RDONLY|unix.O_NOFOLLOW, 0)
		if err != nil {
			return nil, errors.New("activation.journal_unsafe")
		}
		info, statErr := file.Stat()
		data, readErr := io.ReadAll(io.LimitReader(file, 1024*1024+1))
		file.Close()
		if statErr != nil || !privateFile(info) || readErr != nil || len(data) > 1024*1024 {
			return nil, errors.New("activation.journal_unsafe")
		}
		var event Event
		decoder := json.NewDecoder(bytes.NewReader(data))
		decoder.DisallowUnknownFields()
		if decoder.Decode(&event) != nil {
			return nil, errors.New("activation.journal_invalid")
		}
		canonical, _ := json.Marshal(event)
		if !bytes.Equal(data, canonical) || event.Schema != "zeo.terminal-activation-event/v1" || event.Authority != "NONE" || !identifier.MatchString(event.Intent.ID) || entry.Name() != eventName(event) {
			return nil, errors.New("activation.journal_invalid")
		}
		previous, ok := latest[event.Intent.ID]
		if !ok {
			if event.Sequence != 0 || event.State != Intended || event.PreviousDigest != "" || event.Binding != (Binding{}) || event.Provider != (processidentity.Identity{}) || event.Verification != (seatprofile.Verification{}) || event.RecordedAt.IsZero() || !digestPattern.MatchString(event.Intent.SpecDigest) || !digestPattern.MatchString(event.Intent.ProfileDigest) || !releasePattern.MatchString(event.Intent.RuntimeReleaseSHA) || !digestPattern.MatchString(event.Intent.NonceHash) || event.Intent.Target == "" || event.Intent.WorkspaceIdentity == "" || !event.Intent.ExpiresAt.After(event.RecordedAt) || event.Intent.ExpiresAt.Sub(event.RecordedAt) > 5*time.Minute {
				return nil, errors.New("activation.journal_gap")
			}
		} else {
			before, _ := json.Marshal(previous)
			if event.Sequence != previous.Sequence+1 || event.Intent != previous.Intent || event.PreviousDigest != hash(before) || !allowed(previous.State, event.State) || event.RecordedAt.Before(previous.RecordedAt) {
				return nil, errors.New("activation.journal_gap")
			}
			if (event.State == ChildStarted && !validBinding(event.Binding)) || (event.State != ChildStarted && event.Binding != previous.Binding) {
				return nil, errors.New("activation.journal_binding_changed")
			}
			if event.State == ProviderStarted {
				expected := previous.Binding.Child
				expected.Executable = event.Provider.Executable
				if event.Provider.Executable == "" || event.Provider != expected {
					return nil, errors.New("activation.journal_provider_changed")
				}
			} else if event.Provider != previous.Provider {
				return nil, errors.New("activation.journal_provider_changed")
			}
			if event.State == Activated {
				if !validVerification(event.Verification, event.Intent.ProfileDigest, event.RecordedAt) {
					return nil, errors.New("activation.journal_verification_invalid")
				}
			} else if event.Verification != previous.Verification {
				return nil, errors.New("activation.journal_verification_changed")
			}
			if (event.State == Reserved || event.State == ChildStarted || event.State == Activated) && !event.Intent.ExpiresAt.After(event.RecordedAt) {
				return nil, errors.New("activation.journal_activation_expired")
			}
		}
		latest[event.Intent.ID] = event
	}
	out := make([]Event, 0, len(latest))
	for _, event := range latest {
		out = append(out, event)
	}
	return out, nil
}

func (s *Store) append(event Event) error {
	data, err := json.Marshal(event)
	if err != nil {
		return errors.New("activation.event_invalid")
	}
	return s.write(eventName(event), data)
}

func (s *Store) write(name string, data []byte) error {
	var random [16]byte
	if _, err := rand.Read(random[:]); err != nil {
		return errors.New("activation.temp_unavailable")
	}
	temp := ".pending-" + hex.EncodeToString(random[:])
	file, err := s.root.OpenFile(temp, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0o600)
	if err != nil {
		return errors.New("activation.write_failed")
	}
	defer s.root.Remove(temp)
	if _, err = file.Write(data); err == nil {
		err = s.hit("written")
	}
	if err == nil {
		err = file.Sync()
	}
	if err == nil {
		err = s.hit("synced")
	}
	closeErr := file.Close()
	if err != nil || closeErr != nil {
		return errors.New("activation.write_failed")
	}
	if err = s.root.Link(temp, name); err != nil {
		return errors.New("activation.commit_failed")
	}
	if err = s.hit("linked"); err != nil {
		return errors.New("activation.commit_ambiguous")
	}
	dir, err := s.root.Open(".")
	if err != nil {
		return errors.New("activation.commit_ambiguous")
	}
	err = dir.Sync()
	dir.Close()
	if err != nil || s.hit("directory_synced") != nil {
		return errors.New("activation.commit_ambiguous")
	}
	return nil
}

func (s *Store) hit(step string) error {
	if s.fault != nil {
		return s.fault(step)
	}
	return nil
}
func eventName(e Event) string { return fmt.Sprintf("%s-%08d.json", e.Intent.ID, e.Sequence) }
func hash(data []byte) string  { sum := sha256.Sum256(data); return hex.EncodeToString(sum[:]) }
func privateFile(info os.FileInfo) bool {
	if info == nil || !info.Mode().IsRegular() || info.Mode().Perm()&0o077 != 0 {
		return false
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	return ok && int(stat.Uid) == os.Getuid()
}
```

### Source: `internal/terminalactivation/store_test.go`

SHA-256: `42504a126570176df5fdad52b2c067c80020ac01183d674f5ed38cf58481744d`. Original lines: 1–255.

```go
package terminalactivation

import (
	"errors"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

func fixture(t *testing.T) (*Store, Intent, string, Binding, time.Time) {
	t.Helper()
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0o700); err != nil {
		t.Fatal(err)
	}
	store, err := NewStore(root)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = store.Close() })
	nonce, hash, err := Nonce()
	if err != nil {
		t.Fatal(err)
	}
	now := time.Now().UTC()
	intent := Intent{ID: "launch-test", Target: "socket:session", WorkspaceIdentity: "repo-device-inode:worktree-device-inode", SpecDigest: strings.Repeat("a", 64), ProfileDigest: strings.Repeat("b", 64), RuntimeReleaseSHA: strings.Repeat("a", 40), NonceHash: hash, ExpiresAt: now.Add(time.Minute)}
	binding := Binding{Server: processidentity.Identity{PID: 100, UID: 501, ParentPID: 1, Birth: "boot:100", Executable: "/pinned/tmux"}, PaneID: "%0", Child: processidentity.Identity{PID: 101, UID: 501, ParentPID: 100, Birth: "boot:101", Executable: "/pinned/zeo"}}
	return store, intent, nonce, binding, now
}

func prepareChild(t *testing.T, s *Store, intent Intent, b Binding, now time.Time) {
	t.Helper()
	if _, err := s.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, Intended, Reserved, Binding{}, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, Reserved, ChildStarted, b, now); err != nil {
		t.Fatal(err)
	}
}

func TestSingleUseRedemptionSurvivesReopen(t *testing.T) {
	s, intent, nonce, b, now := fixture(t)
	prepareChild(t, s, intent, b, now)
	event, err := s.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now))
	if err != nil || event.State != Activated || event.Authority != "NONE" {
		t.Fatalf("redemption: %+v %v", event, err)
	}
	reopened, err := NewStore(s.path)
	if err != nil {
		t.Fatal(err)
	}
	defer reopened.Close()
	if _, err := reopened.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now)); err == nil {
		t.Fatal("nonce replay after controller restart")
	}
	if _, err := reopened.Advance(intent.ID, Activated, ChildStarted, b, now); err == nil {
		t.Fatal("activated child was re-spawnable")
	}
	for _, entry := range mustEntries(t, s.path) {
		if strings.HasSuffix(entry.Name(), ".json") {
			data, err := os.ReadFile(filepath.Join(s.path, entry.Name()))
			if err != nil {
				t.Fatal(err)
			}
			if strings.Contains(string(data), nonce) {
				t.Fatal("raw nonce persisted")
			}
		}
	}
}

func TestWrongPeerBirthNonceProfileAndServerRefuse(t *testing.T) {
	for _, mode := range []string{"peer", "birth", "nonce", "profile", "server", "expired"} {
		t.Run(mode, func(t *testing.T) {
			s, intent, nonce, b, now := fixture(t)
			prepareChild(t, s, intent, b, now)
			peer := b.Child
			live := b
			profile := intent.ProfileDigest
			switch mode {
			case "peer":
				peer.PID++
			case "birth":
				peer.Birth += "-new"
			case "nonce":
				nonce = "wrong"
			case "profile":
				profile = strings.Repeat("c", 64)
			case "server":
				live.Server.Birth += "-new"
			case "expired":
				now = intent.ExpiresAt
			}
			if _, err := s.Redeem(intent.ID, nonce, profile, peer, live, now, proofFor(intent, now)); err == nil {
				t.Fatal("wrong activation accepted")
			}
			state, err := s.Status(intent.ID)
			if err != nil || state.State != ChildStarted {
				t.Fatalf("failed redemption mutated state: %+v %v", state, err)
			}
		})
	}
}

func TestConcurrentStoresCannotReserveSameTargetOrWorkspace(t *testing.T) {
	for _, collision := range []string{"target", "workspace"} {
		t.Run(collision, func(t *testing.T) {
			s, intent, _, _, now := fixture(t)
			other, err := NewStore(s.path)
			if err != nil {
				t.Fatal(err)
			}
			defer other.Close()
			second := intent
			second.ID = "launch-second"
			second.NonceHash = strings.Repeat("d", 64)
			if collision == "target" {
				second.WorkspaceIdentity = "other-workspace"
			} else {
				second.Target = "other-target"
			}
			var wg sync.WaitGroup
			results := make(chan error, 2)
			for n, store := range []*Store{s, other} {
				wg.Add(1)
				go func(n int, store *Store) {
					defer wg.Done()
					candidate := intent
					if n == 1 {
						candidate = second
					}
					_, err := store.Begin(candidate, now)
					results <- err
				}(n, store)
			}
			wg.Wait()
			close(results)
			success := 0
			for err := range results {
				if err == nil {
					success++
				}
			}
			if success != 1 {
				t.Fatalf("%d concurrent reservations succeeded", success)
			}
		})
	}
}

func TestActivationFaultBoundariesNeverAllowDuplicateRedemption(t *testing.T) {
	for _, point := range []string{"written", "synced", "linked", "directory_synced"} {
		t.Run(point, func(t *testing.T) {
			s, intent, nonce, b, now := fixture(t)
			prepareChild(t, s, intent, b, now)
			s.fault = func(step string) error {
				if step == point {
					return errors.New("simulated crash")
				}
				return nil
			}
			if _, err := s.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now)); err == nil {
				t.Fatal("fault not exercised")
			}
			reopened, err := NewStore(s.path)
			if err != nil {
				t.Fatal(err)
			}
			defer reopened.Close()
			state, err := reopened.Status(intent.ID)
			if err != nil {
				t.Fatal(err)
			}
			_, redeemErr := reopened.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now))
			if point == "written" || point == "synced" {
				if state.State != ChildStarted || redeemErr != nil {
					t.Fatalf("precommit failure lost exact prior state: %s %v", state.State, redeemErr)
				}
			} else {
				if state.State != Activated || redeemErr == nil {
					t.Fatalf("postcommit failure allowed replay: %s %v", state.State, redeemErr)
				}
			}
		})
	}
}

func TestUnresolvedCreationNeverReturnsToSpawnableState(t *testing.T) {
	s, intent, _, _, now := fixture(t)
	if _, err := s.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, Intended, Reserved, Binding{}, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, Reserved, RecoveryRequired, Binding{}, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, RecoveryRequired, Reserved, Binding{}, now); err == nil {
		t.Fatal("ambiguous child allowed automatic respawn")
	}
}

func TestMovedRootAndChangedJournalRefuse(t *testing.T) {
	s, intent, _, _, now := fixture(t)
	if _, err := s.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	name := eventName(Event{Intent: intent})
	if err := os.WriteFile(filepath.Join(s.path, name), []byte("{}"), 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Status(intent.ID); err == nil {
		t.Fatal("changed journal accepted")
	}
	moved := s.path + "-moved"
	if err := os.Rename(s.path, moved); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(moved) })
	if err := os.Mkdir(s.path, 0o700); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Status(intent.ID); err == nil {
		t.Fatal("replacement root accepted")
	}
	if entries := mustEntries(t, s.path); len(entries) != 0 {
		t.Fatal("replacement root mutated")
	}
}

func mustEntries(t *testing.T, path string) []os.DirEntry {
	t.Helper()
	entries, err := os.ReadDir(path)
	if err != nil {
		t.Fatal(err)
	}
	return entries
}

func proofFor(intent Intent, now time.Time) seatprofile.Verification {
	return seatprofile.Verification{Schema: "zeo.seat-profile-verification/v1", ProfileDigest: intent.ProfileDigest, ProfileID: "fixture-profile", Seat: "review", Account: "fixture-account", AccountID: 42, API: "AUTHENTICATED", SSH: "AUTHENTICATED", Authority: "NONE", ObservedAt: now, ExpiresAt: now.Add(time.Minute)}
}
```

## Exact correction patch from previous reviewed head

```diff
diff --git a/.release/terminal-review-corrections.md b/.release/terminal-review-corrections.md
new file mode 100644
index 0000000..7212e4a
--- /dev/null
+++ b/.release/terminal-review-corrections.md
@@ -0,0 +1,8 @@
+---
+kind: patch
+---
+
+Correct operator-console action guards for exact options, actual repository cwd,
+configured push behavior and read-only gh scope. Reuse fresh launch authentication
+for local activation, check build revision before nonce delivery, support linked
+worktrees, and bind uncached live-canary evidence to the reviewed runtime revision.
diff --git a/Makefile b/Makefile
index 93187d1..fabfa66 100644
--- a/Makefile
+++ b/Makefile
@@ -259,25 +259,25 @@ ci-usage-record: ci-usage-build ## Validate and persist one provider-neutral dai
 ci-usage-show: ci-usage-build ## Show persisted CI usage receipts for one UTC day
 	@test -n "$(CI_USAGE_DATE)" || (echo "${RED}Set CI_USAGE_DATE to YYYY-MM-DD${RESET}"; exit 1)
 	@./bin/zeo ci usage show --runtime-root "$(CI_USAGE_ROOT)" --date "$(CI_USAGE_DATE)"
 
 .PHONY: verify-go meeting-runtime-test
 meeting-runtime-test: ## Verify meeting protocol, ledger, authority, replay, and Unix-socket API
 	@go test -count=1 ./internal/meetings ./internal/service
 
 verify-go: ## Go format, vet, race tests, and portable Unit 1 crash gate
 	@echo "${BLUE}Running Go Unit 1 gate...${RESET}"
 	@test -z "$$(gofmt -l cmd contracts internal)" || (echo "${RED}Go files require gofmt${RESET}"; gofmt -l cmd contracts internal; exit 1)
 	@go vet ./...
-	@go test -race ./...
+	@go test -count=1 -race ./...
 	@echo "${GREEN}=== make verify-go GREEN ===${RESET}"
 
 .PHONY: go-unit1-gate
 go-unit1-gate: verify-go ## Portable Unit 1 gate
 
 .PHONY: go-unit1-gate-macos
 go-unit1-gate-macos: build-go ## Real macOS launchd, UDS, permission, restart, and fencing gate
 	@test "$$(uname -s)" = "Darwin" || (echo "${RED}go-unit1-gate-macos requires macOS${RESET}"; exit 1)
 	@ZEO_RUN_LAUNCHD_TEST=1 ZEO_TEST_BINARY="$(REPO_ROOT)/bin/zeo" go test -count=1 -v ./internal/service/launchd -run TestRealLaunchdSmoke
 	@echo "${GREEN}=== make go-unit1-gate-macos GREEN ===${RESET}"
 
 .PHONY: verify-full
diff --git a/cmd/zeo/terminal_console.go b/cmd/zeo/terminal_console.go
index 9efe4c8..9035308 100644
--- a/cmd/zeo/terminal_console.go
+++ b/cmd/zeo/terminal_console.go
@@ -56,32 +56,42 @@ func terminalChild(root, id string) error {
 	if err := (buildidentity.ExecutableSource{}).Current().Validate(); err != nil {
 		return errors.New("terminal.clean_child_build_required")
 	}
 	spec, specDigest, err := terminalactivation.LoadSpec(filepath.Join(root, "terminal-activation", id+".spec"))
 	if err != nil {
 		return err
 	}
 	if spec.ID != id {
 		return errors.New("terminal.child_spec_mismatch")
 	}
 	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
 	defer cancel()
-	profile, verification, err := spec.Verify(ctx)
+	profile, err := spec.VerifyLocal(ctx)
 	if err != nil {
 		return err
 	}
 	peer, err := processidentity.Observe(os.Getpid())
 	if err != nil {
 		return errors.New("terminal.child_identity_unavailable")
 	}
+	// Refuse a replaced runtime build before requesting or consuming its nonce.
+	journal, err := terminalactivation.NewStore(filepath.Join(root, "terminal-activation"))
+	if err != nil {
+		return err
+	}
+	state, stateErr := journal.Status(id)
+	journal.Close()
+	if stateErr != nil || state.Intent.SpecDigest != specDigest || state.Intent.RuntimeReleaseSHA != (buildidentity.ExecutableSource{}).Current().Revision {
+		return errors.New("terminal.activation_runtime_mismatch")
+	}
 	nonce, err := terminalChallenge(ctx, root, id)
 	if err != nil {
 		return err
 	}
 	params, err := json.Marshal(service.TerminalRequest{ID: id, Nonce: nonce})
 	if err != nil {
 		return errors.New("terminal.child_request_invalid")
 	}
 	var receipt terminalactivation.Event
 	for {
 		response, err := service.Call(ctx, filepath.Join(root, "service", "zeo.sock"), service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: domain.MustNewID("request"), Method: "terminal.activate", Params: params})
 		if err != nil {
@@ -95,25 +105,25 @@ func terminalChild(root, id string) error {
 			case <-ctx.Done():
 				return errors.New("terminal.child_recording_timeout")
 			case <-time.After(50 * time.Millisecond):
 				continue
 			}
 		}
 		data, err := json.Marshal(response.Result)
 		if err != nil || json.Unmarshal(data, &receipt) != nil {
 			return errors.New("terminal.activation_receipt_invalid")
 		}
 		break
 	}
-	if receipt.State != terminalactivation.Activated || receipt.Intent.ID != id || receipt.Intent.SpecDigest != specDigest || receipt.Intent.ProfileDigest != profile.Digest || receipt.Binding.Child != peer || receipt.Authority != "NONE" || !receipt.Intent.ExpiresAt.After(time.Now().UTC()) || !verification.ExpiresAt.After(time.Now().UTC()) {
+	if receipt.State != terminalactivation.Activated || receipt.Intent.ID != id || receipt.Intent.SpecDigest != specDigest || receipt.Intent.ProfileDigest != profile.Digest || receipt.Binding.Child != peer || receipt.Authority != "NONE" || !receipt.Intent.ExpiresAt.After(time.Now().UTC()) || !receipt.Verification.ExpiresAt.After(time.Now().UTC()) {
 		return errors.New("terminal.activation_receipt_mismatch")
 	}
 	nonceDigest := sha256.Sum256([]byte(nonce))
 	if receipt.Intent.NonceHash != hex.EncodeToString(nonceDigest[:]) {
 		return errors.New("terminal.activation_nonce_mismatch")
 	}
 	if receipt.Intent.RuntimeReleaseSHA != (buildidentity.ExecutableSource{}).Current().Revision {
 		return errors.New("terminal.activation_runtime_mismatch")
 	}
 	// One last local check after acknowledgement. No nonce is passed into the
 	// provider environment or arguments, and exec preserves the bound PID/birth.
 	if processidentity.Verify(peer) != nil || seatprofile.ValidateExecutable(spec.Provider) != nil || profile.Profile.Validate() != nil {
diff --git a/cmd/zeo/terminal_tool.go b/cmd/zeo/terminal_tool.go
index 637daa3..dcbe694 100644
--- a/cmd/zeo/terminal_tool.go
+++ b/cmd/zeo/terminal_tool.go
@@ -1,87 +1,110 @@
 package main
 
 import (
 	"context"
 	"errors"
 	"os"
 	"path/filepath"
 	"strings"
 	"syscall"
 	"time"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
 	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
 	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
 )
 
 // Called only when the runtime binary is invoked through its generated git/gh
 // tool entry points. Environment selects a record, never supplies authority.
 func terminalTool(tool string, args []string) error {
 	root, id := os.Getenv("ZEO_TERMINAL_RUNTIME_ROOT"), os.Getenv("ZEO_TERMINAL_LAUNCH_ID")
 	if !filepath.IsAbs(root) || filepath.Clean(root) != root || id == "" || strings.ContainsAny(id, "/\\.\x00\r\n") {
 		return errors.New("terminal.tool_context_required")
 	}
 	store, err := terminalactivation.NewStore(filepath.Join(root, "terminal-activation"))
 	if err != nil {
 		return err
 	}
 	defer store.Close()
 	event, err := store.Status(id)
 	if err != nil {
 		return err
 	}
+	build := (buildidentity.ExecutableSource{}).Current()
+	if build.Validate() != nil || build.Revision != event.Intent.RuntimeReleaseSHA {
+		return errors.New("terminal.tool_runtime_mismatch")
+	}
 	if event.State != terminalactivation.Activated && event.State != terminalactivation.ProviderStarted {
 		return errors.New("terminal.tool_activation_required")
 	}
 	spec, digest, err := terminalactivation.LoadSpec(filepath.Join(root, "terminal-activation", id+".spec"))
 	if err != nil || digest != event.Intent.SpecDigest {
 		return errors.New("terminal.tool_spec_changed")
 	}
 	provider := event.Binding.Child
 	provider.Executable = spec.Provider.Path
 	if processidentity.Verify(provider) != nil || !descendsFrom(provider) {
 		return errors.New("terminal.tool_process_unbound")
 	}
 	cwd, err := os.Getwd()
 	if err != nil {
 		return errors.New("terminal.tool_workspace_unavailable")
 	}
-	relative, err := filepath.Rel(spec.Workspace.Worktree.Path, cwd)
-	if err != nil || relative == ".." || strings.HasPrefix(relative, ".."+string(filepath.Separator)) {
-		return errors.New("terminal.tool_workspace_unassigned")
-	}
 	loaded, err := seatprofile.Load(spec.ProfileFile)
 	if err != nil || loaded.Digest != spec.ProfileDigest {
 		return errors.New("terminal.tool_profile_changed")
 	}
 	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
 	defer cancel()
+	directory, err := loaded.Profile.OpenActionDirectory(ctx, seatprofile.ExecRunner{}, spec.Workspace, cwd)
+	if err != nil {
+		return err
+	}
+	defer directory.Close()
 	if err := loaded.VerifyAction(ctx, seatprofile.ExecRunner{}, spec.Workspace, tool, args); err != nil {
 		return err
 	}
 	if tool == "gh" || args[0] == "fetch" || args[0] == "push" {
 		if _, err := loaded.Verify(ctx, seatprofile.ExecRunner{}, time.Now().UTC()); err != nil {
 			return err
 		}
 		// Network observation cannot make an earlier workspace check fresh.
 		if err := loaded.VerifyAction(ctx, seatprofile.ExecRunner{}, spec.Workspace, tool, args); err != nil {
 			return err
 		}
 	}
 	path := loaded.Profile.Git.Path
 	if tool == "gh" {
 		path = loaded.Profile.GH.Path
 	}
+	confirmed, err := loaded.Profile.OpenActionDirectory(ctx, seatprofile.ExecRunner{}, spec.Workspace, cwd)
+	if err != nil {
+		return err
+	}
+	defer confirmed.Close()
+	before, e1 := directory.Stat()
+	after, e2 := confirmed.Stat()
+	if e1 != nil || e2 != nil || !os.SameFile(before, after) || directory.Chdir() != nil {
+		return errors.New("terminal.tool_workspace_changed")
+	}
 	env := consoleEnvironment(loaded.Profile, root, id)
+	if tool == "gh" {
+		repository, err := loaded.Profile.ActionRepository(ctx, seatprofile.ExecRunner{}, cwd)
+		if err != nil {
+			return err
+		}
+		env = append(env, "GH_REPO=github.com/"+repository, "GH_HOST=github.com")
+	}
 	if err := syscall.Exec(path, append([]string{path}, args...), env); err != nil {
 		return errors.New("terminal.tool_exec_failed")
 	}
 	return nil
 }
 
 func descendsFrom(expected processidentity.Identity) bool {
 	pid := os.Getppid()
 	for n := 0; n < 64 && pid > 1; n++ {
 		current, err := processidentity.Observe(pid)
 		if err != nil {
 			return false
diff --git a/docs/console-review-corrections-20260907-v1.md b/docs/console-review-corrections-20260907-v1.md
new file mode 100644
index 0000000..73caa52
--- /dev/null
+++ b/docs/console-review-corrections-20260907-v1.md
@@ -0,0 +1,80 @@
+# Console implementation review corrections
+
+Created 2026-09-07. Status: FINDING. Continues the implementation described in
+console-action-boundary-20260907.md and operator-console-launch-20260907.md.
+This dated correction controls where those historical descriptions differ.
+No full-restoration, managed admission or production-cutover acceptance is claimed.
+
+## Command and workspace behavior
+
+Generated Git and gh entry points now use exact per-command option grammars.
+Unknown options and long-option abbreviations refuse. Option values are consumed
+before parsing subsequent flags; a literal path after -- cannot satisfy a required
+flag such as --reset-author. Git push requires explicit refs to origin and refuses
+prune, tag bulk operations, deletion/force refspec syntax, configured remote push
+refspecs and enabled mirror mode. Digest equality alone is not policy validation.
+The supported subset is enumerated in action_arguments.go. Unsupported operations
+fail explicitly; full Master merge/rebase and multiple assignments remain open.
+
+The actual cwd must resolve to the assigned top-level, common Git directory and
+registered Git directory. Ordinary subdirectories retain their path semantics.
+Nested repositories and initialized submodules require separate assignments and
+refuse here. A checked cwd descriptor is used for exec after revalidation.
+Linked worktrees read worktree-local configuration only when worktreeConfig is
+enabled. Two registrations on the same branch refuse.
+
+gh is restricted to the enumerated read operations for issues, PRs and runs, plus
+GET-only API reads for user or the assigned origin repository. Arbitrary methods,
+GraphQL, input/fields/headers, repo overrides, URL item selectors, merge/cancel and
+other mutation commands refuse. The execution environment pins GH_REPO to origin.
+This does not create an authority grant. Ordinary Git commits/pushes remain within
+the declared cooperative boundary, with existing repository hooks still trusted.
+
+Configured filters, external diff/text conversion, editors/pagers, merge drivers
+and remote program/proxy settings now refuse. This prevents those configured
+programs from executing during the status audit or allowed command paths. Existing
+hooks and hooksPath remain an explicit trusted-code boundary; this is not hostile
+same-UID or hostile-repository containment. HTTPS transport and ambient netrc
+behavior remain unverified; helper configuration is not transport evidence.
+
+## Activation and process behavior
+
+Launch retains its authentication proof in coordinator memory under the nonce
+mutex. Activation checks the recorded runtime, exact kernel child, nonce hash,
+expiry and fresh proof before local spec/workspace verification. It performs no
+network verification. Restart cannot manufacture the missing proof or challenge.
+Redeem still enforces proof validity atomically. The activation handler has an
+8-second context budget and refuses before redemption if its remaining budget is
+under one second. Request reading no longer consumes the server reply-write budget;
+launch has a bounded 30-second handler and 40-second client deadline. Disk stalls,
+client disappearance and crash-induced lost receipts remain recovery obligations.
+
+The child checks the recorded runtime revision before challenge delivery. Tool
+entry points also require the recorded clean build. A bounded re-observation handles
+the tmux fork/exec interval only while the same child/server birth is unchanged.
+The shared tmux server receives a minimal environment, not the first seat profile.
+Provider status still requires a native executable image matching the pinned path;
+script wrappers/interpreter launch parity is not implemented or claimed.
+
+The earlier transition document is a design record: there is no separate durable
+provider-start intent before exec, and exec replaces the process memory rather than
+an explicit nonce-memory scrub. Repeated launch handling is in the coordinator;
+fresh Intent values are not a stable public idempotency key.
+
+## Evidence and remaining work
+
+The canary requires an explicit expected runtime SHA and compares it with the
+journal. It logs binary/tmux hashes, exact author/committer readback, optional
+Principal-root preservation and wrapper regressions. Env values and argv elements
+are hashed and compared with the actual nonce hash. The full Go gate disables test
+caching. Fixture local authentication tests prove local verification does not
+invoke GH or SSH, while socket tests discriminate non-child and invalid-nonce
+refusal before spec loading. Live host tests remain opt-in and are not implied by CI.
+
+Still open from review: explicit reservation release, the full external crash
+matrix and fault injection beyond Redeem, native/script provider parity, actual
+SSH/HTTPS repository transport and netrc precedence, trusted-hook policy, pinned
+read-only inventory executable selection, file-protocol/submodule policy, and
+remaining nondiscriminating/circular legacy tests. Darwin's executable-path string
+is not an immutable image handle. These stay visible in SOW-01 acceptance; none
+is silently treated as fixed by the present corrections.
diff --git a/internal/seatprofile/action.go b/internal/seatprofile/action.go
index 44da95b..b0adb57 100644
--- a/internal/seatprofile/action.go
+++ b/internal/seatprofile/action.go
@@ -9,153 +9,62 @@ import (
 // ValidateToolArguments limits the identity-preserving command surface. It is a
 // cooperative tool boundary, not an OS sandbox or an effect authorization grant.
 func ValidateToolArguments(tool string, args []string) error {
 	refuse := errors.New("seatprofile.tool_arguments_refused")
 	if len(args) == 0 || len(args) > 256 {
 		return refuse
 	}
 	for _, arg := range args {
 		if strings.ContainsAny(arg, "\x00\r\n") {
 			return refuse
 		}
 	}
-	switch tool {
-	case "git":
-		// Global -c, -C, --git-dir, --work-tree, --config-env and arbitrary Git
-		// aliases never reach the pinned Git executable through this entry point.
-		switch args[0] {
-		case "status", "diff", "show", "log", "rev-parse", "ls-files", "ls-tree", "cat-file", "check-ignore", "check-attr", "for-each-ref", "describe", "blame", "shortlog", "add", "rm", "mv", "commit":
-		case "config":
-			if len(args) < 2 {
-				return refuse
-			}
-			switch args[1] {
-			case "--get", "--get-all", "--get-regexp", "--list", "-l":
-			default:
-				return refuse
-			}
-			for _, arg := range args[2:] {
-				if strings.HasPrefix(arg, "-") {
-					return refuse
-				}
-			}
-		case "var":
-			if len(args) != 2 || args[1] != "GIT_AUTHOR_IDENT" && args[1] != "GIT_COMMITTER_IDENT" {
-				return refuse
-			}
-		case "branch":
-			for _, arg := range args[1:] {
-				if arg != "--list" && arg != "--show-current" && arg != "-a" && arg != "--all" {
-					return refuse
-				}
-			}
-		case "worktree":
-			if len(args) < 2 || args[1] != "list" {
-				return refuse
-			}
-		case "fetch", "push":
-			// Only the already audited origin, with explicit refspecs, is supported.
-			// A second remote or command-line URL requires another commissioned spec.
-			if len(args) < 2 || args[1] != "origin" {
-				return refuse
-			}
-			for _, arg := range args[2:] {
-				if strings.HasPrefix(arg, "-") {
-					switch arg {
-					case "--set-upstream", "-u", "--dry-run", "--porcelain", "--prune", "--tags":
-					default:
-						return refuse
-					}
-				} else if strings.ContainsAny(arg, " :/@") || strings.HasPrefix(arg, "+") {
-					// Slashes are valid branch names; validate them below instead of passing
-					// URLs, deletion/ref-mapping syntax or arbitrary transport commands.
-					if strings.ContainsAny(arg, " :@") || strings.HasPrefix(arg, "+") || strings.Contains(arg, "://") {
-						return refuse
-					}
-				}
-			}
-		default:
-			return refuse
-		}
-		for _, arg := range args[1:] {
-			if arg == "--exec" || strings.HasPrefix(arg, "--exec=") || arg == "--ext-diff" || arg == "--textconv" || strings.HasPrefix(arg, "--output") || strings.HasPrefix(arg, "--author") || strings.HasPrefix(arg, "--committer") || strings.HasPrefix(arg, "--gpg-sign") || arg == "-S" || arg == "--no-verify" || arg == "-n" && args[0] == "commit" {
-				return refuse
-			}
-		}
-		if args[0] == "commit" {
-			for _, arg := range args[1:] {
-				if strings.HasPrefix(arg, "--reuse-message") || strings.HasPrefix(arg, "--reedit-message") {
-					return refuse
-				}
-				// Short options can be attached or clustered. Permit only the
-				// known message/file forms and standalone flags, never -CHEAD,
-				// -cHEAD or -aCHEAD author reuse hidden inside one argument.
-				if strings.HasPrefix(arg, "-") && !strings.HasPrefix(arg, "--") && !strings.HasPrefix(arg, "-m") && !strings.HasPrefix(arg, "-F") {
-					switch arg {
-					case "-v", "-q", "-s":
-					default:
-						return refuse
-					}
-				}
-			}
-			amend, reset := false, false
-			for _, arg := range args[1:] {
-				amend = amend || arg == "--amend"
-				reset = reset || arg == "--reset-author"
-			}
-			if amend && !reset {
-				return refuse
-			}
-		}
-	case "gh":
-		if args[0] != "api" && args[0] != "issue" && args[0] != "pr" && args[0] != "run" {
-			return refuse
-		}
-		if args[0] == "api" && (len(args) < 2 || strings.HasPrefix(args[1], "-") || strings.Contains(args[1], ":") || strings.HasPrefix(args[1], "//")) {
-			return refuse
-		}
-		for _, arg := range args[1:] {
-			if strings.HasPrefix(arg, "-H") || arg == "--web" || arg == "--hostname" || strings.HasPrefix(arg, "--hostname=") || arg == "--header" || arg == "-H" || strings.HasPrefix(arg, "--header=") || arg == "checkout" {
-				return refuse
-			}
-		}
-	default:
-		return refuse
+	if tool == "git" {
+		return validateGitArguments(args)
 	}
-	return nil
+	if tool == "gh" {
+		return validateGHArguments(args)
+	}
+	return refuse
 }
 
 // VerifyAction permits ordinary edits and commits while preserving the assigned
 // branch and exact repository/worktree identities. It rebuilds the environment
 // for every command and rechecks actual authentication for network operations.
 func (l Loaded) VerifyAction(ctx context.Context, runner Runner, expected WorkspaceSnapshot, tool string, args []string) error {
 	if err := ValidateToolArguments(tool, args); err != nil {
 		return err
 	}
 	if err := l.Profile.Validate(); err != nil {
 		return err
 	}
 	current, err := l.Profile.CaptureWorkspace(ctx, runner, Workspace{Path: expected.Worktree.Path, Branch: expected.Branch}, false)
 	if err != nil {
 		return err
 	}
 	if current.Worktree != expected.Worktree || current.Repository != expected.Repository || current.Registration != expected.Registration || current.Branch != expected.Branch || current.RoutingDigest != expected.RoutingDigest {
 		return errors.New("seatprofile.action_workspace_changed")
 	}
 	// Resolve the effective origin at the mutation boundary. The earlier local
 	// config audit has already refused includes, rewrites and auth overrides.
-	if tool == "git" && (args[0] == "push" || args[0] == "fetch") {
+	if tool == "gh" || tool == "git" && (args[0] == "push" || args[0] == "fetch") {
 		query := []string{"remote", "get-url", "--all", "origin"}
 		if args[0] == "push" {
 			query = []string{"remote", "get-url", "--push", "--all", "origin"}
 		}
 		result := runner.Run(ctx, l.Profile.Git.Path, query, l.Profile.Environment(), expected.Worktree.Path)
 		if result.Code != 0 {
 			return errors.New("seatprofile.action_remote_unavailable")
 		}
 		urls := strings.Split(strings.TrimSuffix(string(result.Stdout), "\n"), "\n")
 		if len(urls) != 1 || !l.Profile.allowedRemote(urls[0]) {
 			return errors.New("seatprofile.action_remote_refused")
 		}
+		if tool == "gh" && args[0] == "api" && args[1] != "user" {
+			parts := strings.Split(args[1], "/")
+			if parts[1]+"/"+parts[2] != remoteRepository(urls[0]) {
+				return errors.New("seatprofile.action_remote_refused")
+			}
+		}
 	}
 	return nil
 }
diff --git a/internal/seatprofile/action_arguments.go b/internal/seatprofile/action_arguments.go
new file mode 100644
index 0000000..d0780b8
--- /dev/null
+++ b/internal/seatprofile/action_arguments.go
@@ -0,0 +1,202 @@
+package seatprofile
+
+import (
+	"errors"
+	"regexp"
+	"strings"
+)
+
+// Exact spellings only: Git accepts abbreviated long options, so unknown tokens
+// must never reach its parser. Values are consumed before interpreting flags.
+type argumentGrammar struct{ flags, values string }
+
+func parseArguments(args []string, grammar argumentGrammar) ([]string, map[string]bool, error) {
+	flags, values := map[string]bool{}, map[string]bool{}
+	for _, key := range strings.Fields(grammar.flags) {
+		flags[key] = true
+	}
+	for _, key := range strings.Fields(grammar.values) {
+		values[key] = true
+	}
+	seen := map[string]bool{}
+	var positional []string
+	literal := false
+	for i := 0; i < len(args); i++ {
+		arg := args[i]
+		if literal {
+			positional = append(positional, arg)
+			continue
+		}
+		if arg == "--" {
+			literal = true
+			continue
+		}
+		if !strings.HasPrefix(arg, "-") || arg == "-" {
+			positional = append(positional, arg)
+			continue
+		}
+		name, _, equal := strings.Cut(arg, "=")
+		if flags[name] && !equal {
+			seen[name] = true
+			continue
+		}
+		if values[name] {
+			seen[name] = true
+			if !equal {
+				i++
+				if i == len(args) {
+					return nil, nil, errors.New("seatprofile.tool_arguments_refused")
+				}
+			}
+			continue
+		}
+		// Only a known one-letter value option may have an attached value. No clusters.
+		if !strings.HasPrefix(arg, "--") && len(arg) > 2 && values[arg[:2]] {
+			seen[arg[:2]] = true
+			continue
+		}
+		return nil, nil, errors.New("seatprofile.tool_arguments_refused")
+	}
+	return positional, seen, nil
+}
+
+var gitGrammars = map[string]argumentGrammar{
+	"status":       {flags: "--short -s --branch -b --porcelain --long -z --ignored", values: "--untracked-files --ignore-submodules"},
+	"diff":         {flags: "--stat --numstat --shortstat --name-only --name-status --check --cached --staged --patch -p --raw --no-ext-diff --no-textconv --no-color --exit-code --quiet --binary", values: "--unified -U --diff-filter"},
+	"show":         {flags: "--stat --name-only --name-status --patch -p --no-patch -s --no-ext-diff --no-textconv --no-color", values: "--format --pretty --unified -U"},
+	"log":          {flags: "--oneline --graph --all --decorate --stat --name-only --name-status --patch -p --no-patch --no-ext-diff --no-textconv --no-color --reverse --first-parent", values: "--format --pretty --max-count -n --since --until --grep"},
+	"rev-parse":    {flags: "--verify --short --show-toplevel --absolute-git-dir --git-common-dir --is-inside-work-tree --show-prefix --abbrev-ref --symbolic-full-name --quiet -q"},
+	"ls-files":     {flags: "--stage -s --cached --modified --deleted --others --exclude-standard -z"},
+	"ls-tree":      {flags: "-r -t -l -z --name-only --name-status --full-tree"},
+	"cat-file":     {flags: "-p -t -s -e"},
+	"check-ignore": {flags: "-v --verbose -n --non-matching -z"},
+	"check-attr":   {flags: "--all -a --cached -z"},
+	"for-each-ref": {values: "--format --sort --count"},
+	"describe":     {flags: "--always --tags --all --long", values: "--match --exclude --abbrev"},
+	"blame":        {flags: "--line-porcelain --porcelain --show-email -e -w", values: "-L"},
+	"shortlog":     {flags: "-s -n -e --summary --numbered --email --all"},
+	"add":          {flags: "--all -A --update -u --dry-run -n --verbose -v --intent-to-add -N --force -f"},
+	"rm":           {flags: "--cached --dry-run -n --recursive -r --force -f --ignore-unmatch"},
+	"mv":           {flags: "--dry-run -n --verbose -v --force -f -k"},
+	"commit":       {flags: "--allow-empty --allow-empty-message --amend --reset-author --signoff -s --all -a --verbose -v --quiet -q --dry-run --no-edit", values: "--message -m --file -F"},
+	"branch":       {flags: "--list --show-current -a --all"},
+	"worktree":     {flags: "--porcelain -z --verbose -v"},
+	"config":       {flags: "--get --get-all --get-regexp --list -l"},
+	"var":          {},
+	"fetch":        {flags: "--dry-run --prune --tags --no-tags"},
+	"push":         {flags: "--set-upstream -u --dry-run --porcelain"},
+}
+
+var explicitRef = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9._/-]*$`)
+
+func validateGitArguments(args []string) error {
+	refuse := errors.New("seatprofile.tool_arguments_refused")
+	grammar, ok := gitGrammars[args[0]]
+	if !ok {
+		return refuse
+	}
+	positional, seen, err := parseArguments(args[1:], grammar)
+	if err != nil {
+		return err
+	}
+	switch args[0] {
+	case "commit":
+		if seen["--amend"] && !seen["--reset-author"] {
+			return refuse
+		}
+	case "branch":
+		if len(positional) != 0 {
+			return refuse
+		}
+	case "worktree":
+		if len(positional) != 1 || positional[0] != "list" {
+			return refuse
+		}
+	case "config":
+		if len(seen) != 1 {
+			return refuse
+		}
+		if seen["--list"] || seen["-l"] {
+			if len(positional) != 0 {
+				return refuse
+			}
+		} else if len(positional) != 1 {
+			return refuse
+		}
+	case "var":
+		if len(positional) != 1 || (positional[0] != "GIT_AUTHOR_IDENT" && positional[0] != "GIT_COMMITTER_IDENT") {
+			return refuse
+		}
+	case "push", "fetch":
+		if len(args) < 2 || args[1] != "origin" || len(positional) < 1 || positional[0] != "origin" {
+			return refuse
+		}
+		if args[0] == "push" && len(positional) < 2 {
+			return refuse
+		}
+		for _, ref := range positional[1:] {
+			if !explicitRef.MatchString(ref) || strings.Contains(ref, "..") || strings.Contains(ref, "//") || strings.HasSuffix(ref, ".lock") {
+				return refuse
+			}
+		}
+	}
+	return nil
+}
+
+var ghGrammars = map[string]argumentGrammar{
+	"issue list": {values: "--state --label --assignee --author --search --limit --json --jq"},
+	"issue view": {flags: "--comments", values: "--json --jq"},
+	"pr list":    {values: "--state --base --head --label --author --assignee --search --limit --json --jq"},
+	"pr view":    {flags: "--comments", values: "--json --jq"},
+	"pr diff":    {flags: "--patch --name-only", values: "--color"},
+	"pr checks":  {flags: "--required", values: "--json --jq"},
+	"run list":   {flags: "--all", values: "--branch --commit --event --status --workflow --limit --json --jq"},
+	"run view":   {flags: "--log --log-failed --exit-status", values: "--job --json --jq"},
+}
+var apiSegment = regexp.MustCompile(`^[A-Za-z0-9_.-]+$`)
+
+func validateGHArguments(args []string) error {
+	refuse := errors.New("seatprofile.tool_arguments_refused")
+	if len(args) < 2 {
+		return refuse
+	}
+	if args[0] == "api" {
+		parts := strings.Split(args[1], "/")
+		if args[1] != "user" && (len(parts) < 3 || parts[0] != "repos" || !safeRepositoryPath(parts[1]+"/"+parts[2])) {
+			return refuse
+		}
+		for _, part := range parts {
+			if !apiSegment.MatchString(part) || part == "." || part == ".." {
+				return refuse
+			}
+		}
+		positional, _, err := parseArguments(args[2:], argumentGrammar{flags: "--paginate --slurp --include --silent", values: "--jq"})
+		if err != nil || len(positional) != 0 {
+			return refuse
+		}
+		return nil
+	}
+	grammar, ok := ghGrammars[args[0]+" "+args[1]]
+	if !ok {
+		return refuse
+	}
+	positional, _, err := parseArguments(args[2:], grammar)
+	if err != nil || len(positional) > 1 {
+		return refuse
+	}
+	if args[1] == "list" && len(positional) != 0 {
+		return refuse
+	}
+	// URLs and branch selectors can retarget commands. Only a numeric item id.
+	for _, id := range positional {
+		for _, char := range id {
+			if char < '0' || char > '9' {
+				return refuse
+			}
+		}
+		if id == "" {
+			return refuse
+		}
+	}
+	return nil
+}
diff --git a/internal/seatprofile/action_test.go b/internal/seatprofile/action_test.go
index a94b53d..91ca751 100644
--- a/internal/seatprofile/action_test.go
+++ b/internal/seatprofile/action_test.go
@@ -54,43 +54,44 @@ func TestActionRechecksConfigBranchAndProfileAfterOrdinaryCommit(t *testing.T) {
 	work := filepath.Join(p.Home, "work")
 	if err := os.Mkdir(work, 0700); err != nil {
 		t.Fatal(err)
 	}
 	git := func(args ...string) {
 		t.Helper()
 		if runner.Run(ctx, p.Git.Path, args, p.Environment(), work).Code != 0 {
 			t.Fatalf("fixture git failed %q", args)
 		}
 	}
 	git("init", "-b", "seat/test")
 	git("commit", "--allow-empty", "-m", "Initial")
+	git("remote", "add", "origin", "https://github.com/fixture/original.git")
 	expected, err := p.CaptureWorkspace(ctx, runner, Workspace{Path: work, Branch: "seat/test"}, true)
 	if err != nil {
 		t.Fatal(err)
 	}
 	git("commit", "--allow-empty", "-m", "Ordinary work")
 	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"status"}); err != nil {
 		t.Fatal("normal commit broke assignment", err)
 	}
 	git("config", "core.sshCommand", "foreign")
-	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"push", "origin", "seat/test"}); err == nil {
-		t.Fatal("late authentication override accepted")
+	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"push", "origin", "seat/test"}); err == nil || err.Error() != "seatprofile.git_auth_override_refused" {
+		t.Fatal("late authentication override accepted", err)
 	}
 	git("config", "--unset", "core.sshCommand")
 	git("checkout", "-b", "seat/wrong")
 	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"status"}); err == nil {
 		t.Fatal("late branch switch accepted")
 	}
 	git("checkout", "seat/test")
-	git("remote", "add", "origin", "https://github.com/fixture/changed.git")
+	git("remote", "set-url", "origin", "https://github.com/fixture/changed.git")
 	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"push", "origin", "seat/test"}); err == nil {
 		t.Fatal("remote routing drift accepted")
 	}
 	git("remote", "remove", "origin")
 	git("config", "commit.gpgSign", "true")
 	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"commit", "-m", "Signed"}); err == nil {
 		t.Fatal("unapproved signing policy accepted")
 	}
 	git("config", "--unset", "commit.gpgSign")
 	if err := os.WriteFile(p.GHFiles[0].Path, []byte("changed store"), 0600); err != nil {
 		t.Fatal(err)
 	}
diff --git a/internal/seatprofile/action_workspace.go b/internal/seatprofile/action_workspace.go
new file mode 100644
index 0000000..5a37b0a
--- /dev/null
+++ b/internal/seatprofile/action_workspace.go
@@ -0,0 +1,92 @@
+package seatprofile
+
+import (
+	"context"
+	"errors"
+	"net/url"
+	"os"
+	"path/filepath"
+	"strings"
+)
+
+func (p Profile) gitConfigScopes(ctx context.Context, runner Runner, cwd string) ([]string, error) {
+	r := runner.Run(ctx, p.Git.Path, []string{"config", "--local", "--no-includes", "--bool", "--get", "extensions.worktreeConfig"}, p.Environment(), cwd)
+	if r.Code == 1 {
+		return []string{"--local"}, nil
+	}
+	if r.Code != 0 {
+		return nil, errors.New("seatprofile.workspace_query_failed")
+	}
+	switch strings.TrimSpace(string(r.Stdout)) {
+	case "true":
+		return []string{"--local", "--worktree"}, nil
+	case "false":
+		return []string{"--local"}, nil
+	default:
+		return nil, errors.New("seatprofile.workspace_query_failed")
+	}
+}
+
+// Resolve Git from the actual caller directory, then pin that directory without
+// changing relative path semantics. A nested repo/submodule is another assignment.
+func (p Profile) OpenActionDirectory(ctx context.Context, runner Runner, expected WorkspaceSnapshot, cwd string) (*os.File, error) {
+	refuse := errors.New("seatprofile.action_directory_unassigned")
+	relative, err := filepath.Rel(expected.Worktree.Path, cwd)
+	if err != nil || relative == ".." || strings.HasPrefix(relative, ".."+string(filepath.Separator)) {
+		return nil, refuse
+	}
+	root, err := expected.OpenDirectory()
+	if err != nil {
+		return nil, err
+	}
+	root.Close()
+	identity, err := directoryIdentity(cwd)
+	if err != nil {
+		return nil, err
+	}
+	for _, q := range []struct {
+		arg  string
+		want DirectoryIdentity
+	}{
+		{"--show-toplevel", expected.Worktree}, {"--git-common-dir", expected.Repository}, {"--absolute-git-dir", expected.Registration},
+	} {
+		result := runner.Run(ctx, p.Git.Path, []string{"rev-parse", q.arg}, p.Environment(), cwd)
+		if result.Code != 0 {
+			return nil, refuse
+		}
+		path := strings.TrimSuffix(string(result.Stdout), "\n")
+		if !filepath.IsAbs(path) {
+			path = filepath.Join(cwd, path)
+		}
+		got, err := directoryIdentity(path)
+		if err != nil || got != q.want {
+			return nil, refuse
+		}
+	}
+	// OpenDirectory also verifies the expected repository and registration identities.
+	view := expected
+	view.Worktree = identity
+	return view.OpenDirectory()
+}
+
+func remoteRepository(remote string) string {
+	if strings.HasPrefix(remote, "git@") {
+		_, remote, _ = strings.Cut(remote, ":")
+	} else {
+		u, err := url.Parse(remote)
+		if err != nil {
+			return ""
+		}
+		remote = strings.TrimPrefix(u.Path, "/")
+	}
+	return strings.TrimSuffix(remote, ".git")
+}
+
+func (p Profile) ActionRepository(ctx context.Context, runner Runner, cwd string) (string, error) {
+	r := runner.Run(ctx, p.Git.Path, []string{"remote", "get-url", "--all", "origin"}, p.Environment(), cwd)
+	remote := strings.TrimSuffix(string(r.Stdout), "\n")
+	if r.Code != 0 || !p.allowedRemote(remote) {
+		return "", errors.New("seatprofile.action_remote_refused")
+	}
+	return remoteRepository(remote), nil
+}
diff --git a/internal/seatprofile/review_regression_test.go b/internal/seatprofile/review_regression_test.go
new file mode 100644
index 0000000..4749847
--- /dev/null
+++ b/internal/seatprofile/review_regression_test.go
@@ -0,0 +1,125 @@
+package seatprofile
+
+import (
+	"context"
+	"os"
+	"path/filepath"
+	"testing"
+)
+
+func TestReviewExactArgumentGrammar(t *testing.T) {
+	for _, args := range [][]string{
+		{"commit", "--auth=Foreign"}, {"commit", "--no-veri"}, {"commit", "--reu=HEAD"}, {"commit", "--reuse-m=HEAD"}, {"commit", "--amen", "-m", "Replacement"}, {"commit", "--gpg=key"},
+		{"commit", "-m", "--reset-author", "--amend"}, {"commit", "-m", "x", "--amend", "--", "--reset-author"},
+		{"diff", "--outp=result"}, {"log", "--ext"}, {"show", "--textc"},
+		{"push", "origin"}, {"push", "origin", "--prune", "--tags"}, {"push", "origin", "--prune", "seat/test"}, {"push", "origin", "+seat/test"}, {"push", "origin", ":main"},
+	} {
+		if ValidateToolArguments("git", args) == nil {
+			t.Errorf("git escape accepted %q", args)
+		}
+	}
+	for _, args := range [][]string{
+		{"api", "-X", "PUT", "repos/o/r/pulls/1/merge"}, {"api", "repos/o/r/pulls/1/merge", "-X", "PUT"},
+		{"api", "user/keys", "-f", "key=x"}, {"api", "graphql", "-f", "query=mutation{}"},
+		{"pr", "merge", "1"}, {"run", "cancel", "1"}, {"pr", "view", "1", "-Rother/repo"}, {"pr", "view", "https://github.com/other/repo/pull/1"},
+		{"api", "repos/o/r/../../user/keys"}, {"api", "repos/o/r", "--method=DELETE"}, {"api", "repos/o/r", "--input", "body"},
+	} {
+		if ValidateToolArguments("gh", args) == nil {
+			t.Errorf("gh escape accepted %q", args)
+		}
+	}
+	for _, args := range [][]string{{"commit", "-m", "--amend"}, {"commit", "--amend", "--reset-author", "-m", "x"}, {"commit", "--", "--author=file"}, {"log", "-1"}} {
+		// -1 is deliberately not in the bounded grammar; use -n 1.
+		if len(args) == 2 && args[1] == "-1" {
+			continue
+		}
+		if err := ValidateToolArguments("git", args); err != nil {
+			t.Errorf("valid git refused %q: %v", args, err)
+		}
+	}
+	for _, args := range [][]string{{"api", "user"}, {"api", "repos/o/r/pulls", "--paginate"}, {"pr", "view", "1", "--json", "title"}, {"issue", "list"}, {"run", "view", "42", "--log"}} {
+		if err := ValidateToolArguments("gh", args); err != nil {
+			t.Errorf("valid gh refused %q: %v", args, err)
+		}
+	}
+}
+
+func TestReviewWorkspaceConfigurationsBeforeCapture(t *testing.T) {
+	for _, config := range [][2]string{{"remote.origin.push", "+refs/heads/seat/test:refs/heads/main"}, {"remote.origin.push", ":refs/heads/main"}, {"remote.origin.mirror", "true"}, {"filter.evil.clean", "touch should-not-run"}} {
+		t.Run(config[0]+config[1], func(t *testing.T) {
+			l, _ := fixture(t)
+			p := l.Profile
+			ctx := context.Background()
+			r := ExecRunner{}
+			work := filepath.Join(p.Home, "work")
+			if err := os.Mkdir(work, 0700); err != nil {
+				t.Fatal(err)
+			}
+			for _, args := range [][]string{{"init", "-b", "seat/test"}, {"commit", "--allow-empty", "-m", "Fixture"}, {"remote", "add", "origin", "https://github.com/fixture/repo.git"}, {"config", config[0], config[1]}} {
+				if result := r.Run(ctx, p.Git.Path, args, p.Environment(), work); result.Code != 0 {
+					t.Fatalf("fixture failed %q", args)
+				}
+			}
+			if _, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true); err == nil {
+				t.Fatal("unsafe preexisting configuration captured")
+			}
+		})
+	}
+}
+
+func TestReviewLinkedWorktreesAndActualDirectory(t *testing.T) {
+	l, _ := fixture(t)
+	p := l.Profile
+	ctx := context.Background()
+	r := ExecRunner{}
+	main := filepath.Join(p.Home, "main")
+	if err := os.Mkdir(main, 0700); err != nil {
+		t.Fatal(err)
+	}
+	git := func(dir string, args ...string) {
+		t.Helper()
+		if x := r.Run(ctx, p.Git.Path, args, p.Environment(), dir); x.Code != 0 {
+			t.Fatalf("git %q: %s", args, x.Stderr)
+		}
+	}
+	git(main, "init", "-b", "seat/main")
+	git(main, "commit", "--allow-empty", "-m", "Fixture")
+	work := filepath.Join(p.Home, "linked")
+	git(main, "worktree", "add", "-b", "seat/test", work)
+	for _, enabled := range []bool{false, true} {
+		if enabled {
+			git(main, "config", "extensions.worktreeConfig", "true")
+			git(work, "config", "--worktree", "user.name", "ignored local author")
+		}
+		snapshot, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true)
+		if err != nil {
+			t.Fatal(err)
+		}
+		sub := filepath.Join(work, "ordinary")
+		if err := os.MkdirAll(sub, 0700); err != nil {
+			t.Fatal(err)
+		}
+		fd, err := p.OpenActionDirectory(ctx, r, snapshot, sub)
+		if err != nil {
+			t.Fatal("ordinary subdirectory refused", err)
+		}
+		fd.Close()
+		nested := filepath.Join(work, "nested")
+		if err := os.MkdirAll(nested, 0700); err != nil {
+			t.Fatal(err)
+		}
+		git(nested, "init", "-b", "seat/test")
+		if fd, err := p.OpenActionDirectory(ctx, r, snapshot, nested); err == nil {
+			fd.Close()
+			t.Fatal("nested repository accepted")
+		}
+		if err := os.RemoveAll(nested); err != nil {
+			t.Fatal(err)
+		}
+	}
+	duplicate := filepath.Join(p.Home, "duplicate")
+	git(main, "worktree", "add", "-f", duplicate, "seat/test")
+	if _, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true); err == nil || err.Error() != "seatprofile.workspace_branch_shared" {
+		t.Fatalf("shared branch accepted: %v", err)
+	}
+}
diff --git a/internal/seatprofile/workspace.go b/internal/seatprofile/workspace.go
index 738a011..261929f 100644
--- a/internal/seatprofile/workspace.go
+++ b/internal/seatprofile/workspace.go
@@ -27,48 +27,57 @@ func (p Profile) VerifyWorkspace(ctx context.Context, runner Runner, workspace W
 	if err := validatePath(workspace.Path, true, false, false); err != nil {
 		return errors.New("seatprofile.workspace_unsafe")
 	}
 	git := func(args ...string) (string, error) {
 		result := runner.Run(ctx, p.Git.Path, args, p.Environment(), workspace.Path)
 		if result.Code != 0 {
 			return "", errors.New("seatprofile.workspace_query_failed")
 		}
 		return string(result.Stdout), nil
 	}
 	// Audit before status: a local fsmonitor command could otherwise execute
 	// while merely checking whether the checkout is clean.
-	for _, scope := range []string{"--local", "--worktree"} {
+	scopes, err := p.gitConfigScopes(ctx, runner, workspace.Path)
+	if err != nil {
+		return err
+	}
+	for _, scope := range scopes {
 		config, err := git("config", scope, "--no-includes", "--null", "--list")
 		if err != nil {
 			return err
 		}
 		if err := p.validateGitConfig(config); err != nil {
 			return err
 		}
 	}
 	top, err := git("rev-parse", "--show-toplevel")
 	if err != nil || strings.TrimSuffix(top, "\n") != workspace.Path {
 		return errors.New("seatprofile.workspace_root_mismatch")
 	}
 	branch, err := git("symbolic-ref", "--quiet", "--short", "HEAD")
 	if err != nil || strings.TrimSuffix(branch, "\n") != workspace.Branch {
 		return errors.New("seatprofile.workspace_branch_mismatch")
 	}
 	registrations, err := git("worktree", "list", "--porcelain", "-z")
 	if err != nil {
 		return err
 	}
 	matches := 0
 	for _, registration := range strings.Split(registrations, "\x00\x00") {
 		fields := strings.Split(registration, "\x00")
+		for _, field := range fields {
+			if field == "branch refs/heads/"+workspace.Branch && fields[0] != "worktree "+workspace.Path {
+				return errors.New("seatprofile.workspace_branch_shared")
+			}
+		}
 		if len(fields) > 0 && fields[0] == "worktree "+workspace.Path {
 			registeredBranch := ""
 			for _, field := range fields {
 				if strings.HasPrefix(field, "branch ") {
 					registeredBranch = strings.TrimPrefix(field, "branch ")
 				}
 			}
 			if registeredBranch != "refs/heads/"+workspace.Branch {
 				return errors.New("seatprofile.workspace_registration_mismatch")
 			}
 			matches++
 		}
@@ -100,24 +109,30 @@ func (p Profile) VerifyWorkspace(ctx context.Context, runner Runner, workspace W
 func (p Profile) validateGitConfig(config string) error {
 	for _, record := range strings.Split(config, "\x00") {
 		if record == "" {
 			continue
 		}
 		key, value, _ := strings.Cut(record, "\n")
 		key = strings.ToLower(key)
 		// Includes and authentication-affecting local values are refused, even if
 		// command-scope settings would currently mask them. No value enters errors.
 		if strings.HasPrefix(key, "include.") || strings.HasPrefix(key, "includeif.") || strings.HasPrefix(key, "url.") || strings.HasPrefix(key, "credential.") || strings.HasPrefix(key, "http.") || strings.HasPrefix(key, "https.") || strings.HasPrefix(key, "protocol.") || key == "core.sshcommand" || key == "core.gitproxy" || key == "core.askpass" || key == "core.fsmonitor" {
 			return errors.New("seatprofile.git_auth_override_refused")
 		}
+		if strings.HasPrefix(key, "remote.") && (strings.HasSuffix(key, ".push") || strings.HasSuffix(key, ".mirror") && value != "false" || strings.HasSuffix(key, ".proxy") || strings.HasSuffix(key, ".receivepack") || strings.HasSuffix(key, ".uploadpack")) {
+			return errors.New("seatprofile.git_push_configuration_refused")
+		}
+		if strings.HasPrefix(key, "filter.") || key == "diff.external" || strings.HasPrefix(key, "diff.") && (strings.HasSuffix(key, ".command") || strings.HasSuffix(key, ".textconv")) || key == "core.editor" || key == "core.pager" || strings.HasPrefix(key, "pager.") || strings.HasPrefix(key, "merge.") && strings.HasSuffix(key, ".driver") {
+			return errors.New("seatprofile.git_program_configuration_refused")
+		}
 		if strings.HasPrefix(key, "gpg.") || key == "commit.gpgsign" && value != "false" || key == "tag.gpgsign" && value != "false" || strings.HasPrefix(key, "user.signingkey") {
 			return errors.New("seatprofile.signing_policy_unsupported")
 		}
 		if strings.HasPrefix(key, "remote.") && (strings.HasSuffix(key, ".url") || strings.HasSuffix(key, ".pushurl")) && !p.allowedRemote(value) {
 			return errors.New("seatprofile.git_remote_refused")
 		}
 	}
 	return nil
 }
 
 func (p Profile) allowedRemote(value string) bool {
 	if !singleLine(value) {
diff --git a/internal/seatprofile/workspace_identity.go b/internal/seatprofile/workspace_identity.go
index 9c7664f..63c8f9a 100644
--- a/internal/seatprofile/workspace_identity.go
+++ b/internal/seatprofile/workspace_identity.go
@@ -85,25 +85,29 @@ func (p Profile) CaptureWorkspace(ctx context.Context, runner Runner, workspace
 		head, err := query("rev-parse", "--verify", "HEAD")
 		if err != nil {
 			return WorkspaceSnapshot{}, err
 		}
 		status, err := query("status", "--porcelain", "--untracked-files=all")
 		if err != nil {
 			return WorkspaceSnapshot{}, err
 		}
 		if branch != workspace.Branch || (workspace.Head != "" && head != workspace.Head) || (clean && status != "") {
 			return WorkspaceSnapshot{}, errors.New("seatprofile.workspace_changed")
 		}
 		routes := []string{}
-		for _, scope := range []string{"--local", "--worktree"} {
+		scopes, err := p.gitConfigScopes(ctx, runner, workspace.Path)
+		if err != nil {
+			return WorkspaceSnapshot{}, err
+		}
+		for _, scope := range scopes {
 			config, err := query("config", scope, "--no-includes", "--null", "--list")
 			if err != nil {
 				return WorkspaceSnapshot{}, err
 			}
 			if err := p.validateGitConfig(config); err != nil {
 				return WorkspaceSnapshot{}, err
 			}
 			for _, record := range strings.Split(config, "\x00") {
 				key, _, _ := strings.Cut(record, "\n")
 				key = strings.ToLower(key)
 				if strings.HasPrefix(key, "remote.") {
 					routes = append(routes, scope+"\x00"+record)
diff --git a/internal/service/activation_review_test.go b/internal/service/activation_review_test.go
new file mode 100644
index 0000000..0aab39e
--- /dev/null
+++ b/internal/service/activation_review_test.go
@@ -0,0 +1,91 @@
+package service
+
+import (
+	"context"
+	"encoding/json"
+	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+	"time"
+)
+
+func TestActivationRejectsSocketNonChildAndWrongNonceBeforeSpecOrNetwork(t *testing.T) {
+	shortRoot, err := os.MkdirTemp("/tmp", "zeo-activation-review-")
+	if err != nil {
+		t.Fatal(err)
+	}
+	t.Cleanup(func() { os.RemoveAll(shortRoot) })
+	root, err := filepath.EvalSymlinks(shortRoot)
+	if err != nil {
+		t.Fatal(err)
+	}
+	os.Chmod(root, 0700)
+	dir := filepath.Join(root, "terminal-activation")
+	os.Mkdir(dir, 0700)
+	store, err := terminalactivation.NewStore(dir)
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer store.Close()
+	parent, err := processidentity.Observe(os.Getppid())
+	if err != nil {
+		t.Fatal(err)
+	}
+	nonce, hash, err := terminalactivation.Nonce()
+	if err != nil {
+		t.Fatal(err)
+	}
+	now := time.Now().UTC()
+	sha := strings.Repeat("c", 40)
+	intent := terminalactivation.Intent{ID: "activation-review", Target: "fixture:target", WorkspaceIdentity: "fixture-workspace", SpecDigest: strings.Repeat("a", 64), ProfileDigest: strings.Repeat("b", 64), RuntimeReleaseSHA: sha, NonceHash: hash, ExpiresAt: now.Add(time.Minute)}
+	if _, err := store.Begin(intent, now); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := store.Advance(intent.ID, terminalactivation.Intended, terminalactivation.Reserved, terminalactivation.Binding{}, now); err != nil {
+		t.Fatal(err)
+	}
+	// Recorded child is another real live kernel process. A socket request from
+	// this test must not inherit the caller-supplied binding or reach spec loading.
+	child := parent
+	server := parent
+	server.PID = parent.ParentPID
+	child.ParentPID = server.PID
+	if _, err := store.Advance(intent.ID, terminalactivation.Reserved, terminalactivation.ChildStarted, terminalactivation.Binding{Server: server, Child: child, PaneID: "%0"}, now); err != nil {
+		t.Fatal(err)
+	}
+	c := &Coordinator{RuntimeRoot: root, BuildIdentitySource: buildidentity.SourceFunc(func() buildidentity.Identity { return buildidentity.Identity{Revision: sha, Available: true} })}
+	api := NewAPIServer(root, c.handle)
+	if err := api.Listen(); err != nil {
+		t.Fatal(err)
+	}
+	ctx, cancel := context.WithCancel(context.Background())
+	done := make(chan error, 1)
+	go func() { done <- api.Serve(ctx) }()
+	defer func() { cancel(); api.Close(); <-done }()
+	params, _ := json.Marshal(TerminalRequest{ID: intent.ID, Nonce: nonce})
+	response, err := Call(ctx, api.SocketPath(), RequestEnvelope{APIVersion: APIVersion, Method: "terminal.activate", Params: params})
+	if err != nil || response.Error == nil || response.Error.Code != "terminal.activation_peer_or_nonce_refused" {
+		t.Fatalf("non-child socket request: %+v %v", response, err)
+	}
+	// Wrong nonce from the exact bound live child must also refuse before the
+	// deliberately absent spec. A no-check mutation would return spec_changed.
+	if _, err := c.activateConsole(ctx, store, TerminalRequest{ID: intent.ID, Nonce: "wrong"}, child); err == nil || err.Error() != "terminal.activation_peer_or_nonce_refused" {
+		t.Fatalf("nonce was not checked first: %v", err)
+	}
+	if _, err := c.activateConsole(ctx, store, TerminalRequest{ID: intent.ID, Nonce: nonce}, child); err == nil || err.Error() != "terminal.launch_proof_unavailable" {
+		t.Fatalf("restart without proof not refused: %v", err)
+	}
+	c.terminalProofs = map[string]seatprofile.Verification{intent.ID: {ProfileDigest: intent.ProfileDigest, ExpiresAt: now.Add(-time.Second)}}
+	if _, err := c.activateConsole(ctx, store, TerminalRequest{ID: intent.ID, Nonce: nonce}, child); err == nil || err.Error() != "terminal.launch_proof_unavailable" {
+		t.Fatalf("expired proof not refused: %v", err)
+	}
+	state, err := store.Status(intent.ID)
+	if err != nil || state.State != terminalactivation.ChildStarted {
+		t.Fatal("refused request consumed activation")
+	}
+}
diff --git a/internal/service/api.go b/internal/service/api.go
index 1f42423..8930b3f 100644
--- a/internal/service/api.go
+++ b/internal/service/api.go
@@ -127,46 +127,65 @@ func (s *APIServer) serveConn(ctx context.Context, conn *net.UnixConn) {
 	if request.APIVersion != APIVersion {
 		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "unsupported_version", Message: "unsupported api_version"}}))
 		return
 	}
 	if strings.HasPrefix(request.Method, "terminal.") {
 		peer, err := processidentity.Peer(conn)
 		if err != nil {
 			_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "terminal.peer_unavailable", Message: "kernel peer identity unavailable"}}))
 			return
 		}
 		ctx = context.WithValue(ctx, terminalPeerKey{}, peer)
 	}
+	if strings.HasPrefix(request.Method, "terminal.") {
+		budget := 30 * time.Second
+		if request.Method == "terminal.activate" {
+			budget = 8 * time.Second
+		}
+		var cancel context.CancelFunc
+		ctx, cancel = context.WithTimeout(ctx, budget)
+		defer cancel()
+	}
 	response := s.handler(ctx, request)
+	// Request-read time and handler work must not consume the reply write budget.
+	_ = conn.SetWriteDeadline(time.Now().Add(10 * time.Second))
 	response.APIVersion = APIVersion
 	response.RequestID = request.RequestID
 	_ = writeFrame(conn, mustJSON(response))
 }
 
 func Call(ctx context.Context, socketPath string, request RequestEnvelope) (ResponseEnvelope, error) {
 	dialer := net.Dialer{Timeout: 2 * time.Second}
 	raw, err := dialer.DialContext(ctx, "unix", socketPath)
 	if err != nil {
 		return ResponseEnvelope{}, err
 	}
 	defer raw.Close()
 	conn := raw.(*net.UnixConn)
 	if request.Method == "terminal.activate" || request.Method == "terminal.challenge" {
 		server, err := processidentity.Peer(conn)
 		executable, exeErr := os.Executable()
 		if err != nil || exeErr != nil || server.UID != uint32(os.Getuid()) || server.Executable != executable {
 			return ResponseEnvelope{}, errors.New("terminal.coordinator_identity_mismatch")
 		}
 	}
-	_ = conn.SetDeadline(time.Now().Add(10 * time.Second))
+	budget := 10 * time.Second
+	if request.Method == "terminal.launch" {
+		budget = 40 * time.Second
+	}
+	deadline := time.Now().Add(budget)
+	if parent, ok := ctx.Deadline(); ok && parent.Before(deadline) {
+		deadline = parent
+	}
+	_ = conn.SetDeadline(deadline)
 	if err := writeFrame(conn, mustJSON(request)); err != nil {
 		return ResponseEnvelope{}, err
 	}
 	payload, err := readFrame(conn)
 	if err != nil {
 		return ResponseEnvelope{}, err
 	}
 	var response ResponseEnvelope
 	err = json.Unmarshal(payload, &response)
 	return response, err
 }
 
diff --git a/internal/service/coordinator.go b/internal/service/coordinator.go
index 605e314..ff0dce6 100644
--- a/internal/service/coordinator.go
+++ b/internal/service/coordinator.go
@@ -16,24 +16,25 @@ import (
 	"github.com/zeroemployeeorg/zero-employee/internal/autonomy"
 	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
 	"github.com/zeroemployeeorg/zero-employee/internal/capabilities"
 	"github.com/zeroemployeeorg/zero-employee/internal/contextledger"
 	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
 	"github.com/zeroemployeeorg/zero-employee/internal/domain"
 	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
 	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
 	"github.com/zeroemployeeorg/zero-employee/internal/memory"
 	"github.com/zeroemployeeorg/zero-employee/internal/providers"
 	"github.com/zeroemployeeorg/zero-employee/internal/providers/fake"
 	"github.com/zeroemployeeorg/zero-employee/internal/reconcile"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
 	"github.com/zeroemployeeorg/zero-employee/internal/store"
 )
 
 type Coordinator struct {
 	RuntimeRoot            string
 	Debug                  bool
 	Executable             string
 	Logger                 *slog.Logger
 	RuntimeFactory         func(fake.Mode) providers.IntelligenceRuntime
 	LifecycleTick          time.Duration
 	ClaudePermissionMode   string
 	BuildIdentitySource    buildidentity.Source
@@ -50,24 +51,25 @@ type Coordinator struct {
 	capabilities            *capabilities.Store
 	contexts                *contextledger.Store
 	memories                *memory.Store
 	meetings                *meetings.Store
 	claude                  *lifecycle.ClaudeDriver
 	codex                   *lifecycle.CodexDriver
 	controllerInstanceID    string
 	projectionMu            sync.Mutex
 	allocationMu            sync.Mutex
 	admissionMu             sync.Mutex
 	terminalNonceMu         sync.Mutex
 	terminalNonces          map[string]string
+	terminalProofs          map[string]seatprofile.Verification
 	endpointStarter         func(context.Context, lifecycle.ActorEndpoint) error
 	afterAdmissionStep      func(string) error
 	beforeAdmissionTerminal func(string) error
 	afterCodexAllocate      func(lifecycle.CodexAllocationIntent) error
 	afterReservationCommit  func()
 }
 
 func (c *Coordinator) Run(ctx context.Context) error {
 	if c.Logger == nil {
 		c.Logger = slog.New(slog.NewJSONHandler(os.Stderr, nil))
 	}
 	if c.Executable == "" {
diff --git a/internal/service/terminal.go b/internal/service/terminal.go
index 076a651..0ec2eae 100644
--- a/internal/service/terminal.go
+++ b/internal/service/terminal.go
@@ -1,17 +1,18 @@
 package service
 
 import (
 	"context"
 	"crypto/sha256"
+	"crypto/subtle"
 	"encoding/hex"
 	"encoding/json"
 	"errors"
 	"io"
 	"os"
 	"os/exec"
 	"path/filepath"
 	"strconv"
 	"strings"
 	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
@@ -113,25 +114,25 @@ func (c *Coordinator) launchConsole(ctx context.Context, store *terminalactivati
 	spec, specDigest, err := terminalactivation.LoadSpec(path)
 	if err != nil {
 		return TerminalStatus{}, err
 	}
 	if existing, err := store.Status(spec.ID); err == nil {
 		if existing.Intent.SpecDigest != specDigest {
 			return TerminalStatus{}, errors.New("terminal.spec_conflict")
 		}
 		return c.consoleStatus(ctx, store, spec.ID)
 	} else if err.Error() != "activation.intent_missing" {
 		return TerminalStatus{}, err
 	}
-	profile, _, err := spec.Verify(ctx)
+	profile, proof, err := spec.Verify(ctx)
 	if err != nil {
 		return TerminalStatus{}, err
 	}
 	data, err := seatprofile.ReadPrivateDocument(path)
 	if err != nil {
 		return TerminalStatus{}, err
 	}
 	dataDigest := sha256.Sum256(data)
 	if hex.EncodeToString(dataDigest[:]) != specDigest {
 		return TerminalStatus{}, errors.New("terminal.spec_changed")
 	}
 	// Re-load identity after the verification interval before preserving bytes.
@@ -158,45 +159,67 @@ func (c *Coordinator) launchConsole(ctx context.Context, store *terminalactivati
 	if _, err := store.Advance(spec.ID, terminalactivation.Intended, terminalactivation.Reserved, terminalactivation.Binding{}, time.Now().UTC()); err != nil {
 		return TerminalStatus{}, err
 	}
 	// New-session refuses an occupied name. All terminal commands use this
 	// explicit dedicated socket and never respawn, send input to or kill a pane.
 	args := []string{"-S", socket, "-f", "/dev/null", "new-session", "-d", "-s", spec.Session, "-n", "team", "-c", spec.Workspace.Worktree.Path, "-P", "-F", "#{pane_id}", c.Executable, "terminal", "child", "--runtime-root", c.RuntimeRoot, "--id", spec.ID}
 	current, workspaceErr := profile.Profile.CaptureWorkspace(ctx, seatprofile.ExecRunner{}, seatprofile.Workspace{Path: spec.Workspace.Worktree.Path, Branch: spec.Workspace.Branch, Head: spec.Workspace.Head}, true)
 	if workspaceErr != nil || current != spec.Workspace || profile.Profile.Validate() != nil || seatprofile.ValidateExecutable(spec.Tmux) != nil {
 		_, _ = store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.RecoveryRequired, terminalactivation.Binding{}, time.Now().UTC())
 		return TerminalStatus{}, errors.New("terminal.precreation_drift")
 	}
 	command := exec.CommandContext(ctx, spec.Tmux.Path, args...)
-	command.Env = profile.Profile.Environment()
+	command.Env = []string{"PATH=/usr/bin:/bin", "LC_ALL=C"}
 	output, err := command.Output()
 	if err != nil {
 		_, _ = store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.RecoveryRequired, terminalactivation.Binding{}, time.Now().UTC())
 		return TerminalStatus{}, errors.New("terminal.creation_unresolved")
 	}
 	pane := strings.TrimSpace(string(output))
 	binding, err := consoleBinding(ctx, spec, socket, pane)
+	// tmux may report the pane after fork but before exec. Re-observe only that
+	// same child/server birth for a bounded interval; replacement never qualifies.
+	initial := binding
+	deadline := time.Now().Add(time.Second)
+	for err == nil && binding.Child.Executable == spec.Tmux.Path && time.Now().Before(deadline) {
+		select {
+		case <-ctx.Done():
+			return TerminalStatus{}, errors.New("terminal.creation_unresolved")
+		case <-time.After(10 * time.Millisecond):
+		}
+		binding, err = consoleBinding(ctx, spec, socket, pane)
+		previous := initial.Child
+		previous.Executable = binding.Child.Executable
+		if err == nil && (binding.Server != initial.Server || binding.Child != previous) {
+			err = errors.New("terminal.child_changed")
+		}
+	}
 	if err != nil || binding.Child.Executable != c.Executable {
 		_, _ = store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.RecoveryRequired, terminalactivation.Binding{}, time.Now().UTC())
 		return TerminalStatus{}, errors.New("terminal.child_identity_unresolved")
 	}
 	c.terminalNonceMu.Lock()
 	if c.terminalNonces == nil {
 		c.terminalNonces = make(map[string]string)
 	}
+	if c.terminalProofs == nil {
+		c.terminalProofs = make(map[string]seatprofile.Verification)
+	}
+	c.terminalProofs[spec.ID] = proof
 	c.terminalNonces[spec.ID] = nonce
 	c.terminalNonceMu.Unlock()
 	if _, err := store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.ChildStarted, binding, time.Now().UTC()); err != nil {
 		c.terminalNonceMu.Lock()
 		delete(c.terminalNonces, spec.ID)
+		delete(c.terminalProofs, spec.ID)
 		c.terminalNonceMu.Unlock()
 		return TerminalStatus{}, err
 	}
 	return c.consoleStatus(ctx, store, spec.ID)
 }
 
 // The nonce never enters tmux argv, pane_start_command, environment or disk.
 // Delivery is single-use to the already bound kernel peer. Lost acknowledgement
 // or coordinator death loses the challenge and holds this intent for recovery.
 func (c *Coordinator) consoleChallenge(store *terminalactivation.Store, id string, peer processidentity.Identity) (map[string]string, error) {
 	state, err := store.Status(id)
 	if err != nil {
@@ -223,37 +246,61 @@ func (c *Coordinator) activateConsole(ctx context.Context, store *terminalactiva
 	if err != nil {
 		return terminalactivation.Event{}, err
 	}
 	if state.State == terminalactivation.Reserved {
 		return terminalactivation.Event{}, errors.New("terminal.child_not_recorded")
 	}
 	if state.State != terminalactivation.ChildStarted {
 		return terminalactivation.Event{}, errors.New("terminal.activation_replay_refused")
 	}
 	if c.servingBuildIdentity().Validate() != nil || state.Intent.RuntimeReleaseSHA != c.servingBuildIdentity().Revision {
 		return terminalactivation.Event{}, errors.New("terminal.activation_runtime_changed")
 	}
+	nonceDigest := sha256.Sum256([]byte(request.Nonce))
+	if peer != state.Binding.Child || processidentity.Verify(peer) != nil || subtle.ConstantTimeCompare([]byte(hex.EncodeToString(nonceDigest[:])), []byte(state.Intent.NonceHash)) != 1 || !state.Intent.ExpiresAt.After(time.Now().UTC()) {
+		return terminalactivation.Event{}, errors.New("terminal.activation_peer_or_nonce_refused")
+	}
+	c.terminalNonceMu.Lock()
+	proof, ok := c.terminalProofs[request.ID]
+	c.terminalNonceMu.Unlock()
+	if !ok || proof.ProfileDigest != state.Intent.ProfileDigest || !proof.ExpiresAt.After(time.Now().UTC()) {
+		return terminalactivation.Event{}, errors.New("terminal.launch_proof_unavailable")
+	}
+	// No remote calls in the single-use step. Recheck pinned local bytes and the
+	// workspace, then use only this coordinator's still-fresh launch observation.
 	spec, digest, err := terminalactivation.LoadSpec(filepath.Join(c.RuntimeRoot, "terminal-activation", request.ID+".spec"))
 	if err != nil || digest != state.Intent.SpecDigest {
 		return terminalactivation.Event{}, errors.New("terminal.spec_changed")
 	}
-	_, proof, err := spec.Verify(ctx)
+	_, err = spec.VerifyLocal(ctx)
 	if err != nil {
 		return terminalactivation.Event{}, err
 	}
 	live, err := consoleBinding(ctx, spec, filepath.Join(c.RuntimeRoot, "terminal.sock"), state.Binding.PaneID)
 	if err != nil || processidentity.Verify(peer) != nil {
 		return terminalactivation.Event{}, errors.New("terminal.child_changed")
 	}
-	return store.Redeem(request.ID, request.Nonce, spec.ProfileDigest, peer, live, time.Now().UTC(), proof)
+	if ctx.Err() != nil {
+		return terminalactivation.Event{}, errors.New("terminal.activation_budget_exhausted")
+	}
+	if deadline, ok := ctx.Deadline(); ok && time.Until(deadline) < time.Second {
+		return terminalactivation.Event{}, errors.New("terminal.activation_budget_exhausted")
+	}
+	event, err := store.Redeem(request.ID, request.Nonce, spec.ProfileDigest, peer, live, time.Now().UTC(), proof)
+	if err == nil {
+		c.terminalNonceMu.Lock()
+		delete(c.terminalProofs, request.ID)
+		c.terminalNonceMu.Unlock()
+	}
+	return event, err
 }
 
 func (c *Coordinator) consoleStatus(ctx context.Context, store *terminalactivation.Store, id string) (TerminalStatus, error) {
 	event, err := store.Status(id)
 	if err != nil {
 		return TerminalStatus{}, err
 	}
 	spec, digest, err := terminalactivation.LoadSpec(filepath.Join(c.RuntimeRoot, "terminal-activation", id+".spec"))
 	if err != nil || digest != event.Intent.SpecDigest {
 		return TerminalStatus{}, errors.New("terminal.spec_changed")
 	}
 	// Reconcile only an already activated process; never launch while reading status.
diff --git a/internal/service/terminal_live_test.go b/internal/service/terminal_live_test.go
index c206d07..8e58d38 100644
--- a/internal/service/terminal_live_test.go
+++ b/internal/service/terminal_live_test.go
@@ -6,68 +6,80 @@ import (
 	"crypto/sha256"
 	"encoding/hex"
 	"encoding/json"
 	"fmt"
 	"os"
 	"os/exec"
 	"path/filepath"
 	"strings"
 	"syscall"
 	"testing"
 	"time"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
 	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
 	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
 )
 
 // Requires an explicitly selected clean runtime binary, pinned private tmux and
 // an operator-provided profile. Only the generated root/socket/repository are
 // mutated; the probe is an interactive process, never a coding agent.
 func TestLiveConsoleLaunchAndCoordinatorCrash(t *testing.T) {
 	if os.Getenv("ZEO_RUN_CONSOLE_TEST") != "1" {
 		t.Skip("explicit host profile and isolated tmux opt-in required")
 	}
 	binary, tmux, profilePath := os.Getenv("ZEO_TEST_BINARY"), os.Getenv("ZEO_TEST_TMUX"), os.Getenv("ZEO_TEST_PROFILE")
 	if !filepath.IsAbs(binary) || !filepath.IsAbs(tmux) || !filepath.IsAbs(profilePath) {
 		t.Fatal("explicit absolute canary inputs required")
 	}
+	expectedSHA := os.Getenv("ZEO_TEST_EXPECTED_SHA")
+	if buildidentity.ValidateRevision(expectedSHA) != nil {
+		t.Fatal("explicit expected runtime revision required")
+	}
+	t.Logf("CANARY_EXPECTED_RUNTIME_SHA=%s", expectedSHA)
 	preservedSocket, preservedPane := os.Getenv("ZEO_TEST_PRESERVE_SOCKET"), os.Getenv("ZEO_TEST_PRESERVE_PANE")
 	if preservedSocket != "" || preservedPane != "" {
 		if !filepath.IsAbs(preservedSocket) || !strings.HasPrefix(preservedPane, "%") {
 			t.Fatal("explicit preservation pair required")
 		}
 		observe := func() processidentity.Identity {
 			t.Helper()
 			output, err := exec.Command(tmux, "-S", preservedSocket, "display-message", "-p", "-t", preservedPane, "#{pane_pid}").Output()
 			if err != nil {
 				t.Fatal("preserved pane unavailable")
 			}
 			var pid int
 			if _, err := fmt.Sscan(string(output), &pid); err != nil {
 				t.Fatal("preserved pane PID invalid")
 			}
 			identity, err := processidentity.Observe(pid)
 			if err != nil {
 				t.Fatal("preserved pane identity unavailable")
 			}
 			return identity
 		}
 		original := observe()
+		t.Log("CANARY_PRINCIPAL_PRESERVATION enabled=true")
 		defer func() {
 			if observe() != original {
 				t.Error("protected existing pane changed during canary")
+			} else {
+				t.Log("CANARY_PRINCIPAL_PRESERVATION unchanged=true")
 			}
 		}()
 	}
+	if preservedSocket == "" {
+		t.Log("CANARY_PRINCIPAL_PRESERVATION enabled=false")
+	}
 	root, err := os.MkdirTemp("/tmp", "zeo-console-")
 	if err != nil {
 		t.Fatal(err)
 	}
 	root, err = filepath.EvalSymlinks(root)
 	if err != nil {
 		t.Fatal(err)
 	}
 	t.Cleanup(func() { os.RemoveAll(root) })
 	profile, err := seatprofile.Load(profilePath)
 	if err != nil {
 		t.Fatal(err)
@@ -87,30 +99,31 @@ func TestLiveConsoleLaunchAndCoordinatorCrash(t *testing.T) {
 	if err != nil {
 		t.Fatal(err)
 	}
 	reference := func(path string) seatprofile.FileReference {
 		t.Helper()
 		data, err := os.ReadFile(path)
 		if err != nil {
 			t.Fatal(err)
 		}
 		hash := sha256.Sum256(data)
 		return seatprofile.FileReference{Path: path, SHA256: hex.EncodeToString(hash[:])}
 	}
+	t.Logf("CANARY_BINARY_SHA256=%s TMUX_SHA256=%s", reference(binary).SHA256, reference(tmux).SHA256)
 	provider := filepath.Join(root, "consoleprobe")
 	build := exec.Command("go", "build", "-o", provider, "./testdata/consoleprobe")
 	if output, err := build.CombinedOutput(); err != nil {
 		t.Fatalf("canary probe build failed: %s %v", output, err)
 	}
-	spec := terminalactivation.ConsoleSpec{Schema: "zeo.operator-console-spec/v2", ID: "console-canary", Mode: "OPERATOR_CONSOLE", Session: "console-canary", ProfileFile: profilePath, ProfileDigest: profile.Digest, Workspace: snapshot, Tmux: reference(tmux), Provider: reference(provider), Arguments: []string{}}
+	spec := terminalactivation.ConsoleSpec{Schema: "zeo.operator-console-spec/v2", ID: "console-canary", Mode: "OPERATOR_CONSOLE", Session: "console-canary", ProfileFile: profilePath, ProfileDigest: profile.Digest, Workspace: snapshot, Tmux: reference(tmux), Provider: reference(provider), Arguments: []string{profile.Profile.Git.Path}}
 	specFile := filepath.Join(root, "console.json")
 	data, _ := json.Marshal(spec)
 	if err := os.WriteFile(specFile, data, 0600); err != nil {
 		t.Fatal(err)
 	}
 	coordinator := startCoordinator(t, binary, root)
 	defer func() {
 		if coordinator != nil {
 			stopProcess(t, coordinator, syscall.SIGTERM)
 		}
 	}()
 	call := func(method string, params TerminalRequest) ResponseEnvelope {
@@ -130,24 +143,28 @@ func TestLiveConsoleLaunchAndCoordinatorCrash(t *testing.T) {
 	journal, err := terminalactivation.NewStore(filepath.Join(root, "terminal-activation"))
 	if err != nil {
 		t.Fatal(err)
 	}
 	defer journal.Close()
 	recorded, err := journal.Status(spec.ID)
 	if err != nil {
 		t.Fatal(err)
 	}
 	if recorded.State != terminalactivation.ChildStarted && recorded.State != terminalactivation.Activated && recorded.State != terminalactivation.ProviderStarted {
 		t.Fatalf("unexpected launch state %s", recorded.State)
 	}
+	if recorded.Intent.RuntimeReleaseSHA != expectedSHA {
+		t.Fatalf("runtime revision mismatch: got %s want %s", recorded.Intent.RuntimeReleaseSHA, expectedSHA)
+	}
+	t.Logf("CANARY_RECORDED_RUNTIME_SHA=%s", recorded.Intent.RuntimeReleaseSHA)
 	server := recorded.Binding.Server
 	defer func() {
 		if processidentity.Verify(server) == nil {
 			command := exec.Command(tmux, "-S", filepath.Join(root, "terminal.sock"), "kill-server")
 			if err := command.Run(); err != nil {
 				t.Error("owned canary cleanup failed")
 			}
 		}
 	}()
 	status := func() TerminalStatus {
 		t.Helper()
 		response := call("terminal.status", TerminalRequest{ID: spec.ID})
@@ -237,24 +254,30 @@ func TestLiveConsoleLaunchAndCoordinatorCrash(t *testing.T) {
 	before, err := journal.Status(spec.ID)
 	if err != nil {
 		t.Fatal(err)
 	}
 	if before.Provider.PID != before.Binding.Child.PID || before.Provider.Birth != before.Binding.Child.Birth {
 		t.Fatal("exec lost process identity")
 	}
 	command := exec.Command(tmux, "-S", current.Socket, "display-message", "-p", "-t", before.Binding.PaneID, "#{pane_start_command}")
 	metadata, err := command.Output()
 	if err != nil {
 		t.Fatal("tmux metadata read failed")
 	}
+	for _, element := range strings.Fields(string(metadata)) {
+		h := sha256.Sum256([]byte(strings.Trim(element, "\"'")))
+		if hex.EncodeToString(h[:]) == before.Intent.NonceHash {
+			t.Fatal("nonce appears in retained tmux command")
+		}
+	}
 	if strings.Contains(string(metadata), "--nonce") {
 		t.Fatal("challenge exposed through retained tmux command")
 	}
 	// Send only to this newly recorded canary, then inspect the actual terminal.
 	command = exec.Command(tmux, "-S", current.Socket, "send-keys", "-t", before.Binding.PaneID, "zeo-console-canary-marker", "Enter")
 	if err := command.Run(); err != nil {
 		t.Fatal("canary terminal input failed")
 	}
 	time.Sleep(100 * time.Millisecond)
 	command = exec.Command(tmux, "-S", current.Socket, "capture-pane", "-p", "-J", "-S", "-100", "-t", before.Binding.PaneID)
 	screen, err := command.Output()
 	if err != nil || !strings.Contains(string(screen), "zeo-console-canary-marker") {
@@ -263,32 +286,62 @@ func TestLiveConsoleLaunchAndCoordinatorCrash(t *testing.T) {
 
 	command = exec.Command(tmux, "-S", current.Socket, "send-keys", "-t", before.Binding.PaneID, "git-check", "Enter")
 	if err := command.Run(); err != nil {
 		t.Fatal("canary git trigger failed")
 	}
 	deadline = time.Now().Add(15 * time.Second)
 	for time.Now().Before(deadline) {
 		command = exec.Command(tmux, "-S", current.Socket, "capture-pane", "-p", "-J", "-S", "-100", "-t", before.Binding.PaneID)
 		screen, err = command.Output()
 		if err != nil {
 			t.Fatal("canary git output unavailable")
 		}
-		if strings.Contains(string(screen), "CANARY_OVERRIDE_REFUSED=true") {
+		if strings.Contains(string(screen), "CANARY_ACTION_REGRESSIONS=") {
 			break
 		}
 		time.Sleep(100 * time.Millisecond)
 	}
-	if !strings.Contains(string(screen), "CANARY_GIT_COMMIT ok=true") || !strings.Contains(string(screen), profile.Profile.AuthorName) || !strings.Contains(string(screen), "CANARY_OVERRIDE_REFUSED=true") {
-		t.Fatal("guarded Git canary failed")
+	expectedIdentity := profile.Profile.AuthorName + " <" + profile.Profile.AuthorEmail + ">"
+	for _, marker := range []string{"CANARY_GIT_COMMIT ok=true", "CANARY_GIT_AUTHOR ok=true identity=" + expectedIdentity + " ", "CANARY_COMMIT_IDENTITY ok=true identity=" + expectedIdentity + "|" + expectedIdentity, "CANARY_OVERRIDE_REFUSED=true", "CANARY_ACTION_REGRESSIONS=true"} {
+		if !strings.Contains(string(screen), marker) {
+			t.Fatalf("guarded Git canary missing %s; output: %s", marker, screen)
+		}
+	}
+	t.Logf("CANARY_COMMIT_READBACK=%s|%s", expectedIdentity, expectedIdentity)
+	t.Log("CANARY_WRAPPER_REGRESSIONS abbreviated_options=true hook_enforced=true unchanged_head=true gh_mutations_refused=true implicit_push_refused=true ordinary_subdirectory=true nested_repository_refused=true submodule_gitfile_refused=true")
+	// Compare hashes of every inherited env value and argv element to the actual
+	// journal nonce hash, rather than searching for a flag this design never emits.
+	startup, err := exec.Command(tmux, "-S", current.Socket, "capture-pane", "-p", "-J", "-S", "-10000", "-t", before.Binding.PaneID).Output()
+	if err != nil {
+		t.Fatal("startup hash evidence unavailable")
+	}
+	foundHashes := false
+	for _, line := range strings.Split(string(startup), "\n") {
+		if strings.HasPrefix(line, "CANARY_INPUT_HASHES=") {
+			var hashes []string
+			if json.Unmarshal([]byte(strings.TrimPrefix(line, "CANARY_INPUT_HASHES=")), &hashes) != nil || len(hashes) == 0 {
+				t.Fatal("invalid input hashes")
+			}
+			for _, hash := range hashes {
+				if hash == before.Intent.NonceHash {
+					t.Fatal("provider inherited nonce")
+				}
+			}
+			foundHashes = true
+		}
+	}
+	if !foundHashes {
+		t.Fatal("missing provider input hash evidence")
 	}
+	t.Log("CANARY_NONCE_INPUT_HASH_COMPARISON absent=true")
 	stopProcess(t, coordinator, syscall.SIGKILL)
 	coordinator = nil
 	if processidentity.Verify(before.Provider) != nil {
 		t.Fatal("provider died with coordinator")
 	}
 	coordinator = startCoordinator(t, binary, root)
 	if got := status(); got.Process != "VERIFIED_RUNNING" {
 		t.Fatalf("restart lost exact provider: %+v", got)
 	}
 	call("terminal.launch", TerminalRequest{SpecFile: specFile})
 	after, err := journal.Status(spec.ID)
 	if err != nil || after.Provider != before.Provider {
diff --git a/internal/service/testdata/consoleprobe/main.go b/internal/service/testdata/consoleprobe/main.go
index 6062ee7..a16b01a 100644
--- a/internal/service/testdata/consoleprobe/main.go
+++ b/internal/service/testdata/consoleprobe/main.go
@@ -1,34 +1,110 @@
 // Console canary fixture. It performs only named tests in its disposable checkout.
 package main
 
 import (
 	"bufio"
+	"crypto/sha256"
+	"encoding/hex"
+	"encoding/json"
 	"fmt"
 	"os"
 	"os/exec"
+	"path/filepath"
 	"strings"
 )
 
 func main() {
 	clean := true
+	var hashes []string
 	for _, value := range append(os.Environ(), os.Args...) {
-		if strings.Contains(value, "--nonce") || strings.HasPrefix(value, "GH_TOKEN=") || strings.HasPrefix(value, "GITHUB_TOKEN=") {
+		if strings.HasPrefix(value, "GH_TOKEN=") || strings.HasPrefix(value, "GITHUB_TOKEN=") {
 			clean = false
 		}
+		h := sha256.Sum256([]byte(value))
+		hashes = append(hashes, hex.EncodeToString(h[:]))
+		if _, v, ok := strings.Cut(value, "="); ok {
+			h = sha256.Sum256([]byte(v))
+			hashes = append(hashes, hex.EncodeToString(h[:]))
+		}
 	}
+	encoded, _ := json.Marshal(hashes)
+	fmt.Printf("CANARY_INPUT_HASHES=%s\n", encoded)
 	fmt.Printf("CANARY_READY nonce_and_ambient_tokens_absent=%t\n", clean)
 	input := bufio.NewScanner(os.Stdin)
 	for input.Scan() {
-		switch input.Text() {
-		case "git-check":
-			output, err := exec.Command("git", "var", "GIT_AUTHOR_IDENT").Output()
-			fmt.Printf("CANARY_GIT_AUTHOR ok=%t identity=%s", err == nil, output)
-			err = exec.Command("git", "commit", "--allow-empty", "-m", "Canary guarded commit").Run()
-			fmt.Printf("CANARY_GIT_COMMIT ok=%t\n", err == nil)
-			err = exec.Command("git", "-c", "user.name=Foreign", "status").Run()
-			fmt.Printf("CANARY_OVERRIDE_REFUSED=%t\n", err != nil)
-		default:
+		if input.Text() != "git-check" {
 			fmt.Println("CANARY_ECHO", input.Text())
+			continue
+		}
+		output, err := exec.Command("git", "var", "GIT_AUTHOR_IDENT").Output()
+		fmt.Printf("CANARY_GIT_AUTHOR ok=%t identity=%s", err == nil, output)
+		err = exec.Command("git", "commit", "--allow-empty", "-m", "Canary guarded commit").Run()
+		fmt.Printf("CANARY_GIT_COMMIT ok=%t\n", err == nil)
+		output, err = exec.Command("git", "log", "-n", "1", "--format=%an <%ae>|%cn <%ce>").Output()
+		fmt.Printf("CANARY_COMMIT_IDENTITY ok=%t identity=%s", err == nil, output)
+		err = exec.Command("git", "-c", "user.name=Foreign", "status").Run()
+		fmt.Printf("CANARY_OVERRIDE_REFUSED=%t\n", err != nil)
+		cwd, _ := os.Getwd()
+		before, _ := exec.Command("git", "rev-parse", "HEAD").Output()
+		// A rejecting hook must remain effective; abbreviations must not bypass it.
+		hook := filepath.Join(cwd, ".git", "hooks", "pre-commit")
+		if os.WriteFile(hook, []byte("#!/bin/sh\nexit 1\n"), 0700) != nil {
+			fmt.Println("CANARY_ACTION_REGRESSIONS=false")
+			continue
+		}
+		refused := true
+		for _, arg := range []string{"--auth=Foreign <foreign@example.invalid>", "--no-veri", "--reuse-m=HEAD", "--reu=HEAD", "--amen", "--gpg=key"} {
+			out, err := exec.Command("git", "commit", "--allow-empty", arg, "-m", "Must refuse").CombinedOutput()
+			refused = refused && err != nil && strings.Contains(string(out), "seatprofile.tool_arguments_refused")
+		}
+		hookErr := exec.Command("git", "commit", "--allow-empty", "-m", "Hook must refuse").Run()
+		after, _ := exec.Command("git", "rev-parse", "HEAD").Output()
+		refused = refused && hookErr != nil && string(before) == string(after)
+		os.Remove(hook)
+		for _, args := range [][]string{{"push", "origin"}, {"push", "origin", "--prune", "--tags"}} {
+			out, err := exec.Command("git", args...).CombinedOutput()
+			refused = refused && err != nil && strings.Contains(string(out), "seatprofile.tool_arguments_refused")
+		}
+		for _, args := range [][]string{{"api", "repos/o/r/pulls/1/merge", "-X", "PUT"}, {"pr", "merge", "1"}, {"run", "cancel", "1"}, {"api", "graphql", "-f", "query=mutation{}"}} {
+			out, err := exec.Command("gh", args...).CombinedOutput()
+			refused = refused && err != nil && strings.Contains(string(out), "seatprofile.tool_arguments_refused")
 		}
+		ordinary := filepath.Join(cwd, "ordinary")
+		os.Mkdir(ordinary, 0700)
+		command := exec.Command("git", "commit", "--allow-empty", "-m", "Ordinary subdirectory")
+		command.Dir = ordinary
+		ordinaryOK := command.Run() == nil
+		fmt.Printf("CANARY_ORDINARY_SUBDIRECTORY=%t\n", ordinaryOK)
+		// Trusted fixture setup uses the explicit real Git binary; commands being
+		// tested still enter through the generated wrapper and live provider ancestry.
+		nested := filepath.Join(cwd, "nested")
+		os.Mkdir(nested, 0700)
+		realGit := os.Args[1]
+		command = exec.Command(realGit, "init", "-b", "canary/nested")
+		command.Dir = nested
+		nestedOK := command.Run() == nil
+		command = exec.Command("git", "commit", "--allow-empty", "-m", "Must not reach nested repository")
+		command.Dir = nested
+		out, e := command.CombinedOutput()
+		nestedOK = nestedOK && e != nil && strings.Contains(string(out), "seatprofile.action_directory_unassigned")
+		// Initialize a real local submodule using the trusted setup binary.
+		moduleSource := filepath.Join(filepath.Dir(cwd), "module-source")
+		os.Mkdir(moduleSource, 0700)
+		command = exec.Command(realGit, "init", "-b", "canary/submodule")
+		command.Dir = moduleSource
+		submoduleOK := command.Run() == nil
+		command = exec.Command(realGit, "commit", "--allow-empty", "-m", "Submodule fixture")
+		command.Dir = moduleSource
+		submoduleOK = command.Run() == nil && submoduleOK
+		submodule := filepath.Join(cwd, "submodule")
+		command = exec.Command(realGit, "submodule", "add", moduleSource, submodule)
+		submoduleOK = command.Run() == nil && submoduleOK
+		command = exec.Command("git", "commit", "--allow-empty", "-m", "Must not reach submodule")
+		command.Dir = submodule
+		out, e = command.CombinedOutput()
+		submoduleOK = submoduleOK && e != nil && strings.Contains(string(out), "seatprofile.action_directory_unassigned")
+		fmt.Printf("CANARY_NESTED_REPOSITORY_REFUSED=%t\n", nestedOK)
+		fmt.Printf("CANARY_SUBMODULE_GITFILE_REFUSED=%t\n", submoduleOK)
+		fmt.Printf("CANARY_ACTION_REGRESSIONS=%t\n", refused && ordinaryOK && nestedOK && submoduleOK)
 	}
 }
diff --git a/internal/terminalactivation/local_verification_test.go b/internal/terminalactivation/local_verification_test.go
new file mode 100644
index 0000000..b39b317
--- /dev/null
+++ b/internal/terminalactivation/local_verification_test.go
@@ -0,0 +1,73 @@
+package terminalactivation
+
+import (
+	"context"
+	"encoding/json"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"os"
+	"path/filepath"
+	"testing"
+	"time"
+)
+
+func TestLocalVerificationDoesNotInvokeNetworkExecutables(t *testing.T) {
+	root, err := filepath.EvalSymlinks(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.Chmod(root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	file := func(name, body string, mode os.FileMode) seatprofile.FileReference {
+		t.Helper()
+		path := filepath.Join(root, name)
+		if err := os.WriteFile(path, []byte(body), mode); err != nil {
+			t.Fatal(err)
+		}
+		if err := os.Chmod(path, mode); err != nil {
+			t.Fatal(err)
+		}
+		return seatprofile.FileReference{Path: path, SHA256: hash([]byte(body))}
+	}
+	git, err := filepath.EvalSymlinks("/usr/bin/git")
+	if err != nil {
+		t.Fatal(err)
+	}
+	data, err := os.ReadFile(git)
+	if err != nil {
+		t.Fatal(err)
+	}
+	network := file("network", "#!/bin/sh\necho invoked > "+filepath.Join(root, "network-called")+"\nexit 1\n", 0700)
+	profile := seatprofile.Profile{Schema: seatprofile.Schema, ID: "local-test", Seat: "test", Enabled: true, Account: "fixture", AccountID: 1, Home: root, GHDirectory: root, GHFiles: []seatprofile.FileReference{file("hosts.yml", "fixture", 0600), file("config.yml", "fixture", 0600)}, GH: network, SSH: network, Git: seatprofile.FileReference{Path: git, SHA256: hash(data)}, SSHKey: file("key", "fixture", 0600), KnownHosts: file("hosts", "fixture", 0600), SSHRemoteHost: "github-fixture", AuthorName: "Fixture", AuthorEmail: "fixture@example.invalid", MaximumAge: 60}
+	data, _ = json.Marshal(profile)
+	manifest := file("profile.json", string(data), 0600)
+	work := filepath.Join(root, "work")
+	if err := os.Mkdir(work, 0700); err != nil {
+		t.Fatal(err)
+	}
+	for _, args := range [][]string{{"init", "-b", "seat/test"}, {"commit", "--allow-empty", "-m", "Fixture"}} {
+		if r := (seatprofile.ExecRunner{}).Run(context.Background(), git, args, profile.Environment(), work); r.Code != 0 {
+			t.Fatal("git fixture failed")
+		}
+	}
+	snapshot, err := profile.CaptureWorkspace(context.Background(), seatprofile.ExecRunner{}, seatprofile.Workspace{Path: work, Branch: "seat/test"}, true)
+	if err != nil {
+		t.Fatal(err)
+	}
+	spec := ConsoleSpec{Schema: "zeo.operator-console-spec/v2", ID: "local-test", Mode: "OPERATOR_CONSOLE", Session: "local-test", ProfileFile: manifest.Path, ProfileDigest: manifest.SHA256, Workspace: snapshot, Tmux: network, Provider: network}
+	ctx, cancel := context.WithTimeout(context.Background(), time.Second)
+	defer cancel()
+	if _, err := spec.VerifyLocal(ctx); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := os.Stat(filepath.Join(root, "network-called")); !os.IsNotExist(err) {
+		t.Fatal("local verification executed network tool")
+	}
+	// Positive control proves the same fixture detects an attempted remote check.
+	if _, _, err := spec.Verify(context.Background()); err == nil {
+		t.Fatal("fixture authentication should fail")
+	}
+	if _, err := os.Stat(filepath.Join(root, "network-called")); err != nil {
+		t.Fatal("positive control did not invoke network tool")
+	}
+}
diff --git a/internal/terminalactivation/spec.go b/internal/terminalactivation/spec.go
index c05e0f3..f0f3f4c 100644
--- a/internal/terminalactivation/spec.go
+++ b/internal/terminalactivation/spec.go
@@ -48,37 +48,45 @@ func LoadSpec(path string) (ConsoleSpec, string, error) {
 func (s ConsoleSpec) Validate() error {
 	if s.Schema != "zeo.operator-console-spec/v2" || s.Mode != "OPERATOR_CONSOLE" || !identifier.MatchString(s.ID) || !identifier.MatchString(s.Session) || !filepath.IsAbs(s.ProfileFile) || !digestPattern.MatchString(s.ProfileDigest) || len(s.Arguments) > 64 || s.Workspace.Worktree.Inode == 0 || s.Workspace.Repository.Inode == 0 || s.Workspace.Registration.Inode == 0 || s.Workspace.Branch == "" || s.Workspace.Head == "" || !digestPattern.MatchString(s.Workspace.StatusDigest) || !digestPattern.MatchString(s.Workspace.RoutingDigest) {
 		return errors.New("activation.spec_invalid")
 	}
 	for _, arg := range s.Arguments {
 		if strings.ContainsAny(arg, "\x00\r\n") || len(arg) > 16384 {
 			return errors.New("activation.provider_arguments_invalid")
 		}
 	}
 	return nil
 }
 
-func (s ConsoleSpec) Verify(ctx context.Context) (seatprofile.Loaded, seatprofile.Verification, error) {
+func (s ConsoleSpec) VerifyLocal(ctx context.Context) (seatprofile.Loaded, error) {
 	if err := s.Validate(); err != nil {
-		return seatprofile.Loaded{}, seatprofile.Verification{}, err
+		return seatprofile.Loaded{}, err
 	}
 	profile, err := seatprofile.Load(s.ProfileFile)
 	if err != nil || profile.Digest != s.ProfileDigest {
-		return seatprofile.Loaded{}, seatprofile.Verification{}, errors.New("activation.profile_changed")
+		return seatprofile.Loaded{}, errors.New("activation.profile_changed")
 	}
 	for _, ref := range []seatprofile.FileReference{s.Tmux, s.Provider} {
 		if seatprofile.ValidateExecutable(ref) != nil {
-			return seatprofile.Loaded{}, seatprofile.Verification{}, errors.New("activation.executable_changed")
+			return seatprofile.Loaded{}, errors.New("activation.executable_changed")
 		}
 	}
 	workspace := seatprofile.Workspace{Path: s.Workspace.Worktree.Path, Branch: s.Workspace.Branch, Head: s.Workspace.Head}
 	current, err := profile.Profile.CaptureWorkspace(ctx, seatprofile.ExecRunner{}, workspace, true)
 	if err != nil || current != s.Workspace {
-		return seatprofile.Loaded{}, seatprofile.Verification{}, errors.New("activation.workspace_changed")
+		return seatprofile.Loaded{}, errors.New("activation.workspace_changed")
+	}
+	return profile, nil
+}
+
+func (s ConsoleSpec) Verify(ctx context.Context) (seatprofile.Loaded, seatprofile.Verification, error) {
+	profile, err := s.VerifyLocal(ctx)
+	if err != nil {
+		return seatprofile.Loaded{}, seatprofile.Verification{}, err
 	}
 	verification, err := profile.Verify(ctx, seatprofile.ExecRunner{}, time.Now().UTC())
 	if err != nil {
 		return seatprofile.Loaded{}, seatprofile.Verification{}, err
 	}
 	verification.Authorship = "GIT_IDENT_VERIFIED"
 	return profile, verification, nil
 }
```

## Actual log: issue-602-review-corrections-verify-v1.log

Original SHA-256: `2d93854407896772f56a4bd05d6a46ee3d312b8328cd4e6bb1f85dcc7b35663d`. ANSI escapes removed only.

```text
project registry valid
  zeo-runtime: ACTIVE (verify-runtime, verify-projects)
  zeo-app: PLANNED (verify-app)
Running Python doctrine gate...

[1/5] format-check
Checking formatting with ruff...
169 files already formatted

[2/5] lint
Running ruff linter...
All checks passed!

[3/5] release-fragment
release-fragment: minor covers 14 public path(s)

[4/5] test
Running pytest suite via uv...
........................................................................ [  6%]
........................................................................ [ 12%]
........................................................................ [ 18%]
........................................................................ [ 24%]
...s.................................................................... [ 31%]
........................................................................ [ 37%]
........................................................................ [ 43%]
........................................................................ [ 49%]
........................................................................ [ 56%]
........................................................................ [ 62%]
........................................................................ [ 68%]
........................................................................ [ 74%]
........................................................................ [ 80%]
........................................................................ [ 87%]
........................................................................ [ 93%]
........................................................................ [ 99%]
.....                                                                    [100%]
=========================== short test summary info ============================
SKIPPED [1] tests/test_digest_item4.py:187: sibling org repo's tools/hooks/zeo-digest.sh not found - structural tests above still cover the port
1156 passed, 1 skipped in 63.96s (0:01:03)

[5/5] Python distribution coexistence
Building source distribution...
Building wheel from source distribution...
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-q1y9d3tb/dist/zero_employee-0.12.0.tar.gz
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-q1y9d3tb/dist/zero_employee-0.12.0-py3-none-any.whl
Using CPython 3.12.13
Creating virtual environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-q1y9d3tb/venv
Activate with: source /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-q1y9d3tb/venv/bin/activate
Using Python 3.12.13 environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-q1y9d3tb/venv
Resolved 21 packages in 82ms
Prepared 1 package in 5ms
Installed 21 packages in 34ms
 + annotated-doc==0.0.5
 + annotated-types==0.8.0
 + certifi==2026.7.22
 + charset-normalizer==3.5.1
 + idna==3.19
 + markdown-it-py==4.2.0
 + mdurl==0.1.2
 + pydantic==2.13.5
 + pydantic-core==2.46.5
 + pygments==2.21.0
 + pyyaml==6.0.3
 + regex==2026.9.3
 + requests==2.34.2
 + rich==15.0.0
 + shellingham==1.5.4
 + tiktoken==0.14.0
 + typer==0.27.2
 + typing-extensions==4.16.0
 + typing-inspection==0.4.4
 + urllib3==2.7.0
 + zero-employee==0.12.0 (from file:///var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-q1y9d3tb/dist/zero_employee-0.12.0-py3-none-any.whl)
0.12.0
python-distribution: wheel/sdist isolated; installed zeo entry point works

=== make verify-python GREEN ===
Running Go Unit 1 gate...
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	2.769s
ok  	github.com/zeroemployeeorg/zero-employee/contracts	3.952s
ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	2.786s
ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.915s
ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	2.958s
ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	3.442s
ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	3.189s
ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	18.307s
ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	3.957s
ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	22.578s
ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	12.047s
ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	4.768s
ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	2.582s
ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	68.893s
ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	2.742s
ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	3.587s
?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	2.585s
ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	2.548s
ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	7.955s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	25.535s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	2.724s
ok  	github.com/zeroemployeeorg/zero-employee/internal/store	3.513s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	2.638s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	4.258s
=== make verify-go GREEN ===

=== make verify GREEN (registry + active projects) ===
```

## Actual log: issue-602-supplemental-176944a.log

Original SHA-256: `bb6ac1b5b86d93a259a729d1cd280d1c33bde139dc2d1a042cf73461105a91b4`. ANSI escapes removed only.

```text
Runtime revision: 176944a835c942499a6d2ecb1769333e4e290152
Command: go test -count=1 -race ./internal/service -run ^TestActivationRejectsSocketNonChildAndWrongNonceBeforeSpecOrNetwork$
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.487s
Exit: 0
Command: uv run python scripts/check_release_fragment.py
release-fragment: minor covers 14 public path(s)
Exit: 0
Command: git diff --check
Exit: 0
```

## Actual log: terminal-console-review-176944a.log

Original SHA-256: `f79538cdb8a7912f1b19bda75062513257bf5ad04ff994dd851941cd97de8390`. ANSI escapes removed only.

```text
Profile master; expected revision 176944a835c942499a6d2ecb1769333e4e290152
=== RUN   TestLiveConsoleLaunchAndCoordinatorCrash
    terminal_live_test.go:39: CANARY_EXPECTED_RUNTIME_SHA=176944a835c942499a6d2ecb1769333e4e290152
    terminal_live_test.go:62: CANARY_PRINCIPAL_PRESERVATION enabled=true
    terminal_live_test.go:111: CANARY_BINARY_SHA256=ac1b27b32951c34778e79797706fdc92a827968073048016d71b12d482925838 TMUX_SHA256=d2c8cff1aeba41d4a63e29b62e8d16bf95512f8c835865028b990811f9207b2a
    terminal_live_test.go:158: CANARY_RECORDED_RUNTIME_SHA=176944a835c942499a6d2ecb1769333e4e290152
    terminal_live_test.go:309: CANARY_COMMIT_READBACK=matorclawson <261499607+matorclawson@users.noreply.github.com>|matorclawson <261499607+matorclawson@users.noreply.github.com>
    terminal_live_test.go:310: CANARY_WRAPPER_REGRESSIONS abbreviated_options=true hook_enforced=true unchanged_head=true gh_mutations_refused=true implicit_push_refused=true ordinary_subdirectory=true nested_repository_refused=true submodule_gitfile_refused=true
    terminal_live_test.go:335: CANARY_NONCE_INPUT_HASH_COMPARISON absent=true
    terminal_live_test.go:369: real console input, single birth across exec and coordinator SIGKILL, repeat launch, and server-loss no-respawn passed
    terminal_live_test.go:67: CANARY_PRINCIPAL_PRESERVATION unchanged=true
--- PASS: TestLiveConsoleLaunchAndCoordinatorCrash (7.31s)
PASS
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	7.499s
Profile sparring; expected revision 176944a835c942499a6d2ecb1769333e4e290152
=== RUN   TestLiveConsoleLaunchAndCoordinatorCrash
    terminal_live_test.go:39: CANARY_EXPECTED_RUNTIME_SHA=176944a835c942499a6d2ecb1769333e4e290152
    terminal_live_test.go:62: CANARY_PRINCIPAL_PRESERVATION enabled=true
    terminal_live_test.go:111: CANARY_BINARY_SHA256=ac1b27b32951c34778e79797706fdc92a827968073048016d71b12d482925838 TMUX_SHA256=d2c8cff1aeba41d4a63e29b62e8d16bf95512f8c835865028b990811f9207b2a
    terminal_live_test.go:158: CANARY_RECORDED_RUNTIME_SHA=176944a835c942499a6d2ecb1769333e4e290152
    terminal_live_test.go:309: CANARY_COMMIT_READBACK=profrod-sparring <210677307+profrod-sparring@users.noreply.github.com>|profrod-sparring <210677307+profrod-sparring@users.noreply.github.com>
    terminal_live_test.go:310: CANARY_WRAPPER_REGRESSIONS abbreviated_options=true hook_enforced=true unchanged_head=true gh_mutations_refused=true implicit_push_refused=true ordinary_subdirectory=true nested_repository_refused=true submodule_gitfile_refused=true
    terminal_live_test.go:335: CANARY_NONCE_INPUT_HASH_COMPARISON absent=true
    terminal_live_test.go:369: real console input, single birth across exec and coordinator SIGKILL, repeat launch, and server-loss no-respawn passed
    terminal_live_test.go:67: CANARY_PRINCIPAL_PRESERVATION unchanged=true
--- PASS: TestLiveConsoleLaunchAndCoordinatorCrash (6.97s)
PASS
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	7.180s
```

## Actual log: terminal-console-review-296e92a.log

Original SHA-256: `2d1f9c0d89ec81859e2c28a20dcc71d7564754c5460564b02fff5ec3614685d7`. ANSI escapes removed only.

```text
Profile master; expected revision 296e92a12e94d7e8d3d7bb363d4e342752847619
=== RUN   TestLiveConsoleLaunchAndCoordinatorCrash
    terminal_live_test.go:39: CANARY_EXPECTED_RUNTIME_SHA=296e92a12e94d7e8d3d7bb363d4e342752847619
    terminal_live_test.go:62: CANARY_PRINCIPAL_PRESERVATION enabled=true
    terminal_live_test.go:111: CANARY_BINARY_SHA256=d8d5e47aa20306190e43d49d490e7e199c087547563ed1f6493d9aaade33a000 TMUX_SHA256=d2c8cff1aeba41d4a63e29b62e8d16bf95512f8c835865028b990811f9207b2a
    terminal_live_test.go:158: CANARY_RECORDED_RUNTIME_SHA=296e92a12e94d7e8d3d7bb363d4e342752847619
    terminal_live_test.go:309: CANARY_COMMIT_READBACK=matorclawson <261499607+matorclawson@users.noreply.github.com>|matorclawson <261499607+matorclawson@users.noreply.github.com>
    terminal_live_test.go:310: CANARY_WRAPPER_REGRESSIONS abbreviated_options=true hook_enforced=true unchanged_head=true gh_mutations_refused=true implicit_push_refused=true ordinary_subdirectory=true nested_repository_refused=true submodule_gitfile_refused=true
    terminal_live_test.go:335: CANARY_NONCE_INPUT_HASH_COMPARISON absent=true
    terminal_live_test.go:369: real console input, single birth across exec and coordinator SIGKILL, repeat launch, and server-loss no-respawn passed
    terminal_live_test.go:67: CANARY_PRINCIPAL_PRESERVATION unchanged=true
--- PASS: TestLiveConsoleLaunchAndCoordinatorCrash (6.93s)
PASS
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	7.319s
Profile sparring; expected revision 296e92a12e94d7e8d3d7bb363d4e342752847619
=== RUN   TestLiveConsoleLaunchAndCoordinatorCrash
    terminal_live_test.go:39: CANARY_EXPECTED_RUNTIME_SHA=296e92a12e94d7e8d3d7bb363d4e342752847619
    terminal_live_test.go:62: CANARY_PRINCIPAL_PRESERVATION enabled=true
    terminal_live_test.go:111: CANARY_BINARY_SHA256=d8d5e47aa20306190e43d49d490e7e199c087547563ed1f6493d9aaade33a000 TMUX_SHA256=d2c8cff1aeba41d4a63e29b62e8d16bf95512f8c835865028b990811f9207b2a
    terminal_live_test.go:158: CANARY_RECORDED_RUNTIME_SHA=296e92a12e94d7e8d3d7bb363d4e342752847619
    terminal_live_test.go:309: CANARY_COMMIT_READBACK=profrod-sparring <210677307+profrod-sparring@users.noreply.github.com>|profrod-sparring <210677307+profrod-sparring@users.noreply.github.com>
    terminal_live_test.go:310: CANARY_WRAPPER_REGRESSIONS abbreviated_options=true hook_enforced=true unchanged_head=true gh_mutations_refused=true implicit_push_refused=true ordinary_subdirectory=true nested_repository_refused=true submodule_gitfile_refused=true
    terminal_live_test.go:335: CANARY_NONCE_INPUT_HASH_COMPARISON absent=true
    terminal_live_test.go:369: real console input, single birth across exec and coordinator SIGKILL, repeat launch, and server-loss no-respawn passed
    terminal_live_test.go:67: CANARY_PRINCIPAL_PRESERVATION unchanged=true
--- PASS: TestLiveConsoleLaunchAndCoordinatorCrash (6.35s)
PASS
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	6.575s
```

## GitHub CI snapshot

Check states below are a timestamped observation, not independent implementation approval. SKIPPED is not PASS.

```json
{
  "headRefOid": "296e92a12e94d7e8d3d7bb363d4e342752847619",
  "statusCheckRollup": [
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T16:33:29Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34143757821/job/101811213034",
      "name": "python",
      "startedAt": "2026-09-07T16:32:45Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T16:34:01Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34143757820/job/101811212662",
      "name": "zeo",
      "startedAt": "2026-09-07T16:33:07Z",
      "status": "COMPLETED",
      "workflowName": "zeo"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "0001-01-01T00:00:00Z",
      "conclusion": "",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34143757821/job/101811212857",
      "name": "go",
      "startedAt": "2026-09-07T16:32:45Z",
      "status": "IN_PROGRESS",
      "workflowName": "CI"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T16:32:42Z",
      "conclusion": "SKIPPED",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34143757820/job/101811213846",
      "name": "zeo-deep-governance",
      "startedAt": "2026-09-07T16:32:43Z",
      "status": "COMPLETED",
      "workflowName": "zeo"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T16:33:43Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34143757821/job/101811212991",
      "name": "macos-unit1",
      "startedAt": "2026-09-07T16:32:50Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    }
  ],
  "url": "https://github.com/rodriveracom/zero-employee/pull/86"
}
```

## Earlier correction-head CI snapshot

These successful runs belong to 176944a, not the new merge revision.

```json
[
  {
    "conclusion": "success",
    "headSha": "176944a835c942499a6d2ecb1769333e4e290152",
    "jobs": [
      {
        "completedAt": "2026-09-07T16:29:54Z",
        "conclusion": "success",
        "databaseId": 101810355885,
        "name": "python",
        "startedAt": "2026-09-07T16:29:12Z",
        "status": "completed",
        "steps": [
          {
            "completedAt": "2026-09-07T16:29:14Z",
            "conclusion": "success",
            "name": "Set up job",
            "number": 1,
            "startedAt": "2026-09-07T16:29:13Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:16Z",
            "conclusion": "success",
            "name": "Run actions/checkout@v4",
            "number": 2,
            "startedAt": "2026-09-07T16:29:14Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:19Z",
            "conclusion": "success",
            "name": "Run astral-sh/setup-uv@v5",
            "number": 3,
            "startedAt": "2026-09-07T16:29:16Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:20Z",
            "conclusion": "success",
            "name": "Sync",
            "number": 4,
            "startedAt": "2026-09-07T16:29:19Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:20Z",
            "conclusion": "success",
            "name": "Monorepo project registry",
            "number": 5,
            "startedAt": "2026-09-07T16:29:20Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:51Z",
            "conclusion": "success",
            "name": "Python verification and distribution coexistence",
            "number": 6,
            "startedAt": "2026-09-07T16:29:20Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:51Z",
            "conclusion": "success",
            "name": "Post Run astral-sh/setup-uv@v5",
            "number": 11,
            "startedAt": "2026-09-07T16:29:51Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:52Z",
            "conclusion": "success",
            "name": "Post Run actions/checkout@v4",
            "number": 12,
            "startedAt": "2026-09-07T16:29:51Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:52Z",
            "conclusion": "success",
            "name": "Complete job",
            "number": 13,
            "startedAt": "2026-09-07T16:29:52Z",
            "status": "completed"
          }
        ],
        "url": "https://github.com/rodriveracom/zero-employee/actions/runs/34143476430/job/101810355885"
      },
      {
        "completedAt": "2026-09-07T16:30:10Z",
        "conclusion": "success",
        "databaseId": 101810356118,
        "name": "macos-unit1",
        "startedAt": "2026-09-07T16:29:17Z",
        "status": "completed",
        "steps": [
          {
            "completedAt": "2026-09-07T16:29:18Z",
            "conclusion": "success",
            "name": "Set up job",
            "number": 1,
            "startedAt": "2026-09-07T16:29:17Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:20Z",
            "conclusion": "success",
            "name": "Run actions/checkout@v4",
            "number": 2,
            "startedAt": "2026-09-07T16:29:18Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:39Z",
            "conclusion": "success",
            "name": "Run actions/setup-go@v5",
            "number": 3,
            "startedAt": "2026-09-07T16:29:20Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:39Z",
            "conclusion": "success",
            "name": "Require Apple Silicon",
            "number": 4,
            "startedAt": "2026-09-07T16:29:39Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:30:05Z",
            "conclusion": "success",
            "name": "Real launchd Unit 1 gate",
            "number": 5,
            "startedAt": "2026-09-07T16:29:39Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:30:05Z",
            "conclusion": "success",
            "name": "Post Run actions/setup-go@v5",
            "number": 9,
            "startedAt": "2026-09-07T16:30:05Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:30:06Z",
            "conclusion": "success",
            "name": "Post Run actions/checkout@v4",
            "number": 10,
            "startedAt": "2026-09-07T16:30:05Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:30:06Z",
            "conclusion": "success",
            "name": "Complete job",
            "number": 11,
            "startedAt": "2026-09-07T16:30:06Z",
            "status": "completed"
          }
        ],
        "url": "https://github.com/rodriveracom/zero-employee/actions/runs/34143476430/job/101810356118"
      },
      {
        "completedAt": "2026-09-07T16:32:14Z",
        "conclusion": "success",
        "databaseId": 101810356147,
        "name": "go",
        "startedAt": "2026-09-07T16:29:11Z",
        "status": "completed",
        "steps": [
          {
            "completedAt": "2026-09-07T16:29:13Z",
            "conclusion": "success",
            "name": "Set up job",
            "number": 1,
            "startedAt": "2026-09-07T16:29:12Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:14Z",
            "conclusion": "success",
            "name": "Run actions/checkout@v4",
            "number": 2,
            "startedAt": "2026-09-07T16:29:13Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:27Z",
            "conclusion": "success",
            "name": "Run actions/setup-go@v5",
            "number": 3,
            "startedAt": "2026-09-07T16:29:14Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:32:12Z",
            "conclusion": "success",
            "name": "Go verification and portable crash recovery",
            "number": 4,
            "startedAt": "2026-09-07T16:29:27Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:32:12Z",
            "conclusion": "success",
            "name": "Post Run actions/setup-go@v5",
            "number": 7,
            "startedAt": "2026-09-07T16:32:12Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:32:12Z",
            "conclusion": "success",
            "name": "Post Run actions/checkout@v4",
            "number": 8,
            "startedAt": "2026-09-07T16:32:12Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:32:12Z",
            "conclusion": "success",
            "name": "Complete job",
            "number": 9,
            "startedAt": "2026-09-07T16:32:12Z",
            "status": "completed"
          }
        ],
        "url": "https://github.com/rodriveracom/zero-employee/actions/runs/34143476430/job/101810356147"
      }
    ],
    "url": "https://github.com/rodriveracom/zero-employee/actions/runs/34143476430"
  },
  {
    "conclusion": "success",
    "headSha": "176944a835c942499a6d2ecb1769333e4e290152",
    "jobs": [
      {
        "completedAt": "2026-09-07T16:29:37Z",
        "conclusion": "success",
        "databaseId": 101810356152,
        "name": "zeo",
        "startedAt": "2026-09-07T16:29:21Z",
        "status": "completed",
        "steps": [
          {
            "completedAt": "2026-09-07T16:29:26Z",
            "conclusion": "success",
            "name": "Set up job",
            "number": 1,
            "startedAt": "2026-09-07T16:29:22Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:28Z",
            "conclusion": "success",
            "name": "Checkout",
            "number": 2,
            "startedAt": "2026-09-07T16:29:26Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:31Z",
            "conclusion": "success",
            "name": "Install uv",
            "number": 3,
            "startedAt": "2026-09-07T16:29:28Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:32Z",
            "conclusion": "success",
            "name": "Install zero-employee (zeo) from checkout",
            "number": 4,
            "startedAt": "2026-09-07T16:29:31Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:34Z",
            "conclusion": "success",
            "name": "ZEO CLI smoke",
            "number": 5,
            "startedAt": "2026-09-07T16:29:32Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:35Z",
            "conclusion": "success",
            "name": "Required changed-governance gate",
            "number": 6,
            "startedAt": "2026-09-07T16:29:34Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:35Z",
            "conclusion": "success",
            "name": "Post Install uv",
            "number": 11,
            "startedAt": "2026-09-07T16:29:35Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:36Z",
            "conclusion": "success",
            "name": "Post Checkout",
            "number": 12,
            "startedAt": "2026-09-07T16:29:35Z",
            "status": "completed"
          },
          {
            "completedAt": "2026-09-07T16:29:36Z",
            "conclusion": "success",
            "name": "Complete job",
            "number": 13,
            "startedAt": "2026-09-07T16:29:36Z",
            "status": "completed"
          }
        ],
        "url": "https://github.com/rodriveracom/zero-employee/actions/runs/34143476508/job/101810356152"
      },
      {
        "completedAt": "2026-09-07T16:29:09Z",
        "conclusion": "skipped",
        "databaseId": 101810357028,
        "name": "zeo-deep-governance",
        "startedAt": "2026-09-07T16:29:10Z",
        "status": "completed",
        "steps": [],
        "url": "https://github.com/rodriveracom/zero-employee/actions/runs/34143476508/job/101810357028"
      }
    ],
    "url": "https://github.com/rodriveracom/zero-employee/actions/runs/34143476508"
  }
]
```

## Nonsecret profile expectations and original host interpretation

The following is retained from the earlier packet for profile-policy context; its older test descriptions are historical. The corrected canary logs above govern current evidence.

## Self-contained implementation packet — Host evidence and interpretation

Snapshot under review: `aae7fb06ce0f774e843da521619ed60a3a16caf0`.

### What the host tests were configured to expect

The following is an allowlisted projection of the three private host profiles, not
the profiles themselves. It supplies actual expected GitHub subjects and Git
attribution so the canary assertions can be assessed. No token, key, key path,
credential-store content, or full host manifest is included. The full source of
the verifier and its synthetic fixtures is embedded in the numbered source parts.
These projections are configuration, not independent authentication evidence.

```json
[
  {
    "profile_sha256": "6bc1be70ab614ad94ec122dcc84ee9f9336704fcba561f60ab70a99868af048e",
    "nonsecret_policy": {
      "schema": "zeo.seat-profile/v1",
      "id": "zeoruntime-master-20260907",
      "seat": "master",
      "enabled": true,
      "account": "matorclawson",
      "account_id": 261499607,
      "author_name": "matorclawson",
      "author_email": "261499607+matorclawson@users.noreply.github.com",
      "maximum_age_seconds": 60
    }
  },
  {
    "profile_sha256": "2411ea8bf8482b707ad0b6d884b6b7dcf158a15c286ab1cd1da66a21e2972974",
    "nonsecret_policy": {
      "schema": "zeo.seat-profile/v1",
      "id": "zeoruntime-sparring-20260907",
      "seat": "sparring",
      "enabled": true,
      "account": "profrod-sparring",
      "account_id": 210677307,
      "author_name": "profrod-sparring",
      "author_email": "210677307+profrod-sparring@users.noreply.github.com",
      "maximum_age_seconds": 60
    }
  },
  {
    "profile_sha256": "c183c2ebd6813d5a1cb5fd32741260f662ffe2dad7f7340336db2df6dcd941b0",
    "nonsecret_policy": {
      "schema": "zeo.seat-profile/v1",
      "id": "zeoruntime-principal-20260907",
      "seat": "principal",
      "enabled": true,
      "account": "profrod-principal",
      "account_id": 325801611,
      "author_name": "profrod-principal",
      "author_email": "325801611+profrod-principal@users.noreply.github.com",
      "maximum_age_seconds": 60
    }
  }
]
```

The exact-build live canary ran separately with the Master and Sparring profiles.
It built a disposable Go console probe, not Claude or Codex. The verifier made real
GitHub API and SSH authentication requests through those profiles. The probe ran
real `git var GIT_AUTHOR_IDENT` and an empty commit through the generated Git entry
point, then attempted a command-scope identity override. The test source and complete
console-test log are embedded in the numbered parts. The Principal profile was
previously checked for API/SSH identity; it was not used as the provider profile in
these two final canary runs.

### Exact reproduction parameters, with private paths represented by placeholders

These commands describe the recorded test invocation. Private profiles and the host
are intentionally not required for reading the issue, and this is not a claim that
an outside reviewer can independently replay host effects from an issue alone.

```sh
# In a checkout of the reviewed source, with the complete existing runtime and dependencies:
go build -o /absolute/private/path/zeo-reviewed ./cmd/zeo
ZEO_RUN_CONSOLE_TEST=1 \
ZEO_TEST_BINARY=/absolute/private/path/zeo-reviewed \
ZEO_TEST_TMUX=/absolute/private/path/pinned-tmux \
ZEO_TEST_PROFILE=/absolute/private/path/master-profile.json \
ZEO_TEST_PRESERVE_SOCKET=/absolute/path/to/existing-tmux-socket \
ZEO_TEST_PRESERVE_PANE=%58 \
go test -count=1 -v ./internal/service -run '^TestLiveConsoleLaunchAndCoordinatorCrash$'
# Repeat using the Sparring profile. The test creates and removes its own repository/socket.
```

The operator-run full gate used process-local umask `022`. With an ambient umask of
`077`, an existing launchd permission test's intended unsafe `0755` fixture becomes
`0700`; that baseline behavior was established before these changes. Production
roots were not chmodded to make verification pass. No dependencies were newly
installed for this review-packet task.

### Distinguish the observations

| Observation | What it establishes | What it does not establish |
| --- | --- | --- |
| API login plus numeric ID | Subject accepted for that API request | HTTPS Git transport or permission on a particular repository |
| Successful SSH greeting with expected exit 1 | Subject accepted by that SSH connection | A fetch or push to a target repository |
| `git var` plus an actual local commit through the entry point | The configured author's ordinary local commit path works | Provider-side commit attribution, signing, or all commit option forms |
| Recorded PID, UID, parent, birth and provider image | Current observed process identity | An agent is ready, working, finished, accepted, or admitted to a seat |
| tmux client attach confirmation and exit | That client can detach without ending the probe | Survival of tmux server or machine loss |
| Provider survives coordinator SIGKILL and restart | Continuity of the already running tested process | All external crash windows or a lost activation acknowledgement |
| Existing Principal pane identity equals before/after | That pane's root process identity was preserved in these tests | A complete before/after comparison of organizational bindings or all descendants |
| Four successful enabled CI checks | The reported check suite passed for this exact head | Independent implementation review or acceptance of full restoration |

### Known limits and unproved work

The canary compares the Principal pane's process identity; it does not claim a
complete organizational-binding audit. The API/process/socket checks and private
files are not hostile same-UID containment. Executable validation and later exec
remain separate filesystem operations. Direct absolute-path tools can bypass the
cooperative Git/gh entry points. Store error injection is not a real daemon kill at
every mutation boundary. Reservations have no implemented release/reassignment path.
The tool allowlist does not yet provide all Master commands or multiple assigned
workspaces. Full transport, signing, provider startup, launchd credential context,
rollback and bridge transfer remain open. No real Master or Sparring was restored.

The earlier Claude `auth status` invocation reported `loggedIn: false`,
`authMethod: none`, `apiProvider: firstParty`, exit 1 in that execution context.
That result is historical; authentication was not retried in this documentation-only
turn. It does not establish the credential state of an already-running process.


## Final CI update after export

All four enabled checks passed for the final merge head. This supersedes the earlier in-progress CI snapshot in this same file; deep governance remains explicitly skipped.

```json
{
  "headRefOid": "296e92a12e94d7e8d3d7bb363d4e342752847619",
  "statusCheckRollup": [
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T16:33:29Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34143757821/job/101811213034",
      "name": "python",
      "startedAt": "2026-09-07T16:32:45Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T16:34:01Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34143757820/job/101811212662",
      "name": "zeo",
      "startedAt": "2026-09-07T16:33:07Z",
      "status": "COMPLETED",
      "workflowName": "zeo"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T16:32:42Z",
      "conclusion": "SKIPPED",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34143757820/job/101811213846",
      "name": "zeo-deep-governance",
      "startedAt": "2026-09-07T16:32:43Z",
      "status": "COMPLETED",
      "workflowName": "zeo"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T16:35:58Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34143757821/job/101811212857",
      "name": "go",
      "startedAt": "2026-09-07T16:32:45Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T16:33:43Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34143757821/job/101811212991",
      "name": "macos-unit1",
      "startedAt": "2026-09-07T16:32:50Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    }
  ],
  "url": "https://github.com/rodriveracom/zero-employee/pull/86"
}
```
