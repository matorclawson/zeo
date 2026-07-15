# _validation - recurrence counts for rules ALREADY in CLAUDE.md

Ruled REINFORCE (SOW-57/58, RULING-004): recurrence VALIDATES these rules. Validation is
recorded here as COUNTS, never as longer prose - and the counts are tomorrow SHRINK evidence:
a heavily-validated rule is the safest to compress once mechanized (section 12).

Source: the 8-postmortem corpus (946 lines, 7 streams), SOW-56 analysis, 2026-07-14.

| rule (already in CLAUDE.md) | confirmed | streams |
| --- | --- | --- |
| instrument-vs-ground / prove-the-instrument-before-its-verdict (s6) | 5x | docs-sort-4, notation-reconcile, repo-hygiene, arch-sep-5, seam-2-conv2 |
| green-compile or clean-diff != behavior; run the real validator (s6/s14) | 5x | docs-sort-4, arch-sep-5, seam-2-conv2, seam-2-layer1, repo-hygiene |
| content-address git-facts; presence != content; ancestry not position (s15) | 4x | docs-sort-3, hud-recovery, notation-reconcile, seam-2-layer1 |
| decisions in SOWs never chat - CHANNEL-DISCIPLINE (s9, Rev 12) | 3x | docs-sort-3, hud-recovery, seam-2-conv2 |
| rc through a pipe lies (s2) | 3x | arch-sep-5, repo-hygiene, seam-2-conv2 |
| mutation safety: anchored, count-checked, idempotent, truncation-guarded (s4) | 3x | seam-2-conv2, seam-2-layer1, seam-2-delivery, repo-hygiene |
| checkpoint before you degrade; hand off at a verified boundary (s9) | 3x | arch-sep-5, repo-hygiene, seam-2-conv2 |
| circle of control: routed-to-you is not yours (s7) | 2x | seam-2-conv2, seam-2-layer1 |
| escalate-do-not-guess when a fix falsifies twice (s7) | 2x | repo-hygiene, arch-sep-5 |

## The CHANNEL-DISCIPLINE finding (why counts matter)
All 3 channel-discipline sightings read as I kept failing this and had to be corrected.
The rule is IN CLAUDE.md and still violated. RULING-004 standing principle: an adherence
failure gets a GATE or a FRICTION-FIX, never a re-statement. Hence the closeout self-audit
line and this diary friction-parity requirement. Scolding is not on the ladder.

## Worked example: the squash-merge false-absence (routed here, NOT into s15)
Two streams looked like duplicate work; a branch looked orphaned - same files as main, same
line counts, yet its commits were not on main even by patch-equivalence. Mechanism: the work
was SQUASH-merged (aaffb5cd, squashed from feat/ls-notation). A squash collapses N commits
into one NEW patch-id, so cherry, branch --contains, and merge-base --is-ancestor on the
ORIGINALS all report not-present. That not-present is the SQUASH SIGNATURE, not absence.
The verdict is a CONTENT diff: git diff origin/main <branch> -- <paths> was EMPTY - the
content was present the whole time. Commit-presence checks are context; the content diff
is the verdict. (notation-reconcile, harvested from a frozen postmortem.)

