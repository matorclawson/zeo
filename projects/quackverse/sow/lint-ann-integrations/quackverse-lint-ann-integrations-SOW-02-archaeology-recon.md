---
sow: quackverse-lint-ann-integrations
project: quackverse
rev: 2
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: quackverse-lint-ann-integrations-SOW-01-round1-integrations-cluster-shipped.md (rev 1, n:1)
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: DERIVE-AT-COMMIT
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'RECOMMEND:' projects/quackverse/sow/lint-ann-integrations/quackverse-lint-ann-integrations-SOW-01-round1-integrations-cluster-shipped.md → hit at line 189"
    gate: "none — RECON finding, not a code gate; verified by direct citation re-grep, not make verify"
genre: sow
---

# RECON — quackverse-lint-ann-integrations chain archaeology (RULING-241)

**IMPORTANT VARIANT NOTE:** this stream is already board-visible — `zeo --board` shows
`quackverse-lint-ann-in[tegrations]` at `n:1`, `status: SHIPPED`, RESTING, dated 2026-08-16. This
filing is RECON-ONLY per the archaeology Master's instruction: no stub, no status change. This
rev (n:2) is a pure finding, filed into this stream's own chain.

**Chain read: 1 file, to EOF this session.** `git log --diff-filter=A --format='%h %ad %s'
--date=short -- projects/quackverse/sow/lint-ann-integrations/` returns exactly one add:
`9720e11 2026-08-16 quackverse-lint-ann-integrations SOW-01: file first SOW, round 1 shipped`.
Birth order is trivial: SOW-01 is the whole chain (371 lines, schema-era, full YAML frontmatter —
not a pre-schema case). `zeo --inbox lint-ann-integrations`: 1 document, all readable, 0 truly
open · 0 answered-by-ruling · 0 resolved · 0 by-supersession. `learnings/quackverse-lint-ann-
integrations/` does not exist on disk (checked via `find learnings -maxdepth 1 -iname
'*lint-ann*'` → empty).

## 3a. DoD as first stated, and what the last rev claims

Since N=1, "first stated" and "last rev's claim" are the same document — SOW-01 IS both ends of
the chain so far.

- `done_when:` (SOW-01:25–37) states the DoD as a runnable predicate: `ruff check` on the eight
  chartered directories with `--select ANN001,ANN201,ANN202,ANN401` returns zero findings, AND
  the branch is fully pushed (`git log origin/...main..HEAD` empty). The frontmatter's own
  trailing comment records: "Run this session, 2026-08-16: PASS." (SOW-01:37).
- The prose body's closing line makes the same claim in narrative form: "This stream's own
  chartered scope is now clean at 0 for its four rule codes." (SOW-01:361). The ledger's second
  claim (`all-208-chartered-ann-sites-annotated-read-before-stamp`, SOW-01:241–258) binds this to
  commit `8374b370` with a described re-run check (208 → 0, confirmed via a second independent
  full re-run).
- The DoD as stated is scope-LOCAL (the eight named directories, four rule codes) — the chain
  explicitly does NOT claim the repo-wide ANN-family backlog is closed; SOW-01:196–217 itemizes
  213 remaining ANN-family hits elsewhere in the repo as "UNTOUCHED, CARRIED FORWARD," out of this
  stream's charter.

## 3b. Ideas raised then dropped (grepped absent from every later rev)

**Not applicable in the RULING-241 sense — N=1, no second rev exists in this chain to check a
carry-forward against.** `git log --diff-filter=A` (above) confirms exactly one file was ever
added under this stream's dir; there is no "next rev" to grep for absence against. Recorded here
rather than left silent, per the archaeology method's own instruction to state the count and say
so when a section doesn't apply.

One item is worth flagging as a *live, unresolved-within-chain* proposal rather than a dropped
one (since nothing dropped it — the chain simply ends): the RECOMMEND at SOW-01:189–194 ("a
future multi-agent-same-worktree dispatch should explicitly forbid `git stash` in the agent
brief... did not think to forbid it preemptively"). See 3e — this was answered by an
infrastructure change outside this stream's own chain, same day, hours later.

## 3c. Claims asserted without a check

- SOW-01:110 ("fixed with a direct import (confirmed no actual cycle exists)") states a
  structural claim (no circular-import risk between `service/integration.py` and
  `service/initialization.py`/`operations.py`) whose cited proof (SOW-01:113, `python -c "import
  quack_core.integrations.llms"` exit 0, plus the byte-identical pytest re-run) is a *runtime*
  check — it proves the import currently succeeds, not that the import graph is structurally
  acyclic (Python can tolerate some cyclic imports at runtime depending on binding order, so "no
  cycle" and "import succeeds" are not strictly the same claim). Per CLAUDE.md §6 presence-vs-
  behavior, this is arguably a narrower-than-stated check for a structural assertion — flagged,
  not a confirmed gap, since the accompanying grep-for-no-cycle work is described in the same
  sentence (SOW-01:109–110) even though the specific grep command isn't quoted.
- All four `SHIPPED`/`FINDING` ledger entries (SOW-01:226–317) otherwise carry non-empty,
  behaviorally-described checks (ruff re-runs, mypy set-diffs against a fresh baseline worktree,
  byte-identical pytest FAILED/ERROR line diffs, `git diff --stat`/`git log` push confirmations)
  — no ledger claim here fits the banned "presence check behind a behavior claim" pattern the
  skill names (`import x` / `ls` / `test -f` standing in for a behavior claim). No further gaps
  found.
- The "UNTOUCHED, CARRIED FORWARD" counts (SOW-01:196–217: 102 ANN401, 74 ANN201, 25 ANN001, 12
  ANN202, 266 E501, 95 N999, 24 C901, 18 N803, 12 A002, 4 S110, 135 test failures) are stated as
  "measured fresh in the final worktree state" with no command quoted at that specific point in
  the body — the 423→215 full-repo ANN-family figure they roll up from IS checked earlier in the
  same restaufwand section (SOW-01:146–148, under "VERIFIED, in this session directly"), so this
  is a presentation gap (command not re-quoted at the summary table), not an unverified claim.

## 3d. Open questions answered in prose

**None found.** `grep -c "?" quackverse-lint-ann-integrations-SOW-01-*.md` → 0 — the file
contains no literal question mark anywhere, so there is no explicit interrogative to check against
a later answer. The closest fit is not a question-then-answer but a question-then-silence (see
3e): "Whether a further round exists depends on whether Master wants this stream's scope widened
... or considers this charter's specific scope complete and stands the stream down — a scope
question for Master, not this stream's to decide unilaterally" (SOW-01:219–224, repeated at
SOW-01:361–364). This is phrased as a decision handed up, not a question mark in the text, and it
is NOT answered in prose anywhere in this chain (there is no later rev).

## 3e. Blocked / held / deferred to a ruling, and whether a ruling landed

- **The scope-continuation decision** (SOW-01:219–224, 361–364, cited in 3d): deferred to Master,
  per the standing SCOPE-REDUCTION PROHIBITION. No later rev in this stream's own chain records an
  answer. `grep -rl "lint-ann-integrations" projects/quackverse/ruling/` → no matches (exit 1) —
  no project ruling names this stream. The board shows the stream RESTING at `SHIPPED`/`n:1` with
  no rev 2 of its own kind ever filed (until this RECON) — consistent with either "stood down
  silently as charter-complete" or "simply not yet revisited," and the chain itself does not say
  which; this RECON records the absence, not a verdict.
- **The git-stash near-miss and its RECOMMEND** (SOW-01:179–194, cited in 3b): "three of the five
  parallel sub-agents... independently reached for `git stash`/`git stash pop`... DESPITE this
  worktree's own WORK-REPO.md explicitly warning against git stash in worktrees" — RECOMMEND:
  forbid `git stash` explicitly in future multi-agent-same-worktree briefs. A ruling DID land, in
  the same project, same day, hours later: `RULING-244` (commit `897e6f5`, 2026-08-16 14:56, vs
  this stream's SOW-01 commit `9720e11` at 04:08 the same day) records "`.claude/settings.json`
  in the `quackverse` work repo now has a `PreToolUse` hook denying `git stash` (all forms) via
  the Bash tool" (RULING-244:115–119, commit `84ac7fb7` in the `quackverse` work repo). RULING-244
  attributes the mechanization to a DIFFERENT stream's diary (`quackverse-lint-mypy-backlog`,
  "reported hitting the git-stash-across-shared-worktrees hazard 5 times") — it does not cite
  this stream's SOW-01 by name — but the landed fix (a repo-wide `PreToolUse` deny hook) directly
  and fully satisfies the RECOMMEND raised here too, independent of whether this stream's own
  near-miss was read before the ruling was written.
