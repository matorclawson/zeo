---
sow: runtime-ownership-release
rev: f
n: 6
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 902037eb
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: e
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master ZEO Runtime 2026-09-11: q9 resolved, commits to the work repo are permitted and pushes are frozen; q10 ruled fold the read path in; implement against Section 4 invariants with q8 and q10 folded in, explicit pathspec, local commits only, run nothing"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: fa4a6bbd
last_head_work_repo: 1ba1df30860179abbe83766af131e0a02e6c206f
open_questions:
  - id: q11-code-is-uncompiled-and-one-command-closes-it
    status: OPEN
    text: "THE LARGEST RESIDUAL RISK ON THIS CHANGE, named rather than left for a reader to discover. 562 lines of Go were written and committed WITHOUT being compiled, vetted, formatted or tested, because the standing instruction is run nothing and I did not treat implement as silently rescinding it -- the same rule Master ratified in both directions. A compiler catches a class of error that no amount of careful reading reliably catches. I substituted the strongest static checks available without execution and they all pass: no symbol I introduced collides with an existing definition in organization.go or work.go, every new symbol referenced from work.go is defined exactly once and only in ownership.go, braces parens and brackets balance in both files, no import is orphaned since os filepath errors json sort time and sql all remain referenced in work.go and all seven imports in ownership.go are used, no elision placeholder is present, and every helper I call was checked against its real signature. NONE OF THAT IS A COMPILER. ONE COMMAND CLOSES IT: go build ./internal/organization/ in the work worktree. It executes no test, starts no daemon, touches no live state and writes only to the Go build cache. I did not run it because it is not mine to authorize. If Master prefers, isolated CI closes it instead at no risk at all."
  - id: q12-seven-tests-specified-and-unwritten
    status: OPEN
    text: "The five tests from SOW-04 section 7 plus one per choke point for the validator are specified with their pre-change failure modes and are NOT WRITTEN. Writing them is source work and is now permitted; running them is not. I stopped at the implementation because Master's instruction named implementation, and because a test I cannot execute is worth strictly less than a test specification a CI owner executes on first run -- an unrun test that merely LOOKS right is the fixture-shaped comfort this whole chain has been arguing against. Say the word and I write them as source for CI to run."
  - id: q4-occupancy-has-no-transition-mechanism
    status: OPEN
    text: "Unchanged and untouched. ENDED remains unreachable for any attempt not born ENDED, so the release is deliberately not hooked to an occupancy transition. Still needs a ruling and probably its own stream."
  - id: q6-cutover-receipt-booleans-are-literals-consumed-as-evidence
    status: OPEN
    text: "Unchanged, with its contract owner, carried forward so the pointer is not lost."
next_three_acts:
  - "Master authorizes go build ./internal/organization/ or routes the compile to isolated CI, closing q11"
  - "on that, write the seven specified tests as source and hand them to CI, each demonstrated to fail at 5c83e9f8 first"
  - "Master coordinates the section 4 invariants with runtime-bridge-supervisor as one contract"
ledger:
  - claim: ownership-release-counterpart-and-identifier-validation-landed-as-source
    state: PROGRESS
    commit: zero-employee@1ba1df30
    gate: "none run -- execution forbidden by standing instruction; the gate this claim OWES is go build ./internal/organization/ then go test ./internal/organization/ ./cmd/zeo/ in isolated CI"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && git show --name-only 1ba1df30 -> exactly two files, internal/organization/ownership.go created and internal/organization/work.go modified, 562 insertions and 4 deletions; and grep -n 'filepath.Join(s.Root, \"ownership\"' internal/organization/work.go -> EMPTY, the unvalidated join that was the create-without-counterpart and the traversal is gone from the file. This check proves WHAT LANDED, not that it behaves; the behavioural gate is named in gate: and is owed."
  - claim: foreign-staged-file-excluded-by-explicit-pathspec-second-live-catch
    state: FINDING
    commit: zero-employee@1ba1df30
    gate: "post-commit content verification against the index at commit time"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && git show --name-only 1ba1df30 && git diff --cached --name-only -> the commit carries exactly my two Go files while src/zero_employee/relay.py remains STAGED and UNCOMMITTED in the index, untouched. A bare commit would have shipped a file Master identified as known-wrong and never-to-be-committed."
---

# Implementation landed. 562 lines of Go, uncompiled by instruction, and I am saying so first.

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** `HELD`

## 1. The thing to read first

**The code is committed and it has never been compiled.** Not by me, not by a hook, not by CI. That
is the correct outcome of the standing instruction and it is also the single largest risk on this
change, so it leads rather than sitting in a closing caveat where a skimming reader would miss it.

I did not treat "implement" as silently rescinding "run nothing", for exactly the reason Master
ratified in the other direction one round ago: **a newer instruction does not silently rescind an
older constraint, in either direction.** Applying that rule when it is inconvenient to me is the
only way it means anything.

**One command closes it:** `go build ./internal/organization/` in the work worktree. It runs no
test, starts no daemon, touches no live state, and writes only to the Go build cache. It is not
mine to authorize. Isolated CI closes it equally well at no risk. `q11` carries this.

## 2. What landed

`zero-employee@1ba1df30`, two files, 562 insertions, 4 deletions, **local only, not pushed.**

**New — `internal/organization/ownership.go`.** The append-only claim chain: one immutable record
per epoch at `ownership-claims/<key>/<epoch>.json`, written with `writeExclusive` under
`withOwnershipLock`, with a post-append readback that refuses
`organization.ownership_exclusivity_unproven` rather than trusting the write's own reported success.
Four transitions — `OpenSession` claiming through the chain and **re-entrant for the same session**,
`CloseSession`, `HandoverSession`, `ReclaimOwnership` — plus the `ReclaimAuthorizer` interface this
package consumes and deliberately does not implement, and `OwnershipStatusFor` so a caller can read
who holds a key instead of inferring it from a refusal.

**Modified — `internal/organization/work.go`**, six anchored count-checked edits, no whole-file
rewrite, file grew 523 to 547 lines with nothing removed but the four vulnerable lines.

**Section 4's five invariants, as implemented:** the successor epoch is minted inside the lock as
`head.Epoch + 1` and **appears nowhere as a parameter**, so root's caller-chosen-generation defect
is not merely validated against, it is *inexpressible*; `expectedEpoch` is a fence that refuses
`ownership_fence_lost`, never the new value; entitlement is re-derived from the packet and
re-checked against the live binding at every transition rather than carried in the chain; there is
no delegation to widen; and exclusivity is proven by readback.

## 3. Preserving what exists, with no migration

A pre-change marker at `ownership/<key>` is read as **epoch 1, HELD**, and is never rewritten,
moved or deleted. New epochs go to a sibling path, so the legacy filename is never contended — which
matters because keys legitimately contain `/`. **Today's stuck keys therefore keep working, and
their holder becomes nameable in a refusal that used to be anonymous**, with no backfill pass and no
design that only helps keys created after the fix.

## 4. Validation: both choke points, both rules, one predicate

`validSegment` is the single predicate. Record ids are a **single segment with no separators at
all** — unlike an ownership key they have no legitimate hierarchy, so a separator in one is always
a traversal attempt and never a namespace. Ownership keys keep the `/`-separated form because
`rasa/outreach` is real.

Enforced at admission (`WorkPacket.Validate`), at the write choke point (`writeWork`), at the three
exported readers the CLI feeds directly (`LoadPacket`, `LoadSession`, `LoadAttempt`), and again as a
containment assertion at use. **`listWork` was deliberately left alone** — it derives ids from real
directory entries, so a guard there would be noise a future reader would have to re-derive.

**A deliberate departure from the single-choke-point framing, stated because it is a real
divergence.** I did **not** validate inside `loadWork`. `loadWork` is also reached during projection
replay with ids that come from `listWork`, i.e. from real filenames rather than from a caller;
validating there would make any pre-existing record whose id falls outside the new allowlist
permanently unreadable, converting a validation improvement into a data-availability regression on
journals that already exist. Validating the three exported readers closes the identical caller-fed
disclosure surface without that cost. If Master prefers the choke point regardless, it is one line.

The refusal is `ErrRecordIDInvalid`, and it **refuses, never normalizes** — a sanitizer that
collided two normalized ids would turn a clean refusal into a spurious
`organization.event_identity_conflict` quarantine of two legitimate records.

## 5. Two things I checked because a compiler could not

**Symbol collisions.** Every symbol introduced was checked against `organization.go` and `work.go`.
The only apparent hits were my own call sites in `work.go`; all three definitions live exactly once,
in `ownership.go`.

**The ordering invariant, re-verified against the real code before writing it.** `BeginAttempt`
still never consults the ownership claim, so the claim is still written **before** the session
record and the wedge is fixed by re-entrancy instead of by reordering. The code comment at
`claimOwnership` states this so the next reader does not "simplify" it back into a bug.

## 6. The pathspec rule caught a second live one

Committing into the work repo, the index held `src/zero_employee/relay.py` — the file Master
identified as known-wrong, unstageable and never-to-be-committed. My commit carries exactly my two
Go files; `relay.py` remains staged, uncommitted and untouched. **A bare commit would have shipped
it.** That is two live catches by the same rule in one session, in two different repositories.

## 7. Scope and constraints

Nothing executed: no compile, no vet, no format, no test, no binary. No push of the work repo. No
`zeo relay` or `zeo seat` invocation at any point in this session, with or without `--root` — the
only `zeo`-family calls were `sow-lint` on a path, `--locate`, `--inbox`, `--incarnation` and
`--promote` as a dry run, none of which can reach the relay root. No live runtime state read or
touched, and no plist written. `q4` and `q6` remain with their owners.
