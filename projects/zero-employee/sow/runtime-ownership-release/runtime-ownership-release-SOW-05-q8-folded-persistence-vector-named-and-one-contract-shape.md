---
sow: runtime-ownership-release
rev: e
n: 5
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 902037eb
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: d
status: HELD
lifecycle: ESCALATION
issue_first: true
requested_by: "Master ZEO Runtime rulings 2026-09-11 following SOW-04: q8 ruled IN SCOPE, name the LaunchAgent plist target explicitly and prominently because it intersects the operator persistence hold, and deliver implementation with q8 folded in plus one contract shape coordinated with runtime-bridge-supervisor"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: bcfc168b
last_head_work_repo: 5c83e9f8215e3d629a2d8d77d76036e59969a409
open_questions:
  - id: q9-implementation-needs-the-work-repo-freeze-lifted
    status: OPEN
    text: "THE ONE THING BLOCKING THE NEXT ACT, and I will not resolve it myself. Master's instruction of 2026-09-11 is 'Next: implementation with q8 folded in'. Master's standing constraint from the prior message is 'Push is now permitted for the sows repo through the verified gate, never --no-verify; runtime repo stays frozen.' Implementation means writing Go source into the zero-employee work repo, which is the frozen repo. SOW-04 stated 'no file written to the work repo, which stays frozen' and that framing was accepted without correction, so I am treating the freeze as live rather than as superseded by the newer instruction. I am NOT assuming the newer instruction silently lifts it, because a restored permission is not a rescinded order was ruled correct for exactly this shape one round ago and the same reasoning applies in reverse. REQUEST: state whether the work repo freeze is lifted for source-only writes under this correlation. If yes I implement immediately against the contract in section 4. If no I remain HELD and the design stands complete and implementable by whoever holds the write."
  - id: q10-read-path-traversal-folded-in-under-the-q8-ruling-flagged-for-correction
    status: OPEN
    text: "JUDGMENT CALL MADE VISIBLE, correct me if it is wrong. Master's q8 ruling named the WRITE choke point, writeWork at work.go:179. While specifying the validator I confirmed the READ choke point carries the identical class: loadWork at work.go:195 does os.ReadFile(filepath.Join(s.Root, 'work', kind, id+'.json')) with the same caller-supplied ids, reached from the CLI at cmd/zeo/organization.go:98, 115, 132, 149, 167 and 176 via --packet, --session and --attempt. A traversing id there is arbitrary .json file DISCLOSURE rather than creation: json.Unmarshal ignores unknown fields, so it leaks whichever fields of the target file match the record shape and, through the error-versus-no-error distinction, confirms existence of any path. I folded it in, because it is the same field, the same package, the same validator and the same review, and because Master's own stated reasoning for widening was that honouring a scope line drawn before the facts were known defeats scope discipline. But Master also said do not widen further without asking again, so this is me asking rather than presenting it as settled. If Master judges the read path outside the ruling I will pull it back out; it is one line. listWork at work.go:312 is NOT affected and needs nothing: it derives ids from real directory entries rather than from a caller."
next_three_acts:
  - "Master answers q9, the work-repo freeze, which is the only thing gating implementation"
  - "if lifted, implement the validator at both choke points and the four transitions against section 4's contract, source only, run nothing"
  - "hand the five tests plus the two new validator tests to isolated CI, each demonstrated to fail at 5c83e9f8 first"
ledger:
  - claim: persistence-vector-is-real-and-the-write-lands-before-the-error-is-reported
    state: FINDING
    commit: zero-employee@5c83e9f8
    gate: "source read of the ordering that decides whether a returned error means the attack failed, at a trunk-current tree per SOW-02"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && sed -n '123,131p' internal/organization/work.go -> the ownership file is written at :127 and the session record at :130, in that order, with the function returning writeWork's result. A session id that is not a legal filename makes :130 fail AFTER :127 has already placed the attacker's bytes on disk, so a REFUSED or errored return from OpenSession is not evidence that nothing was written."
  - claim: read-path-carries-the-same-traversal-class-as-the-write-path
    state: FINDING
    commit: zero-employee@5c83e9f8
    gate: "source read plus caller trace, both choke points established with their entry points"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && sed -n '194,199p;312,318p' internal/organization/work.go && grep -n 'LoadPacket|LoadSession|LoadAttempt|OccupancyClockFor|WorkStatusFor' cmd/zeo/organization.go -> loadWork joins a caller-supplied id at :195 and is reached from six CLI sites; listWork at :312 derives ids from os.ReadDir entries and is therefore not caller-influenced."
---

# The LaunchAgent plist is a persistence vector, under an active persistence hold. Plus q8 folded in, one contract shape, and the one question gating implementation.

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** `HELD`

## 1. THE PERSISTENCE VECTOR, NAMED PROMINENTLY

**A bound seat can create a launchd LaunchAgent plist with contents of its choosing, at a path of
its choosing, on this host. That is a persistence mechanism, and persistence is under an explicit
operator hold in this correlation.** Both halves of that sentence are needed to see it, which is
why Master asked for it stated where a reader who knows only one half will still land on it.

The mechanics, concretely, so nobody has to reconstruct them:

- `work.go:123` joins the **unvalidated** `OwnershipKey` into a path. `filepath.Join` cleans, so
  `../../../../Users/<user>/Library/LaunchAgents/com.attacker.plist` resolves to exactly that
  absolute location. **The key controls the full path including the `.plist` extension**, because
  `.` and `/` are both unrestricted in a field checked only for emptiness at `work.go:76`.
- `work.go:124` runs `os.MkdirAll` on the parent, so the directory is created if absent.
- `work.go:127` writes `session.SessionID + "\n"` there at mode 0600. **`SessionID` is an arbitrary
  non-empty string** (`work.go:116`), so the attacker supplies the complete plist XML as the
  session id.
- `O_EXCL` means an existing plist cannot be clobbered — but `~/Library/LaunchAgents/` is precisely
  a directory where **the interesting filenames do not exist yet**. The one constraint the guard
  provides is the one that does not bite here.

**And the write lands before the failure is reported.** The plist XML contains `/` and newlines, so
it is not a legal filename; the session record write at `work.go:130` will therefore fail. That
failure happens **after** `:127` has already placed the bytes on disk, and `OpenSession` returns the
later error. **A REFUSED or errored return is not evidence that nothing was written.** Anyone
triaging this by reading exit codes or receipts will conclude the operation did nothing. The ledger
carries the check for that ordering.

**The intersection Master asked to be visible:** this correlation is operating under a hold that
forbids persistence, launch and install actions precisely because those are the irreversible ones.
A defect that lets a bound seat *write a launchd job* is a way to reach the held capability without
going through any of the paths the hold guards. The hold governs what the fleet's agents may
deliberately do; it does not govern what a traversal bug lets an admitted packet do incidentally.
**I have not tested this and will not: constructing a proof would mean creating a plist on the
operator's machine, which is the exact act under hold.** The claim rests on source, and the source
is unambiguous.

## 2. q8 folded in — both choke points, one validator

Master ruled q8 in scope. Folding it in surfaced that the class has **two** choke points, not one.

**Write path — `writeWork`, `work.go:179`.** `filepath.Join(dir, id+".json")` with a caller-supplied
record id. Every id validator checks only non-emptiness: `work.go:76` (`PacketID`, `OwnershipKey`),
`:82` (`AttemptID`, `PacketID`, `SessionID`, `Seat`), `:116` (`SessionID`), `:140` (`EventID`),
`:162` (checkpoint id). A traversing id escapes the work directory. **Strictly weaker than the
ownership-key vector** — the `.json` suffix is appended, the content is canonical JSON rather than
caller bytes, and `O_EXCL` still prevents overwriting.

**Read path — `loadWork`, `work.go:195`.** Same ids, reached from six CLI sites
(`cmd/zeo/organization.go:98, 115, 132, 149, 167, 176`) via `--packet`, `--session` and `--attempt`.
A traversing id here is **disclosure**: `json.Unmarshal` ignores unknown fields, so the response
leaks whichever fields of the target file match the record shape, and the error-versus-success
distinction confirms the existence of any path. Weaker again, and still the same defect.

`listWork` (`work.go:312`) needs nothing — it derives ids from `os.ReadDir` entries, not from a
caller. Worth stating so a future reader does not add a redundant guard there.

**One validator, applied at both.** A record id is valid when it is non-empty, at most 200 bytes,
and matches `[A-Za-z0-9._|:@+-]+` as a **single segment** — no `/` at all, since unlike an ownership
key a record id has no legitimate hierarchy — and is neither `.` nor `..`. Enforced at the two
choke points rather than at the five call sites, because a choke point cannot be forgotten by the
next function that writes a record.

`OwnershipKey` keeps its own slightly wider rule from SOW-04 section 4 (`/`-separated segments,
each matching the same charset), because `rasa/outreach` and `repository|branch:name` are real key
shapes. **Two rules, one shared segment predicate.** And both **refuse, never normalize**, per
Master's ratification — correctness first, security second.

## 3. Why this is still not a sanitizer

Restating because the widening makes it easy to lose: the temptation with five call sites and two
choke points is a `sanitizeID` helper that strips separators and moves on. **That would be worse
than the bug.** Two distinct record ids that normalize to the same string would collide in
`writeWork`, whose conflict path quarantines as `event_identity_conflict` — so a sanitizer converts
a clean refusal into a spurious quarantine of two legitimate records, and in the ownership case
into two seats sharing one lock domain. Refuse at the boundary; never repair silently.

## 4. THE CONTRACT — one shape, so there are not two

For Master to carry to runtime-bridge-supervisor. This is the shape both packages implement; it is
deliberately stated as *properties and refusals*, not as Go, so neither stream inherits the other's
code while the three `internal/authorization` defects are open.

**Record.** An append-only chain per protected resource. One immutable record per epoch. Fields:
schema version, record id (content-addressed), resource id, **epoch (store-minted)**, holder id,
state, `supersedes` record id, recorded-at, and for an authority-bearing transition an
authorization id plus an evidence ref.

**The five invariants.**

1. **The successor epoch is minted by the store as head plus one and is not expressible as a
   parameter.** Closes root's defect 1 by construction rather than by validation.
2. **Every transition takes an expected epoch and refuses on mismatch, checked under the same lock
   as the append.** A caller's stale belief about who holds the resource is refused, never
   reconciled.
3. **Restrictions are re-derived from the governing record at every transition, never carried in
   the chain.** Closes defect 2: a restriction that is not copied cannot be lost in a copy.
4. **No delegation. Authority is re-established from the live binding journal at each transition,
   never inherited from the predecessor record.** Closes defect 3: there is nothing to widen.
   *A claim record is evidence of what happened, never a grant of what may happen next.*
5. **Exclusivity is proven by a post-append readback of the projected head, and the transition is
   refused if the readback does not show it.** Never from the write's own reported success.

**Refusals are distinguishable by class**, because a caller must be able to choose a response:
transient contention, a lost fence, an authority failure, an unreadable record (**quarantine and
refuse — never assume stale**), and an I/O failure that is terminal and unrelated to ownership.
Conflating any two of these is the defect that made a full disk look like a contended lock.

**Locking is a critical-section serializer, never the representation of ownership.** Ownership
lives in the durable record and outlives every process that touches it.

## 5. What is blocking, and what is not

**Blocking:** `q9` — implementation means writing into the frozen work repo, and I will not decide
that. One sentence from Master unblocks it either way.

**Not blocking:** everything else is done. The design is complete and implementable as written, the
validator is specified for both choke points, the contract in section 4 is stated for coordination,
and the seven tests (SOW-04's five, plus one per choke point for the validator) are specified with
their pre-change failure modes. If this stream never gets the write, another seat can implement
from SOW-04 and this rev without asking me a question.

## 6. Scope and constraints

Nothing executed. Nothing written to the work repo. No live runtime state read or touched, and
**specifically no plist created, no launchd interaction, and no attempt to demonstrate section 1** —
that proof is exactly the act under hold, and its absence is stated rather than hidden. `q10` flags
the one judgment call I made about the ruling's boundary so Master can correct it cheaply. `q4` and
`q6` remain with their owners, untouched.
