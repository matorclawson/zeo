---
sow: runtime-seat-replacement
n: 2
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-03-old-reader-impossibility-and-sibling-ledger-design.md
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-01-bounded-single-seat-replacement.md
restaufwand: 7
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 handover directive confirming SOW-01's filing status and requesting the three-part proof plan restated for an incoming Principal, this session"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 691fc2887c3b1c1cd50a1cea9d0d6c58f74ffb42
last_head_work_repo: 0efec35a2af41c4088d2301a8c8bb0b269c468d8
issue_first: true
ledger:
  - claim: sow-01-already-covered-the-bootstrap-transition-liveness-decision-and-backward-readable-redesign
    state: FINDING
    commit: 691fc288
    check: "none - a filing-status finding, not a code claim. Master's handover message stated the chain 'still ends at SOW-01' with no filing behind effc1a2/0efec35; git log --oneline -3 in the sow_worktree and gh/git show against sow_repo both confirm SOW-01 (n:1) was already committed at 691fc288 and pushed to origin/master/zeoruntime-repo1 (aa6a87fdc..691fc2887) BEFORE this message arrived, covering all three code commits (5714c31, effc1a2, 0efec35) in its s2/s2a/s2b sections. Read as a timing crossing (the push and the message overlapped), not a real gap - restated here anyway per the standing rule that a finding goes in the chain, not only in a reply"
  - claim: go-build-vcs-stamping-of-cmd-zeo-intermittently-fails-through-the-wrapped-git-unrelated-to-this-streams-diff
    state: FINDING
    commit: none
    check: "go build -buildvcs=false ./... (whole module, including cmd/zeo) succeeds, rc=0 - proves this stream's source is correct independent of VCS stamping. go build ./internal/terminalactivation/... (no binary produced, no VCS stamp attempted) succeeds, rc=0. go build ./cmd/zeo/... (produces a binary, triggers VCS stamping) fails: 'error obtaining VCS status: exit status 1'. Plain git log --oneline -1 and git status --short through the same wrapped git, run immediately after the failure, both succeed normally. This same go build ./... had returned rc=0 repeatedly earlier in this session (see SOW-01's ledger, captured verbatim at the time) - the failure is new, intermittent, and reproduces on an immediate retry, so it is not a one-off fluke of a single invocation, but it is also not present in every invocation across this whole session. Hypothesis, not confirmed (GIT_TRACE did not surface the wrapper's internal git invocation, since the wrapper rebuilds the subprocess environment per internal/seatprofile's own documented design and does not pass caller env through): Go's internal VCS-stamping path may invoke git with a leading global flag (e.g. -c key=value) before the subcommand name, which internal/seatprofile/action_arguments.go's validateGitArguments looks up args[0] against gitGrammars as if it were always the subcommand - a leading global flag would make that lookup miss and refuse. Not verified against the wrapper's actual source path taken (out of this stream's scope: internal/seatprofile is not owned by runtime-seat-replacement), stated as a hypothesis with its own falsification named"
    gate: "go build with and without -buildvcs=false, and go build scoped to a non-main package, all read by hand; no fix attempted (out of this stream's ownership - internal/seatprofile is not internal/terminalactivation or cmd/zeo/project.go)"
---

# SOW-02 — build-VCS-stamp finding, and confirming SOW-01's filing status for handover

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER (lifecycle: HANDOVER)

Supersedes SOW-01 in this same chain (append-don't-revert: SOW-01 is not
wrong, it is superseded only in the sense that this is now the chain's
latest word for a fresh reader). Binds `operator-runtime-restoration`.

## 0 — Why this exists

Master's handover message (this session) stated this stream's SOW chain
"still ends at SOW-01" with the redesign, the first-use transition and the
liveness fix apparently unfiled. Checked against disk rather than accepted
on the message's word (s0/CLAUDE.md: the tool reads disk): SOW-01 was
already committed at `691fc2887c3b1c1cd50a1cea9d0d6c58f74ffb42` and pushed to
`origin/master/zeoruntime-repo1` (`aa6a87fdc..691fc2887`, confirmed by the
push output captured at the time) BEFORE this message arrived, and it
already contains, in full:

- The first-use bootstrap transition and its precondition set — SOW-01 s2
  (design) and s2a (the review that found it and the fix).
- The liveness decision (verify actual via `processidentity.Verify` against
  both halves of `Binding`, not the honestly-weakened persisted-label
  alternative) with its reasoning — SOW-01 s2a, defect 2.
- The backward-readable-by-construction lineage design — SOW-01 s2b, in
  full, including the exact mechanism (`Plan.Seats` never mutated,
  `Generation` always advances by exactly one, `IdentityGeneration` tagged
  `json:"-"`) and the three-part proof plan Master's message asks to have
  restated (s1 below, verbatim from SOW-01 s2b, since it has not changed).

This is read as a timing crossing — the push and Master's message overlapped
— not a real gap. It is restated here rather than left to a reply alone,
per the standing rule that a finding belongs in the SOW chain, not only in a
message back.

## 1 — The three-part proof plan, restated for an incoming Principal (unchanged from SOW-01 s2b)

1. **A real old reader at pin `35b7d99f`** (Master's own live
   `terminal-tools/zeoruntime-master-g5/git`, confirmed via `go version -m`)
   **parsing a record the new code wrote.** Requires building or locating the
   exact `35b7d99f` binary and running it against a `ProjectStore` root this
   session populated with a real `ReplaceSeatIdentity` output, asserting
   `Plan()`/`ConsoleProject` succeed against it. Blocked here: this stream
   cannot invoke `go test`, build and run an arbitrary historical binary as a
   subprocess, or touch the live wrapper binary - all host runtime mutation,
   Principal-owned. What would prove it: a two-binary comparison test run by
   Principal's isolated worker, one leg built at `35b7d99f`, one at this
   candidate, both reading the same store root.
2. **An unrelated managed project's old reader continuing to work while the
   replaced project carries new lineage** - the failure mode
   `internal/terminalactivation/project_relay.go`'s `ConsoleProject` (lines
   10-26) actually has: it enumerates every project via `s.IDs()` and returns
   `project.assignment_unreadable` on the FIRST unreadable `Plan()`,
   regardless of which project that beloings to. A single-project fixture
   cannot exercise this; the fixture needs two installed projects, one
   carrying a `ReplaceSeatIdentity` record, one untouched, with the replaced
   project's ID chosen to sort alphabetically before the untouched one (the
   worst case for `os.ReadDir`'s deterministic ordering). This stream named
   the shape but has not written it this round - it is store-level and this
   stream COULD write it; naming it as owed rather than silently deferring it.
3. **Survivor guarded `git`/`gh`/`relay` usability across the whole first-use
   upgrade, end to end**, original process and spec preserved throughout.
   Requires an actual live drill: retire a real seat, run
   `replace-seat --from-revision`, `provision`, boot the successor, and
   confirm the survivor's OWN unchanged wrapper keeps working the entire
   time. Pure host runtime mutation from end to end - entirely Principal's
   to run.

## 2 — A new, unrelated finding from this session's own closing verification pass

Re-running this stream's own closing `go build ./...` (no source change since
the last committed candidate `0efec35`) returned `error obtaining VCS
status: exit status 1` for the first time this session - every earlier
`go build ./...` in this same session, several of them, returned `rc=0`
(see SOW-01's ledger, captured verbatim at the time each ran).

Isolated before reporting, not assumed:
- `go build -buildvcs=false ./...` (whole module) succeeds - this stream's
  source is correct independent of VCS stamping.
- `go build ./internal/terminalactivation/...` (no binary produced, no VCS
  stamp attempted) succeeds.
- `go build ./cmd/zeo/...` alone (produces a binary, triggers Go's internal
  VCS-stamping git invocation) fails with the same error, reproducibly on an
  immediate retry.
- Plain `git log --oneline -1` and `git status --short`, run through the
  identical wrapped `git` immediately after the failure, both succeed
  normally - the wrapper is not broadly broken.

**Hypothesis, explicitly not confirmed, with its own falsification named:**
Go's internal VCS-stamping path may invoke `git` with a leading global flag
(commonly `-c key=value`) before the actual subcommand name.
`internal/seatprofile/action_arguments.go`'s `validateGitArguments` reads
`args[0]` directly as the subcommand key into `gitGrammars`; a leading global
flag would make that lookup miss (`gitGrammars["-c"]` does not exist) and the
whole invocation would be refused. This was NOT verified against the
wrapper's actual code path or a trace of its real argv - `GIT_TRACE=1` did
not surface anything, consistent with `seatprofile`'s own documented
"rebuilds the environment for every command" design not passing the caller's
environment through to the real `git` subprocess. **Falsification:** if a
future session traces the wrapper's actual `exec.Command` arguments for this
specific Go-internal invocation and finds no leading global flag, this
hypothesis is wrong and the real cause is something else entirely.

**Why this matters beyond this stream, and why it is reported rather than
fixed:** `internal/buildidentity.ExecutableSource.Current()` - which BOTH
the pre-existing `rotate` verb and this stream's new `replace-seat` verb
depend on for `build.Validate()` - reads `debug.BuildInfo`'s embedded
`vcs.revision`, which requires a `go build` that itself SUCCEEDED at VCS
stamping. If this condition is not in fact transient, NO `zeo` binary built
under this exact wrapped-git profile could ever pass `build.Validate()`,
which would block `rotate` identically to `replace-seat` - a pre-existing
condition this stream's diff does not create or worsen, discovered
incidentally while closing out. `internal/seatprofile` is not this stream's
namespace (owned by neither `runtime-seat-replacement` nor, per Master's
own file-ownership framing, either of the two peer streams named this
session) - recorded per circle-of-control, not touched.

## 3 — restaufwand (SOW-01 s6 items 1-6 stand unchanged; this rev adds one)

7. Determine whether s2's build-VCS-stamping failure is transient
   (concurrent shared-worktree git contention, a Go build-cache effect) or a
   standing property of the wrapped `git` binary, and if standing, whether it
   also blocks the pre-existing `rotate` verb - this affects whether
   `replace-seat` (and `rotate`) can be invoked from a freshly built binary
   on this host at all, independent of anything this stream shipped.
