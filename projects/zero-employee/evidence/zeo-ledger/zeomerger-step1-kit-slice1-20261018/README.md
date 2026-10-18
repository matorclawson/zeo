**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `DRAFT` · **Author:** zeo-ledger

# zeomerger step 1: the zeo-cli kit adopted (commit 91a4ebea, local; not pushed, no PR yet)

sow: ZEO-LEDGER-SOW-2. On the Architect's rulings (ans_54f1716ed51b9279 and ans_63378db6ea6fc953: "Start step 1", Fork 5 approved: the kit's exit codes and double-dash flags in one breaking PR; plan renamed decide with plan kept for one release), as designed in DESIGN-02 and DESIGN-03.

**The commit:** `91a4ebea9cd861e88464f3b1f7482cd4633d81f8` on branch `zeo-ledger/kit-slice1`, one commit on gold zeomerger main `766937ce`, 22 files. It sits in my worktree `/Volumes/ZeoWork/zeo-ledger/zeomerger-kit1-20261018`. It is NOT pushed: the push route for zeomerger (api-push-zeomerger-v2) pins no wrapper and names the superseded v13, so I made `api-push-zeomerger-v3.sh` (v2 plus the pin of the council-cleared wrapper v15 by sha256 and a re-checked private copy; diff and refusal tests here) and it waits for the council's review.

**What changed:**
- The kit `github.com/zeroemployeeorg/zeocore/kit` pinned at gold commit `2e7cb11f` (`v0.0.0-20261017021626-2e7cb11fa9aa`) and vendored (`vendor/`, `go.sum`); stdlib only.
- `cmd/zeomerger/kitcli.go` (new): the app. Kit verbs `help`, `version`, `doctor`, `status`; the merger's `decide`, `run`, `keycheck`, `explain`; `plan` as a deprecated alias.
- `cli.go`: the merger's ten exit codes are retired; each failure kind maps to the kit's table (config, key, register and busy are exit 3 with that reason; journal and internal exit 1; GitHub exit 6; observation unavailable exit 7), pinned by `TestKitErrorMapping`.
- `main.go`: `run` split so the pass returns its counts for the RESULT line; the error JSON object is gone; a pass that fails part way says how many candidates it had journaled.
- `explain_cmd.go`: returns an error with the kit's code; still imports no other merger package (the existing static test passes with the kit's error package allowed).
- Tests: `cli_test.go` rewritten for the new grammar; `conformance_test.go` runs zeocore's conformance suite against the built binary (9 subtests); the observation and findings tests moved to the new flags and codes. AGENTS.md and README updated.

**Verified (my own runs, evidence here):** `make verify` offline from vendor: `GOPROXY=off`, `-mod=vendor`, `GOTOOLCHAIN=local`, an empty module cache: gofmt, vet and `-race` tests all green (`make-verify.log`). The conformance suite passes 9 of 9 on the built binary (`conformance.log`) and FAILS when the expected app name is wrong (a verified mutation, restored). A real binary smoke: `help`, `version`, a single-dash flag refused with exit 2 naming `--config`, `doctor` on a missing config exits 7 with a next step. `TestEnvOverrideIsReadOnly`: ZEOMERGER_CONFIG does not redirect `decide`.

**Deviations from what was ruled, each deliberate:**
1. The kit has no hidden command, so `plan` is a visible alias marked "Deprecated alias of decide, kept for one release" and prints a notice on stderr only. Hiding it needs a kit change (zeocore).
2. The kit has no error document, so the `zeomerger.error/v1` object is retired with the exit codes; stderr carries the message and `next:`.
3. `doctor` and `status` take no flags in the kit, so they read the installed config path, or the file named by the new environment variable `ZEOMERGER_CONFIG` (read-only verbs only).
4. The internal mode string stays `plan` for journal rows and the observation, so existing records keep their meaning; only the verb is renamed.

**Not claimed:** no live pass or merge was run; `doctor` and `status` were not run against the installed production config or key (only against test configs, with the key check replaced); `update`, `rollback` and `config apply` do not exist yet (they wait for the kit's later slices); the observation directory and path are not decided or provisioned (`status` says unknown without one); `version` prints the VCS revision without a dirty flag (a dirty build shows in `explain`'s `source_build.vcs_modified`). The old exit codes are gone: the Architect named the readers he knows (launchd and his retired packets); any other reader of today's numbers breaks, and the PR body says so before merge.
