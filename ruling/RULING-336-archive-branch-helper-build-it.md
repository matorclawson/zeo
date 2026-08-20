---
ruling: "336"
title: "cli-productivity item 3 (dt archive-branch <name>) is RULED: build
  it. The stream's own recon (cli-productivity-SOW-2) fully specified the
  4-step algorithm (merge-base verify, tag archived/<name>, push the tag,
  delete the local branch) and named the real, measured cost (9 manual
  repetitions of this exact sequence in one session). This session's own
  branch-cleanup work after this ruling reproduced the friction a further
  4 times by hand, independently confirming the recurring cost the
  stream's own charter already measured."
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "cli-productivity#2"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
folds_into: projects/ducktyper/sow/cli-productivity/
conformance: "dt archive-branch <name> exists, is documented in dt
  commands --json, and implements exactly the 4-step sequence
  cli-productivity-SOW-2 s3 specifies: (1) git merge-base --is-ancestor
  <name> main to confirm genuine ancestry (never trusting git branch -d's
  own stale-tracking-ref heuristic); (2) on confirmed merge, tag
  archived/<name> at the branch tip; (3) push the tag; (4) delete the
  local branch (force-delete only after step 1's own independent
  confirmation, never blind). If step 1 fails (branch is NOT a genuine
  ancestor), the command refuses and reports why -- it never force-deletes
  an unmerged branch."
binds: [cli-productivity]
binds-class: stream
genre: ruling
---

# RULING-336 — `dt archive-branch`: build it

## The fork, as the stream stated it

`cli-productivity-SOW-2` investigated but correctly did not build a
`dt archive-branch <name>` helper, since its own charter reserved the
build-or-decline call for Master/operator judgment. It named the real
cost precisely: 9 manual repetitions of the same 4-command sequence
(confirm via `merge-base`, tag `archived/<name>`, push the tag, delete
local) in one session, each time because `git branch -d`'s own stale-
tracking-ref heuristic produces a false "not fully merged" warning on a
branch that genuinely is merged.

## Independent corroboration, this session

After this fork was named, this same session's own later branch-cleanup
work (once five separate stream branches had genuinely merged) reproduced
the exact friction a further 4 times by hand — confirmed directly, not
recalled: `git branch -d` refused two of five merged branches with the
same false warning, requiring an independent `merge-base --is-ancestor`
check before a deliberate `-D` force-delete. This is not a one-session
anomaly; it is the same real, recurring cost the stream's own charter
already measured, observed again independently.

## Ruling

**Build it.** The algorithm is already fully specified by the stream's own
recon — nothing left to design. The fix is small (comparable in size to
`cli-productivity`'s own items 1/2/4/5, which all landed cleanly), it
directly serves the operator's own standing instruction for this whole
charter ("the CLI should be what Claude use to navigate... it can't be the
bottleneck"), and every new `dt` verb's own maintenance cost (the stream's
own counter-argument) is outweighed here by a friction now independently
measured twice, in two different sessions, at 9-plus and 4-plus real
repetitions respectively.

**Conformance, stated precisely:** the command must independently verify
merge-ancestry itself (`git merge-base --is-ancestor`), never delegate
that check to `git branch -d`'s own heuristic. On confirmed ancestry: tag
`archived/<name>` at the branch's real tip, push the tag, then delete the
local branch. On UNCONFIRMED ancestry (the branch is not actually merged),
the command must refuse and report why — it is a safety helper, not a
force-delete shortcut, and must never silently escalate to `-D` for an
unmerged branch.

## Reception

`cli-productivity` may resume with this ruling as its own charter for item
3, or a fresh stream may pick it up citing this ruling directly — either
is fine, this is small, well-specified build work.

## Channel audit

The fork, the stream's own stated lean, and this session's own independent
corroboration are filed here in full. No chat-only decision.

— DUCKTYPER Master, 2026-08-20
