---
sow: runtime-seat-replacement
n: 3
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-04-consumer-audit-serialization-and-lifecycle-matrix.md
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-02-build-vcs-stamp-finding-and-handover.md
restaufwand: 5
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 directive: the 0efec35 mechanism is refused (source presence only, no behavioral claim made or needed) on two independently-verified contradictions; design-only, no proofs, no implementation, wait for a ruling before building"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 72a86ea9c0e029db9a38c11abe66a07afd26c621
last_head_work_repo: a7cdd036b8aa1075418f1b546cb37ab0300f1535
issue_first: true
ledger:
  - claim: 0efec35-mechanism-is-refused-both-contradictions-independently-confirmed-against-ground-truth
    state: FINDING
    commit: 273dd90
    check: "git show 273dd90:internal/terminalactivation/project_generation.go, read in full this round: ProjectGeneration has exactly 4 fields (schema/previous_digest/plan/master_advance, no seat_replacement); the loop unmarshals into that 4-field struct, re-marshals it, and refuses on string(canonical) != string(b) - byte-identical to Master's quoted lines. projectConsoleID(p, seat) reads p.Generation directly for BOTH seats' suffix - also byte-identical to the quote. This is my own independent read of the actual pre-session commit this stream branched from, not a re-statement of Master's claim"
    gate: "git show against the exact base commit, read by hand"
  - claim: no-representation-inside-project-plans-id-generations-can-satisfy-both-constraints-proof
    state: FINDING
    commit: none
    check: "see s2: any additive JSON key in the SAME struct fails the canonical round-trip by construction (Unmarshal-then-Marshal of a narrower struct can never reproduce a wider byte string - not a heuristic, a property of encoding/json's deterministic field-order marshaling); any additional or alternately-named FILE inside <id>-generations/ fails the positional entry-count check (entry.Name() != fmt.Sprintf(\"%06d.json\", i+1) refuses on ANY unexpected directory entry, named or not); and Generation must advance by exactly one for ANY record to be accepted at all, which old code's own projectConsoleID unconditionally folds into BOTH seats' ids. All three are read directly from the frozen old function bodies above, not assumed"
    gate: "exhaustive case analysis against the exact quoted code, no proof-of-work run - this is a code-reading proof, not a test"
  - claim: sibling-ledger-directory-design-proposed-with-a-structural-non-enumeration-proof
    state: DRAFT
    commit: none
    check: "see s3-s4: a NEW directory project-plans/<id>-seat-replacements/ is never opened by any old-code path, proven from the closed set of path constructions in ProjectStore.IDs() (filters strictly on a .json SUFFIX at the top level of project-plans/, so a subdirectory name never matches), ProjectStore.Plan() (constructs only project-plans/<id>.json) and latestProjectGeneration (constructs only project-plans/<id>-generations/) - three fixed, quoted call sites, not a convention. This is a design, not yet code; the ledger content and locking scheme are sketched, not implemented, per Master's explicit no-implementation instruction this round"
    gate: "none - design proposal, awaiting a ruling before any code is written"
---

# SOW-03 — the 0efec35 mechanism is refused; an impossibility proof and a sibling-ledger design, awaiting ruling

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD (lifecycle: DESIGN-MEMO)

Supersedes SOW-02 in this chain (append-don't-revert: SOW-01/02 are not
deleted or corrected in place; this is the chain's later word). Binds
`operator-runtime-restoration`. **No Go source was written or modified this
round.** `0efec35` remains committed on `master/zeoruntime-repo2`, unreverted
- refused, not rolled back, pending this ruling (reverting it would itself be
an implementation act this round is barred from).

## 0 — The correction, owned plainly

`0efec35`'s central compatibility claim - "`Plan.Generation` always advances
by exactly one, identical to what an ordinary advance already does" - was
presented as the safety property. **It is the failure mechanism.** I verified
this myself against `git show 273dd90:internal/terminalactivation/
project_generation.go` (the exact base this stream branched from) rather
than taking the correction's word for it, and it is byte-identical to what
was quoted to me:

- `ProjectGeneration` has exactly four fields. `seat_replacement` is not one
  of them. `json.Unmarshal` into that struct silently drops it; the very next
  line, `json.Marshal(record)`, re-serializes the NARROWED struct and the
  loop refuses unless that re-serialization is byte-for-byte the original
  file (`string(canonical) != string(b)`). Unknown-field tolerance is a
  property of `Unmarshal` alone; a reader that unmarshals, re-marshals, and
  byte-compares is not tolerant of anything `Unmarshal` throws away - it is
  the opposite, an anti-tamper check that happens to also close the schema.
- `projectConsoleID(p ProjectPlan, seat string)` reads `p.Generation`
  directly, for **both** seats, in a function frozen inside an already-
  compiled, already-deployed binary. `0efec35`'s `next.Generation++` moves
  that shared field for every record - so a compiled-before-this-feature
  binary computes a **different** id for the seat it never touched, the
  moment ANY replacement happens anywhere in that project.

I mis-scoped what "identical to an ordinary advance" actually proves. An
ordinary advance is safe **because it changes both seats' identities on
purpose, at a moment both seats are retired and expected to relaunch.** A
seat-replacement's entire premise is that one seat must NOT relaunch, must
NOT change. Reusing the "looks like an ordinary advance" shape for a
fundamentally different intent is exactly backwards, and I did not ask what
an ordinary advance does to a *surviving* seat before calling the shape safe.

## 1 — The operative finding, proven not asserted

**No record written into `project-plans/<id>-generations/` can be accepted
by the old reader's own code without changing `Plan.Generation`, and no
change to `Plan.Generation` can leave a surviving seat's old-reader-computed
console id unchanged.** Three independent closures, each read directly from
the frozen function bodies quoted in s0, not inferred:

1. **No additive field survives.** `encoding/json.Marshal` emits a struct's
   fields deterministically, in declaration order, and only the fields the
   struct declares. A struct with N fields can never marshal to a byte string
   containing an (N+1)th key - there is no field order, no tag, no encoding
   option that makes a narrower struct's canonical marshal equal a wider raw
   byte string. This rules out any scheme that adds a JSON key to the
   existing `ProjectGeneration` shape, regardless of the key's name or
   semantics.
2. **No additional or renamed file survives.** `latestProjectGeneration`'s
   loop asserts `entry.Name() != fmt.Sprintf("%06d.json", i+1)` refuses for
   **every** entry in the directory, by position. A second file - any name,
   any content - inserted anywhere in that directory either occupies a
   position an ordinary record already claims (collision) or shifts every
   subsequent position out of sequence (refusal on the very next real
   record). This rules out smuggling a differently-named record file inside
   `<id>-generations/` itself.
3. **No non-advancing record survives, and every advancing record moves
   both ids.** `next.Generation != current.Generation+1` refuses a pinned
   Generation outright (`0efec35`'s original, `effc1a2`-era mistake); moving
   it satisfies the arithmetic but old `projectConsoleID` computes from
   `p.Generation` for both seats unconditionally, so nothing inside this
   struct can express "advance for accounting, but not for identity" to a
   binary that was compiled before that distinction existed.

These three close every representation reachable **inside**
`project-plans/<id>-generations/`. What remains is: don't write there at all.

## 2 — Alternatives evaluated, including the ones this proof already kills

- **Squeeze the replacement into the same generation record** (`5714c31`
  through `0efec35`, all three revisions) - **impossible**, s1.1 and s1.3.
- **A brand-new second `ProjectPlan`/project id for the successor**,
  reusing the survivor's exact worktree path under a fresh id - evaluated
  and rejected: `WorkspaceAllocation.Allocate` keys its intent/receipt
  journal by the CALLING project's own id
  (`s.projectDir(id)/<seat>-allocations/`), so a second project's fresh
  journal has no record of the original allocation and `Allocate` correctly
  refuses the physically-occupied target (`activation.allocation_target_
  occupied`) unless the new project's journal is pre-seeded with the
  original's intent/receipt bytes - which is either a manual state edit
  (explicitly barred) or an automated duplication of trust records across
  two projects that answer to two different digests, a correctness risk this
  design should not carry for a savings that doesn't materialize (s3 needs
  no second project at all).
- **A sibling ledger directory the old reader never opens** - Principal's
  named candidate, not pre-approved. This is what s3 proposes, with the
  enumeration-safety proof s4 demands rather than asserts.

## 3 — Proposed design: `project-plans/<id>-seat-replacements/`

A directory that sits beside `<id>-generations/`, never inside it, holding
its own small append-only ledger - one subdirectory per seat, e.g.
`project-plans/<id>-seat-replacements/<seat>/000001.json`, `000002.json`,
... - with its own `previous_digest`/schema/canonical-round-trip chain,
independent of `ProjectGeneration` entirely. Because nothing outside this
stream's own new code ever reads this directory (s4), its schema is free to
evolve without any old-reader constraint - the exact freedom `0efec35` wrongly
assumed it already had for the generations directory.

**The successor's console id is minted from this ledger's own sequence
number alone** - e.g. `p.ID + "-" + seat + "-replaced-" + N`, where N is
this seat's own replacement-ledger entry count - with **no reference to
`Plan.Generation` at all**. `Plan.Generation`, `<id>.json` and
`<id>-generations/` are **never written to again** for a project once any
seat within it needs replacing, short of a genuine future full-pair
`AdvanceGeneration` through the original, untouched path. This is a real,
named consequence, not a side effect glossed over: **a project's `Generation`
counter becomes pair-wide identity only; per-seat freshness moves entirely
into the new ledger.** The survivor's old-reader-computed console id is not
merely "usually unaffected" - the two files that formula depends on
(`<id>.json`, `<id>-generations/`) are physically unwritten, forever, for as
long as this scheme is used instead of a full rotation.

`ProjectStore.Plan(id)`'s *new-code* behavior would layer the seat-
replacement ledger's effective state on top of the OLD-COMPATIBLE base -
computed by `latestProjectGeneration` left **completely unchanged** from
`273dd90` (not merely "unchanged in the parts I use" - byte-identical,
so there is exactly one code path computing the base state and it is
provably the same one `35b7d99f` runs). Two sub-shapes are open rather than
picked here, on purpose - this is the fork Master should rule on, not me:

- **(a)** keep decorating `ProjectPlan.Seats[i]` with a `json:"-"`-tagged
  field sourced from the new ledger (same mechanism as `IdentityGeneration`,
  just fed from a different, compatible source this time); or
- **(b)** stop trying to fold a replacement back into `ProjectPlan` at all,
  and expose it as a separate accessor (e.g. `ProjectStore.EffectiveSeat(id,
  seat) (ConsoleSpec ref, error)`) that `Provision` and the CLI consult
  explicitly, leaving `ProjectPlan` itself as a pure, old-shape-only
  artifact for every consumer that doesn't specifically ask about
  replacement state.

(a) is less invasive to existing callers; (b) is more honest about the
representation no longer being one unified plan. I have not built either -
this is exactly what "design first" means here.

## 4 — Why enumeration genuinely never reaches it (proof, not assertion)

`ProjectStore.IDs()` (`project.go`): `for _, entry := range entries { if
strings.HasSuffix(entry.Name(), ".json") { ids = append(...) } }` over
`os.ReadDir(project-plans/)`. A subdirectory name
(`<id>-seat-replacements`) does not end in `.json` - it is excluded by a
string-suffix test that has nothing to do with what the directory contains,
so this is not "hidden by convention," it structurally cannot match.

`ConsoleProject` (`project_relay.go:10-26`) calls `s.Plan(id)` for every id
`IDs()` returns. `s.Plan` (`project.go`) constructs exactly one path,
`filepath.Join(s.Root, "project-plans", id+".json")`, then calls
`s.latestProjectGeneration`, which constructs exactly one path,
`filepath.Join(s.Root, "project-plans", base.ID+"-generations")`. These are
the **only two path constructions** in the entire read path old or new code
exercises to resolve a project's state. Neither is, or can by simple
substitution become, `project-plans/<id>-seat-replacements/` - the string is
different, not merely differently interpreted. An old binary does not skip
this directory through any awareness of it; it never forms the string in the
first place, which is the stronger claim Master asked for over "probably
fine."

## 5 — Named blind spots, carried forward rather than silently closed

1. **Other old tool paths.** This stream has audited `ConsoleProject` and
   `projectConsoleID`/`latestProjectGeneration` in full. It has NOT audited
   every consumer of `ProjectStore.Plan()`'s return value in `internal/
   service/` and `cmd/zeo/*.go` for a hidden assumption (e.g. that both
   seats' console ids always share one Generation-derived shape). Before
   implementation, that audit is owed - named as restaufwand, not assumed
   clean because s4's proof happens to cover the two paths already found.
2. **The new ledger's own concurrency and lifecycle semantics.** s3 sketches
   a lock (a sibling `replace.lock`, same flock pattern as `generation.lock`)
   and an append-only sequence, but has not re-derived the refusal matrix
   (target retired, survivor alive/settled/clean, race/retry refused)
   against the NEW file layout the way `0efec35`'s tests did against the old
   one. Every one of those preconditions is a property of the
   `terminal-activation` launches store and live `processidentity.Verify`
   calls, not of the ledger's location, so they should carry over unchanged
   in substance - but "should" is exactly the word that produced this whole
   correction, so it is named as unverified rather than assumed.

## 6 — The proofs, restated as the eventual falsifier, not built this round

Per instruction: no `go test`, no host runtime mutation, no lineage record
written to any live store, no implementation this round. Once a design is
ruled on:
- **Proof 1** (a real `35b7d99f` binary parsing state this design produces)
  becomes close to structurally trivial for the SURVIVING seat specifically -
  `<id>.json`/`<id>-generations/` are byte-for-byte what they always were -
  but "close to structurally trivial" is precisely the overclaim this
  correction exists to prevent, so it still needs the actual old binary run
  against actual output, not asserted from the design alone.
- **Proof 2** (an unrelated project resolving while the replaced project
  sorts first) now tests something narrower and more honest: that
  `ConsoleProject`'s enumeration of the replaced project's `<id>.json` +
  `<id>-generations/` finds nothing different from an untouched project at
  all, for any reader, old or new - which is what s4 argues from code, and
  what only a real fixture run can confirm.

## 7 — restaufwand (design-stage; supersedes SOW-02 s6 only where this rev changes the plan)

SOW-02's items 4-7 stand (Master's s0 identity finding, the build-VCS-stamp
finding, and the two proofs' eventual host/binary requirements - now aimed at
whichever design is ruled on). Added by this rev:

1. **A ruling on s3's fork**: sub-shape (a) decorate `ProjectPlan.Seats`
   from the new ledger, or (b) a separate accessor outside `ProjectPlan`
   entirely. Not decided here on purpose.
2. **A ruling on whether the sibling-ledger design (s3) is accepted at all**,
   given it is Principal's named-but-not-pre-approved candidate - or whether
   a different design this stream has not found is preferred.
3. Once ruled, the blind-spot audit (s5.1) before any implementation lands,
   not after.
4. Once ruled and implemented, the re-derived refusal-matrix tests (s5.2)
   against the new file layout - a fresh version of `0efec35`'s test suite,
   not a reuse of it, since the write path changes shape.
5. Proofs 1 and 2 (s6), built as executable artifacts for Principal's
   isolated worker once there is a design to falsify.
