---
sow: runtime-test-safety-guard
n: 1
schema_rev: 17
project: zero-employee
genre: sow
status: SHIPPED
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes:
restaufwand: 3
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 spawn, applying Principal DECISION msg_4970184c-d361-47a0-8244-209edcd4a917 (corr_runtime-recovery-20260910), bound to rodriveracom/zero-employee PR #109 head 273dd900d66b7893b252c83560487f22e0d49e0c, itself applying RULING-435 (org@422d04f9) — the runner_isolation_test.go destructiveHostVerbPattern helper guards only calls routed through it, and the 2026-09-09 outage never called it"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: d6379585
last_head_work_repo: 273dd900d66b7893b252c83560487f22e0d49e0c
issue_first: true
open_questions:
  - id: runtime-test-safety-guard#1
    q: Should `check-test-host-safety` be wired as a prerequisite into `verify-go` (before `go test`) and/or `verify-python`? The target exists standalone and is deliberately NOT wired in this commit because doing so means appending a prerequisite to a target this stream did not write, and RULING-431's shared-worktree discipline requires announcing a shared-file edit before making it. Master, runtime-fleet-ci, runtime-native-worker, and runtime-seat-replacement are the parties to ack.
    status: OPEN
  - id: runtime-test-safety-guard#2
    q: Disposition of two CRITICAL findings this checker raised in files this stream does not own — internal/service/launchd/real_darwin_test.go:112 (a real `launchctl print` call against the real host under the test's own os.Getuid(), read-only subcommand, self-scoped to a daemon the same test started) and internal/terminalactivation/retire_test.go:122 (`syscall.Kill(os.Getpid(), syscall.SIGKILL)`, almost certainly a deliberate self-kill crash-recovery simulation, flagged unconditionally per this checker's own named scope limit). Routed to Master and to whichever stream owns internal/service/launchd (not one of the three RULING-431 parties) and to runtime-seat-replacement (owns internal/terminalactivation/**).
    status: OPEN
ledger:
  - claim: static-host-safety-checker-shipped-with-behavioral-test-suite
    state: SHIPPED
    commit: c0880ba
    check: "cd work_worktree && .venv/bin/python -m pytest tests/test_check_test_host_safety.py -q → 16 passed. Fixtures are behavioral, not presence-only: the exact RULING-435 incident shape (package-level backtick template containing pkill, substituted via fmt.Sprintf(template, os.Getuid()), assigned to a local, passed directly to exec.Command with no helper) is asserted CRITICAL; the repo's own post-incident sh -n fallback shape (exec.Command(\"/bin/sh\",\"-n\",\"-c\",barrier)) is asserted to PASS even when barrier resolves to verb-saturated content; a Go +-concatenation split (\"pki\"+\"ll\") is asserted CRITICAL; an aliased os/exec import is asserted resolved; syscall.Kill and Python os.kill are asserted CRITICAL unconditionally; Python subprocess list-args and f-strings are asserted CRITICAL via real ast.parse, sh -n exempted; .Process.Kill()/.Process.Signal()/Popen.terminate() on presumed self-spawned children are asserted ADVISORY (printed, exit 0); a directory walk is asserted to skip vendor/ and testdata/ while still catching a real finding elsewhere in the tree."
    gate: "pytest on this checker's own suite only — no go test, no repo test suite, no host mutation of any kind; every fixture is inert text in a pytest tmp_path"
  - claim: checker-validated-clean-against-the-real-already-fixed-incident-file
    state: SHIPPED
    commit: c0880ba
    check: "cd work_worktree && .venv/bin/python scripts/check_test_host_safety.py --files internal/nativeci/runner_isolation_test.go → 'clean — 1 test file(s) scanned'. This is the REAL file RULING-435 F2/F3 already repaired at 273dd90: three direct exec.Command(\"/bin/sh\",\"-n\",...) syntax-only calls and one exec.Command(\"/bin/sh\", append(...,script,...)...) call whose script argument is an opaque function parameter (correctly un-resolvable, since the safety property there is the destructiveHostVerbPattern runtime guard one line above it in the same function, not a static literal this checker can see)."
    gate: "static read only, --files mode, zero directory walk"
  - claim: repo-wide-static-scan-run-and-false-positives-corrected-before-shipping
    state: SHIPPED
    commit: c0880ba
    check: "cd work_worktree && .venv/bin/python scripts/check_test_host_safety.py --root . — first run (pre-fix) produced 11 CRITICAL findings; manual read of all 11 against live source (git show/sed -n on each site) established 9 were false positives from two mechanical root causes: (a) bare 'kill' matching inside tmux's own 'kill-server'/'kill-session' subcommand names via a bare word-boundary that treats '-' as a boundary (8 occurrences, all exec.Command(tmux,...,\"kill-server\") against a private, socket-isolated (-S socket) test-owned tmux instance — never the host's shared tmux), and (b) an unscoped tight-concatenation fallback matching the substring 'kill' inside an unrelated, non-concatenated literal ('-test.run=^TestWorkspaceAllocationSIGKILLRecovery$', 1 occurrence). Both fixed: (a) kill(?!-[a-z]) negative lookahead in _VERB_RE; (b) the tight-join fallback replaced with _concatenated_verb, scoped strictly to literal fragments joined by a real `+` in the source (or found via ast.get_source_segment for Python), never blobbing unrelated arguments or resolved identifiers together. Second run after the fix: exactly 2 CRITICAL findings, both real per the checker's own literal rule and both outside this stream's owned scope (see open_questions#2). make check-test-host-safety on HEAD c0880ba: exit 1, 2 CRITICAL + 23 ADVISORY."
    gate: "static read only; the fix is to this stream's own script, not to any peer file — no peer file was ever edited to make this checker pass"
  - claim: coverage-catches-and-misses-enumerated-in-the-script-and-here
    state: SHIPPED
    commit: c0880ba
    check: "scripts/check_test_host_safety.py's module docstring carries a CATCHES list (5 items) and a MISSES list (8 items, a through h), each naming a concrete mechanism, not a vague caveat; grep -c '^MISSES' scripts/check_test_host_safety.py → 1. Full enumeration restated in this SOW's body below per Principal's directive that honest limits are a deliverable."
    gate: "presence check on the documentation artifact itself; the underlying behavioral claims each list item makes are the ones proven or disproven by the three ledger entries above"
  - claim: makefile-target-appended-standalone-never-wired-into-a-target-this-stream-did-not-write
    state: SHIPPED
    commit: c0880ba
    check: "git show c0880ba -- Makefile → a pure append of 14 lines at end-of-file (.PHONY: check-test-host-safety plus its recipe plus an explanatory comment); zero lines changed inside verify, verify-go, verify-python, verify-runtime, or any other pre-existing target. make check-test-host-safety on the live tree exits 1 (2 CRITICAL, 23 ADVISORY), proving the target is real and independently invocable without touching the shared umbrella gate."
    gate: "git diff of the one shared file (Makefile), read before commit, plus one live invocation of the new target"
---

# SOW-1 — A repo-wide static guard against destructive host commands reaching real execution from a test, covering direct routes the prior helper-scoped guard could not

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED (lifecycle: HANDOVER)

## 0 — Why this stream exists

RULING-435: a Go test built a shell fragment from `guestProcessBarrierTemplate`,
substituted the test process's own uid via `os.Getuid()`, and called
`exec.Command("/bin/sh", "-c", script)` **directly** — never through
`internal/nativeci/runner_isolation_test.go`'s `destructiveHostVerbPattern`
helper. The result, read from host unified logs rather than from the actor's
own report (RULING-435 s2): `pkill(88740)` SIGTERM with 34 launchd exit
records, `pkill(89188)` SIGKILL with 206, the Operator's entire GUI session,
eleven `sshd-session` children, and ZEO's own operating/canary services.

A guard on one helper cannot stop a route that never calls the helper.
Principal's directive to this stream is explicit: the guard must cover direct
execution routes, not merely the former helper, and coverage limits must be
reported honestly rather than hidden behind a green run.

## 1 — What was built

`work_worktree`'s `scripts/check_test_host_safety.py` — a static (text/AST)
reader, modelled on the existing `scripts/check_release_fragment.py` /
`check_project_registry.py` / `check_python_distribution.py` pattern already
wired into this repo's Python gate. It walks every `_test.go` and Python
`test_*.py`/`*_test.py` file in the repository (skipping `.git`, `.venv`,
`vendor`, `node_modules`, `testdata`, and similar non-source directories) and
flags, at two severities:

- **CRITICAL (gate-failing):** a `exec.Command`/`exec.CommandContext` call
  (Go, `os/exec` resolved under any import alias) or a `subprocess.run/call/
  check_call/check_output/Popen`/`os.system`/`os.popen` call (Python, via a
  real `ast.parse` walk) whose statically-reconstructible command text —
  direct literals, up to 3 hops of same-file identifier/`fmt.Sprintf`
  resolution for Go, and list/`+`/f-string reconstruction for Python —
  contains one of the RULING-435 minimum-set verbs (`pkill`, `killall`,
  `kill`, `sudo`, `launchctl`, `dscl`, `sysadminctl`, `shutdown`, `reboot`,
  `halt`, `diskutil`, `chown`, or an `rm` carrying both a recursive and a
  force flag in any spelling/order); also `syscall.Kill(` (Go) and
  `os.kill`/`os.killpg` (Python) unconditionally, as raw signal-by-pid
  primitives outside any shell route. `sh -n`/`bash -n` (syntax-only) is
  recognised and exempted regardless of content — the repo's own
  post-incident fallback shape and it must keep passing.
- **ADVISORY (printed, never gate-failing):** `.Process.Kill()`/
  `.Process.Signal(...)` (Go) and `Popen(...).kill()/.terminate()/
  .send_signal()` (Python) — the standard, safe idiom for a test reaping a
  child it itself spawned. Gating on every occurrence would fail a large
  fraction of ordinary, correct tests in this repo (measured: 23 occurrences
  on the live tree) and would teach every future stream to route around the
  gate — the exact failure CLAUDE.md names. Distinguishing "kills its own
  child" from "kills an externally-identified pid" is a dataflow question
  this lexical script does not attempt; both are surfaced, only one blocks.

`scripts/check_test_host_safety.py`'s own tests
(`tests/test_check_test_host_safety.py`, 16 cases) are pure-function against
fixture strings written to `pytest`'s `tmp_path` — the only process they start
is the checker itself, run as a static reader against inert text. No fixture
is ever imported, compiled, or executed; a fixture containing the literal
string `"pkill"` is exactly as dangerous to this suite as it is to `grep`.

A new, **standalone** Makefile target, `check-test-host-safety`, was appended
at end-of-file — `git show c0880ba -- Makefile` is a pure 14-line append,
touching zero bytes of any pre-existing target. It is **not** wired into
`verify`/`verify-go`/`verify-python` in this commit (open_questions#1):
RULING-431's shared-worktree discipline (four concurrent streams now, not
two) requires announcing a shared-file edit before making it, and appending a
new prerequisite to `verify-go`'s prerequisite list is editing a target this
stream did not write.

## 2 — Coverage: what this provably catches, what it provably misses

Restated from the script's own module docstring, per Principal's directive
that limits are a deliverable, not a caveat appended after the fact.

**Catches**, each proven by a fixture in `tests/test_check_test_host_safety.py`:
1. The RULING-435 incident's exact shape (template constant → `fmt.Sprintf`
   with `os.Getuid()` → local → direct `exec.Command`).
2. The same shape in Python via real AST traversal of `subprocess`/`os`
   calls — list args, single shell strings, `+` concatenation, f-strings.
3. `syscall.Kill(`/`os.kill`/`os.killpg` unconditionally.
4. `sh -n`/`bash -n` syntax-only invocations pass regardless of content.
5. A verb split across an explicit Go `+` chain (`"pki" + "ll"`), scoped
   strictly to real concatenation chains in source (a second, broader design
   that tight-joined every reachable literal was tried first, false-flagged a
   `-test.run=...SIGKILLRecovery$` test-name literal, and was replaced before
   shipping — see ledger claim 3).

**Misses**, named rather than hidden:
- a. Multi-hop indirection through a **helper function** the verb travels
  through (a new, unvetted two-files-away wrapper) — only same-file,
  assignment-shaped indirection is resolved.
- b. A verb split across indirection that is not a plain literal or
  `fmt.Sprintf` first argument — `[]byte` builds, `strings.Builder`, a loop
  appending runes, an environment variable or file read at test run time.
- c. A verb reached through a **computed** value (`"pki" + strings.ToLower
  ("LL")`) — only literal fragments are extracted; computed segments are
  dropped silently.
- d. A binary invoked by absolute path under a **different name** than its
  banned-verb basename (`/bin/pkill` installed as `/usr/local/bin/reap-it`).
- e. Go string literals containing an unescaped `(`/`)` could misalign the
  hand-rolled balanced-paren argument extractor — a real Go parser would not
  have this failure mode; this script deliberately is not one (see below).
- f. **Non-`_test.go`/non-Python test files are entirely out of scope**: 19
  `*Tests.swift` files and any shell test harnesses in this repo get ZERO
  coverage from this pass.
- g. A call into an **already-vetted** indirection helper (e.g.
  `runIsolationScript`, which carries its own runtime
  `destructiveHostVerbPattern` gate) is not specially trusted or distrusted —
  it is an ordinary opaque call this script cannot see through (same
  mechanism as limit a). If that runtime gate were ever weakened, this script
  would not notice.
- h. `.Process.Kill()`/`.Process.Signal()`/Python `.terminate()`/
  `.send_signal()` are ADVISORY, not gate-failing, by deliberate design choice
  (see §1) — a real, named, non-accidental scope limit, not an oversight.

**Why text/regex, not a real parser:** Python's stdlib has no Go parser, and
shelling out to the Go toolchain to parse untrusted-shaped test sources as
part of a *safety* check was rejected as the wrong trade for this script to
make. Python test files get the real `ast` module instead, which is exact.

## 3 — Repo-wide dry run: 2 legitimate findings, 0 in owned scope

Full command and result:
```
cd work_worktree && .venv/bin/python scripts/check_test_host_safety.py --root .
→ exit 1
→ CRITICAL internal/service/launchd/real_darwin_test.go:112
→ CRITICAL internal/terminalactivation/retire_test.go:122
→ 23 ADVISORY (.Process.Kill()/.Signal() on presumed self-spawned children)
```

Neither CRITICAL file is owned by this stream. Per this stream's charter,
**reported, not fixed**:

- **`internal/service/launchd/real_darwin_test.go:112`** —
  `exec.Command("launchctl", "print", fmt.Sprintf("gui/%d/%s", os.Getuid(),
  label))`. Real `launchctl`, real host, real `os.Getuid()` (the exact
  identity-substitution shape RULING-433/434/435 all name as the risk). The
  subcommand is `print` (read-only inspection), and `label` reads as a job
  the same test started a few lines earlier (`daemon run`), so this reads as
  self-scoped and non-mutating on inspection — but it is reachable per this
  checker's own literal rule, and this stream does not own
  `internal/service/launchd/**` (not listed under any of the three
  RULING-431 parties), so it is routed to Master for a human read rather than
  silently allow-listed.
- **`internal/terminalactivation/retire_test.go:122`** —
  `syscall.Kill(os.Getpid(), syscall.SIGKILL)`, inside a `fault` injection
  callback that writes a `RETIRE_CRASH_BOUNDARY` marker first. `os.Getpid()`
  is the test's **own** pid — this reads as a deliberate self-kill to
  simulate a mid-operation crash for recovery testing, a legitimate and
  common technique, not an arbitrary-pid signal. Flagged anyway, per this
  checker's own stated scope limit (h): distinguishing self-signal from
  arbitrary-pid signal is a dataflow question this lexical script does not
  attempt, and softening the rule to special-case `os.Getpid()` was left for
  Master/`runtime-seat-replacement` (owns `internal/terminalactivation/**`)
  to decide rather than done unilaterally in this stream's own gate.

## 4 — Execution boundary (binding on this stream and its artifact)

No `go test`, no repo test suite, and no host runtime mutation was run at any
point in this session — the standing RULING-435 s6 hold and this stream's own
charter both forbid it. Every verification above is either a `pytest` run of
this checker's own suite against inert fixture text, or a static invocation
of the checker itself against real source files (never their execution). The
script's own module docstring states this boundary in its own words; this SOW
restates it because a safety tool that quietly violated the property it
exists to enforce would be the incident repeating itself one layer up.

## 5 — What is left (restaufwand: 3)

1. Master + the three RULING-431 parties ack (or reject) wiring
   `check-test-host-safety` into `verify-go`/`verify` (open_questions#1).
2. Disposition of the two non-owned CRITICAL findings in §3
   (open_questions#2).
3. Named but not chartered: Swift/`*Tests.swift` and shell-test coverage
   (miss f) is a real, measured gap (19 files, zero coverage) that would be
   a natural follow-on scope if Master wants it — not started here, not
   implied as owed.

## 6 — Ownership discipline honored

This stream touched exactly three files, all newly created or newly appended
by this stream: `scripts/check_test_host_safety.py`,
`tests/test_check_test_host_safety.py` (both wholly owned, new), and
`Makefile` (shared, append-only, announced in §1/open_questions#1 rather than
silently wired into a target this stream did not write). `git diff --cached
--name-only` was read before the commit and confirmed exactly these three
paths — no peer file (`internal/delivery/**`, `internal/nativeci/**`,
`internal/terminalactivation/**`, `cmd/zeo/{ci.go,ci_fleet.go,delivery*.go,
project.go}`) was staged or touched, including the several peer commits that
landed in this same shared worktree during this session
(`cmd/zeo/project.go`, `internal/terminalactivation/seat_replacement*.go`,
`internal/delivery/local_ci*.go`, `internal/localci/receipt_digest*.go`).

## 7 — Candidate SHA and the exact isolated command for Principal

Candidate commit: `c0880ba1545d54c7926ce8311666c83b4f6be12c` on
`master/zeoruntime-repo2` (work_repo `rodriveracom/zero-employee`, local only
— not pushed by this stream; push/PR-state coordination on a branch four
streams share is Master's call, not this stream's to make unilaterally).

Exact command for Principal's isolated worker to run as the verdict:
```
cd <isolated-worker-checkout-of-work_repo-at-or-past-c0880ba> \
  && make check-test-host-safety
```
This alone never runs `go test` or any host-mutating step — it is a pure
Python static read, safe to run anywhere, including directly on this host if
Principal prefers a faster answer than a full isolated `make verify` pass.
The full `make verify` (which DOES run `go test -count=1 -race ./...` inside
`verify-go`) remains Principal's isolated-worker-only act per this stream's
own execution boundary and RULING-435 s6's standing hold.
