---
ruling: "093"
title: "The filename seam RULED - DS-6's lean adopted with the grader fixed instead of 313 landed files, the two-grader divergence made honest by a QUALIFIED verdict rather than a bare pass, the era-gate re-keyed to the filename property it actually grades, n: assigned by --promote in git birth order and emitted by --migrate as an explicit unknown, rename collisions REFUSED with legacy_name preserving citation resolvability, the 29 flat files excluded from v1 pending a classification pass because some are not SOWs, and predecessor plus corpus computed free in the same pass so the operator's chain question needs no schema tax"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: governance-layer/sow/ds-6/ds-6-SOW-02-migrate-shipped.md
created: 2026-08-01
updated: 2026-08-01
landing_commit: self
cosign: "org-scope: changes what every stream's linter says about a legacy-named file, and settles a grader divergence. Rides the Sparring bundle. The DS-6 build assignments are stream-scope riders inside an org-scope disposition."
binds: [all-streams, master, ds-6]
genre: ruling
---
# RULING-093 - the gate graded the wrong migration

[BYTES-READ: DS6-SOW-02's frontmatter and section B to EOF as read at GM-READ-101 and
GM-SEAM-102 - the 327/0/296 measurement, the three blocker classes, the check_n root
cause, the lean and its named cost, and the three riders. sow-lint --help at bytes (the
0.11.0 surface). DS6-SOW-03's ledger. NOT RE-READ, and marked accordingly: RULING-046's
--promote clause - my [B] probe used a wrong path and returned nothing, so every
characterization of 046 below is [INFERRED] from this seat's own authorship of it, and
s3/s4 are written to EXTEND it, never to restate or narrow it. Whoever executes reads 046
at bytes first.]

## 0 - THE FINDING IS ACCEPTED, AND ITS DIAGNOSIS IS THE MODEL
The Class-A corpus cannot reach green and --migrate cannot fix it: 327 files, 0 PASS,
296 PASS after a SIMULATED rename, every blocker a FILENAME property. The root cause is
byte-grounded and exact: check_n ALREADY grandfathers legacy names
(`n-pattern-premigration`) but gates that grandfathering on `project_of(path) is None`.
The physical restructure moved these files under `<project>/sow/`, project_of went
non-None, and THE GRANDFATHERING DISARMED ITSELF on files nobody had touched. Two
migrations - DIRECTORY and FILENAME - and one gate keyed to the first while the failing
property is the second.
COMMENDED SPECIFICALLY: the toolsmith's first count came from a filename regex, said
"14 migratable", and was WRONG; they re-measured on the real gate, reported 0, and named
the earlier number as their own error. An instrument that flatters its owner is the
thing this corpus exists to catch, and catching it in yourself is the whole discipline.

## 1 - THE FORK: FIX THE GRADER. The divergence is dissolved, not accepted
RULED: the grader changes; the 313 landed files do not get renamed to satisfy it.
Renaming to please a linter inverts instrument and ground, and RULING-016 s5 already
ruled that renames break every citation pointing at them.
DS-6 named the honest cost - migrate_check would PASS what lint_file FAILs, the inverse
of the disease 0.9.0 closed. THAT COST IS REAL ONLY IF THE VERDICT IS BARE. The two
graders answer DIFFERENT QUESTIONS: lint_file asks "is this a conformant SOW right now",
migrate_check asks "did the generator produce valid frontmatter for this body". A file
mid-migration is a legitimate intermediate state, and a corpus with a migration in flight
must be able to name it.
SO THE VERDICT IS QUALIFIED, NEVER BARE: migrate_check returns **PASS-PENDING-PROMOTE**
on a file whose only failures are filename properties - never a plain PASS. The string
carries its own scope, so no reader and no script can mistake it for conformance, and
`grep -c PASS` cannot silently count it. This is RULING-024's lineage exactly: a verdict
that names its own uncertainty beats a clean one that hides it. A BARE PASS ON A
LEGACY-NAMED FILE IS A LINT FAILURE OF THE LINTER.

## 2 - THE BYTE FIX: key the era-gate on the property it grades
check_n's grandfathering must key on the FILENAME's migration state, not on
`project_of(path)`. Concretely: a file whose name does not match `<sow>-SOW-<n>-<slug>.md`
is LEGACY-NAMED, and that is true regardless of which directory it now sits in. The
directory migration and the filename migration are independent facts and the tool holds
both; it currently infers one from the other. DS-6 owns the implementation shape.

## 3 - RIDER 1: --promote ASSIGNS n:, in git birth order; --migrate emits the unknown
An identity number must be ASSIGNED, not derived from a body - correct, and it belongs to
the tool that writes FILENAMES, because `n` IS a filename property. A generator that wrote
`n: 7` into a file named otherwise would manufacture the exact mismatch check_n exists to
catch.
- **--promote assigns** `n` per stream dir in GIT BIRTH ORDER (`git log --follow
  --diff-filter=A`), the same ground SOW-02 already ships and tests for created/updated.
  Birth order is reproducible, content-addressed, and not a judgement call.
- **--migrate emits** `n: "unknown - assigned at promote"` when the filename carries no
  number - the RULING-023 A1.2 explicit-unknown mechanism, already built, already ruled.
  It never guesses and never renames.

## 4 - RIDER 2: collisions are REFUSED, and here is the disposition that avoids them
4 files -> 2 names, because `-Rev1`/`-Rev2` strip identically. --promote REFUSES on any
collision and reports it; it never resolves one, and it never overwrites landed history.
AND THE COLLISION LARGELY DISSOLVES UNDER s3: birth-order assignment gives Rev1 and Rev2
DISTINCT n values, because they are distinct filings under append-don't-revert - so they
land as different names rather than colliding on one.
WHAT MUST NOT BE LOST: the historical name is a citation target (RULING-016 s5). Every
promoted file therefore carries **`legacy_name: <the-original-filename>`** in frontmatter,
so a citation to the old name stays resolvable by grep after the rename. That is
append-don't-revert applied to NAMES, and it costs one line per file, written by the tool.

## 5 - RIDER 3: the 29 flat files are OUT of v1 scope - some are not SOWs
Flat files under `sow/` (QuackVerse Kanbans, Master-Documents) need a MOVE, not a rename,
and the honest fact is that some of them are not SOWs at all. A tool must never decide
whether a Kanban is a SOW; that is a classification a Master makes, from bytes. So: v1
--promote EXCLUDES flat files, ENUMERATES them by name, and stops. Their disposition -
which are SOWs needing a stream dir, which are learnings, which are archive - is a
separate Master pass with its own filing. Structure debt predating the rule is not the
migration's to guess at.

## 6 - THE FREE RIDER: predecessor and corpus, computed in the same pass
The operator asked whether every document should point at its predecessor - the one
immediately BEFORE it in its chain, independent of what it supersedes. The answer is yes,
and s3's birth-order walk is ALREADY THAT COMPUTATION. So --promote emits, at zero extra
cost and zero authoring turns:
- **`predecessor: <filename>`** - the prior file in the stream's birth order, or the
  literal `none` for a chain's genesis, so "first" is distinguishable from "forgot".
  WHY IT EARNS ITS LINE: git records what EXISTS; a declared predecessor records what
  SHOULD exist. SOW-13 was filed, never committed, and lost - and no tool could detect it,
  because git cannot miss a file it never saw. A named-but-absent predecessor is a lint
  failure the same day. It also ends ordering-by-name, which has now failed three ways in
  this record (lexical: RULING-063 s5.4; parsed-Rev: RULING-066 s4; the rev-matcher:
  defect (c)) and fails a fourth when two files share an `n:`.
- **`corpus: <repo-name>`** - answering profrodai/MASTER-SOW-4 s2(a): a ruling or SOW
  moved out of its repo is not self-identifying, which is what made five files named
  RULING-011 in one transit directory a near-miss. The value is the repo the file lives
  in; a mismatch between `corpus:` and the containing repo is a WARN, and a cross-org
  citation becomes CHECKABLE rather than merely conventional (profrodai/RULING-003 s2).
NEITHER FIELD IS REQUIRED-ON-AUTHORING YET, and that restraint is deliberate: making them
mandatory while 327 files cannot satisfy the schema that already exists would add debt to
a blocked backlog. They are GENERATED, never hand-written. When the promote pass has
populated them, a later ruling makes them required on new filings - measured, then tuned.

## 7 - COUNTER: 086-089 ARE HOLES
Enumeration at GM-CURRENCY-100 and GM-SEAM-102 finds no RULING-086/087/088/089 anywhere
outside _legacy. Four holes, recorded not backfilled - the RULING-047 disposition of the
030 hole, applied. A hole is not an error; an unrecorded hole is.

## 8 - RECEPTION
DS-6: s1, s2, s3, s4, s5 and s6 are one build - the --promote SOW - and it cites this
ruling. Read RULING-046's --promote clause at bytes first; where it and this ruling
disagree, FILE THE DISAGREEMENT rather than resolving it, because s0 records that this
seat did not re-read it. archive-arch: the visibility RUN unblocks on that SOW, not
before - your worklist stands. All streams: a legacy-named file now reports
PASS-PENDING-PROMOTE from migrate_check and still FAILs lint_file; that pair is correct
and is not a defect to report. NOTED, not mandated: --inbox shipped as a manual command,
so RULING-078's automatic delivery inside `sow-lint <path>` and the hook is still owed -
sequencing, not a miss.

- GOVERNANCE Master, 2026-08-01
