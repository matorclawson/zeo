---
sow: quackverse-repo-hygiene
project: quackverse
rev: 52
n: 53
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 52
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-sow-lint-rename
branch: repo-hygiene/sow-lint-to-zeo-rename
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 8efb2969
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-sow-lint-rename && \
  git fetch origin repo-hygiene/sow-lint-to-zeo-rename >/dev/null 2>&1 && \
  git merge-base --is-ancestor 8efb2969 origin/repo-hygiene/sow-lint-to-zeo-rename && \
  test "$(grep -c 'sow-lint' .claude/agents/zeo-stream.md .agents/profiles/zeo-stream.md \
    .claude/agents/zeo-master.md .agents/profiles/zeo-master.md | grep -c ':0$')" = "4" && \
  test ! -f .agents/config.json && \
  echo "DONE_WHEN: PASS (branch push confirmed ancestor via is-ancestor not just push exit
    code; all four doctrine sites carry zero remaining sow-lint hits; config.json gone from
    the working tree)"
  # Run this session: PASS. Not merged to main -- this predicate checks the pushed branch,
  # per RULING-007 (a stream seat pushes its own branch, never main; merge is Master's act).
restaufwand: |
  - Branch repo-hygiene/sow-lint-to-zeo-rename is pushed, NOT merged to quackverse main.
    RULING-227 pre-authorized the content of this fix with no judgment call left for the
    executing stream, so this rev is filed SHIPPED on that authorization -- but "shipped"
    describes the fix as complete and verified on its own branch, not as landed on main.
    Merge is Master's act (RULING-007), not restaged here.
  - .claude/worktrees/* copies of these four files were left untouched, per RULING-227 s3 /
    this rev's own spawn brief. No live worktree was found mid-merge at time of this write
    (git worktree list showed only this rev's own new worktree as active beyond main), so
    nothing needed naming as an exception -- they self-correct on next fresh `git worktree
    add` off a fixed main once this branch lands.
  - zero-employee's own docs/releasing.md (different repo, different owner) and the
    fleet-wide sibling-repo question (sa-site, brand, ducktyper, etc.) remain exactly as
    RULING-227 s3/s4 left them: named, not chartered here, not touched.
ledger:
  - claim: four-sow-lint-sites-substituted-zeo-mirrors-still-byte-identical
    state: SHIPPED
    commit: 60ed1685
    gate: "diff .claude/agents/zeo-stream.md .agents/profiles/zeo-stream.md; diff
      .claude/agents/zeo-master.md .agents/profiles/zeo-master.md; grep -c sow-lint
      across all four files"
    check: "Confirmed mirrors byte-identical BEFORE editing (diff empty both pairs) and
      AGAIN after editing both files in each pair (diff empty both pairs, re-run after
      the edit, not assumed from having typed the same string twice). grep -c sow-lint
      across .claude/agents/{zeo-stream,zeo-master}.md and .agents/profiles/{zeo-stream,
      zeo-master}.md returns 0 in all four. Substitution was --locate/--inbox (stream)
      and --triage (master), no subcommand-shape change, matching RULING-227 s1 exactly."
  - claim: your-stream-parenthetical-added-to-both-boot-lines-all-four-copies
    state: SHIPPED
    commit: 60ed1685
    gate: "grep -A2 'FIRST ACT, ALWAYS' .claude/agents/zeo-stream.md .agents/profiles/zeo-stream.md"
    check: "Added a three-line parenthetical directly under the FIRST ACT line in both
      zeo-stream.md copies: '<your-stream> is your declared sow: id from your own chain's
      most recent SOW frontmatter (e.g. quackverse-repo-hygiene), not the bare
      chain-directory name (e.g. repo-hygiene) - --locate keys on the declaration, not the
      path.' Kept terse, backtick-styled, matching the existing boot-line register per
      RULING-227 s1's stated intent (exact wording was this stream's call, per the ruling's
      own s4)."
  - claim: agents-config-json-deleted-not-repaired-zero-consumers-reconfirmed-fresh
    state: SHIPPED
    commit: 8efb2969
    gate: "grep -rn 'agents/config.json' across worktree *.py/*.md/*.json/*.toml/Makefile
      (excluding .claude/worktrees/); find Makefile -exec grep config.json"
    check: "Re-ran the consumer grep independently in this rev's own worktree (not cited
      from RULING-227's number alone): zero hits referencing .agents/config.json anywhere
      in quackverse outside the file itself. The only config.json-adjacent hits found
      (github_config.json in two test conftest files, *_drive_config.json in a legacy doc)
      are unrelated paths, confirmed by name mismatch, not this file. Makefile carries no
      config.json reference at all. git rm .agents/config.json executed; file confirmed
      absent from working tree and git status post-commit."
  - claim: git-status-showed-exactly-four-modified-one-deleted-nothing-else
    state: SHIPPED
    commit: 8efb2969
    gate: "git status --short in the worktree, post both commits"
    check: "Pre-commit: 'D .agents/config.json', 'M .agents/profiles/zeo-master.md',
      'M .agents/profiles/zeo-stream.md', 'M .claude/agents/zeo-master.md',
      'M .claude/agents/zeo-stream.md' -- five lines, nothing else. Post both commits:
      git status --short empty (clean tree). No other file in the worktree was touched."
  - claim: zeo-triage-and-zeo-locate-qualified-id-both-run-clean-post-edit
    state: SHIPPED
    commit: 8efb2969
    gate: "cd /Users/rodbot/code/zeroemployeeorg/org && zeo --triage . ; zeo --locate
      quackverse-repo-hygiene ."
    check: "zeo --triage . (run fresh, from the corpus, matching how zeo-master.md's own
      FIRST ACT line invokes it) produced a valid BOARD TRIAGE listing (47 streams, 7
      projects) -- no crash, no traceback. zeo --locate quackverse-repo-hygiene . (the
      QUALIFIED declared id, not the bare repo-hygiene directory name -- the exact
      distinction SOW-52 banked and this rev's boot-line edit now documents) returned a
      real record: chain dir, 51 files, latest SOW-52, YOUR NEXT n:53 supersedes:52 --
      matching this very filing. Both invocations behaviorally verified, not claimed from
      the edited text alone. (Note: zeo itself does not read this doctrine text -- these
      are the human/agent-facing instructions a fresh seat follows; the check here is that
      the invocation shape the doctrine now names is a real, live zeo call, which it is.)"
  - claim: branch-pushed-to-origin-not-main-not-merged
    state: SHIPPED
    commit: 8efb2969
    gate: "git push origin HEAD:repo-hygiene/sow-lint-to-zeo-rename; git ls-remote origin
      refs/heads/repo-hygiene/sow-lint-to-zeo-rename"
    check: "Push succeeded first attempt (repo-relocation redirect notice only, same
      known non-error seen in prior chain revs, not re-actioned). git ls-remote confirms
      origin's ref at 8efb2969, matching local HEAD exactly. No push to main, no merge
      attempted -- RULING-007's standing clearance covers own-branch push only."
resolved_by: null
requested_by: "ruling: 227 (executing SOW-52's ratified findings, projects/quackverse/sow/repo-hygiene/quackverse-repo-hygiene-SOW-52-claude-agents-doctrine-drift-recon.md)"
genre: sow
---

# SOW — Repo Hygiene — Rev 52 (n:53) — RULING-227 executed: `sow-lint`→`zeo` at four sites, `<your-stream>` clarified, `.agents/config.json` deleted — SHIPPED to branch, unmerged

**Created:** 2026-08-15 — **Last-updated:** 2026-08-15 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 51 (n:52, `quackverse-repo-hygiene-SOW-52-claude-agents-doctrine-drift-recon.md`)

> Executes RULING-227 in full — every judgment call the ruling left open (which
> disposition for `.agents/config.json`, whether the `sow-lint`→`zeo` sites are
> mechanical) was already closed by the ruling itself; nothing here required a new
> fork. Three edits, exactly as chartered: four `sow-lint`→`zeo` substitutions, a
> clarifying parenthetical on `<your-stream>`, and `git rm .agents/config.json`.

## What changed

Branch `repo-hygiene/sow-lint-to-zeo-rename`, cut fresh off `origin/main` (`43d383f2`,
confirmed no drift via `git fetch` before cutting), two commits:

- `60ed1685` — `sow-lint` → `zeo` at all four confirmed sites
  (`.claude/agents/{zeo-stream,zeo-master}.md` and their `.agents/profiles/` mirrors),
  plus the `<your-stream>` clarifying parenthetical on both `zeo-stream.md` copies.
- `8efb2969` — `git rm .agents/config.json`.

`git status --short` in the worktree showed exactly five lines before either commit —
four `M`, one `D` — and empty after both. Nothing else in the tree was touched.

## Verification, behavioral not textual

Both re-runs happened from a fresh shell, against the corpus (`org`), matching how the
edited doctrine lines are actually invoked by a booting seat:

- `zeo --triage .` — valid board output, no crash.
- `zeo --locate quackverse-repo-hygiene .` — real record, `n:53 supersedes:52`, matching
  this filing's own frontmatter (re-derived from disk immediately before writing, not
  trusted from any cached number).

Both confirm the doctrine text's new invocation shape is live and current, not merely
that the file's bytes now say `zeo` instead of `sow-lint`.

## Consumer re-check on `.agents/config.json`, done fresh not cited

RULING-227 §2 already ruled delete-not-repair, with its own independent re-grep as
evidence. This rev re-ran the same class of check independently, inside its own
worktree, before executing the deletion (per the spawn brief's explicit instruction not
to just cite the ruling's number): zero references to `.agents/config.json` anywhere in
the quackverse tree outside the file itself, across `*.py`/`*.md`/`*.json`/`*.toml`/
`Makefile`, worktrees excluded. The only near-miss hits (`github_config.json`,
`*_drive_config.json`) are unrelated files by name. Nothing new surfaced — no genuine
fork to escalate, so the deletion proceeded as chartered.

## What is still open

- **Not merged.** The branch is pushed and verified on its own tip; landing it on
  `quackverse` `main` is Master's act (RULING-007), not restaged here.
- **Worktrees.** No live `.claude/worktrees/*` copy was found mid-merge at time of
  writing; out of scope per RULING-227 §3 either way. They inherit the fix on next
  fresh cut off a corrected `main`.
- Everything else RULING-227 named as out-of-scope (`zero-employee`'s own
  `docs/releasing.md`, the fleet-wide sibling-repo question) remains untouched, exactly
  as chartered.

## Self-lint

`zeo --locate quackverse-repo-hygiene .` re-run from the corpus immediately before
writing this file's frontmatter, not trusted from any earlier read this session —
returned `n:53, supersedes:52` against `origin/main`, matching what is written above.
`git status --short` re-checked in the `org` worktree before filing: only
`STATE.md`/`stream-index.md` showed as modified, both pre-existing board-regeneration
artifacts per this rev's spawn brief, not staged or touched by this filing.

## Channel audit

Every check in the ledger was re-run this rev, not copied from RULING-227's or SOW-52's
own text. Nothing stranded in chat. Reporting back to Master: branch name
(`repo-hygiene/sow-lint-to-zeo-rename`), this SOW's path, and confirmation of the
four-plus-one file change — nothing more, nothing less.

— repo-hygiene Claude, 2026-08-15
