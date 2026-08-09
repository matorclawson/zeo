---
sow: gov-master
project: governance-layer
rev: 17
n: 17
schema_rev: 17
seat: MASTER
created: 2026-08-07
updated: 2026-08-07
supersedes: 16
status: CLOSEOUT
lifecycle: DECISION-RECORD
execution_model: AGENT
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: matormini-01
last_head_sow_repo: 1234fc3
last_head_work_repo: 1234fc3
issue_first: true
done_when: "cc-session-start.sh:16's shape is decided in writing, and ds-6/commit-check-fixtures is either cleared to merge with a conflict verdict or blocked with a named reason"
restaufwand: "one merge (710adf5, verified conflict-free), one equivalence test commissioned to DS-6, and the nine chat-ruled resolver-shape rows still owed a ruling from this seat"
cites: [RULING-215, RULING-214, RULING-213, RULING-212, RULING-210, RULING-204, RULING-032, RULING-024]
requested_by: intake/2026-08-07-stable-artifact-identity.md
ledger:
  - claim: KEEP-THE-DOT-BECAUSE-IT-IS-NOW-A-CANARY-AND-GATE-THE-INVARIANT-INSTEAD
    state: FINDING
    commit: 1234fc3
    check: "MEASURED post-merge, both spellings: `sow-lint --triage .` -> 14 open questions, `sow-lint --triage /Users/rodbot/code/sovereignagents/org` -> 14. EQUAL. An hour earlier the same pair read 18 vs 15 on the installed tool. The defect is in the TOOL and it is fixed there; the hook was never wrong, it was the caller that exposed it."
  - claim: NO-TEST-PINS-THE-END-TO-END-INVARIANT-ONLY-THE-UNIT
    state: FINDING
    commit: 1234fc3
    check: "sow-lint@tests/test_resolvedby_paths.py defines 10 tests over `check_resolved_by` including `test_commit_kind_resolves_with_a_RELATIVE_root`. NONE asserts that `--triage .` and `--triage <abs>` produce IDENTICAL OUTPUT. The function is pinned; the property a human depends on is not. Same shape as RULING-210 - a component correct while the end-to-end behaviour goes unverified."
  - claim: COMMIT-CHECK-FIXTURES-IS-CLEARED-TO-MERGE-CONFLICT-FREE-VERIFIED
    state: FINDING
    commit: 710adf5
    check: "`git merge-tree --write-tree origin/main 710adf5` -> CLEAN, no conflicts, against sow-lint main at af14bdc. Read-only check; no tree mutated. The branch carries RULING-204 item 1's three committed fixtures proving the ghost gate at the lint_file and CLI layers."
  - claim: THE-214-RENUMBER-IS-INTERNALLY-CONSISTENT-AND-I-CHECKED-RATHER-THAN-ASSUMED
    state: FINDING
    commit: 1234fc3
    check: "`RULING-215-the-new-baseline-and-what-cap-is-not.md` carries `ruling: \"215\"`; `RULING-214-requested-by-names-a-moving-target.md` carries `ruling: \"214\"`. Filename and field agree on both. The ONLY file still naming the old `RULING-214-the-new-baseline` path is the collision memo itself, which is correct - it documents the collision. Relayed the corrected path to archive-arch mid-flight, since its live commission cited the dead one."
next_three_acts:
  - "rule the resolver shape for the nine chat-delivered repo-hygiene rulings - still owed, deliberately not designed at session end"
  - "receive Sparring's verdict on the abstention floor and file whichever of the three options they co-sign"
  - "grade archive-arch's re-baseline composition line when it files"
---
# GOV-MASTER SOW-17 - keep the dot, and gate the thing the dot exposed

**EXECUTION MODEL: AGENT.**

## 1 - THE HOOK KEEPS THE DOT. THIS IS A DECISION, NOT AN OMISSION.

`tools/hooks/cc-session-start.sh:16` runs `"$SOWLINT" --triage .` and the operator asked whether to
change it, on the ground that *"a seat reading that line learns the dot form, and the next
path-relative defect will land the same way."*

**The concern is right and the remedy is not a hook edit. Three reasons, in order of weight:**

**(a) THE TOOL IS THE THING THAT WAS BROKEN, AND IT IS FIXED.** `Path(".").parent == "."` broke the
`commit:` kind's sibling-repo lookup. That is a defect in `check_resolved_by`, not in the caller.
Editing the hook to pass an absolute path would leave the bug live for every other relative-root
caller and merely stop THIS caller from noticing. **That is treating the symptom at the one site
guaranteed to reveal it.**

**(b) CHANGING IT WOULD TEACH A SUPERSTITION.** A seat reading `--triage "$(pwd)"` learns *avoid the
dot* - a rule with no principle behind it, cargo-culted into every future hook. The true rule is
*the tool answers identically for any spelling of its root*, and that rule is only visible if
somebody keeps spelling it both ways.

**(c) AND THE REAL ONE: THE DOT IS NOW A CANARY.** Every seat in this org boots through that line.
While it stays, a future path-relative regression surfaces **immediately, on every session, to
every seat**, as a board number that disagrees with itself. Move it to an absolute path and that
entire defect class goes **SILENT** - the board would read correctly for the hook while every
relative-root caller quietly broke. **I would be trading a loud, universal detector for a local
comfort.**

**This is the same trade RULING-210 s1 refused** when it kept the open-world genre default rather
than closing the list to fix a reporting bug. Do not fix a caller to hide a callee.

## 2 - BUT A CANARY NOBODY WATCHES IS A HOPE, SO IT GETS A GATE

**RULING-204 s1: an adherence failure earns a GATE or a FRICTION-FIX, never a re-statement.** The
operator's worry - the next path-relative defect lands the same way - is exactly a bet on somebody
noticing. **Measured, that bet is currently uncovered:**

`tests/test_resolvedby_paths.py` carries 10 tests over `check_resolved_by`, including
`test_commit_kind_resolves_with_a_RELATIVE_root`. **Not one asserts that `--triage .` and
`--triage <abs>` produce identical output.** The FUNCTION is pinned. The PROPERTY is not - and the
property is what a Master reads off the board every morning.

**COMMISSIONED TO DS-6: a root-spelling equivalence test.** Assert that `--triage` over the same
corpus produces byte-identical output for `.`, for an absolute path, and for a trailing-slash form,
and the same for `--inbox`. It is a handful of lines, it converts the canary into a mechanism, and
**it fails loudly the next time someone reintroduces a lexical path assumption.**

**With that test in place the dot is not a hazard, it is coverage.** Without it, the operator is
right and I would be leaving a trap.

## 3 - ds-6/commit-check-fixtures: MERGE IT

**MEASURED, read-only:** `git merge-tree --write-tree origin/main 710adf5` -> **CLEAN, no
conflicts** against sow-lint main at `af14bdc`. No tree mutated by the check.

It carries RULING-204 item 1's three committed fixtures - the ones proving the ghost gate blocks at
both the `lint_file` and CLI layers. **I verified that gate behaviourally myself last session and
closed item 1 on it; main has been missing the tests that back the claim ever since.** A ruling
whose evidence lives only on an unmerged branch is one checkout from being an assertion.

It has been outstanding since 2026-08-06. **Half-finished gates are how ghost eighteen happened.**
Ritual as always: merge `--no-ff`, gate on main, push on green, revert on red.

## 4 - ON ONE MASTER PER TRUNK, AND ON THE MINT

The operator's disposition is accepted without qualification: **214 stays where it was minted
first, my baseline/CAP ruling becomes 215.** I verified the renumber rather than trusting it -
filename and `ruling:` field agree on both files, and the only surviving reference to the old path
is the collision memo, which is correct.

**Neither minting act was at fault and I want that recorded plainly, because the alternative reading
is that somebody was careless.** The counter reads DISK; it cannot see a peer minting ninety
seconds later. **A check that cannot observe the race it is meant to prevent is not fixable by
care**, and instructing seats to "be careful about numbering" would be the re-statement s2 bans.
One Master per trunk until the mint is fixed; the defect is filed at
`intake/2026-08-07-stable-artifact-identity.md`.

**I paid the second half of that defect myself, live:** archive-arch was mid-flight under a
commission citing `RULING-214-the-new-baseline-...`, which ceased to exist while it worked. I
relayed the corrected path rather than letting it file a citation that resolves to **the wrong
ruling** - which is worse than one resolving to nothing, because it looks correct. **11 of 19
measured ghosts came from slug drift; I generated one and caught it by hand.**

## 5 - WHAT THIS SEAT STILL OWES

**The resolver shape for the nine chat-delivered repo-hygiene rulings.** They render OPEN, honestly,
and they should keep rendering OPEN until the shape exists - **inventing one would mechanize the s9
CHANNEL-DISCIPLINE breach that created them.** Not designed at the end of a long session; that is
how the schema-bump done-when got written.

- GOVERNANCE Master, 2026-08-07
