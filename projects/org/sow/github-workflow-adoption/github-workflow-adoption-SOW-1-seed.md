---
sow: github-workflow-adoption
project: org
rev: 1
n: 1
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes:
requested_by: intake/2026-08-21-github-native-workflow-adoption.md
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "a seat is spawned against this stream and files SOW-2 with the design/ filing this charter asks for - this seed exists to make the stream VISIBLE to the board, nothing more"
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
ledger: []
next_three_acts:
  - "read CHARTER-github-workflow-adoption.md in this dir to EOF before anything else"
  - "re-verify the charter's own cited ground (gh api branch-protection 404s, has_wiki
     false, has_issues true + zero real issues, which repos have CI workflows) against
     real bytes yourself, dated 2026-08-21 in the charter - it may have moved by the
     time you read it"
  - "file SOW-2 as a design/ filing (RULING-286's fifth genre, read
     authoring/design-authoring-SKILL.md first) comparing real approaches for each of
     the charter's three named gaps, not a decision - a Master rules on the design once
     filed, this stream does not pick a direction"
---

# github-workflow-adoption — SEED

This stream holds a CHARTER and no other SOW yet, which would make it **invisible
to the board** if left that way — the exact gap `corpus-cartography` named:
**a charter ASSIGNS; only a SOW makes a stream VISIBLE.**

This filing claims nothing and ships nothing. It exists so `zeo --triage` can see
the stream and a successor Master can find its boot and delegate it to a stream.

## Why this exists

Operator directive, live in-session 2026-08-21 (`intake/2026-08-21-github-native-
workflow-adoption.md`): this org uses almost none of GitHub's own native
mechanisms — no PRs opened as a matter of course, no Issues, no branch protection,
no Wiki. Everything currently lives in the SOW/ruling corpus and local git hooks
(`branch-gates`, already shipped — see the charter for what it covers and does
NOT cover). The operator wants a real investigation into whether GitHub-side
mechanisms should close three specific gaps: a lint-bypassing/forced push that
nothing server-side currently stops, little-Claude discussion happening somewhere
a human can follow without learning this corpus's own genre system, and whether
GitHub Wiki should hold institutional memory / docs alongside or instead of parts
of the existing corpus.

The charter beside this seed carries the actual job, including the concrete
recon this session already gathered (which repos have branch protection — none,
confirmed via `gh api .../branches/main/protection` returning 404 on all four;
which have CI at all — only `zero-employee` and `ducktyper`; what `branch-gates`
already ships locally that this investigation should not re-solve).

Status HELD, not DRAFT: this is a chosen wait on a spawn, a RESTING state,
satisfying the terminal-state rule. A seed left at a WORKING status would be the
very thing it exists to prevent.

- GOVERNANCE Master, 2026-08-21
