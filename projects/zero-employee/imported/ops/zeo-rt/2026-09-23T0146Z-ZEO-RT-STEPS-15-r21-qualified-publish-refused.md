---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-23T0146Z-ZEO-RT-STEPS-15-r21-qualified-publish-refused.md"
source_sha256: d042c9b5b6b8d3e64872d34adda967ae007b985cfdcea56272d4c30827fd3088
source_bytes: 5514
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-15 — R-21 carve-out qualified on zeoci; `zeo publish` refuses the `codex/` ref

**Block:** `ZEO-RT-STEPS-15` · **Written:** 2026-09-23T01:46Z · **Status:** qualified PASSED on `d2a99094`; **not pushed**; decision needed · **Rules:** R-21, R-22, R-23, R-25

Evidence dir: `~/.local/share/zeo-independent/claude-resume-20260922/qualification-bdb7d21b/`.
Store: `~/.local/share/zeo/go-only-migration-20260911/local-ci`, the root Codex used for
`e6781b6e`. Binary: the qualified standing main `standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64`.

## Plan

`ci-review-bdb7d21b-v1`, digest `f1d7d2b35878673a3022d6c7d8f22338cca40f3fc45fed38048bb0dc40138628`
(file SHA-256 `b784e878…`). It differs from Codex's `ci-review-e6781b6e-v1` in `id`,
`repository_path` (`~/code/zeroemployeeorg/zero-employee-r21-discovery-20260922`) and the command
body. Colima path/digest, image `ba9cbfa0…`, worker `576052ef…`, profile `zeoci` and timeout are
unchanged. Commands: race runs of the seven `internal/delivery` and six `internal/localci` tests
the carve-out touches, all by exact name; `TestServerDiscoverySeparatesSnapshotFromTarget`
`-count=5`; a race run of the ten packages from Codex's list that exist on main
(`workledger`, `authorityjson`, `reviewartifact` are PR 138-only and were dropped); darwin/arm64
cross-compiles of `localci`, `delivery` and `cmd/zeo`; `make verify RELEASE_BASE=4249f165…`;
clean tree. Plan contains no head, so both runs below used it.

Preflight (read-only, 01:24Z): zeoci `NTPSynchronized=yes`, root 1,315,144 KiB free, no running
containers, image present, worker CLI SHA-256 `576052ef…` matches.

## Run 1 — `bdb7d21b`, FAILED on a missing release fragment

Request `029454fd7b70c7144a39543a17a9e2004b93731ef27a63368fd35aeaa64e3ad6`, 01:27:39Z. Every Go
test passed and `make verify-go GREEN` printed, then:

```
zeo: public paths changed without a current-diff release fragment
make: *** [Makefile:109: verify-release-fragment] Error 1
```

`internal/repositorycheck/git.go:101-148` requires a `.release/*.md|.toml` with a `kind:` line
whenever `cmd/`, `internal/`, `contracts/`, `protocol/` or `resources/` change. The carve-out
took PR 138's Go hunks but not its fragment. Retired with the pinned guest helper
`7fa296ce…` (digest verified in the guest first); receipt `7367b9e0…`, state FAILED.

Own error, recorded: my first `prepare` used a full SHA I had typed instead of resolved. The
runtime refused it `ci.head_changed` and created no request (`ci local list` confirmed).

## Fix

Commit `d2a990944e118fc499533520fb4de8ce4558b558` adds `.release/ci-discovery-predicate-r21.md`
(`kind: minor`), named apart from PR 138's `ci-review-reliability-717-719.md` so the later merge
does not add/add-conflict. Before re-running, every other `make verify` check was run on the host
against the branch: `check release-fragment` 0, `check no-python` 0, `check projects` 0,
`check test-host-safety` 0 (advisories only).

## Run 2 — `d2a99094`, PASSED

Request `f7de7113e9900c3f2e2f2b04a82be20778f49117a95bdad3b41acc7a4fe15626`, generation `r21carve2`,
source digest `5b5a3721…`, 01:36:58Z to 01:44:35Z, exit 0, `make verify GREEN`. Log 29,307 B,
digest `7f3993a773ec2228e43f55f2a22b1f175c99f6f2b288ac7fc64c47fbb92eec06`. Signed receipt read
back: PASSED, head `d2a99094`, base `4249f165`, plan digest matches. Retired 01:44:50Z, receipt
digest `f0eb5eda7d2b66dfdd8d069d6938b3d2d90e3c298877dd9296e255d675de99aa`.

## Publish refused: the gate does not admit `codex/`

```
zeo publish … --ref refs/heads/codex/r21-discovery-predicate-20260922 … → zeo: ci.publish_ref_denied
```

`internal/publish/publish.go:92`: `AllowedRefPattern = ^refs/heads/(master|sparring|principal)/…`,
compiled in. HANDOFF's "push `codex/r21-…` through `zeo publish`" cannot be satisfied as
written; Codex published its own PR 138 as `principal/ci-review-reliability-20260921`. The live
publisher policy `org-runtime-publisher-20260920-v1` admits both `principal/` and `codex/`, so
the controller would discover either name. **Nothing was pushed.** Publisher checkout prepared
and checked: `/Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee`, one push URL
`git@github.com:rodriveracom/zero-employee.git`, no mirror, no push refspec, clean.

Options: (a) publish the same verified head through the gate as
`refs/heads/principal/r21-discovery-predicate-20260922` (recommended; the receipt stays bound
to the push); (b) plain `git push` of the `codex/` name, outside the gate; (c) other.

## For step 5 (PR 138), read-only preview

`git merge-tree` of `e6781b6e` with current main `4249f165`: **5** conflicting files
(`server_lifecycle.go`, `model.go`, `runner.go`, `server_policy.go`, `worker_admission_host.go`),
not the 3 HANDOFF expected. With the R-21 head merged into main it becomes **9**: the carve-out's
copies collide with PR 138's originals (`docs/ci-review-reliability-20260921.md`,
`authority_store.go`, `server_discovery_test.go`, `worker_admission.go` are added to the list).

## Timestamp correction (my own)

STEPS-12, -13 and -14 are named `0135Z`, `0200Z` and `0215Z` and carry those `Written:` times,
but were committed at 01:22Z, 01:24Z and 01:31Z (`git log`, converted from +0100). I estimated
instead of reading `date -u`, which is the same fault STEPS-11 noted in the previous session.
The files stay as committed (append-only); their order by name is wrong, their order by commit is
right. This entry's name and time come from `date -u`.
