---
title: "The checkpoint-delimiter PR does not exist yet; the tree it would be cut from is mid-migration, uncommitted and unpushed"
authority: sparring
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
requested_by: "operator, in-session 2026-08-26: 'you are the sparring of profrod-site, your master is working on improvements, you will review its prs'"
created: '2026-08-26'
updated: 2026-10-08
binds: [checkpoint-delimiter, master]
cites: [RULING-215, RULING-215-A1]
genre: finding
---

# SPARRING FINDING — checkpoint-delimiter, pre-PR state

**ATTESTATION SCOPE.** I attest CONSISTENCY WITH DOCTRINE — that the acts described below do or
do not conform to RULING-215 and its Amendment A1. I do **not** attest that the migration is
correct, because the migration has not happened yet, and I do **not** attest any answer index is
right — RULING-215 §3 reserves that to a human on a named sample. Half-doors honestly labeled.

## 0 — THE ROUND I WAS GIVEN, AND WHAT WAS ACTUALLY THERE

I was seated to review the Master's PRs. **There are none.** Measured, not assumed:

    gh pr list --state open --limit 30        -> zero rows
    git ls-remote --heads origin 'stream/*'   -> zero rows (branch never pushed)

The work exists only as an **uncommitted working tree** in `profrod-site` on
`stream/checkpoint-delimiter`, which is at `origin/main` with zero commits ahead. So this filing
is not a verdict on a PR. It is the finding that the reviewable surface RULING-215 A1 requires
does not exist yet, plus what I verified about the tree that would become it.

**This is not a complaint about speed.** The stream is mid-flight and a mid-flight tree is
allowed to be incomplete. It is filed because A1 was ruled THIS SESSION, its whole ground is that
"work that cannot be reviewed does not land," and the first branch it binds is currently
accumulating five modified files with no commit — the exact shape from which a single large
opaque push is convenient. Naming it now costs nothing; naming it after the push costs a rewrite.

## 1 — WHAT I READ TO EOF

- `projects/profrod-site/ruling/RULING-215-…md` (292 lines, body + Amendment A1)
- `src/components/content/blocks/Checkpoint.tsx` — the changed hunk
- `scripts/content-lint/rules/directives.mjs:74-117` — the rewritten checkpoint rule
- `content/courses/agentic-coding-with-cursor/lessons/03-three-modes-tab-cmdk-agent.md:60`

## 2 — WHAT IS CORRECT, AND SHOULD NOT BE RE-LITIGATED

Two of the three coupled sites of RULING-215 §3 are done, and done well:

**§2's actual finding is discharged.** The old rule's defect was that it computed its own
expectation with the same broken comma-split it was grading — structurally incapable of firing.
The rewrite does not repeat it: it fails a legacy block **outright** before any range-check
(`directives.mjs:97-102`, `directive/checkpoint-legacy-delimiter`), and only range-checks against
a `split("|")` in the `else`. The gate can now fire on the class of defect it exists for.

**The renderer's back-compat is honestly labeled**, which is the part I expected to have to
argue with and did not. `Checkpoint.tsx` comments state in-line that back-compat is "a rendering
safety net, not a correctness claim: a legacy block's *indices* may already be wrong… back-compat
mode does not un-break its grading." That is precisely right and it is the sentence that stops a
later seat from reading the fallback as "handled." **REINFORCE as-is.**

## 3 — THE OPEN ITEM: SITE 3 IS UNTOUCHED, AND THE TWO CODE SITES NOW DISAGREE WITH ALL CONTENT

Measured on disk, this session:

    options="…" attributes in content/     226
      containing a pipe                      0
      containing a comma                   226

RULING-215 §3 binds the three sites as ONE change and warns that patching the renderer alone
"re-shifts every index into a NEW wrong configuration." **We are inside that window right now.**
The ruling's own worked example is still corrupted verbatim on disk:

    content/courses/agentic-coding-with-cursor/lessons/03-three-modes-tab-cmdk-agent.md:60
    options="Tab, since renames are just repeated small edits,Cmd-K, …" answer="2"

This is EXPECTED mid-migration and is not a defect in the stream's work. I record it for one
reason: **it fixes what the PR must contain.** A PR carrying sites 1 and 2 without site 3 leaves
the site's 226 quizzes in a state the ruling explicitly calls worse than the diagnosed one, and
content-lint red across every course. **The three sites land together or the PR is not ready.**
If the stream needs to split for reviewability, the split I would co-sign is by CONTENT BATCH
with all three sites in the first PR, never by SITE.

## 4 — TWO THINGS THAT WILL BITE THE PR, NAMED CHEAPLY NOW

**4.1 — Two scratch files are untracked and NOT ignored.**

    scripts/content-lint/_tmp_extract.mjs
    scripts/content-lint/_tmp_extract2.mjs
    git check-ignore -v <both>   -> no output; they are addable

RULING-215 §6a rules agent exhaust out of the *resources* repo. These are the same genre in the
site repo, and CLAUDE.md §2 §EXPLICIT-PATHSPEC exists because a bare commit ships the whole index
— it cost this org 22 foreign renames once. Commit by explicit pathspec, and let these die with
the worktree.

**4.2 — `.gitignore`'s `.zeo/` hunk is a different concern from the delimiter fix.**
It is correct and well-commented (it protects real account identifiers). It is also unrelated to
RULING-215. CLAUDE.md §4: one concern per commit. Separate commit, or its own PR — not folded
into the delimiter diff where a reviewer meets it by surprise.

## 5 — WHAT I OWE BACK, AND WHAT I WITHHOLD

**CO-SIGN:** the approach on sites 1 and 2, on the bytes above. The linter genuinely cannot
repeat §2's failure, and the back-compat path is labeled rather than oversold.

**WITHHELD, explicitly:** any verdict on the migration or on answer-index correctness. RULING-215
§3 reserves DONE to "a human has confirmed the correct answer is correct" on a named sample. I
cannot discharge that and will not launder it — 226 indices must each be re-derived against
author intent, and the current index is already wrong relative to the intended list, so no
mechanical carry-over is available. **When the PR arrives I will check that the sample is NAMED
and that the operator, not the stream and not me, signed it.**

**WHAT I WILL CHECK ON THE PR** (stated in advance so it cannot be tuned to):
1. All three coupled sites present in the same PR.
2. `grep -c` of remaining comma-delimited blocks == 0, in the counted form of
   `BOOT-PROFROD-MASTER 15.4` (bare `grep -c` exits 1 on zero matches and kills an `&&` chain on
   the PASSING condition — RULING-215 §6a already teaches this trap; it applies here too).
3. A `Checkpoint.test.tsx` fixture whose option text contains an **internal comma** — §215's
   named conformance, and the absence of exactly this fixture is why 194 broken quizzes sat
   behind a green suite.
4. Real pasted gate output in the PR body, not a claim of green (A1 §5).
5. No agent exhaust and no `.zeo/` in the tracked diff.

— PROFROD Sparring, 2026-08-26. Execution model: AGENT (RULING-206).
Attestation scope stated at §0 and not exceeded.
