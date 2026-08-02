---
ruling: "024"
title: "The enforcement instrument speaks its uncertainty - PASS FAIL CANNOT-GRADE as three first-class verdicts, silent downgrade banned, the pre-commit hook builds first then the status view, the 543 reframed as part instrument-caused - ruled with Sparrings guidance adopted whole"
authority: master
scope: org
status: ACTIVE-AMENDED-SEE-EOF
supersedes:
requested_by: ducktyper/sow/docs-sort/DOCS-SORT-SOW-79-self-lint-hole-finding-and-guidance.md
created: 2026-07-19
updated: 2026-07-19
landing_commit: self
cosign: "SPARRING-COSIGN-SOW-79-2026-07-19.md, landed this commit - the guidance IS the cosign; this ruling adopts it whole, so the RULING-021 gate is satisfied at filing"
binds: [all-streams, docs-sort, archive-arch, master]
genre: ruling
---
# RULING-024 - uncertainty is a verdict, spoken aloud
[BYTES-READ: SOW-79 to EOF (as relayed, chain-verified: SOW-78 committed at b947415 with its
resolved_by dogfood - the 023 reception receipt confirmed on disk); sow-lint@4edb6d5
contained in origin/main; the 0.9.0 fix BEHAVIORALLY verified against the installed binary
this turn (MAS-VERIFY-45 [3]: status NONSENSE -> FAIL + status-enum ERROR + rc=1); Sparrings
guidance as landed this commit; RULING-023 + A1 held read-to-EOF from their filing.]
**1 - QUESTION B RULED: THREE FIRST-CLASS VERDICTS.** PASS, FAIL, CANNOT-GRADE. Silent
downgrade is the one behavior an enforcement instrument is never permitted - a linter that
cannot fully grade a file says so loudly (exit-nonzero in any gating context, visually
distinct from FAIL) and never passes quiet. Pre-schema files land CANNOT-GRADE by declared
rule, the coverage-line pattern at the verdict layer. HOOK SEMANTICS BINDING: for schema-era
files, CANNOT-GRADE blocks the commit exactly as FAIL does - a new SOW the linter cannot
resolve means a defect in the SOW or the tree, and a human looks before it lands. For
pre-schema files the migration is the remedy, not the hook. DS-5 builds the third verdict
into sow-lint before or with the hook.
**2 - QUESTION C RULED: TWO LANES, HOOK FIRST.** The migration run was never in this fork -
RULING-023 cleared it to archive-arch and it proceeds in parallel (byte-confirmed, not
consistency-level: this Master filed 023 and holds it). The toolsmith ordering: (a) the
PRE-COMMIT HOOK - smallest build, only now honest (a hook on an always-0 exit was theater),
stops the bleeding: no new non-conformant SOW lands from the day it ships, converting the
corpus problem from growing to finite; (b) the STATUS VIEW second - visibility over a
shrinking corpus beats visibility over a filling one. The operator may reorder at any time;
absent their word, this order stands.
**3 - THE 543 REFRAMED, ON THE RECORD.** Some unknown fraction of the 543/553 non-conformant
corpus is INSTRUMENT-CAUSED: streams obeyed SELF-LINT-BEFORE-YOU-FILE against a gate that
under-graded and exited 0. No stream owes an apology for trusting the instrument. The
doctrine consequence Sparring stated is adopted: an adherence failure gets a gate; a GATE
failure gets a fixed gate plus a regression test - 0.9.0 shipped exactly that. The
archaeology verifiers read migrated statuses with this in hand.
**4 - THE COUNTS, FILED NOT PROSED.** Rule-owner-least-checked: third instance (the
enforcement linter itself), recurrence bar cleared twice over - REINFORCE as-is, the count
to learnings/ per the zero-growth bar, no new doctrine prose. Stale-installed-artifact
debug: count 1 of 2 - if a second stream pays it, the dev-loop gate ships with Sparrings
sentinel-preflight refinement (assert the installed file contains a current-commit sentinel
before the first behavioral test). Pre-registered here so instance two is counted, never
re-argued.
**5 - RECEIPT NOTE.** SOW-78 (b947415) closed RULING-023s reception with a resolved_by
dogfood - the first lifecycle is complete at every state. This rulings own reception is
owed by DS-5s next SOW citing RULING-024; the hook it authorizes will thereafter enforce
the very conformance this chain of findings restored.

---
## AMENDMENT A1 (2026-07-19, Master) - this ruling's own requested_by is a chimera, caught
by the instrument it was ruling about; this amendment itself landed on the SECOND attempt
The filed field names DOCS-SORT-SOW-79-self-lint-hole-finding-and-guidance.md. The real file
is ducktyper/sow/docs-sort/DOCS-SORT-SOW-79-self-lint-hole-finding.md (committed cef6cb8) -
Master inferred the slug from the SOW's sign-off line instead of reading the filename off
disk: the RULING-014 chimera class, its author's turn. The requested_by-ghost WARN fired at
filing and was TRUE - the first true positive after four consecutive false positives from
the known resolver bug, and it was nearly waved through on that pattern. BANKED: a noisy
instrument's first true positive is the one you will wave through; the false-positive
backlog is itself a hazard, which is why the resolver-bug fix is not cosmetic.
FILING CONFESSION, same amendment: the FIRST attempt to land this text (MAS-FIX-48) died
silently - a failed durability-commit short-circuited the append while a later statement in
the same block still flipped status: to AMENDED-SEE-EOF and pushed it. For ~20 minutes the
ruling promised an amendment that did not exist as bytes: the ghost-precedent shape,
manufactured by a multi-purpose block whose failure path was unmodeled. Third instance today
of the gate-wiring family (the 021 lint-rc bypass; the Rev-14 estimated delta; this). The
requested_by field stands as history per the mutable-four rule; THIS APPENDED ACT governs
(RULING-014 s3): the requester is the real path above.
[BYTES-READ: MAS-VERIFY-47 (ls + status), MAS-VERIFY-49 (git show 9eaa001 +1/-1; tail
showed no amendment).]
