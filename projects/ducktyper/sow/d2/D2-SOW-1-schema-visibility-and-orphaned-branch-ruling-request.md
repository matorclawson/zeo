---
sow: d2
rev: a
n: 1
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes:
status: HELD
lifecycle: ESCALATION
project: ducktyper
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/sovereignagents/ducktyper
branch: main
last_host: matormini-01.local
last_head_sow_repo: 17f744b
last_head_work_repo: 5bab88c4
issue_first: true
ledger:
  - claim: d2-postiz-watcher-chain-SOW-phase-d2b-watcher-Rev-1-through-Rev-8-md-is-a-performed-work-record-per-RULING-098-A1-RULING-209
    state: FINDING
    commit: self
    check: "RULING-098 A1's sharpened test (a body records work-state if it asserts something that ALREADY HAPPENED and a check could verify NOW) plus RULING-209 s1 (the body governs, not the document's purpose). Rev-3 through Rev-8 assert commits landed on a named branch with test counts, escalate a repo condition with byte-traced falsification chains, and carry ruled Master asks/answers. MIGRATE-class by the ruled test. Both org-band ruling files read to EOF."
  - claim: the-three-commits-Rev-8-cites-as-landed-and-HELD-for-merge-857ec556-bdccaba2-35f5b71b-DO-NOT-RESOLVE-in-the-work-repo
    state: FINDING
    commit: self
    check: "cd /Users/rodbot/code/sovereignagents/ducktyper && git cat-file -e 857ec556; git cat-file -e bdccaba2; git cat-file -e 35f5b71b -> all three FAIL (object not found), after a full 'git fetch origin --prune'. Rev-8's own record (s3) calls these 'gate-green, HELD for merge' and 'NOT yet merged' on feat/d2-watcher-voice as of 2026-07-09. The branch's history was rewritten under the same name before these commits ever reached origin."
  - claim: equivalent-content-under-DIFFERENT-hashes-DID-land-on-main-via-a-DIFFERENT-SOW-chain-projects-ducktyper-sow-d2-watcher-voice
    state: FINDING
    commit: 6786a1cc
    check: "cd /Users/rodbot/code/sovereignagents/ducktyper && git cat-file -e 6786a1cc -> resolves; git log -1 --format=%s 6786a1cc -> 'merge feat d2 watcher voice landing the postiz day folder publishing contracts five commits manifest validator idempotency gate atomic publish completeness contract plus the seat authored lint fixes per ruling 058 queue step 5 re run after the gate bounce'; git merge-base --is-ancestor 6786a1cc origin/main -> exit 0 (on trunk, dated 2026-07-23). git cat-file -e on the three constituent commits 0bb36f52 (manifest contract+validator, D2-B c1's content), 8d4a5d51 (idempotency+atomic publish, D2-B c2's content), 2f401cb7 (completeness, D2-B c3a's content) -> all resolve. packages/studio/src/postiz/{schema,validate,idempotency,completeness,index}.ts exist on disk in the work repo at HEAD. This is the SAME publishing-contract content Rev-3/Rev-4/Rev-5's c1/c2/c3a describe (manifest+brand+versioned schema, date-keyed idempotency+atomic rename, size/mtime settle-window completeness) under rewritten hashes from a rebase performed in a different worktree/session, per projects/ducktyper/sow/d2-watcher-voice/D2-WATCHER-VOICE-SOW-01 s A/B ('this stream's three publishing-contract commits pre-date the current SOW schema... There is no prior SOW chain for this stream and none is invented here') and its RULING-058 Amendment A3 rebase-not-merge record."
  - claim: the-remaining-D2-B-scope-chokidar-wrapper-c3b-and-PostizScheduler-port-stub-c4-was-NEVER-BUILT-by-either-chain
    state: FINDING
    commit: self
    check: "find /Users/rodbot/code/sovereignagents/ducktyper/packages/studio/src/postiz -type f -> schema.ts completeness.ts validate.ts idempotency.ts index.ts ONLY, no chokidar wrapper file, no scheduler/Scheduler file. d2-watcher-voice's own SOW-02 (CLOSEOUT, 2026-07-23) s F states this explicitly: 'The chokidar watcher wrapper and the PostizScheduler port + stub were designed in the pre-schema era and never built. They are not in scope for this seat... If the watcher is wanted, it is a new charter, not a resumption of this one.' D2's own Rev-8 (2026-07-09) planned c3b+c4 as the immediate next-session work and never resumed - no Rev-9 exists, 29 days idle against today 2026-08-07."
  - claim: the-two-chains-never-cross-reference-each-other-a-live-DARK-style-coordination-gap
    state: FINDING
    commit: self
    check: "SOW-phase-d2b-watcher-Rev-1..8.md never mention d2-watcher-voice or its commits. D2-WATCHER-VOICE-SOW-01/02 never mention SOW-phase-d2b-watcher or cite its c1/c2/c3a commit hashes as prior art, and SOW-01 s A affirmatively asserts 'there is no prior SOW chain for this stream' despite the content being verifiably the same three contracts under different hashes. Neither is wrong on its own bytes; neither chain could see the other because neither carried schema frontmatter with a sow: field a board could cross-index (RULING-098/RULING-209's DARK mechanism, corroborated by an instance outside archive-arch's own 106-file RUN)."
  - claim: d2-watcher-voice-SOW-02-s-E-reception-obligation-is-overdue-recorded-not-fixed-circle-of-control
    state: FINDING
    commit: self
    check: "D2-WATCHER-VOICE-SOW-02.md s E: 'When the step-5 merge lands, this stream's next filing cites RULING-058 and the merge commit... any future D2 session or Master may do it.' The merge (6786a1cc) is dated 2026-07-23 20:27:42 +0100; only SOW-01 and SOW-02 exist in that directory (both dated 2026-07-23), no SOW-03. 15 days between the merge and today's read with no reception filing found. This is that stream's obligation, not this SOW's scope (circle of control, CLAUDE.md §7) - recorded so Master can route it, not discharged here."
---

# D2-SOW-1 - schema visibility for the pre-schema D2-B chain, PLUS a ruling request: the branch it names is gone, its work landed elsewhere, and its remaining scope is unclaimed

## A. What this file is and is not
Additive only, per RULING-016 s5 / append-don't-revert / DS-6's eleven-of-nineteen
ghost-citation measurement: the eight `SOW-phase-d2b-watcher-Rev-1.md` through `Rev-8.md`
files are **not renamed, not edited.** `schema_rev: 17` on **this** new file is honest (I
authored it today, Rev 17 is current); RULING-212 forbids lifting that Rev onto the eight
originals, and this SOW does not touch them.

Unlike D1's sibling filing (`D1-SOW-1-schema-closeout-merge-verified.md`), **this is not a
clean CLOSEOUT.** D2's chain believes it is holding a live merge behind D1's clearance, on a
branch carrying three specific commits, with two remaining commits (c3b, c4) to build next
session. Every part of that belief is stale. I am escalating, not guessing at a disposition.

## B. What the D2-B chain (`sow/d2/`) actually says, read to EOF
Rev-1/2: recon (chokidar precedent, Postiz surface greenfield) + Master's seven-point ruling
(4.a-4.g: `@sa/studio` package, Node worker not n8n, manifest schema with `manifestVersion`,
completeness-by-settle-window, date-keyed idempotency, port-with-stub decomposition,
incremental crash-recovery markers). Rev-3/4: mid-build checkpoint, three commits landed on
`feat/d2-watcher-voice` - `857ec556` (c1, manifest contract+validator), `bdccaba2` (c2,
idempotency+atomic publish), `35f5b71b` (c3a, completeness) - 85 tests green, four asks to
Master. Rev-5/6: all four asks ruled (trigger shape confirmed with a write-stability rider,
merge cleared scoped-green, fonts-restore chartered, three residuals dispositioned
ACCEPT/QUEUE/QUEUE), merge plan detailed with the type-producer + projectService caveats D1
had already surfaced. **Rev-7: Master RULES the merge HELD** - D1 sequences first (isolates the
projectService lint condition on the smallest possible change before D2-B's larger one),
D2-B builds c3b+c4 on-branch while D1 merges, then rebases onto POST-D1 main as ONE
certified unit. Rev-8 (last word, 2026-07-09): status `ACTIVE`, confirms merge-readiness by
orientation (three commits ahead of main, tree clean, SEAM-2 coincident-not-ahead), records
the sows repo committed/pushed, and hands off: "MERGE HELD... build c3b/c4 on-branch NOW,
merge onto POST-D1 main on Master's clearance after D1 lands." **No Rev-9 exists.**

## C. What I verified in the work repo, independent of any chain's prose
`cd /Users/rodbot/code/sovereignagents/ducktyper` (tree clean at session start, untouched by
me - the SFX-VAULT thread constraint held throughout). `git fetch origin --prune` then:
- `git cat-file -e 857ec556` / `bdccaba2` / `35f5b71b` -> **all three FAIL.** The commits
  Rev-8 describes as "gate-green, HELD for merge" do not exist in the repository at all,
  fetched or local. `feat/d2-watcher-voice` is a real remote branch (`origin/feat/d2-watcher-voice`
  exists) but its current tip is `9a064d04` (an unrelated, much later commit) - the branch's
  history was rewritten under the same name after Rev-8 was filed.
- `git log --oneline --merges --all --grep` and a direct ancestor check turned up
  `6786a1cc` - **"merge feat d2 watcher voice landing the postiz day folder publishing
  contracts five commits manifest validator idempotency gate atomic publish completeness
  contract plus the seat authored lint fixes per ruling 058 queue step 5"** - dated
  2026-07-23, confirmed `git merge-base --is-ancestor 6786a1cc origin/main` (on trunk).
- Its three constituent content commits - `0bb36f52` (manifest contract+validator),
  `8d4a5d51` (idempotency+atomic publish), `2f401cb7` (completeness contract) - all resolve,
  are dated 2026-07-22/23, and match D2-B's c1/c2/c3a **byte-for-byte in described behavior**
  (versioned strict Zod schema with `manifestVersion`+`brand`; date-keyed idempotency
  refusing a re-drop with `fs.rename` atomicity and EXDEV surfaced loud; completeness by
  enumerated-file-presence + size/mtime settle-window). `packages/studio/src/postiz/`
  on disk today holds exactly `schema.ts`, `validate.ts`, `idempotency.ts`,
  `completeness.ts`, `index.ts` - the c1/c2/c3a set, nothing else. No chokidar wrapper file,
  no scheduler/port file anywhere in the work repo's history under that path.
- D1's own cited merge (`a7f1cb4d`) also resolves and is an ancestor of `origin/main`
  (verified for the sibling D1 filing) - so the sequencing Rev-7 ruled (D1 first) did in
  fact happen; it is D2-B's OWN merge that did not happen the way Rev-8 expected.

## D. The second chain: `sow/d2-watcher-voice/` (read in full, cited here as evidence only)
Two conformant, schema-bearing files: `SOW-01` (SHIPPED/DECISION-RECORD, 2026-07-23) and
`SOW-02` (CLOSEOUT/CLOSEOUT-RECORD, 2026-07-23). Its own account: **"This stream's three
publishing-contract commits pre-date the current SOW schema and were filed under an older
freeform convention in a different repo layout. There is no prior SOW chain for this stream
and none is invented here."** (SOW-01 §A). It fixed a RULING-058 queue-step-5 gate bounce (5
real lint defects, fixed by reading each site, not `--fix`), rebased the branch onto a
freshened trunk (`b64cbac0`) under RULING-058 Amendment A3's rebase carve-out, and reached
`make verify-full` green twice at full depth with **85 tests green including 33 postiz
tests at unchanged counts.** SOW-02 explicitly disclaims the chokidar wrapper and scheduler
port as out of scope ("if the watcher is wanted, it is a new charter, not a resumption of
this one") and closes CLOSEOUT, "READY-FOR-MERGE, queue step 5, Master's action."

**Both chains describe the same three contracts. Neither cites the other.** D2-B's chain
does not know its branch was picked up, rebased, and gate-fixed by a different seat.
`d2-watcher-voice`'s chain does not know a prior, fuller-scoped charter (`sow/d2/`) already
designed and partially built the same contracts under a Master-ruled seven-point spec, and
had two more commits (c3b watcher, c4 scheduler stub) planned against the SAME DoD
(drop-schedules, re-drop-refuses, crash-recovery resume) that `d2-watcher-voice` explicitly
declined to build. This is a live, out-of-band instance of exactly the DARK/cross-reference
gap RULING-098/RULING-209 exist to name - not hypothetical, not archive-arch's 106-file RUN,
found by simply reading two neighboring pre-schema chains to EOF.

## E. RULING-058/RULING-045 citations, verified present (not re-litigated)
`ruling/RULING-058-merge-session-opens.md` and `ruling/RULING-045-guide-sweep-relieved.md`
both exist on disk at `projects/ducktyper/ruling/`, confirming `d2-watcher-voice` SOW-01's
own finding (its ASK 2) that RULING-058 cites a non-existent "RULING-057" where it means
RULING-045. I did not re-litigate that ASK; it belongs to `d2-watcher-voice`'s own open
items (§D of this file, §G below) and RULING-058's own amendment trail, not to this SOW's
scope.

## F. RULING REQUESTED - the exact decision needed
This is a genuine fork, not a stream's to settle alone (CLAUDE.md §7 ESCALATE; §8 checkpoint
3). Three linked questions, one ruling:

1. **Is `sow/d2/`'s charter (the full D2-B watcher: contracts + chokidar trigger + Postiz
   scheduler port/stub, per the Rev-2 seven-point ruling and the Rev-6..8 DoD) now SPLIT** -
   contracts-portion SHIPPED (via `d2-watcher-voice`'s merge `6786a1cc`, a proxy execution
   under a different stream identity), remainder (c3b/c4) either (a) re-chartered as new work
   under `d2` or a fresh stream, citing this SOW and `6786a1cc` as its starting point, or (b)
   explicitly deprioritized/shelved by operator/Master decision, recorded here or in a
   successor ruling? **Or is a different disposition correct** - e.g. treating `d2-watcher-voice`
   as having fully absorbed and closed `d2`'s charter, with `sow/d2/` simply SUPERSEDED in
   full?
2. **Does `d2-watcher-voice` owe its overdue §E reception filing** (cite RULING-058 + merge
   commit `6786a1cc`, 15 days outstanding) as a precondition, or can this SOW's ledger entry
   stand as that receipt by proxy since the fact is now dual-recorded?
3. **Should the two chains be cross-linked going forward** (a `supersedes:`-style or
   `folds_into:`-style pointer between `sow/d2/` and `sow/d2-watcher-voice/`) so a future
   reader of either does not re-derive this collision, or is a board-level fix (an
   INSTRUMENT that cross-indexes SOWs by content/commit rather than by directory) the
   correct level to close this class of gap - which is DS-6's to scope, not a single
   stream's fix?

## G. Status and what is carried forward
`status: HELD` (RESTING, per §5's "a session pausing on an open request files HELD-on-ruling"
- not a WORKING status, so no `done_when:`/`restaufwand:` are required by RULING-202, and none
are asserted since the next act is entirely Master's ruling, not mine to schedule). Nothing in
this filing claims engineering was performed; every ledger entry is `state: FINDING`,
each with a runnable, already-run check, per RULING-098 s2's conformance line ("names, in the
migrating SOW, the body sentence that proved it a work-record") and CLAUDE.md §6a's
behavior-not-presence bar.

**What remains, explicitly:** (1) Master's ruling on §F; (2) IF re-chartered, the actual
build of c3b (chokidar trigger) + c4 (PostizScheduler port/stub) against the D1-C interface
contract (§5.a-f in every D2-B revision, still unresolved and still gating only the LIVE
scheduler, not the port boundary) - unclaimed by any current stream; (3) `d2-watcher-voice`'s
own open ASK1 (commit granularity) and ASK2 (dangling RULING-058/-057 citation) - not mine to
resolve, named for Master's routing only (circle of control).

## H. Places I had to guess (named, not hidden)
- **Whether `6786a1cc` is genuinely the SAME work as `d2/`'s c1/c2/c3a, or merely similar.**
  I did not diff file contents byte-for-byte across the two commit sets (the original
  857ec556/bdccaba2/35f5b71b objects are gone - unresolvable, so a direct diff is
  impossible by construction). The identification rests on: identical file paths
  (`packages/studio/src/postiz/{schema,validate,idempotency,completeness}.ts`), identical
  described schema shape and behavior across both chains' prose, identical test-count class
  (85 total / d2's tests + d2-watcher-voice's "85 tests green incl. 33 postiz" - the postiz
  subset count differs slightly in how each chain totals it, 16+7+10=33 in d2-watcher-voice's
  accounting matching d2's 16+7+10 across c1/c2/c3a), and d2-watcher-voice's own explicit
  self-description as inheriting "an older freeform convention in a different repo layout."
  I read this as very strong circumstantial identification, not a byte-proof - flagged as a
  finding, not asserted as certainty.
- **Whether Master's Rev-7 "D1-first" sequencing ruling was ever explicitly extended to
  license the d2-watcher-voice rebase-and-merge path**, or whether that path proceeded on a
  separate, undocumented decision (chat or otherwise) outside this SOW chain entirely. I did
  not find a ruling artifact bridging the two; RULING-058 (merge-session-opens) is the
  mechanism d2-watcher-voice cites, and RULING-058 itself may be that bridge, but I did not
  read RULING-058 to EOF in this session (out of the two-ruling scope I was given) and do not
  assert its content here - named as an open read for whoever takes §F.
