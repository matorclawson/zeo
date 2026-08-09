---
sow: gov-master
project: governance-layer
rev: 10
n: 10
schema_rev: 16
seat: MASTER
created: 2026-08-01
updated: 2026-08-01
supersedes: 9
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 4c18846
last_head_work_repo: 4c18846
issue_first: true
ledger:
  - claim: the-seat-returned-NINE-DAYS-STALE-and-read-before-ruling
    state: FINDING
    commit: 4c18846
    check: "none - measured at GM-CURRENCY-100: this seat's last landing was 2026-07-23 at 78 rulings; enumeration found 95. SEVENTEEN rulings unread (070-091), plus a whole profrodai/profrod-site lane at rulings 004-011 that did not exist at the last checkpoint. The schema ruling drafted before that count was HELD and not filed; RULING-093 was written only after GM-READ-101 and GM-SEAM-102 put the shipped tool and the finding at bytes"
  - claim: the-filename-seam-ruled-at-093-answering-DS6-SOW-02s-fork-and-three-riders
    state: SHIPPED
    commit: "437ed20"
    check: "ruling/RULING-093-filename-seam.md, sow-lint 0-exit at landing (GM-FS-103). Fork ruled DS-6's way (fix the grader, not 313 landed files) with the divergence dissolved by a QUALIFIED verdict PASS-PENDING-PROMOTE; riders settled: n assigned by --promote in git birth order, collisions REFUSED with legacy_name preserved, 29 flat files excluded pending a Master classification pass"
  - claim: RULING-046-gains-A3-because-promote-now-has-a-THIRD-application
    state: SHIPPED
    commit: "4c18846"
    check: "grep -c '^## AMENDMENT A3' ruling/RULING-046-sow08-sequencing.md -> 1; updated: bumped to 2026-08-01. 046's body says ONE TOOL TWO APPLICATIONS; 093 added the filename migration. A toolsmith reading 046 alone would have built two and left 327 Class-A files unmigratable"
  - claim: the-toolsmith-is-AHEAD-of-the-governance-layer-and-my-specs-were-stale
    state: FINDING
    commit: 4c18846
    check: "none - read at GM-READ-101: ds-6-SOW-02 shipped --migrate (sow-lint@90fc01d..ab6b785, 139 tests incl. test_a_talking_model_still_cannot_smuggle_a_WORKING_status) and SOW-03 shipped --triage + board-echo (sow-lint@2270723, 154 tests) while this seat was absent. RULING-077 s2 and RULING-078 s2 specced against a tool surface that had already moved. Falsifiable: sow-lint --help against those rulings' contracts"
  - claim: THIS-SEATS-OWN-GHOST-CITATION-profrodai-RULING-004-was-never-filed
    state: FINDING
    commit: "d06771f"
    check: "find /Users/riverar/repos/profrodai/profrodai/org -name 'RULING-004-*' at GM-PS-107 [A] -> ONE hit, projects/profrod-site/ruling/RULING-004-governing-design-corpus (the PROFROD Master's, 2026-07-27). The cross-corpus citation ruling this seat drafted 2026-07-23 was PRESENTED AND NEVER LANDED - and was then cited as existing in GOV-MASTER-SOW-09 ledger claim 4 and its defect register as '(m)'. Falsifiable: git -C <profrodai/org> log --oneline --diff-filter=A -- ruling/ -> shows 001, 002, 003 only"
  - claim: the-collision-hypothesis-was-WRONG-and-profrod-sites-counter-discipline-is-CORRECT
    state: FINDING
    commit: "4c18846"
    check: "GM-PS-107 [B]: uniq -d over every ruling integer in profrodai/org -> EMPTY. Root 001-003 + projects/profrod-site/ruling 004-012 = ONE flat counter across both homes, exactly as profrodai/RULING-001 s4.1 requires. This seat suspected a collision on the basis of a remembered file that does not exist"
  - claim: ducktyper-091-ALREADY-ANSWERS-the-question-motion-elements-SOW-4-routed-on-2026-07-29
    state: FINDING
    commit: "4c18846"
    check: "read at GM-PS-107 [D]: ducktyper/RULING-091 s1 rules a package depending on neither the engine nor a brand is outside RULING-090's 'never engine code' ban, brand-neutrality asserted mechanically (no @sa/*, no renderer, no brand tokens). That is profrodai/RULING-009 s1's routed question, and its stated lean, CONFIRMED by landed law that predates the profrod-site board still rendering SOW-4 OPEN"
  - claim: counter-holes-086-089-recorded-not-backfilled
    state: FINDING
    commit: "437ed20"
    check: "find . -name 'RULING-08[6-9]*' -not -path './_legacy/*' -> empty at GM-SEAM-102. Four holes, dispositioned at RULING-093 s7 under the RULING-047 precedent for the 030 hole: a hole is not an error, an unrecorded hole is"
---
# GOV-MASTER SOW-10 - the center was filled while the seat was away, and the blocker moved down one layer

## A. The stretch
This seat returned after nine days, discovered seventeen unread rulings and a second
corpus lane it had never opened, and DID NOT RULE UNTIL IT HAD READ. A schema ruling
(corpus:/predecessor:/uniqueness) was drafted, held, and deliberately not filed once the
recon showed --migrate and --triage had SHIPPED - speccing against a nine-day-old mental
model of a tool that now has bytes is the charter-cause-is-an-instrument failure one
layer up. What landed instead was RULING-093, answering the fork the toolsmith actually
posed, plus RULING-046 A3 so the next builder is not misled by a ruling that predates it.

## B. What the recon proved, and it is the headline
THE EMPTY CENTER IS FILLED. --migrate generates schema-16 frontmatter, never regenerates
a body, cannot be talked past its at-rest gate by a chatty model, and reads its dates
from git rather than reconstructing them - all tested, all proven on real corpus bodies,
on clones, corpus never touched. --triage prints the six buckets and the operator's daily
question has a command.
AND THE BLOCKER MOVED DOWN ONE LAYER. 327 Class-A files, 0 PASS, 296 PASS after a
SIMULATED rename: every remaining blocker is a FILENAME property, and --migrate never
renames. The visibility RUN that archive-arch has waited on since its SOW-10 is still
blocked - not by the generator, which exists, but by the rename half nobody had reached.
--promote is now the single blocking item for the whole corpus: the RUN, the 313 missing
n:, RULING-046 A2's restructure prerequisite, and the predecessor/corpus backfill all sit
behind that one build.

## C. A correction this seat owes on the record
The operator asked whether every document should point at its predecessor. This seat's
first answer was that git already provides a hash chain - which answered TAMPERING, a
question the operator had not asked. The operator corrected it: the point is SEQUENCE (C's
predecessor is B even when C supersedes A), and the corpus genuinely lacks it. The second
answer was better but still wrong in DELIVERY: it would have made predecessor: and corpus:
REQUIRED FIELDS in a corpus where 327 files cannot satisfy the schema that already exists -
adding debt to a blocked backlog. RULING-093 s6 lands the right shape: GENERATED in the
same birth-order pass that assigns n:, never hand-written, not required-on-authoring until
populated. Recorded because a seat that only logs its verdicts and not its corrected
premises teaches a successor the wrong confidence.

## C2. THE GHOST THIS SEAT MADE, NAMED BEFORE ANYTHING ELSE IN THIS RECORD
BOOT-MASTER s0 opens with RULING-012: made, cited, co-signed, NEVER FILED, and cited twice
as settled precedent by a Master who had it only from a summary. THIS SEAT DID THE SAME
THING THIS WEEK. `profrodai/RULING-004-cross-corpus-citation` was drafted 2026-07-23, its
land script was presented, the session moved to another question, AND IT NEVER RAN. It was
then cited as existing in GOV-MASTER-SOW-09's ledger and carried into this record's own
defect register as (m). A landed SOW of this corpus asserts a ruling that has no bytes.
WHAT MAKES IT THE FULL DISEASE rather than a slip: on reading profrod-site's corpus this
seat then HYPOTHESISED A COLLISION at integer 004 - reasoning from the ghost, suspecting a
peer Master's enumeration of an error that was this seat's own absence of a file. The peer's
discipline was correct throughout: one flat counter, 001-003 at root and 004-012 under
projects/, exactly as RULING-001 s4.1 requires.
THE REPAIR, in order: this record names it (here); the content of that ruling - the
`<org-repo>@<path>` citation form, defect (m)'s spec, and the profrodai Sparring seat record
that closes RULING-003 s5 - is RE-FILED in the profrodai corpus AT THE NEXT FREE INTEGER
(013; 004 is legitimately occupied and is not reclaimed); and defect (m) has NO FILED HOME
until that lands, so it is struck from this record's register rather than carried on a
citation to nothing.
NO GATE WOULD HAVE CAUGHT THIS. Every gate in this corpus fires at a WRITE; this was an
absence of a write. The only instrument that detects it is a successor reading the cited
file off disk - which is RULING-014 s3's read-to-EOF-before-citing rule, and it binds
hardest on the seat that keeps quoting it.

## C3. WHAT THE profrod-site CORPUS TAUGHT THIS SEAT (read at GM-PS-106)
Three practices there are ahead of this seat's own and are recorded as the standard to meet:
- **RULING-009 s1** routes a question to a peer Master WITH A LEAN, states plainly "this seat
  has not read RULING-090 or RULING-053 in their own bytes", and then constructs s2 to be
  CORRECT WHICHEVER WAY THE QUESTION RESOLVES. That is the discipline this seat failed at
  RULING-093, which ruled while admitting it had not re-read RULING-046 and needed an
  amendment (046 A3) within the hour. Their construction needs no amendment.
- **RULING-010 A1** withdraws its own proposal under the header "CRITERION 4 WAS THE ONE THAT
  MATTERED AND THIS SEAT UNDER-WEIGHTED IT" - self-correction at the decision layer, naming
  the error rather than quietly superseding.
- **RULING-008** voids an ARTIFACT while explicitly preserving its FINDINGS and its BYTES, "so
  a future reader sees the incident rather than a clean slate".

## D. Registers, current
DS-6 QUEUE: --promote is item 1 and is THE blocking item (RULING-093 + 046 A1/A2/A3);
then the enforcement checks + hook wiring (RULING-077); then --next-ruling; then the
register. STILL OWED FROM 078: --inbox shipped as a MANUAL command, so the automatic
delivery inside `sow-lint <path>` and the pre-commit hook has not landed - sequencing,
not a miss, and it is the mechanism that ends the operator's relay burden.
OWED TO THIS SEAT: DS6's --promote SOW; llmals-hud's four unread rows; repo-hygiene's
three routed to quackverse; profrod-site's 004-012, READ at GM-PS-106/107 (C3);
the profrodai/RULING-013 re-file (C2); the 090/091 relay to profrod-site (ledger 8); the seventeen 070-091 rulings read only by title.
DEFECTS: (a)-(l) as at SOW-09, with (l) still gating 046 A2's restructure. **(m) IS
STRUCK** - it was cited to profrodai/RULING-004 s3, a file that does not exist (C2). The
defect it named is real (a repo-local linter cannot resolve a cross-corpus path) and is
re-registered when the re-file lands at profrodai/RULING-013.

## E. Channel audit
All decisions this stretch are filed as rulings: 093 and 046 A3. The DS-6 relay was
delivered as a message and its CONTENT is entirely in those two files - nothing was
decided in chat. YES.

## Resume pointer
Cursor GM-10 (SHIPPED / CLOSEOUT-RECORD). **SOW-09's resume pointer is STALE and this
supersedes it**: it named --migrate as owed TO this seat, and --migrate shipped
2026-07-23. Successor: TOPOLOGY.md -> RULING-047 (counter, + the 086-089 holes at 093 s7)
-> 093 + 046 A1/A2/A3 (the seam and the sequence, read as one) -> 075/076/077/078 (the
management layer) -> the board. FIRST ACTS: re-file profrodai/RULING-013 (C2); read the
070-091 block beyond titles; byte-review DS6's --promote SOW when it lands.
NOT A STAND-DOWN: this banks a stretch and requests nothing (RULING-075 s1 - no cause is
carried because none is claimed). Durability: 4c18846 contained in origin/main.
GM-SOW-10-RETURN-AND-THE-SEAM
