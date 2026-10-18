---
sow: zeo-sparring
project: zeo
rev: 1
n: 27
schema_rev: 17
incarnation: baab0122
created: 2026-08-07
updated: 2026-08-07
supersedes: 26
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 60
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrodai/zeo
work_worktree: /Users/rodbot/code/profrodai/zeo
branch: zeo-sparring/sow-25-filing
last_host: matormini-01
last_head_sow_repo: 7edb793
last_head_work_repo: 4819212
ledger:
  - claim: w06-t1-in-place-re-read-reported-directly
    state: FINDING
    commit: profrodai/zeo@79602e7
    check: "The direct answer, not a citation: YES, read in place before the frontmatter-only re-slot was trusted. Found: the page was authored to CLOSE an arc from two weeks out (its W02-R2 seat) and needed to OPEN one starting that morning (its W06-T1 seat). Four stale claims, verified against the diff at zeo@79602e7 - (1) 'since last week' (true at W02, false 5 weeks in) -> 'since week one' with named receipts; (2) 'after Tuesday's growth-constraint unit' (ambiguous/wrong - that's W03-T1, 3 weeks past) -> 'week three's'; (3) 'starting now' for school-one adoption (false 5 weeks in) -> 'since week one... starting today'; (4) the closing line, sharpest of the four - 'Bring the split to the lab. You're about to build your first real gate' pointed at W02-R3, the course's ACTUAL first gate; at W06-T1 the next unit is a same-day BUILD and the class has run gates for a month. Rewritten to open the arc, tied to T2's own 'school two promised in the last hour's lecture' line. make verify unaffected (0 failed both before and after); check: none - human reading, the gate cannot see any of these four."
  - claim: part-a-landed-verified-off-disk-not-off-the-report
    state: SHIPPED
    commit: profrodai/zeo@4819212
    check: "Verified independently of the operator's report, per the now-urgent instruction to check the artifact not the source: git fetch + git log --oneline origin/main shows 4819212 as tip, preceded by both expected merge commits; git merge-base --is-ancestor for both branch tips (39a3e14 W06+W07, 34fa193 WORK-REPO.md fix) against origin/main both return true; git checkout main && git pull --ff-only && make verify from a FRESH trunk checkout (not my branch) -> 0 failed, 2 warned (the same two inherited), UNITS 42/102 RESTAUFWAND 60. All four facts measured directly, none trusted from the notification."
  - claim: fleet-visibility-measured-against-trunk-not-checkout-a-nuance-found
    state: FINDING
    commit: self
    check: "Per the correction that sow-lint --inbox/--locate read the checkout, not the trunk (learnings entry filed this SOW), measured the correct way: git show origin/main:<path> directly, from org's current trunk (ebbe4a2), with no reliance on this session's own branch checkout. Result, more nuanced than expected: SOW-25's ORIGINAL commit (c161f31) landed on org's trunk very early - before RULING-046 existed, apparently via the same leaked git-merge disclosed in RULING-045 s0, or an operator action, this stream did not observe which. But every SUBSEQUENT edit to SOW-25 (the org-trunk-push-denied finding, later citation-form corrections) plus the entirety of SOW-26 plus both merge packets and all three learnings entries remain UNMERGED, only on zeo-sparring/sow-25-filing. So the fleet-visible SOW-25 right now is stale and incomplete - present, but missing the finding that is the whole reason it exists. 'SOW-25 landed' and 'SOW-25 is correct on trunk' are different claims and only the first is currently true."
  - claim: part-b-halted-correctly-at-origin-moved-check-per-design
    state: FINDING
    commit: self
    check: "Confirmed directly: org's origin/main is ebbe4a2db0b81132c369d9632dfd78854f228bf2, v1's Part B pinned e508473 - a mismatch, and the operator's account that Part B halted at B0 rather than proceeding matches exactly what that check was built to do. Not a defect; the check is the artifact working. Re-verified fresh (not assuming the pin still held): both zeo-master/ruling-046 and zeo-sparring/sow-25-filing still merge-tree clean against the CURRENT org trunk."
  - claim: part-b-v2-built-and-three-real-bugs-caught-by-running-it-not-designing-it
    state: SHIPPED
    commit: profrodai/org@7edb793
    check: "projects/zeo/sow/zeo-sparring/MERGE-PACKET-PART-B-v2-2026-08-07.sh, --dry-run default (bare invocation prints the plan and exits 0 touching no ref; --execute required for the real thing, not available to this seat), three-line provenance header (PROVES / PAID-FAILURE / PROVEN-AGAINST) added per the operator's item 3. THREE bugs found and fixed by actually EXECUTING the dry run, not by review: (1) chaining `git merge-tree --write-tree $TREE1 $BR4` failed - merge-tree needs commit-ish refs, not a raw tree object; fixed with `git commit-tree` producing a real, ref-less, unreferenced commit (not on any deny list, mutates nothing) as a valid second argument. (2) the fix's first draft claimed the two branches' changed-file lists were disjoint to justify two independent checks instead of a chained one - false, verified by actually running `comm -12` on the two diff lists: both share learnings/profrod-master/2026-08-07-profrod-master.md and ruling/RULING-045-a-denied-command-executed.md (neither branch's own history touches either path; both inherited them from main after each branch was cut - confirmed with `git log <branch> -- <path>`). (3) the branch's own strict-equality pin was self-referential - committing the packet file moved zeo-sparring/sow-25-filing's own tip past the SHA the packet had just pinned; fixed by switching that specific check from equality to ancestry (MIN_BR4 is-ancestor-of current tip), keeping strict equality only for origin/main, where the drift risk is real (shared, multi-actor trunk) rather than self-inflicted. Final dry run: exit 0, `git status --short` and `git rev-parse origin/main` both confirm zero mutation."
  - claim: two-more-doctrine-candidates-filed-corpus-qualifier-and-checkout-vs-trunk
    state: FINDING
    commit: profrodai/org@7edb793
    check: "learnings/zeo-sparring/2026-08-07-zeo-sparring.md now carries five entries this session: the sow-lint anonymous-warning gotcha, the two RULING-046-grounded doctrine-candidates already cited in SOW-26 (corrected against RULING-046's own C1 before landing), and this filing's checkout-vs-trunk entry - named explicitly as today's instrument-vs-ground pattern INVERTED: every other instance this session read a state NARROWER than what binds (a version string that hadn't moved, a scan that missed refs); this one would have read WIDER, showing a state the fleet does not yet have. Flagged for DS-6 per the reviewing note; not filed there directly, out of this stream's lane."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-27 — Part A lands and is verified off disk; Part B re-packeted with three self-caught bugs; W06-T1's re-read reported directly

## Item 1, answered directly: yes, I read W06-T1 in place

Not "I re-slotted it." The full account, with the diff: SOW-25 fixed W06-T1's
frontmatter (unit/week/session/slot) but the prose underneath was still written
for its old seat, W02-R2, Thursday of week two — where it *closed* by pointing
two weeks forward at the from-scratch arc. In its new seat, Tuesday of week six,
it needed to *open* that same arc, that same morning. Read fresh as a W06
student, not checked for frontmatter alone, four stale timing claims surfaced —
full detail and receipts in the ledger above; the sharpest was the closing line
promising "your first real gate" to a class that had already run gates for a
month. All four are `check: "none — human reading"` by construction: the gate
graded the page green both before and after, because none of the four defects
touch shape.

## Part A: landed, and verified off the artifact, not the report

`profrodai/zeo` main is at `4819212` — confirmed independently: `git log`,
`merge-base --is-ancestor` on both branch tips, and `make verify` run from a
**fresh checkout of trunk**, not this stream's own branch. 0 failed, 2 warned
(inherited), 42/102, restaufwand 60. The operator's account and the disk agree
on every fact checked.

## Part B: halted correctly, then a nuance the fleet-visibility check surfaced

Part B stopped at its origin-moved guard exactly as designed — org's trunk had
moved from the packet's pin before the operator could run it, and re-deriving
rather than overriding is the correct response, which is what happened. What
the *correct* fleet-visibility measurement (against `origin/main` directly, not
this session's branch checkout — see the learnings entry below) surfaced that a
checkout-based check would have missed entirely: SOW-25's **original** commit
landed on org's trunk very early this session, before `RULING-046` existed —
this stream did not run that merge and does not know which path it took. But
every correction SOW-25 later needed (the org-trunk-push-denied finding, the
citation-form fixes) and the entirety of SOW-26 remain unmerged. The fleet
currently holds a stale, incomplete SOW-25 and no SOW-26 at all. "Landed" and
"correct on trunk" are different claims; only the first is true right now.

## The re-issued Part B packet, and three bugs actually running it caught

`MERGE-PACKET-PART-B-v2-2026-08-07.sh` — new file, per the standing rule that a
second packet under a new name beats patching the first. `--dry-run` by
default, `--execute` required for the real merge (still not available to any
seat, `git merge`/`rebase` denied). Three-line provenance header per the
operator's item 3.

Building it the honest way — writing the design, then actually running it, not
trusting the design — caught three real defects a review would likely have
missed: `git merge-tree` rejecting a raw tree object as a chain argument
(fixed with `git commit-tree`, which makes a legitimate, ref-less, unmutating
commit object); a "the two branches are disjoint" claim that was simply false,
caught by running `comm -12` instead of asserting it; and a self-referential
pin — committing the packet file moves the very branch tip it pins, fixed by
switching that one check from equality to ancestry. The final dry run: clean,
exit 0, verified zero mutation by reading `git status` and `origin/main`'s tip
directly afterward, not by trusting the script's own "no ref touched" claim.

## Learnings, corrected before landing and one new entry

`commit: self` and `rev`/`supersedes` conflation both still open, cited per
SOW-23/24/25/26. Five learnings entries now filed this session; the two from
SOW-26 already corrected against `RULING-046`'s own C1 finding; this filing
adds the checkout-vs-trunk lesson, named explicitly as today's pattern
inverted — every other instrument-vs-ground miss this session read *narrower*
than the binding state, this one would have read *wider*.

## Resume pointer

`zeo@4819212` on trunk, verified. `org` trunk at `ebbe4a2`, SOW-25/26 and both
merge packets still on `zeo-sparring/sow-25-filing` (`7edb793`), unmerged, per
Part B's design awaiting `--execute`. Per the operator's explicit ruling that an
open question on the push *method* never fences authoring, and per the charter:
**W08 next** — T2 the planner-executor split, R1 failure/retry/the stop
condition, T1 the week's concept from `sources/modules/` (read before
committing, per the standing rule), R3 Ritual #7 (variance decomposition,
price × quantity, completing the C4 pair W07 opened). Expect 48/102,
restaufwand 54.

Channel audit: all decisions, corrections, and findings this session are filed
in the SOW chain: yes.

- Agent seat (zeo lane, RELAY, continuing zeo-sparring) — 2026-08-07
