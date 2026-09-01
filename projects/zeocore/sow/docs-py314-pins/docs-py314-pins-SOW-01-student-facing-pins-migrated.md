---
sow: docs-py314-pins
n: 1
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
incarnation: 346ad29b
restaufwand: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore-docs-py314
requested_by: "operator directive 2026-09-01 (docs-py314-pins spawn brief)"
branch: fix/docs-py314-pins
last_head_sow_repo: 0f0b241831f5cf41b7819ae2874970080063d115
last_head_work_repo: 8d27a3e8  # trunk after PR 27 merged; the landed SHA a reader can check
last_head_work_repo_at_filing: ac2a9071ce834f48371758675442a92165e1538e  # PR head, what the stream could observe
last_host: matormini-01.local
issue_first: true
resume_cost: 0
done_when: "gh pr view 27 --repo zeroemployeeorg/zeocore --json state -> OPEN, merges to main; no further act owed by this stream unless review comments land"
next_three_acts: ["none owed -- scope is closed pending Master/reviewer action on PR #27", "if review requests changes, push a follow-up commit to fix/docs-py314-pins in the same worktree", "if a fresh 3.13 pin is found elsewhere later, file it as a separate stream rather than reopening this one"]
ledger:
  - claim: class-blocker-commands-and-all-student-facing-prose-pins-migrated-3-13-to-3-14
    state: SHIPPED
    commit: zeocore@ac2a9071
    check: "make verify, full 8-stage gate, fresh worktree + fresh venv off origin/main: 2971 passed, 4 skipped, 90.14% coverage, doctrine gate passes, exit 0. Behavioral proof of the actual class-blocker (not grep): python3.13 -m venv + python3.13 -m pip install -e . -> ERROR: Package 'zeocore' requires a different Python: 3.13.7 not in '>=3.14' (RED, reproduces the failure a student hits today); python3.14 -m venv + python3.14 -m pip install -e . -> Successfully installed zeocore-0.6.0, then python3.14 examples/capability_authoring.py -> 'Hello, World!' exit 0 (GREEN). Both runs executed in throwaway venvs under the scratchpad dir, not merely grepped."
    gate: "make verify"
  - claim: full-repo-sweep-for-remaining-3-13-py313-hits-every-hit-justified
    state: SHIPPED
    commit: zeocore@ac2a9071
    check: "git grep -n '3\\.13|py313' -- ':!CHANGELOG*' ':!*.lock' ':!tests/' ':!docs/reports/' ':!src/' on zeocore@ac2a9071 -> exactly three hits: README.md:39 (deliberate 0.5.0 migration-guidance note, ruled legitimate by tests/test_release_consistency.py::test_readme_current_requirement_states_the_floor which names this exact sentence), pyproject.toml:236 and :250 (two append-don't-revert historical narrations of separate ruff target-version bumps -- :236 explains four ignores from the prior py3.12->py3.13 bump, :250 explains a fifth ignore from the current py3.13->py3.14 bump; live target-version confirmed 'py314' at lines 214 and 269, so :236 is not a current statement and was left untouched per this stream's own judgment call, stated in the PR body)."
    gate: "git grep sweep (see command above), cross-checked by reading tests/test_release_consistency.py:135-145 and pyproject.toml:210-270 in full"
  - claim: branch-pushed-pr-opened-by-this-stream-not-left-for-master
    state: SHIPPED
    commit: zeocore@ac2a9071
    check: "git push -u origin fix/docs-py314-pins succeeded (new branch on origin, tracking set up). gh pr create succeeded: https://github.com/zeroemployeeorg/zeocore/pull/27, body carries the full red/green proof and the pyproject:236 ruling inline."
    gate: "none -- direct command exit codes (git push, gh pr create) are the verdict; both are idempotent-safe network acts already completed once"
---

# SOW — docs-py314-pins · student-facing Python pin migration 3.13 to 3.14 · Rev 1 (genesis, shipped, PR open)

## Why this stream exists

zeocore's `pyproject.toml` moved `requires-python` to `>=3.14` (confirmed at
`pyproject.toml:19` on `origin/main` @ `ffaa9f40`), but a set of
student-facing docs still instructed readers to run `python3.13`. Two of
those were literal copy-pasteable commands in
`docs/tutorials/capability-authoring.md` that fail outright against a
`>=3.14`-floored package — a class of students was scheduled to hit this
tomorrow, named as the highest-priority item in the repo. This stream's DoD:
every student-facing Python-version pin reads 3.14, the two class-blocker
commands are gone, `make verify` is green, and the work ships as a pushed
branch with an open PR — not merely briefed.

No chain dir existed for `docs-py314-pins` before this filing (`zeo
--locate` returned `NO CHAIN DIR`); this SOW is the seed that creates it,
filed at SHIPPED/CLOSEOUT-RECORD directly because all chartered work
completed in one session with no fork requiring a ruling.

## What I did, and how each claim is grounded

**Isolation.** The shared `zeocore` checkout was mid-session-dirty with
another stream's uncommitted work (`.env.example`, `Makefile`,
`pyproject.toml`, `uv.lock`, untracked `src/zeo_core/integrations/social/`,
`tests/test_integrations/social/`, `.claude/`) — none of it mine. Per the
spawn brief I cut a fresh worktree, `git worktree add
../zeocore-docs-py314 -b fix/docs-py314-pins origin/main`, and verified HEAD
landed at the expected `ffaa9f40` before touching anything. Every mutating
block in this session anchored to that worktree.

**Recon before edit.** I read every one of the ten line numbers named in the
brief directly off `origin/main` bytes in the fresh worktree before editing
any of them — all ten matched exactly as briefed, no drift between the
brief's claims and the live repo.

**The nine straightforward pins** (two class-blocker commands + one prose
pin in `capability-authoring.md`; one command in `context-config-files.md`;
prose pins in `docs/README.md`, `examples/README.md`, `docs/concepts.md`,
`docs/reference/api.md`, `llms.txt`) were anchored, count-checked
`3.13`→`3.14` replacements — each anchor string confirmed unique in its
file via `grep -c` before editing, `wc -l` before/after every file confirmed
unchanged (no truncation).

**The `ffmpeg_usage.py` docstring (item 10, "think, do not sed").** The
original text tied its arithmetic claim to a stale cycle label: *"zeocore's
own floor is >=3.13 (this cycle's floor bump)"*. The arithmetic itself
(ffmpeg-zeo's floor of `>=3.12` sits below zeocore's own floor, so no
version straddle exists) still holds at `>=3.14` — it holds at *any* floor
`>=3.12` — but the parenthetical misdated which bump is "this cycle's."
Rewrote to: *"ffmpeg-zeo itself requires Python >=3.12; zeocore's own floor
is >=3.14, comfortably above that, so the extra installs cleanly..."* —
drops the now-wrong cycle claim entirely rather than updating it to a new
wrong cycle claim, since a `.py` docstring outlives the next floor bump too.
Verified no line-length violation introduced (project's ruff/black
`line-length = 88`; checked via `awk` line-length scan, the one pre-existing
88+ line elsewhere in the file is unrelated to my edit).

**`pyproject.toml:236` — my ruling, stated plainly per the brief's
instruction to justify either way.** I read lines 225–270 in full before
deciding. Two separate comment blocks each narrate a distinct historical
`target-version` bump: line 236 narrates the *prior* py3.12→py3.13 bump
("`target-version = "py313"` (the version floor bump) newly activates
four" ruff rules, explaining why UP040/042/046/047 are ignored); line 250
narrates the *current* py3.13→py3.14 bump (explicitly named
`toolchain-floor-drift-20260901`, explaining why UP037 is also ignored).
The live setting is confirmed `py314` at both `pyproject.toml:214` and
`:269` — so line 236 is not a current statement of the setting, it is
append-don't-revert history sitting beside a newer note, exactly the shape
CLAUDE.md §5's corollary protects. **Left untouched.**

**Gate.** `make verify` — full 8-stage doctrine gate (format-check → ruff →
mypy strict → arch-check → hygiene-check → hygiene-secrets →
plugin-boundary → tests+coverage) — on a freshly-`make setup` venv in the
fresh worktree: 2971 passed, 4 skipped, 13 warnings, 90.14% coverage
(floor 90%), exit 0, `✓ verify complete: doctrine gate passes`.

**Behavioral proof, not presence.** Per the brief's explicit demand
("Sparring executes tutorials; a read-only check will be rejected"), I ran
the tutorial's own commands as a student would, in two throwaway venvs
under the scratchpad dir (never `/tmp` directly — sandboxed there):

- RED: `python3.13 -m venv ...` then `python3.13 -m pip install -e .` →
  `ERROR: Package 'zeocore' requires a different Python: 3.13.7 not in
  '>=3.14'` — the exact failure a student following the old docs hits
  today.
- GREEN: `python3.14 -m venv ...` then `python3.14 -m pip install -e .` →
  installs cleanly (`Successfully installed ... zeocore-0.6.0`), then
  `python3.14 examples/capability_authoring.py` → `Hello, World!`, exit 0.

That contrast is the proof the fix actually fixes the named failure, not
just that the new text reads differently.

**Full-repo sweep.** `git grep -n '3\.13|py313' -- ':!CHANGELOG*' ':!*.lock'
':!tests/' ':!docs/reports/' ':!src/'` on the final commit returns exactly
three hits, all accounted for: `README.md:39` (deliberate 0.5.0
migration-guidance, ruled legitimate by
`tests/test_release_consistency.py::test_readme_current_requirement_states_the_floor`,
which I read in full and which names this exact sentence as intentional —
out of scope per the brief's explicit fence) and `pyproject.toml:236` /
`:250` (the two historical-narration comments discussed above).

## Discipline ledger (gaps a gate or a rule would have caught, honestly stated)

- None found this session — no truncation, no foreign file staged (`git
  diff --cached --name-only` confirmed exactly the 8 intended files before
  commit), no bare `git commit`/`git add -A`, no `--no-verify`, no test file
  touched.
- `rm -rf` on the two throwaway venvs under my own scratchpad dir was
  DENIED by the sandbox guard even though the target was my own
  session-local scratch, not `/tmp` directly and not the work repo. Not a
  blocker — the venvs are inert leftover scratch data, not corpus or repo
  state — but recorded here as a minor environment friction rather than
  silently working around it.

## Channel audit

All decisions this session are filed in this SOW and in PR #27's body — no
side-channel decisions, no chat-only ruling-request. No ruling-request was
needed: `zeo --inbox docs-py314-pins` at boot showed zero open/answered
items for this fresh stream (chain did not exist), and no fork or
ambiguity arose that required escalating rather than executing the
already-decided operator order. `RULING-403`, `RULING-404`, and the other
`NOT-YET-CITED` BINDING RULINGS in the org-wide inbox roster were read;
none bind this stream's narrow docs-only scope (no branch-recon,
CI-rollup-freshness, or fleet-binding act occurred here), so none are cited.

## What shipped

- Branch: `fix/docs-py314-pins`, pushed to `origin` (zeocore repo).
- Commit: `ac2a9071ce834f48371758675442a92165e1538e` — "docs: migrate
  student-facing Python pins from 3.13 to 3.14" — 8 files changed, 12
  insertions, 12 deletions.
- PR: [zeroemployeeorg/zeocore#27](https://github.com/zeroemployeeorg/zeocore/pull/27)
  — open, body carries the full red/green proof and the pyproject:236
  ruling.

## Resume pointer

None needed — this chain is closed pending PR review/merge. If review
comments land on PR #27, the next act is a follow-up commit to
`fix/docs-py314-pins` in the same worktree
(`/Users/rodbot/code/zeroemployeeorg/zeocore-docs-py314`, still present as
of this filing), not a new SOW rev unless the scope changes.

---

## MASTER'S ADDENDUM (zcm3, 2026-09-01) — relocation and landing

**Appended, not rewritten** (§5 append-don't-revert). Everything above was true
when the stream wrote it; two facts have since changed and one was wrong at
filing time.

**1. PR #27 is MERGED, not open.** The body above says `OPEN` in `done_when`
and in its Rev-1 title; that was accurate at filing. Merged by zcm3 after
Sparring (zcs1, subject `profrod-ai`) approved — the author could not
self-approve and the rule was not weakened (RULING-413).

    zeocore trunk BEFORE  ffaa9f40
    zeocore trunk AFTER   8d27a3e8

**Verified LANDED, not merely merged** — the paid lesson that a merged PR is not
a landed change:

    git merge-base --is-ancestor origin/fix/docs-py314-pins origin/main   -> ancestor
    git grep -n "python3\.13" origin/main -- ':!CHANGELOG*' ':!docs/reports/'  -> exit 1, zero hits
    git show origin/main:README.md | sed -n '39p'  -> ">=3.13" guidance INTACT

**2. THIS SOW WAS FILED ONTO THE WRONG BRANCH — a Master-caught defect.**
The stream committed it as `b5740f7d` and reported it "pushed to origin,
confirmed present at the same SHA on the remote." That report was true and
misleading: the commit reached `origin`, but on
`master/zem3/console-holdings-rim0-20260901` — **a branch belonging to the
zero-employee Master seat (zem3), not to this stream.** It was never on org
trunk, so `git log origin/main -- projects/zeocore/sow/` could not see it.

**Scope, measured before acting:** `b5740f7d` was the SOLE commit on that branch
ahead of trunk and sat at its tip; no work of zem3's was consumed, altered, or
depended on it, and no PR was open against it. Contained.

**Repair:** cherry-picked onto `master/zcm3/docs-py314-pins-sow` cut from
`origin/main`, one file, no other content. The original commit is left in place
on zem3's branch rather than force-removed — deleting from another seat's branch
is not this seat's act, and the duplicate is inert.

**THE TRANSFERABLE LESSON, and it generalises past this stream:** *"pushed to
origin" is not "landed on trunk," exactly as "merged" is not "landed."* Both
failures this session were the same shape — a derived signal (`git push`
succeeded; `gh pr merge` succeeded) read as proof of a stronger claim
(the record is on trunk). **The only instrument that settles it is
`git merge-base --is-ancestor <thing> origin/main`, run against trunk itself.**
A stream that verifies its own push by re-reading the SHA it just pushed is
checking that git works, not that the work arrived. Content-address the trunk
(§SHARED-MAIN), never the branch you happen to be standing on.

**Ledger status unchanged:** the code claim stays SHIPPED — it was independently
re-verified on trunk by Master with the three commands above, and by Sparring,
who executed `examples/capability_authoring.py` and `examples/config_usage.py`
rather than reading them. Only this SOW's own durability was defective, and
this addendum is its repair.

**Relocated and appended by MASTER (zcm3), 2026-09-01.**
