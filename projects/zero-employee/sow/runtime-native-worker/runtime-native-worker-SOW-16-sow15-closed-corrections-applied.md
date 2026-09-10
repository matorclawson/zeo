---
sow: runtime-native-worker
n: 16
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DECISION-RECORD
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-native-worker-SOW-15-credential-trade-conditions-addressed.md
restaufwand: 41
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5, relaying Principal's ratification of the syscall.Credential construction with three corrections: (1) the producer/consumer boundary on the no-frame/nonzero-exit contract - ratified as what the runner PRODUCES, but the caller's UNKNOWN interpretation of it stays unproved until wired and tested; (2) condition 3 sharpened twice - record real+effective uid/gid and the actual getgroups() result, not id's text output, and test direct setuid(0) regain SEPARATELY from configured sudo (a failed sudo proves policy denies you, not that saved-root credentials are absent); (3) the /dev/fd binding corrected - it prevents a rename/replace swap, not in-place mutation of the same inode, and the identical exposure on the output-log path was unnamed by either party until now. Also: do not push to work_repo until Master clears it (a standing pre-push hook running the full Python suite is itself a RULING-435 host isolation-boundary breach, hook-triggered or not); SOW-repo pushes unaffected."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: ba79b99fcc9ca546a172ba144a7cb7537e54bab8
last_head_work_repo: a73ae28b139ddc05def05c7aaa73ed5b054a5a51
issue_first: true
done_when: "Master and/or Principal rule on the corrected condition-3 test spec and the restated /dev/fd claim, or on the controller/timeout/descendant-cleanup increment this SOW defers as next - grep ruling/ for a RULING citing this SOW, or a coordinator message with a verdict, is the stopping predicate"
ledger:
  - claim: sow15-closed-credential-ratified-with-three-corrections
    state: CLOSEOUT
    commit: none
    check: "none - a decision record citing Principal's ratification verbatim in body s1. SOW-15's three conditions are ratified as addressed, WITH the qualifications in s1-s3 below - this is a QUALIFIED close, not an unconditional one. SOW-15 itself is not edited (append-only); this rev is the next-rev closure the TERMINAL-STATE rule requires for an answered ruling-request."
    gate: "none - decision record"
  - claim: producer-consumer-boundary-on-s54-mapping-named-as-half-established
    state: FINDING
    commit: "zero-employee@2b9253459077738372b178535dfadecbf2ef00e5"
    check: "none - body s1 records precisely: the runner's no-frame/nonzero-exit shape is a ratified PRODUCER contract (021f5b8, 2b92534, unchanged). The CALLER's interpretation of that shape as UNKNOWN per RULING-433 s5.4 is an ASSERTION, not yet a wired, tested fact - no consumer exists yet to test against. Named as restaufwand (s5), not claimed proven."
  - claim: condition3-test-spec-corrected-syscall-level-and-two-layer-regain
    state: DESIGN
    commit: none
    check: "none - body s2 replaces the id-text-parsing spec with: record real AND effective uid/gid via getuid()/geteuid()/getgid()/getegid(), and the actual getgroups() result, not a parsed rendering of id's output; and splits 'attempted privilege regain fails' into two SEPARATE, both-required tests - a configured sudo probe (proves policy denies escalation) and a DIRECT setuid(0) attempt (proves no saved-set-uid credential permits regain with sudo entirely out of the picture) - since a failed sudo proves only the first, never the second. Disposable-guest-only, never this host; not run by this stream."
  - claim: devfd-toctou-claim-corrected-and-output-log-exposure-named
    state: SELF-CORRECTION
    commit: "zero-employee@a73ae28b139ddc05def05c7aaa73ed5b054a5a51"
    check: "grep -n 'WHAT THIS ACTUALLY PREVENTS' cmd/zeo-native-runner/main.go -> the package doc now states precisely that the /dev/fd/<n> binding prevents a rename/replace swap of the path, NOT in-place mutation of the same inode's bytes between hash and exec; states the real TOCTOU protection must come from a protected staging/ownership contract proving the candidate cannot mutate the hashed executable's inode, an obligation of the surrounding controller design, not this file; and names the output-log path (logPath) as carrying the IDENTICAL exposure, previously unnamed by either this stream or the review. Comment-only change: go build -buildvcs=false ./... clean, go vet clean, gofmt -l empty, line count 295->322 (+27, comment-only, no truncation)."
    gate: "gofmt -l cmd/zeo-native-runner/main.go && go vet ./cmd/zeo-native-runner/... && go build -buildvcs=false ./..."
---

# SOW-16 — SOW-15 closed on Principal's qualified ratification; two corrections applied; work_repo push paused

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD (lifecycle: DECISION-RECORD)

**Supersedes** SOW-15 (append-only; SOW-15's bytes stand, closed by this rev
per the TERMINAL-STATE rule, not deleted). Binds
`operator-runtime-restoration`. **Custody stays BLOCKED - none of this round
is native execution or custody acceptance; both changes below are
comment-only.** No `go test`, no execution of the runner, no host mutation,
no guest lifecycle command, nothing installed, enabled, or keyed, forensic
and unresponsive VMs untouched. **`work_repo` is NOT pushed this round, per
Master's new boundary - committed locally only, held pending clearance.**

## 1 — SOW-15 closed: ratified, with the producer/consumer boundary stated precisely

Principal ratified the `syscall.Credential` construction (`NoSetGroups:
false`, empty `Groups`) and the early-return **no-frame/nonzero-exit**
shape. **The second ratification's boundary is stated exactly as given, not
loosened:** it ratifies what the runner **produces**. The **caller's**
interpretation of that shape as UNKNOWN per RULING-433 s5.4 is an asserted
consumer contract, not yet a wired, tested fact - there is no consumer to
test it against yet (the `zeoctl`/controller chain is unbuilt). This SOW
does not claim the mapping proven; it names the gap explicitly and carries
it as restaufwand (s5), rather than let a ratified producer half stand in
for an unbuilt, untested consumer half.

## 2 — Correction 1: condition 3's test, sharpened twice

Master's own condition 3 text (`id` reporting expected uid/gid/empty
groups) is corrected on both halves, per Principal:

- **Syscall results, not rendered text.** Record the real AND effective
  `uid`/`gid` (`getuid()`, `geteuid()`, `getgid()`, `getegid()`) and the
  actual `getgroups()` result directly - parsing `id`'s formatted output is
  reading a rendering of the ground, not the ground itself. Same
  instrument-versus-ground discipline this program has paid for repeatedly,
  now applied to a test specification rather than a citation.
- **Two separate regain tests, not one.** "Attempted privilege regain
  fails" was one check; it must be at least two, at different layers: a
  **configured `sudo` probe** (proves `sudo` policy denies escalation - a
  policy fact) and a **direct `setuid(0)` attempt** (proves no saved-set-uid
  credential permits regain with `sudo` entirely out of the picture - a
  kernel-credential fact). A failed `sudo` proves only the first; it says
  nothing about the second, and collapsing them into one line would have
  let a real gap pass a checkbox.

**Both, disposable-guest tests only, never on this host.** Not run by this
stream; carried into the RULING-435 settling-test list alongside the
existing `sshd`/`zeoctl`-path attempts (SOW-11/SOW-12), as one more
precisely-specified case rather than a vaguer one.

## 3 — Correction 2: the `/dev/fd/<n>` binding restated precisely

`cmd/zeo-native-runner/main.go`'s package doc previously implied the
fd-bound exec closed the artifact's TOCTOU exposure in full. Corrected,
`zero-employee@a73ae28`: the binding prevents a **rename or replace** of the
path from swapping what gets executed, because exec resolves the
already-open file description, never the path a second time. **It does not
prevent in-place mutation of the same inode** - a write to the file without
unlinking it changes the bytes under the open descriptor after they were
hashed and before `exec` runs, and the fd binding does nothing to stop that.

**The actual TOCTOU protection this design needs must come from the
protected staging and ownership contract proving the candidate cannot
mutate the hashed executable's inode** - an obligation of the surrounding
controller/provisioning design, not of this file, and now recorded as an
explicit item in the integrated controller proof (s5). **The identical
exposure on this program's own output-log path** (`logPath`,
`candidatePath + ".zeo-native-run.log"`) had gone unnamed by this stream and
by the review until Principal's correction - it is now named at the
declaration site in the same commit.

**Verification:** comment-only change, `go build -buildvcs=false ./...`
clean, `go vet ./cmd/zeo-native-runner/...` clean, `gofmt -l` empty, line
count 295→322 (+27, comment-only, no truncation).

## 4 — Boundary change honored: no push to `work_repo`

Both commits this round (`2b92534` from the prior round, already pushed
before this boundary took effect, and `a73ae28` this round) are committed
**locally only** in `work_repo`. `a73ae28` is **not** pushed - Principal's
finding that the standing pre-push hook's full Python-suite run is itself a
RULING-435 host isolation-boundary breach, hook-triggered or not, is
accepted without dispute, and no attempt is made to route around it (no
`--no-verify`, no alternate push path). `sow_repo` pushes are unaffected and
this SOW is pushed normally, per Master's explicit statement.

## 5 — What is next, named, not started this round

Per Master's "carry on with the controller," the next increment is the
`zeoctl`/protected controller wiring, timeout/SIGTERM-then-SIGKILL
enforcement, and descendant cleanup (reusing `guestProcessBarrier`
unmodified). **None of the three is built this round** - this SOW's own
scope was closing SOW-15's qualified ratification and applying the two
corrections precisely, and per the standing "build steadily, do not race,
do not expand" pacing, that is where this round stops. Restaufwand items 77
onward name the concrete next steps.

## 6 — Restaufwand delta (items 77-83, cumulative from SOW-15's list)

77. **Wire and test the consumer half of the no-frame/nonzero-exit
    contract** (s1) - the current UNKNOWN-mapping claim is a producer-side
    assertion only, unproved until a real caller exists and is tested
    against it.
78. Build the `zeoctl`/protected controller (account, forced SSH command,
    sudoers rule, invocation of this runner) - Principal's bounded
    provisioning act plus this stream's own remaining code, not started
    this round.
79. Add timeout/SIGTERM-then-SIGKILL enforcement to the runner - not built.
80. Wire descendant cleanup via the existing `guestProcessBarrier`
    (unmodified) after this runner exits - not built.
81. Design and build the protected staging/ownership contract proving the
    candidate cannot mutate the hashed executable's inode or the
    output-log path's target (s3) - a new, explicit obligation, unbuilt.
82. Principal's execution of the corrected condition-3 tests (s2) and the
    `/dev/fd`-under-Tart settling test (SOW-12 s7, unchanged) - none run.
83. Thread A (the CI publication adapter) remains unaffected and landed, its
    two previously named gaps still restaufwand.
