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
