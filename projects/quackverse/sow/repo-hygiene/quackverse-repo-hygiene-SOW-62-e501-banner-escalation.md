---
sow: quackverse-repo-hygiene
project: quackverse
rev: 61
n: 62
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 61
status: RULING-REQUESTED
resolved_by: "ruling: 231"
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 59beafda
requested_by: "Master (quackverse), charter to investigate and decide/escalate the 261 QV-LLM-banner-generated E501 hits named in quackverse-lint-mypy-backlog-SOW-03 section E and RULING-228 section 3"
done_when: |
  # This rev claims investigation + escalation are correctly filed, NOT that the E501
  # count changed (it hasn't -- no code touched this session). Runnable self-check:
  cd /Users/rodbot/code/zeroemployeeorg/quackverse && \
  .venv/bin/ruff check --select E501 --statistics quack-core/src quack-core/tests examples/ 2>&1 | \
    grep -q "527" && echo "DONE_WHEN: PASS (527 E501 baseline unchanged, no execution attempted)" && \
  git status --short | grep -q . && echo "UNEXPECTED: dirty tree" || echo "DONE_WHEN: PASS (tree clean, zero commits this session)"
restaufwand: |
  - The 261 banner-generated E501 hits: unchanged, 0 fixed. Execution withheld pending
    Master's ruling on which of two conflicting timelines governs (see ledger). Whichever
    way Master rules, the mechanical execution itself (a --mode run or a config change)
    is a single command, already dry-run-able, and can land same-day once ruled.
  - RULING-034 and RULING-041 both carry status: ACTIVE in the corpus but are FALSE as
    applied to origin/main (see ledger claim `two-active-rulings-stranded-on-orphaned-branch`).
    This is a corpus-integrity gap distinct from my E501 charter -- named here because I
    found it while investigating, not fixed or ruled on (not mine to rule, and possibly not
    even mine to execute depending on how Master resolves the fork below). Flagging for
    Master's awareness; may want its own ruling/amendment independent of this escalation's
    outcome.
  - RULING-041 Amendment A's routing note ("a corpus-wide requested_by currency sweep,
    routed to DOCS-SORT") -- unrelated tangent surfaced while reading the ruling, not
    investigated further, named only because I read the file in full per my charter.
abweichung: |
  none-named-as-a-divergence-code, but naming the shape anyway per RULING-202's spirit:
  this rev follows the charter's own step 4 (escalate rather than guess when the fork is
  a genuine coin-flip), but the SPECIFIC fork found is not the one the charter anticipated
  (strip vs. remove vs. ruff-config tradeoffs). The charter framed this as a tradeoff-
  weighing decision among three named options; investigation surfaced a prior-ruling vs.
  live-trunk contradiction (RULING-034/041 ACTIVE-but-stranded vs. main's actual current
  practice) that reframes the fork as a policy question about which timeline governs, not
  a tradeoff among the three options as posed.
ledger:
  - claim: tool-mechanics-confirmed-by-full-reread
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "full read of scripts/annotate_headers.py (current main, 490 lines)"
    check: "--mode strip reduces an existing block to exactly [BEGIN, '# path: <relpath>',
      END] (build_strip_block). --mode remove deletes the block + one trailing blank
      separator, round-tripping to byte-identical pre-annotation content (remove_header_block).
      --mode full's insertion path (insert_or_replace_header's else-branch, line 327-329)
      handles the NO-EXISTING-BLOCK case by inserting fresh -- confirmed by reading the
      code path directly, not inferred. This means --mode remove is NOT one-way in any
      destructive sense: a later --mode full pass fully regenerates the block by re-deriving
      module/role/neighbors/exports from current file state. The git_branch/git_commit
      fields are always current-HEAD-at-time-of-run (never historical), so there is no
      point-in-time metadata that remove uniquely destroys."
  - claim: 261-count-independently-reproduced-and-broken-down
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: ".venv/bin/ruff check --select E501 --output-format=json quack-core/src
      quack-core/tests examples/, cross-referenced against each finding's source line"
    check: "527 E501 total (matches charter's cited baseline exactly). Of these, 261 are
      header-block lines: 166 '# neighbors:', 89 '# exports:', 6 '# path:'. The remaining
      266 are genuine per-site long lines (docstrings, f-strings, Pydantic Field
      descriptions) unrelated to this charter's scope."
  - claim: strip-mode-does-not-resolve-all-261-six-files-still-overflow
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "computed '# path: <relpath>' line length for all 414 gate-scope files
      currently carrying a QV-LLM block, flagged any >88 chars"
    check: "6 files have relpaths long enough that even the MINIMAL strip-mode line alone
      exceeds 88 chars (89-97 chars), all under quack-core/tests/test_integrations/google/
      drive/ (deeply nested test paths). --mode strip repo-wide would resolve 255 of 261
      hits (166 neighbors + 89 exports), leaving 6 new-shape path-line E501s -- NOT a full
      fix. Only --mode remove (or a line-length change) clears all 261."
  - claim: ruff-per-file-ignore-mechanically-unclean-precedent-already-rejects-it
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "read root pyproject.toml [tool.ruff.lint.per-file-ignores] (lines 93-95)"
    check: "Ruff's per-file-ignores is file-glob-keyed only -- no content/comment-pattern
      exemption exists for E501 specifically. A per-file ignore would suppress E501 for
      the ENTIRE file, hiding genuine long-line violations in the same 414 files that
      also carry real per-site E501 debt (per the 266-count above, some of those files
      overlap). This is exactly the 'no-other-E501-silently-vanishing blind spot' that
      RULING-025 (superseded by RULING-034) was rejected for. Option (c) as posed in
      the charter is not a clean path; it reintroduces a previously-rejected failure mode."
  - claim: two-active-rulings-stranded-on-orphaned-branch-main-never-touched
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "git merge-base --is-ancestor <sha> main for RULING-034's execution commit
      (354320f5) and RULING-041's execution commit (f6fd5683); git log --oneline main --
      scripts/annotate_headers.py; git branch -a --contains 354320f5"
    check: "RULING-034 (retire the QV-LLM header BLOCKS, 482 files, ACTIVE) and RULING-041
      (retire the annotate GENERATOR itself so the class 'cannot regenerate', ACTIVE,
      explicitly claims to close RULING-034's open dependency) were both executed --
      but ONLY on origin/chore/repo-hygiene (commits 354320f5, f6fd5683), which is NOT
      an ancestor of origin/main and was never merged. main's entire history for
      scripts/annotate_headers.py is bd136315 (2025-12-27, predates both rulings) ->
      8234fdcd -> 8500a2c4 (SOW-39's --mode addition, 2026-08-15) -- no deletion commit
      ever appears on main. RULING-034's own text assigns 'Master drives the integration'
      (s5) for exactly this merge; that step never happened for this branch. Both
      rulings are status: ACTIVE in the corpus today but are FALSE as applied to the
      trunk that matters -- main's header class was never retired, at output or source."
  - claim: main-header-convention-is-live-current-operator-endorsed-not-a-zombie
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "git log -1 --format='%H %ad %s' 4cf0e072; git show --stat 4cf0e072;
      read quackverse-repo-hygiene-SOW-39-annotate-scrub-mode.md in full"
    check: "4cf0e072 (2026-08-15 20:29:42 +0100, 'QV-LLM header banner refresh (generated
      metadata, zero behavioral change)') is on main, same day as this charter's context,
      committed by the operator's own line (Mator Clawson) -- a deliberate re-stamp of
      git_branch/git_commit fields across 486 files via the live annotate_headers.py
      stamper, done AFTER SOW-39 added --mode {full,strip,remove} the same day. SOW-39's
      own framing (quoted verbatim): 'Each little-Claude session picks whichever mode
      fits its own token budget and readability preference for that run -- this is
      deliberately a per-invocation choice, not a repo-wide policy hardcoded into one
      file or gate.' Both facts point the same direction: the header convention is a
      live, actively-maintained, current-day practice on main, not an accidental
      survival of a retired convention."
---

# SOW — Repo Hygiene — Rev 61 (n:62) — RULING-REQUESTED: the 261 banner E501 hits sit on top of a live fork between RULING-034/041 (ACTIVE, retire) and `main`'s actual, current, operator-refreshed header practice

**Created:** 2026-08-16 — **Status:** RULING-REQUESTED — **Lifecycle:** ESCALATION — **Supersedes:** Rev 60 (n:61, `quackverse-repo-hygiene-SOW-61-round2-merged-worktrees-pruned.md`)

> Charter: investigate and decide/escalate what to do about the 261 QV-LLM-header-generated
> E501 hits named in `quackverse-lint-mypy-backlog-SOW-03` §E and routed to `repo-hygiene` per
> RULING-228 §3. I read `scripts/annotate_headers.py` in full, independently reproduced the
> 261-count and broke it down, and weighed the three options the charter posed. Two of the
> three (strip repo-wide, ruff config exemption) have clean disqualifying problems on their own
> mechanical merits — named below. The third (remove repo-wide) is mechanically clean but
> collides with a fact I did not expect to find: **two currently-`ACTIVE` rulings (RULING-034,
> RULING-041) already ordered exactly this class of action — retire the header class, at output
> and at source, "so it cannot return" — and both were executed, but stranded on an orphaned
> branch that was never merged to `main`.** `main`'s header convention was never actually
> retired; it predates both rulings, and was actively refreshed by the operator yesterday, the
> same day a sibling stream (SOW-39) built the very `--mode` tooling my charter asks me to run,
> explicitly framed as *"a per-invocation choice, not a repo-wide policy."* I am not guessing
> which of these two contradictory signals governs `main` going forward — that is Master's call,
> not mine.

## A. What I read, first-hand

1. `scripts/annotate_headers.py` (current `main`, 490 lines) in full — not re-derived from a
   prior stream's summary. Confirmed `--mode full/strip/remove` semantics directly from the
   code (ledger row 1): `remove` is not one-way; a later `full` pass fully regenerates from
   current file state, since `git_branch`/`git_commit` are always current-HEAD snapshots, never
   historical data the header uniquely preserves.
2. `quackverse-repo-hygiene-SOW-03/04` (2026-07-19/20) — the original escalation and execution
   of RULING-034 (retire the header **blocks**, 482 files, supersedes RULING-025).
3. `RULING-034` and `RULING-041` (retire the **generator**) in full, both `status: ACTIVE`.
4. `quackverse-repo-hygiene-SOW-39/58/60` (2026-08-15) — the `--mode` tooling's build, the
   correctly-declined self-rebase escalation, and Master's merge to `main` at `54bafd4b`.
5. `quackverse-lint-mypy-backlog-SOW-03` §E — confirmed my own 261 figure matches its "527
   E501 hits this round, split 261 banner-generated / 266 real per-site" exactly.
6. No doctrine file (`CLAUDE.md`, `roles/*.md`, `.claude/WORK-REPO.md`) states the QV-LLM
   header's intended purpose. The closest thing to a rationale is operational, in SOW-39's own
   text (token cost vs. orientation value) and, adversarially, in RULING-034's framing of the
   `git_` fields as "actively misleading orientation data" once stale. No standing doctrine
   says why the convention exists or that it must persist — but also none says it must not.

## B. The three options as posed, and why none is a clean unilateral execution

**(a) `--mode strip` repo-wide.** Does not fully resolve the charter's own problem: 6 files
(deeply nested paths under `quack-core/tests/test_integrations/google/drive/`) have relpaths
long enough that even the minimal 3-line strip form's `# path:` line alone exceeds 88 chars
(ledger row 3). Strip would resolve 255/261, not 261/261, and would newly convert those 6 into
a different-shaped E501 rather than clearing them. Also runs directly against SOW-39's own
stated design intent for the flag it built ("a per-invocation choice, not a repo-wide policy").

**(b) `--mode remove` repo-wide.** Mechanically clean and would resolve all 261 (path-line
overflow disappears along with the rest of the block). But this is, in substance, executing
RULING-034 + RULING-041's already-ruled disposition against `main` for the first time — not a
routine lint fix. Given that those rulings' own execution was explicitly stranded (never
merged, per ledger row 5) while `main` went a different direction (headers refreshed as
recently as yesterday, `4cf0e072`), unilaterally running `remove` now would be me picking a
side in a live, undecided policy fork under cover of an E501 cleanup. That is exactly the kind
of cross-cutting format/documentation-policy call RULING-228 §3 keeps under `repo-hygiene`
as an escalation path, not a stream's unilateral call.

**(c) Ruff config exemption (per-file-ignore or comment-pattern exemption).** Not available
cleanly: `[tool.ruff.lint.per-file-ignores]` is file-glob-keyed only (confirmed by reading
`pyproject.toml`), with no mechanism to exempt only comment lines matching a pattern. A
per-file E501 ignore would blanket-suppress E501 for the whole file, hiding real per-site
E501 debt in the same files — the precise blind spot RULING-025 was rejected for and that
RULING-034 cited as a reason to prefer removal over suppression. This option is disqualified
on its own mechanical merits, independent of the (a)/(b) fork below.

## C. THE FORK I HAND UP (Master's to rule)

Two signals about what `main` should do with the QV-LLM header convention, both real, both
currently unresolved against each other:

1. **RULING-034 + RULING-041, both `status: ACTIVE`,** together order: retire the header class
   at output (034) and at source (041, deleting the generator itself so the class "cannot
   regenerate"). Both were executed — but only on `origin/chore/repo-hygiene`, never merged
   into `main` (ledger row 5: `354320f5` and `f6fd5683` are not ancestors of `main`; `main`'s
   own history for `scripts/annotate_headers.py` shows no deletion ever). RULING-034 §5
   explicitly assigned the merge to Master ("Master drives the integration") and that step
   never happened for this branch.
2. **`main`'s actual, current trajectory** says the opposite: the header convention predates
   both rulings (`bd136315`, 2025-12-27), was never removed there, gained new `--mode` tooling
   yesterday explicitly designed for **per-session** opt-in/opt-out rather than repo-wide
   retirement (SOW-39), and was freshly re-stamped by the operator the same day (`4cf0e072`,
   ledger row 6) — deliberate, recent, first-party action, not an accidental survival.

I cannot tell, from the bytes alone, whether (1) `main` simply never caught up to a standing
ACTIVE ruling and should now be brought into line (in which case option (b), `--mode remove`
repo-wide, is very likely the right execution — it would finally make RULING-034/041 durable
against the tree that matters), or (2) circumstances changed after those rulings landed (the
operator's evident current preference for a lighter-weight, per-session-managed header,
demonstrated by funding SOW-39's build the same day as the refresh) and RULING-034/041 should
themselves be revisited/amended rather than finally executed against `main` now. Both readings
are internally consistent with the evidence; I do not have grounds to pick between them, and
picking wrong is not a lint fix, it is silently overriding either a standing ACTIVE ruling or
the operator's own most recent action — the exact kind of guess my seat is not supposed to
make.

**My lean, offered, not self-authorized:** reading (1) — bring `main` into line with the two
ACTIVE rulings by running `--mode remove` repo-wide (option b) — is the more doctrinally
conservative choice IF the rulings still reflect intent (an ACTIVE ruling that nobody voided
should not be quietly left unexecuted forever just because a branch got orphaned). But I flag
explicitly that reading (2) has real evidentiary weight too (the same-day refresh + the same-day
purpose-built per-session tooling reads like deliberate, current investment in KEEPING the
convention, not neglect), and I am not confident enough in either reading to execute (b)
without Master's word.

## D. Separately-named finding (not this charter's scope, not fixed or ruled here)

**Two `status: ACTIVE` rulings are false as applied to `main`** (ledger row 5): RULING-034 and
RULING-041 both claim a retirement that never reached the trunk they bind
(`binds: [repo-hygiene, quackverse]`). Whatever Master rules on the fork above, this is a
corpus-integrity gap independent of the E501 question — an `ACTIVE` ruling whose claimed
execution is stranded on a dead branch is misleading to any future reader who trusts the
`status` field at face value. Raising it here because I found it while investigating my own
charter, not fixing it (out of my charter's scope, and possibly not mine to fix depending on
how the fork above resolves) and not asking a second question — Master may want to fold this
into the same ruling that answers §C, or handle it separately; either is fine, just naming it
so it isn't lost.

## E. What did NOT happen this session

Zero commits. Zero files touched. `git status --short` clean on `main` throughout (verified
before writing this file). No `--dry-run` or otherwise was executed against the real tree
beyond read-only `grep`/`ruff check`/`git log` recon — the charter's own step 5 (dry-run before
committing to a full run) is moot until Master answers §C, since I am not executing either
mode pending that answer. `ANN`-family and all other lint findings: untouched, out of scope,
confirmed by the empty `git status`.

## Self-lint

Run before filing: `PYTHONPATH=src /Users/rodbot/code/zeroemployeeorg/sow-lint/.venv/bin/python -m sow_lint.cli /Users/rodbot/code/zeroemployeeorg/org/projects/quackverse/sow/repo-hygiene/quackverse-repo-hygiene-SOW-62-e501-banner-escalation.md` — **1 passed · 0 failed · 0 cannot-grade** (one governance WARN, `skill-rev-missing`, pre-existing across the corpus, not this file's own defect).

## Channel audit

The tool re-read, the independent 261-count reproduction and its breakdown, the disqualification
of options (a) and (c) on their own mechanical merits, the RULING-034/041-vs-main fork, my lean
(offered not self-authorized), and the separately-named ACTIVE-ruling-false-on-trunk finding are
all filed here. Nothing stranded in chat.

— repo-hygiene Claude, 2026-08-16
