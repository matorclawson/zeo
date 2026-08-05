---
sow: ds-6
n: 5
rev: e
schema_rev: 17
project: governance-layer
seat: STREAM
status: DESIGN
lifecycle: DESIGN-MEMO
created: 2026-08-05
updated: 2026-08-05
supersedes: 4
issue_first: true
requested_by: ruling/RULING-204-ghost-gate.md
done_when: "a `git commit` staging a ruling whose `requested_by` names a nonexistent file is REJECTED by .git/hooks/pre-commit, proven by a red trial commit reverted clean; and a commit whose target resolves (or is prose) PASSES — both demonstrated in the SOW, not asserted"
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: f497a90
last_head_work_repo: aa2abf7
---

# DS6-SOW-05 — the ghost check, wired at the commit path (RULING-204 item 1)

> **Created:** 2026-08-05 · **Last-updated:** 2026-08-05 · **Status:** DESIGN

Returning seat, chain resumed from SOW-04 (SHIPPED, read to EOF). Next n=5,
derived from disk via --locate cross-checked against `ls` — NOT taken from the
spawn, which the corpus itself warns has contradicted a chain tail (locate_stream
docstring, 2026-08-02).

## A. SEQUENCING — Master's one explicit question, ARGUED FROM BYTES
Master asked: do items 1–3 wait for the queued Claude Code migration rather than
be built twice? **Read to EOF, the answer is BUILD NOW**, on three findings:
1. The only artifact naming "Claude Code" is SPARRING-MEMO-TERMINAL-REPLAY-
   STUDIO-01 — a terminal-replay VIDEO studio (asciinema → xterm-headless →
   Remotion). It touches NO git hook infrastructure. The association was a
   keyword match, not a hook migration. If a different migration was meant, it is
   not in ruling/, projects/*/ruling/, or roles/ (grepped).
2. The hook substrate ALREADY EXISTS: tools/hooks/pre-commit (tracked) is
   installed byte-identical at .git/hooks/pre-commit. Item 1 EXTENDS an installed
   hook; it does not establish one. There is no "build twice" surface.
3. The check gates a MEASURED 14% live wound (RULING-204 §1) on the field every
   delivery depends on. Deferring it against an event absent from the corpus
   trades a real wound for a hypothetical one.
If Master knows of a hook migration the corpus does not record, this argument
inverts and I hold — but I argue from what is filed, not from a paraphrase.

## B. WHAT ITEM 1 ACTUALLY IS (recon corrected my assumption)
Not "build the ghost check" — `requested_by_ghosts(root)` EXISTS (core.py:1941,
measured 17/123). RULING-204 §3's content is a PLACEMENT: the existing check runs
at LINT time and "did not stop ghost eighteen because the lint grades an ARTIFACT
while the error enters at TEMPLATE-FILL time." The gate must run AT THE COMMIT,
ON THE STAGED CONTENT.
But `requested_by_ghosts` takes a ROOT and audits the whole corpus — it is not a
staged-file check. And there is NO CLI verb the hook can call (cli.py grep: none).
So item 1 is two pieces:
1. a new verb — `sow-lint --check-staged-ghosts <file>...` — that reads each
   staged ruling/SOW's own `requested_by` and exits nonzero if a target names a
   file (not prose) that does not resolve on disk;
2. a hook stanza calling it on the staged sow/ruling set, beside the existing
   per-file lint.

## C. THREE CONSTRAINTS FROM THE BYTES (each would be a defect if missed)
1. **Prose targets PASS** (RULING-204 §3): `requested_by: operator directive
   2026-08-04` names no file and breaks no pointer. The verb must distinguish a
   filename-shaped target from prose.
2. **Landed ghosts stay WARN, never ERROR** (RULING-204 §3 + RULING-004
   immutability): the gate fires on the NEXT filing, never fails the 17 landed
   ghosts. The hook checks the STAGED file's own field, so it structurally only
   ever sees new commits — but a full-corpus scan in the hook would wrongly block
   on history. Scope to staged, by construction.
3. **§6 conformance (RULING-100):** any comment I write citing a SOW names the
   ruling that answered it or says UNRULED. Binds the rule-owner first.

## D. THE STAGED-SET GATE (item 2) — RELATIONSHIP, NOT SCOPE HERE
The c591b46 relay's staged-set gate (a commit spanning >1 stream dir refused
unless the message names the crossing) is the SAME hook, the SAME lesson. It is
NOT in the current hook (read in full: the hook lints staged files, it does not
inspect the staged SET's cross-stream span). It is item 2, its own slice after
this lands — I name it so the next reader knows it is unbuilt, not overlooked.

## E. done_when + resume pointer
`done_when` (frontmatter) names the runnable predicate: a red trial commit on a
ghost `requested_by` is REJECTED and a resolving/prose one PASSES, both shown.
Resume pointer: build the verb in work_repo sow-lint (tests first — the SOW-04
lesson is that live runs catch what the suite cannot, so the verb gets both unit
tests AND a live trial-commit against the real hook), bump the version (uv caches
by version — SOW-04 §C paid this twice), reinstall, verify the ARTIFACT carries
the change by RUNNING, then wire the hook. Delivered as DS6-SOW-06 SHIPPED.
Channel audit: the sequencing decision and the item-1 scope are filed HERE, in
the SOW chain, not in chat: yes.
