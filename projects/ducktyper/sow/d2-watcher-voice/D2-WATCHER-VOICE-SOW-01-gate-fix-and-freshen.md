---
sow: d2-watcher-voice
rev: a
n: 1
schema_rev: 16
created: 2026-07-23
updated: 2026-07-23
supersedes:
status: SHIPPED
lifecycle: DECISION-RECORD
project: ducktyper
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-d2-watcher-voice
branch: feat/d2-watcher-voice
last_host: riverar
last_head_sow_repo: 2de0c12
last_head_work_repo: dc1bc98c
issue_first: true
ledger:
  - claim: gate-bounce-lint-errors-fixed-correctly
    state: SHIPPED
    commit: dc1bc98c
    check: "cd <work_worktree> && make verify-full  -> exit 0, run TWICE at full depth against freshened base b64cbac0, zero variance; @sa/studio lint:ci 0 errors 0 warnings under ESLINT_STRICT=1 --max-warnings=0; 85 tests green incl the 33 postiz (manifest 16, idempotency 7, completeness 10) at unchanged counts"
    gate: "make verify-full"
  - claim: branch-freshened-onto-merged-trunk
    state: SHIPPED
    commit: 2f401cb7
    check: "git rev-list --left-right --count HEAD...origin/main -> 5 0 (five commits ahead, zero behind b64cbac0); rebase exit 0, zero conflicts"
    gate: "make verify-full"
---

# D2-WATCHER-VOICE SOW-01 - the queue-step-5 gate bounce fixed, branch freshened, READY-FOR-MERGE

## A. Why this is SOW-01 and there is no prior chain
This stream's three publishing-contract commits pre-date the current SOW schema and were
filed under an older freeform convention in a different repo layout. **There is no prior
SOW chain for this stream and none is invented here.** SOW-01 is the first conformant
filing; the three commits are described in section B so the board can see the stream's
substance without archaeology.

## B. What the three original commits do (the publishing contracts)
The stream built the day-folder publishing contracts for the Postiz Stage-1 watcher, in
`@sa/studio` (`packages/studio/src/postiz/`), as three deterministic layers, each with
tmpdir-real tests: (1) `0bb36f52` the **manifest contract + fail-closed validator** - a
versioned (`manifestVersion`) strict Zod schema `{manifestVersion, date, brand, videos,
channels:{<ch>:{text, videoRefs}}}` where `.strict()` rejects unknown keys and every
malformed shape throws a located error naming the offending field; (2) `8d4a5d51` the
**date-keyed idempotency gate + atomic publish** - re-dropping a day already under
`publishedRoot/<date>/` REFUSES loudly naming the date (never double-schedules, the
publicly-worst failure this pipeline can produce), with `fs.rename` as the atomic record
and EXDEV surfaced rather than degraded to a non-atomic copy; (3) `2f401cb7` the
**completeness contract** - a folder is READY only when every manifest-enumerated file is
present AND size/mtime-stable across a settle window, so a manifest naming an absent file
is a broken drop that fails closed. The chokidar wrapper and the scheduler port were never
built; the contracts stand alone and are what this branch offers the trunk.

## C. This seat: the gate bounce, fixed correctly
Promoted into the RULING-058 queue at step 5, the branch bounced on `make verify-full`
(zero-pin) with 4 lint errors + 1 warning-as-error, all in this stream's own files.
Fixed by reading each site, not by a cosmetic `--fix`:
- **`no-unnecessary-type-assertion`** x4 (`idempotency.ts` 111/119, `validate.ts` 47/51):
  every site sits after a `typeof x === "object" && x !== null && "k" in x` guard chain,
  which TypeScript already narrows - the `as` cast was provably a no-op. Assertions
  REMOVED (not suppressed); `tsc --noEmit` green confirms the narrowing was real.
- **`consistent-type-imports`** x1 (`validate.ts` 12): `ZodError` appears once, as a
  parameter type, with no `instanceof` and no constructor use -> converted to
  `import type`. Verified by reading the whole file for value-use first.
- **`sonarjs/no-duplicate-string`** x5 (the three test files, fatal under
  `--max-warnings=0`): the repeated day-date and clip filenames are now `DATE`,
  `CLIP_1`, `CLIP_2` declared once per suite, so each assertion states what it means
  instead of repeating a magic value up to eighteen times. Regex assertions deliberately
  KEEP their literal patterns (`.toThrow(/clip-02\.mp4/)`) because there the pattern IS
  the assertion and a constant would obscure it.

## D. RULING-058 Amendment A3 (the FRESHEN directive) - compliance record
- **Fetched** the live trunk, not the remembered one.
- **Brought current by REBASE, not merge**, under A3's explicit carve-out ("a stream whose
  chain cites no branch SHAs may rebase instead, its call, stated in its SOW"): this
  stream had no SOW chain at all (section A), so no ledger cited the pre-rebase SHAs and
  the rewrite invalidated nothing. Stated here as the directive requires. Rebase was
  conflict-free (3 clean additions over 37 commits).
- **Freshened base: `b64cbac0`** (four merges aboard incl. the golden episode).
- **Re-proved: `make verify-full` twice at full depth, both exit 0, zero variance.** No
  integration finding: nothing red appeared post-freshening.

## E. Boundary compliance (RULING-053 s2, THE ONE RULE)
`@sa/studio` is an engine package. This seat's fix adds **no imports of any kind** - it
removes assertions, converts one existing import to `import type` (intra-`zod`), and lifts
test literals into local constants. No engine-to-brand import exists in these files before
or after. Noted: the DEP-LINT gate (053 s3) is NOT yet wired into this repo's `make verify`
(grepped: absent), so the boundary is doctrine-binding but not machine-enforced here.

## F. ASKS TO MASTER
- **ASK 1 - commit granularity (my error, unpushed remedy still cheap at filing).** The DoD
  said one concern per commit. `b8373f80` fuses TWO: the `import type` conversion rode
  along with the assertion removals, because both edits were applied to `validate.ts`
  before the first commit, so the intended second commit found nothing to commit and did
  not exist. All five fixes ARE committed and correct; only the granularity is wrong, and
  the message names only the assertions while the diff contains both. **My lean: amend
  `b8373f80`'s message to describe both concerns** rather than a `reset --soft` +
  staged-reconstruction split of one file's two changes - the substantive requirement
  (fixed correctly, reasoning recorded) is met and the surgery carries real risk. Master
  rules; a true three-way split is available on request.
- **ASK 2 - dangling citation, record integrity.** RULING-058 s1 and its title both cite
  "ducktyper/RULING-057" for the pathspec-commit discipline. **No RULING-057 exists on
  disk** (the ruling dir jumps 054 -> 058). The rule actually lives in **RULING-045**
  ("commit by pathspec never add-then-bare-commit ... has been this seat's own practice").
  I followed the rule and cite 045. Flagging so 058's citation can be corrected by
  amendment rather than a future stream chasing a ruling that is not there.

## G. Discipline ledger (what this session cost, honestly)
Three consecutive botched test edits before the fourth worked, all in the same family - a
mechanical edit whose success was ASSUMED rather than verified: (1) perl `s{}{}` broke on
an anchor containing quotes and a slash while my helper printed "inserted" unconditionally,
never checking perl's exit - the const block never landed but every replacement ran, leaving
undefined identifiers; (2) insert-then-replace let the global replacement rewrite the
freshly-inserted declarations into `const DATE = DATE;`; (3) a double-quoted perl program let
the SHELL eat `${DATE}` before perl saw it, silently writing `date: ""` into a YAML fixture.
Each was caught only because a verify step printed the ground rather than a claim. The fix
that worked: replace FIRST then insert declarations, check every exit code, and assert the
declarations hold STRING values (`= "`) so a self-referential result fails the check.
Banked as the lesson: an edit helper that reports success without reading its own exit code
is an instrument that lies.

## H. Resume pointer / state
Branch `feat/d2-watcher-voice` @ `dc1bc98c`, pushed (force-with-lease, own branch only, the
rebase rewrote history). Worktree `sovereignagents-d2-watcher-voice`, provisioned this
session from `origin/feat/d2-watcher-voice`; base `b64cbac0`; 5 commits ahead, 0 behind.
`package-lock.json` shows modified in-tree from `npm ci` and was deliberately never staged
(pathspec discipline). **READY-FOR-MERGE at RULING-058 queue step 5 - the merge is Master's,
one certification per operator sitting-block; this stream does not merge.**
