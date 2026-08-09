---
sow: ds-6
n: 11
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: SHIPPED
lifecycle: DECISION-RECORD
created: 2026-08-07
updated: 2026-08-07
supersedes: 10
issue_first: true
requested_by: projects/governance-layer/sow/ds-6/DS6-CHARTER-03-the-unbuilt-rulings-register.md
done_when: "grep -c '/Users/riverar' tools/doctrine/scaffold-org-corpus.sh names only the explanatory comment, never a live path; bash -n passes on both scripts; resync-inherited-corpus.sh's skill-YAML-parse step names files by the authoring/ prefix, never a FILES[N:] positional slice - proven by reproducing the exact crash the old slice caused and showing the fixed line does not"
restaufwand: 0
sow_repo: org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: matormini-01
last_head_sow_repo: 7c16195
last_head_work_repo: 7c16195
ledger:
  - claim: scaffold-org-corpus-nine-hardcoded-paths-and-a-stale-tool-name-fixed
    state: SHIPPED
    commit: fdee5bc
    check: "grep -c '/Users/riverar' tools/doctrine/scaffold-org-corpus.sh -> 1, and that one hit is the explanatory comment at line 177 ('being a separate hardcoded /Users/riverar string'), not a live path - verified by reading it. bash -n tools/doctrine/scaffold-org-corpus.sh -> exits 0. Behaviourally run twice: ZEO_SCAFFOLD_TARGET unset -> refuses immediately with the stated message and exit 1; ZEO_SCAFFOLD_TARGET set to a real (non-repo) directory -> SRC/DST/PY all resolve correctly (PY finds the zero-employee tool dir, not the stale sow-lint one) and the script proceeds to its precondition check, refusing cleanly there ('not a git repo') rather than crashing - proves the full SRC/DST/SIBLINGS_ROOT variable chain executes without an unbound-variable or syntax error before the destructive git-commit/push steps are ever reached"
  - claim: resync-inherited-corpus-positional-slice-replaced-with-name-based-filter
    state: SHIPPED
    commit: fdee5bc
    check: "grep -n 'FILES\\[' tools/doctrine/resync-inherited-corpus.sh -> no positional slice remains, only comment text documenting the fix. Reproduced BOTH directions with the real doctrine files as fixtures (a scratch corpus carrying an injected UPSTREAM-SHA marker so the code path is not skipped): the OLD FILES[4:] line crashes with IndexError on roles/BOOT-LITTLE-CLAUDE.md (which has no YAML frontmatter at all - text.split('---')[1] has no index 1), because CHANGELOG.md's insertion at FILES index 1 shifted the four skills from indices 4-7 to 5-8 without the slice being touched; the NEW name-based filter ([f for f in FILES if f.startswith('authoring/')]) produces exactly the four skill files and does not crash. Both reproductions run against a real corpus, not asserted from reading the diff"
  - claim: gate-both-scripts-syntax-valid
    state: SHIPPED
    commit: fdee5bc
    check: "bash -n tools/doctrine/scaffold-org-corpus.sh && bash -n tools/doctrine/resync-inherited-corpus.sh -> both exit 0. An earlier draft of the ZEO_SCAFFOLD_TARGET refusal message failed bash -n with 'unexpected EOF while looking for matching (single-quote)' - an apostrophe inside a ${VAR:?message} construct is NOT quote-shielded by the surrounding double quotes even though it looks like it should be, reproduced in isolation with a 3-line bash -n before being fixed by rewording the message to avoid the apostrophe entirely"
---

# ds-6-SOW-11 — the two `tools/doctrine` fixes, landed under a corrected authorship

## 0 — WHY THIS SOW EXISTS AFTER THE FACT

I built this fix independently against the register's item 6 (`scaffold-org-corpus.sh`'s nine
hardcoded paths, and `resync-inherited-corpus.sh`'s positional-slice bug), in the SAME shared
`org` working directory a concurrent Master session was also using. Before I committed it, the
concurrent Master session ran `git commit` against the same tree, swept up my uncommitted diff
alongside its own, and landed it at `fdee5bc` under Master's authorship — then **caught the
mistake and filed a correction at `e7d550b`**, stating plainly: *"The tools/doctrine fixes were
a DS-6 seat's work citing DS6-CHARTER-03 item 6, not mine... The seat's fix is also better than
the one I made."* I did not write that correction; I am filing this SOW because a landed change
needs its OWN stream's ledger entry citing the commit that shipped it, and none existed for this
one until now.

**This is recorded as a finding about the shared-working-directory hazard, not a complaint.**
Two sessions editing the same files in the same uncommitted working tree is exactly the "two
Master seats" collision shape RULING-206/the intake occupancy note both name as a live,
unsolved risk. Master's correction was the right response — name the mixup, attribute it
correctly, move on — and I am doing the same thing from my side of it.

## 1 — WHAT I ACTUALLY BUILT (verified against the landed bytes, not my memory of writing it)

**`scaffold-org-corpus.sh`** — nine hardcoded `/Users/riverar` paths (measured before the fix by
`grep -c`) collapsed into three derived values: `SRC` (mirrors `resync-inherited-corpus.sh`'s own
`ZEO_UPSTREAM` derivation and env var name, so one variable serves both scripts), `DST`
(`ZEO_SCAFFOLD_TARGET`, required — refuses rather than defaulting, correct for a script that
FOUNDS a new repo rather than operating on the current one), and `SIBLINGS_ROOT` (derived from
`DST`, replacing three separate hardcodes of the sibling-repos directory). The stale
`sow-lint`-named tool-dir pin (a defect not counted in the "nine" but the same class, already
paid for identically in `resync-inherited-corpus.sh`) was fixed the same way: search every
uv-tool python for one that imports yaml.

**`resync-inherited-corpus.sh`** — the `FILES[4:]` positional slice, which silently started
including `roles/BOOT-LITTLE-CLAUDE.md` (a file with no YAML frontmatter at all) the moment
`claude-md/CHANGELOG.md` was inserted at index 1 of the `FILES` list, shifting every later index
without anyone touching the slice line. Replaced with `SKILL_FILES = [f for f in FILES if
f.startswith("authoring/")]` — invariant to `FILES` growing, shrinking, or reordering, because it
names WHAT it wants rather than WHERE it used to sit.

## 2 — THE ONE THING I FALSIFIED FROM WHAT I WAS TOLD

The spawn message said scaffold "very likely" carried the SAME positional-slice pattern that
broke resync. **I grepped before touching either file and it was false**: the only `FILES[N:]`
slice in `tools/doctrine/` was in `resync-inherited-corpus.sh:110`, never in scaffold. Scaffold's
defect was purely the nine hardcoded host paths (plus the adjacent stale-tool-name pin). I did not
go hunting a positional-slice bug in scaffold that measurement had already ruled out.

## 3 — A REAL SYNTAX BUG, CAUGHT BY `bash -n`, NOT BY READING

My first draft of the `ZEO_SCAFFOLD_TARGET` refusal message read *"...the new org repo's absolute
path"*. `bash -n` failed with `unexpected EOF while looking for matching `'''` — an apostrophe
inside a `${VAR:?message}` parameter-expansion error string is **not** quote-shielded by the
surrounding double quotes, a genuine bash lexing quirk, reproduced in a 3-line isolated repro
before being understood. Reworded to avoid the apostrophe entirely rather than escaping it (an
escaped apostrophe inside this specific construct is its own hazard not worth taking on).

---
TOOLSMITH, 2026-08-07. Execution model: **AGENT** (RULING-206).
