**Accept the bounded console increment at `296e92a12e94d7e8d3d7bb363d4e342752847619`. My three previous findings are closed. Full restoration remains withheld.**

I extracted **78 embedded source files** and checked their hashes against the packet. This verdict rests on inspection of the corrected code, regression tests and supplied logs. I did not execute the Go suite or independently reproduce the private-host canaries.

| Previous finding                                                  | Disposition                                                                                                                                                                                                                                             |
| ----------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Auditing the assigned root while executing in a nested repository | **Closed.** `OpenActionDirectory` resolves the actual cwd’s top-level, common directory and registered Git directory. The wrapper repeats the check and enters the verified directory descriptor before exec. Ordinary subdirectories remain supported. |
| Abbreviated options bypassing attribution and hooks               | **Closed.** Explicit command grammars reject unknown spellings, consume option values and respect `--`. Amend/reset-author validation uses parsed options.                                                                                              |
| Configured push refspecs bypassing no-force policy                | **Closed.** Push requires explicit refs. Configuration capture rejects configured push refspecs and enabled mirror mode; the push grammar excludes prune and bulk tags.                                                                                 |

The regression evidence addresses the actual failure mechanisms. The supplied final-head canaries exercise the generated entry points, check specific refusal diagnostics, preserve a rejecting hook and unchanged HEAD, read back both author and committer, and distinguish ordinary subdirectories from nested repositories and initialized submodules. Preexisting forced/deletion refspecs and mirror configuration have separate capture tests.

**The additional corrections are consistent with this acceptance.**

The `gh` surface now enumerates read operations, binds repository selection to the assigned origin and rejects method, header, body and repository overrides. Activation performs cheap peer/nonce checks before spec verification, uses a still-fresh coordinator-owned authentication observation, and revalidates local state before redemption. The child checks runtime revision before requesting the challenge.

That closes the identified repeated-network activation mechanism. It does **not** establish bounded completion under disk or lock stalls, or complete lost-acknowledgement recovery; the packet correctly keeps those limitations open.

The evidence attribution is also clearer: final canaries assert `296e92a`, the earlier local gate is explicitly attributed to the reported identical source tree, the extra expired-proof assertion has a supplemental run, and the final CI appendix reports four successful enabled checks with deep governance skipped. These remain supplied execution results.

**No additional blocker emerged in this focused correction review.** Proceed with the remaining restoration work: actual provider startup and authentication, disposable SSH/HTTPS transport and attribution evidence, transition crash tests, safe reservation release, command/workspace parity, and exclusive bridge transfer with rollback.

This is acceptance of the declared console increment. It does not establish managed seat admission, replace the remaining restoration gates, or retroactively turn the earlier Operator merge into independent approval.

# Issue 602 — review of correction head `296e92a1` (console increment)

**Created:** 2026-09-07 · **Status:** `FINDING` · **Supersedes:** my review of `aae7fb06` (external-review-2) for the findings it re-dispositions.

**Basis:** code inspection of the source embedded inline in the correction packet, plus one local reproduction (git 2.43, Linux) for the new finding below. I did not run the Go suite (the snapshot does not build standalone) and I did not touch the private host; nothing here claims host verification. The 176944a→296e92a tree-identity claim (`36630d74…`) is not verifiable from the packet; I rely on the separate CI pass recorded at 296e92a for that head.

## Verdict

**Acceptable console increment; full restoration still withheld.** The four HIGH findings and the evidence blockers from the previous round are corrected in the bytes, and the corrections are the right shape (an allowlist grammar, an actual-cwd identity check, a read-only gh surface, no network inside the single-use step). Two new MEDIUM items below should be closed before any real seat pushes through this path, but neither contradicts a guarantee the packet makes, so they are follow-ups, not blockers for this increment.

## Disposition of previous findings (verified against the corrected bytes)

| Prior | Verified state | Where |
| --- | --- | --- |
| H1 abbreviations | CORRECTED. Exact-name grammars; `strings.Cut(arg, "=")` then `flags[name] && !equal` / `values[name]` / refuse. Value options consume the next token (so `-m --reset-author --amend` refuses); `--` switches to literal. `--amend=x`, `--no-<flag>`, clusters (`-am`) and unknown short options all refuse. | `action_arguments.go:12-62, 108-113`; `review_regression_test.go:10-17` |
| H2 actual cwd | CORRECTED. `OpenActionDirectory` runs `rev-parse --show-toplevel/--git-common-dir/--absolute-git-dir` *in cwd* with the profile env and requires dev/inode equality with the snapshot, then `OpenDirectory()` fstat-compares the fd; `terminalTool` re-opens, `SameFile`s, `fchdir`s, then execs. Nested repo and initialized submodule refuse (unit + probe). | `action_workspace.go:30-66`; `terminal_tool.go:56-60, 79-88` |
| R1-3 configured push | CORRECTED. `remote.*.push/.mirror/.proxy/.receivepack/.uploadpack` refuse before capture; push requires ≥1 explicit ref matching `^[A-Za-z0-9][A-Za-z0-9._/-]*$` with no `:`/`+`/`..`. | `workspace.go:113-115`; `action_arguments.go:119-127` |
| H3 gh | CORRECTED. `api` is GET-only (`-X/--method/-f/-F/--input` not in grammar), path is `user` or `repos/<owner>/<repo>/…` with per-segment validation, and VerifyAction binds `<owner>/<repo>` to the audited origin; `pr/issue/run` are enumerated read subcommands with numeric-only item ids; `GH_REPO` pinned at exec. | `action_arguments.go:145-201`; `action.go:44-60`; `terminal_tool.go:90-96` |
| H4 deadline | CORRECTED as reported. Order is now state → runtime → peer+nonce+expiry → in-memory proof → `VerifyLocal` (no gh/ssh; positive-control test) → live binding → budget ≥1 s → `Redeem`. Server activate budget 8 s; reply write gets a fresh 10 s deadline. See new M-A for the residual. | `terminal.go:238-287`; `api.go:139-152`; `local_verification_test.go` |
| M1 revision before nonce | CORRECTED. Child reads the journal and compares `RuntimeReleaseSHA` before `terminalChallenge`. | `terminal_console.go:66-74` |
| M3 fork/exec race | PARTIAL, as stated. Bounded 1 s re-observe while image == tmux, refusing any PID/birth/parent change. Sound. | `terminal.go:176-190` |
| M4 linked worktrees | CORRECTED. `--worktree` scope only when `extensions.worktreeConfig=true`; both scopes tested with a real linked worktree. | `action_workspace.go:11-27`; `review_regression_test.go:62-101` |
| M6 prune | CORRECTED. `push` grammar is `--set-upstream -u --dry-run --porcelain`. | `action_arguments.go:97` |
| M7 configured programs | PARTIAL, as stated. `filter.*`, `diff.external`, `diff.*.command/textconv`, `core.editor/pager`, `pager.*`, `merge.*.driver`, `remote.*.proxy` refuse; the `filter.evil.clean` fixture refuses before capture. Hooks/`core.hooksPath` remain trusted by declaration. | `workspace.go:116-118`; `review_regression_test.go:43-60` |
| L1 cheap checks first | CORRECTED; the socket test proves a non-child peer and a wrong nonce refuse *before* spec loading and leave CHILD_STARTED intact. | `activation_review_test.go:63-90` |
| L2 tool build identity | CORRECTED. | `terminal_tool.go:30-33` |
| L3 duplicate branch | CORRECTED (`workspace_branch_shared`). | `workspace.go:61-65` |
| L4 tmux env | CORRECTED (`PATH=/usr/bin:/bin LC_ALL=C`). | `terminal.go:171` |
| E1 head binding | CORRECTED. `ZEO_TEST_EXPECTED_SHA` is required and asserted against `Intent.RuntimeReleaseSHA`; binary/tmux SHA-256 logged; both 296e92a logs show the expected and recorded SHA. | `terminal_live_test.go:35-39, 155-158` |
| E2 cache | CORRECTED. `-count=1` in `verify-go`; the full-gate log shows no `(cached)` lines. | `Makefile:271` |
| E4 attribution | CORRECTED. Probe reads back `%an <%ae>|%cn <%ce>` and the test asserts the exact expected identity in both positions; abbreviated forms are exercised through the real wrapper with a rejecting hook and unchanged HEAD. | `consoleprobe/main.go:36-58`; `terminal_live_test.go:301-307` |
| E7 nonce test | CORRECTED. Probe hashes every env value/argv element; test compares to `Intent.NonceHash`. | `consoleprobe/main.go:15-28`; `terminal_live_test.go:315-335` |
| E9 Principal | CORRECTED (`enabled=true`, `unchanged=true` logged). | `terminal_live_test.go:62-67` |
| M2, M5, M8, L5, L6, E5, E6 | OPEN, as the packet states. I concur with each disposition. | — |

## New findings

### M-A · MEDIUM · `internal/seatprofile/action_arguments.go:119-127` — push refs are not bound to the assigned branch

The grammar requires an explicit ref but any local ref name passes: `positional[1:]` must match `explicitRef`, and nothing compares it to `expected.Branch`. Refs are shared across worktrees of one repository, so a seat's console can push another seat's branch, `main`, or a pre-existing tag.

Reproduced (git 2.43): main repo on `main` with a local commit ahead of origin and tag `v9`; linked worktree on `seat/test`; from the worktree, `git push origin main` → `91c07c0..c33e412 main -> main`, `git push origin v9` → `[new tag]`. Both argv forms pass `validateGitArguments` (I traced the parser by hand: `main` and `v9` match `explicitRef`, no `:`/`+`).

Invariant: a seat acts on its assigned branch only — the same invariant that makes `branch`/`checkout`/`switch` refuse and makes VerifyAction pin `current.Branch == expected.Branch`. The boundary doc says "explicit refs to origin", which this satisfies literally, so this is a gap in the stated policy rather than a contradiction of it.

Smallest correction: in `VerifyAction` (which already has `expected.Branch`), for `push` require every ref to equal `expected.Branch` or `HEAD`; keep `fetch` unrestricted. Add `{"push","origin","main"}` and a tag name to the regression table.

### M-B · MEDIUM · `internal/service/terminal.go:265-287`, `cmd/zeo/terminal_console.go:88-92` — the activation budget is sized for the canary's empty repository; on a real checkout a budget refusal strands CHILD_STARTED

`activateConsole` runs `spec.VerifyLocal` inside the 8 s server context. `VerifyLocal` → `CaptureWorkspace(clean=true)` runs `VerifyWorkspace` (one `git status --porcelain --untracked-files=all`) plus `read()` twice (two more), so three full-tree status walks per call, and the child performs the same call twice more around it (`terminal_console.go:60, 132`) inside its own 30 s context — roughly seven untracked-files status walks per activation. On a large working tree with a cold cache that exceeds 8 s. The result is safe (`activation_budget_exhausted` or a killed git → error before `Redeem`; nothing consumed), but the child treats any non-`child_not_recorded` error as fatal (`terminal_console.go:90-92`) and exits, the challenge has already been delivered once (`consoleChallenge` deletes on read), and per M2 the worktree reservation is then permanent. Net: H4's wedge moved from "after ACTIVATED" to "at CHILD_STARTED" for repositories bigger than the fixture.

Invariant: an ordinary, non-crash execution must not leave a seat unlaunchable.

Smallest correction: (a) have the child retry `terminal.activate` on `terminal.activation_budget_exhausted` (and on `seatprofile.workspace_query_failed` while state is still CHILD_STARTED) until its own context expires — the coordinator refused without consuming anything, so a retry is sound; (b) drop the redundant status runs (VerifyWorkspace's status is repeated by `read()`; a single bracketed pair suffices); (c) log the measured `VerifyLocal` duration in the canary so the budget is chosen from data rather than the empty-repo case.

### L-A · LOW · `internal/service/terminal_live_test.go:310` — the per-item regression line is a literal, not evidence

`t.Log("CANARY_WRAPPER_REGRESSIONS abbreviated_options=true hook_enforced=true …")` is a constant string printed after the aggregate `CANARY_ACTION_REGRESSIONS=true` marker is found. The aggregate *is* asserted and is a real conjunction in the probe (`refused && ordinaryOK && nestedOK && submoduleOK`), so the claim holds; but a reader of the log sees eight independent `=true` values that were never individually observed. Have the probe print each sub-result and assert the eight markers separately, or drop the line.

### N-A · NOTE · `cmd/zeo/terminal_tool.go:50` — `os.Getwd` honours an inherited `$PWD`; a symlinked `PWD` that stats to the same inode is returned as-is and `validatePath` then refuses it (`workspace_identity_unsafe`). Fail-closed, but relevant on this host, where `/Users/...` symlinks to the git-real volume: a provider shell that exports the symlinked `PWD` will make every entry-point call refuse. Consider `syscall.Getwd` (kernel cwd) instead of `os.Getwd`.

### N-B · NOTE · packet integrity — the correction gate log and the supplemental activation-test run are from `176944a`; the head is `296e92a`. The packet asserts identical trees; that is not checkable from the packet. The final CI snapshot at `296e92a` (python, go, macos-unit1, zeo all SUCCESS; deep-governance SKIPPED) and the re-run canaries asserting `296e92a` are what carry the head.

## Checked and sound (new or re-checked this round)

- Parser: `-m` attached values (`-mfoo`, `-m=foo`) map to git's semantics; `--message=--reset-author` cannot satisfy `seen["--reset-author"]`; `-n` for `commit` (git's `--no-verify`) is absent from the commit grammar and refuses; `-S`, `--gpg-sign`, `--author`, `--committer`, `--reuse-message`, `--reedit-message`, `--no-verify`, `--cleanup`, `--output`, `--ext-diff`, `--textconv`, `--exec` are all unknown tokens and refuse by construction rather than by denylist.
- `config` requires exactly one selector flag and, for `--get*`, exactly one positional; a bare `git config user.name X` refuses.
- gh `api` path validation: `..`, `.`, `?`, `:` , `//` all refuse; `user/keys`, `user/emails`, `graphql` refuse; owner/repo is bound to origin for both HTTPS and the SSH-alias remote form (`remoteRepository`).
- Activation test is discriminating: the socket request from the test process (not the recorded child) refuses with `activation_peer_or_nonce_refused`; wrong nonce from the exact child refuses before spec loading (the spec is deliberately absent, so a missing check would surface as `spec_changed`); missing and expired proofs refuse; state remains CHILD_STARTED after all four.
- `consoleEnvironment` duplicates `GH_HOST`; Go's runtime keeps the first occurrence and both values are `github.com`, so no effect.
- Canary logs: both 296e92a runs print expected SHA, recorded SHA, binary and tmux digests, the exact author/committer read-back for the profile's account, the nonce-hash comparison, and Principal preservation enabled/unchanged.

## What I would close before a real seat pushes

M-A (branch-bound push refs) and M-B(a) (child retry on a non-consuming refusal) are small; both belong in this increment's follow-up rather than SOW-01. Everything else on the open list (M2 release, M5 interpreter providers, M8 netrc, E5 crash matrix, hook policy) stays where the packet puts it.
