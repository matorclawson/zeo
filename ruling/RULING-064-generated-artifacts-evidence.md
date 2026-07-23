---
ruling: "064"
title: "The editorial-recon merge-versus-evidence collision RULED - stash-then-merge with a regenerate fallback, approved because it violates NEITHER standing instruction, the org-scope doctrine that a GENERATED artifact is never itself evidence while its enumerated record is, RULING-010 A2 left wholly intact and its lane's Master flagged not overridden, and defect j's root cause recorded as the board keying rows on the sow field while files live in differently-named directories"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: ducktyper/sow/editorial-recon/EDITORIAL-RECON-SOW-01-findings-rev-v.md
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
cosign: "org-scope doctrine clause (s2) rides the Sparring bundle. The s1 disposition is an UNBLOCKING move for a stuck stream that discharges no foreign ruling - it is explicitly subject to the ducktyper Master's override in their own lane (s3)."
binds: [all-streams, master, editorial-recon]
genre: ruling
---
# RULING-064 - the dirt comes back; that is why the merge may proceed

[BYTES-READ: EDITORIAL-RECON SOW-01 rev-v section B as relayed at GM-TRIAGE-75 [F] -
the merge abort naming packages/assets/public/episodes/001-memory-architecture.actions.json,
the two colliding instructions (RULING-058 A3 bring-current-now; RULING-010 Amendment 2
clause (ii) the 18 stay uncleaned as R7 evidence), the three-move analysis and the
stream's stated lean with its reproducibility ground. NOT re-read here: RULING-010 A2
and RULING-058 A3 at their own bytes - s3 is scoped accordingly and overrides neither.]

## 1 - THE DISPOSITION: STASH, MERGE, RESTORE - and it violates nothing
The stream's lean is APPROVED, with the fallback that makes it safe stated as part of
the order:
(a) `git stash push` the drifted generated artifacts (by path, not -A);
(b) merge / bring current per RULING-058 A3;
(c) `git stash pop`. IF the pop conflicts or fails, DO NOT FIGHT IT: drop the stash and
run `make episode-compile` to re-dirty the artifacts. Either path ends with the working
tree dirty with the same 18 generated files.
THAT IS WHY NOTHING IS VIOLATED. RULING-010 A2's clause (ii) protects the artifacts'
PRESENCE as gate-round evidence; the end state of (a)-(c) is that presence, unchanged.
The dirt is not cleaned - it is set down for the duration of a merge and picked back up.
No DISCARD (the stream was right to refuse it), no COMMIT of foreign generated drift
(the stream was right that this would break its certified zero-unique state), and no
stash-loss risk that matters, because a lost stash is repaired by regeneration.
The stream reports the outcome in its next rev - including, if the pop failed, that it
regenerated: the record should show which path ran.

## 2 - THE DOCTRINE, org-scope, because this will recur
A GENERATED ARTIFACT IS NEVER ITSELF THE EVIDENCE; THE ENUMERATED RECORD OF IT IS, when
the artifact is reproducible on demand from a committed generator. rev-r enumerated all
eighteen by name and path and Amendment 2 adopted that enumeration - the fact is banked
twice over, and `make episode-compile` reproduces the bytes at will. So a protective
"leave it dirty" instruction over reproducible output constrains the RECORD, not the
working tree, and a stream may move such files through a stash/regenerate cycle without
seeking relief. Where an artifact is NOT reproducible (a hand-edit, a captured render,
a one-time API response), the opposite holds absolutely: those bytes ARE the evidence,
and they are never stashed, discarded, or regenerated - they are committed or escalated.
The distinction is reproducibility, and a stream states which case it is in when it
moves protected files.

## 3 - WHAT THIS DOES NOT DO (scope, stated because it would be easy to overreach)
RULING-010 Amendment 2 is a DUCKTYPER-lane act and is left WHOLLY INTACT - not
discharged, not amended, not narrowed. This ruling does not need it weakened, which is
the point: s1's move satisfies it. Nor does this touch RULING-058 A3. Both stand; the
stream obeys both by the sequence above. The ducktyper Master is FLAGGED for lane
awareness and may override this disposition inside their own lane - if they do, their
ruling governs and this section is the pointer to it. The stream's escalation shape is
COMMENDED: two standing instructions collided, and it stopped and filed rather than
picking a winner - exactly the s7 discipline, and the reason a clean answer exists.

## 4 - DEFECT (j) ROOT CAUSE, recorded from the same recon
The board keys stream rows on the `sow:` FRONTMATTER FIELD while files live in
directories named otherwise (stream `quackverse-track-A` at `quackverse/sow/track-a/`;
the `llmals-hud` rows resolve under `ducktyper/sow/llmals/`). That is why a Master
probing by stream id finds MISSING. Confirms RULING-063 s4's defect (j) and gives DS-6
its fix: --triage prints the resolved dir path, derived from where the graded files
actually are, never from the id. Also re-demonstrated in the same probe: lexical sort
returned Rev9 as a tail where the board reads 22 - RULING-063 s5.4's parsed-order rule,
biting the seat that wrote it.

## 5 - RECEPTION
editorial-recon: execute s1 and report which path ran; that rev is the receipt. DS-6:
s4 folds into item 2. ducktyper Master: s3's flag, no act owed unless they choose to
override. Sparring: s2 rides the bundle.

- GOVERNANCE Master, 2026-07-23
