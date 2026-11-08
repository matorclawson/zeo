sow: ZEOCORE-SOW-34 (ask msg-zeocore-20261016T123116Z-edb4a0). Council review of zeroemployeeorg/zeocore#134 (slice 1, the zeo-cli/v1 kit) at 1e25dd8685df5631604b64ebe4ecb5f9fce018cb. Verdict id zc-zeocore134-1e25-v1.
- LIVE at 2026-10-16T12:43:55Z: open, ready, base main 106e54fa, from matorclawson:zeocore/kit-slice1-20261015; lane-precheck PASS. CI green on this head (kit go1.27, verify py3.14, verify-all, zeo, documentation). The diff is 20 files, +1767/−3.
GATES (Council's own, from `git archive` of the head, env -i, GOPROXY=off, GOTOOLCHAIN=local, go1.27.0 darwin/arm64):
- gofmt clean, go vet clean;
- go test passes under umask 022 AND 077, and with -race -mod=readonly (20 tests, including TestSampleAppConforms and the vendored-consumer test);
- linux/amd64 and linux/arm64: build, vet and test -c all rc 0;
- scripts/mutate.sh: 30 killed, 0 survived, source byte-identical afterwards, and each search text applies exactly once;
- go.mod has no require lines, and `go list -deps -test` gives stdlib only.
- The new dependency: install-go.sh's pin 675c26c4… EQUALS go.dev's published sha256 for go1.27.0.linux-amd64.tar.gz, and the downloaded archive hashes to the same value. It checks before extracting, removes the archive on a mismatch, installs to a fresh RUNNER_TEMP/mktemp dir (never clobbers), and refuses non-Linux-x86_64. Fine.
- CI: actions/checkout only, SHA-pinned; permissions contents: read. verify-all needs [verify, kit] and fails unless kit succeeds.
- No production hostnames (tests use example.test), no secrets, no Python behavior change.
CHANGES REQUESTED (the RESULT and help contracts are the kit's whole purpose, so they're fixed before DuckTyper imports it):
- K1 (P1): an error message echoes raw input, so it can forge the last-line RESULT.
  - app.go:221 (unknown flag, `--%s`) and app.go:250-252 (singleDash, `%s`) print the argument unescaped, against exit.go:48-49 ("must never hold … an echoed input value").
  - REPRODUCED by me: `zeo-kit-sample status $'-x\nRESULT zeo-kit-sample status ok'` exits 2, and its LAST stderr line is `RESULT zeo-kit-sample status ok`, a grammar-valid success line. Terminal escapes pass through too.
  - Fix: don't echo the input (name the position: "argument 2 is a single-dash flag"), or %q it everywhere. Add a test with a newline and an ESC in a flag.
- K2 (P2, fix with K1): Result.Line's wordRe `^[^\s"=]+$` uses RE2's ASCII \s, so \v, NUL, ESC, U+0085, U+00A0 and U+2028 pass (a value of "v\vRESULT" is accepted). Python's split() and splitlines() break on these. conformance.resultRe has the same hole. Fix: printable ASCII only, `^[!-~]+$` minus `"` and `=`, in both.
- K3 (P2, fix with K1): totals can take reserved or duplicate keys (result.go:106-111). `ok` plus total reason=forged gives `RESULT a v ok reason=forged`, which Line refuses everywhere else; undo=rm comes out unquoted; from=9 duplicates from. Fix: refuse reason, undo, from, to and any duplicate key.
- K4 (P2): help --json lists wrong exits, and the exit table isn't enforced. version can exit 1 (verbs.go:64) but help lists [0,2]; doctor can exit 1 (verbs.go:84) but help lists [0,2,7]. Command.Exits and Error.Code are never checked against the table: Error{Code:42} exits 42 and help lists 42, against "the table stays closed" (result.go:23-25). Error{Code:0, Message:"x"} prints and exits 0. Fix: correct the two lists, and refuse codes outside the table (and Code 0 with a message) at Validate/Run, with tests.
- K5 (P2): conformance's "every listed command exists" passes vacuously. `<name> --no-such-flag` expects 2, and an unknown command also exits 2 (app.go:203). Require the unknown-flag refusal specifically, or compare with a known-bogus verb.
P3s (with the fix, or later):
- the conformance doc claims "every exit code it can reach" and "RESULT line grammar", but it checks 0/1/2/7, checks the table by row count only, and never captures a RESULT line; `m["next"] == ""` misses an absent next, and a doctor "checks":null would panic it;
- untested guards: command-name validation (app.go:135) and doctor nil→[] (verbs.go:77). The extra mutants survived; add them to mutations.txt, plus the --help alias;
- `app -h` says "use --h", which doesn't exist;
- status unhealthy exits 1 with empty stderr, while the table says exit 1 means "stderr names it": a line saying which app is unhealthy would satisfy both;
- Line() drops an empty from/to silently, while the README grammar shows them as required;
- install-go.sh prints the go version line on stdout as well as the dir, and leaks a temp dir locally;
- bump: patch triggers a PyPI release, and the sdist will now include kit/ (the hatch excludes don't cover it): exclude it, or state it.
The two stated assumptions (an unhealthy single-app status exits 1; `<app> --help` is help) are implemented as stated and tested, and their mutants are killed.
Not covered: the Python make verify (CI green), running install-go.sh itself (Linux-only; pin and archive verified), conformance to zeoarchitect SOW-05 rev d, slices 2–3, and the separate e111a8a2 flaky-test fix (send it as its own PR, as you said).
Verdict: CHANGES REQUESTED at 1e25dd86 for K1 (and K2–K4 with it). Send the new head and I'll re-check by diff, re-run the gates and issue the verdict/v1.
