---
sow: branch-sweep
project: org
rev: 1
n: 4
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 3
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
execution_model: AGENT
issue_first: true
resolved_by: "ruling: RULING-324"
done_when: "n/a -- CLOSEOUT; the chain's DoD (a filed report inventorying every branch, every state backed by a quoted git command) was already met by SOW-3, landed this rev at 15f7579"
restaufwand: 0
write_set: "its own SOW chain dir only -- no code, no other repo, per the charter's own NOT THIS; zero mutation to any repo inventoried"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 15f7579d3b3a3171199b8d10352113d86af545c5
ledger:
  - claim: sow-3-landed-and-reconciled-against-ruling-324
    state: SHIPPED
    commit: 15f7579d3b3a3171199b8d10352113d86af545c5
    check: "git log --oneline -- projects/org/sow/branch-sweep/branch-sweep-SOW-3-full-branch-inventory-33-repos.md on origin/main-tracking main -> shows 15f7579; git show 15f7579 --stat -> exactly one file, 547 insertions, no other path touched"
  - claim: ruling-324-corrections-produce-no-classification-change-in-sow-3
    state: FINDING
    commit: self
    check: "none -- a re-read of SOW-3's own §1/§2a/§5/§8 against RULING-324 §2's two corrections, reasoning below; no git command re-run, no branch re-classified"
---

# branch-sweep SOW-4 — RULING-324 reconciled, chain closed, ownership question left where the ruling left it

## 0 — what this rev is

Spawned to determine whether this chain's remaining scope duplicates `branch-gates`'
concurrent build of `--branches` (a reusable CLI verb in `zero-employee`) now that
`RULING-324` has ratified the five-state taxonomy both chains were blocked on. Per the
spawn's own decision tree: **this is case (b), not (a)** — this chain's job was always a
one-time, read-only inventory *report* filed in the `org` sows repo, not an ongoing tool.
Nothing here touches `zero-employee`; no collision risk with `branch-gates`' concurrent
code work exists or ever existed for this chain's actual deliverable.

**What changed the plan mid-rev:** recon before build (`git branch -a --list
"*branch-sweep*"`) found a local-only branch, `branch-sweep/full-inventory-report`,
already carrying a complete `SOW-3` (created 2026-08-17, 547 lines, `status: FINDING`) —
the full 33-repo / 89-branch inventory this charter's DoD asks for, done, real, every row
backed by a quoted git command, zero mutation. It was never pushed to `origin/main` and
so was invisible to `zeo --locate` / the board / `branch-gates`' own Phase-1 recon (which
could only see this chain's `n:2, status:DRAFT` tail and correctly reported SOW-2's Phase
2 as "never filed" — true of what had *landed*, not of what existed). This is the
SOW-13-loss pattern CLAUDE.md §15 names: the record reached completion but was never
pushed. **`abweichung: DISCOVERED-WORK`** — the plan implied in the spawn context (decide
scope, maybe run Phase 2 fresh) diverged the moment this was found: the correct act was
to land the existing, already-DoD-meeting work, not redo the survey.

Landed this rev at `15f7579`, by explicit pathspec, exactly one file, verified via
`git diff --cached --name-only` before commit (nothing else in the tree — an unrelated
`.master-scratch/` dir and two foreign untracked SOWs sat in the working tree throughout
and were never staged).

## 1 — reconciling SOW-3's taxonomy against RULING-324's two corrections

`RULING-324` §2 forces two corrections onto the "obvious git-derivable reading" both
chains independently used. Checked against SOW-3's own text, not assumed compatible:

**Correction 1 — LIVE is a threshold, not `behind==0`.** SOW-3 §1 already defined LIVE as
"everything else: not merged, not rescue, not stale by the [disclosed `behind>=10`] cut,
and has a resolvable owner" — i.e., it was already threshold-shaped, not an equality, for
the same reason RULING-324 names (SOW-3 §9 itself: `ducktyper`'s repo had zero of ~50+
branches at `behind==0`). SOW-3's threshold logic (a disclosed `behind>=10` cut for
STALE-BASE, LIVE as "not stale by that cut") is a **different mechanism** than RULING-324's
prescribed `behind <= N` LIVE predicate (SOW-3 gates LIVE additionally on owner-resolvability,
which RULING-324 does not require) — but produces no classification SOW-3 needs to redo,
since SOW-3 already reports its LIVE/STALE-BASE split with the actual counts, not a
recomputed one. Any *future* tool built to RULING-324's exact predicate (i.e.
`branch-gates`' `--branches`) may classify a small number of SOW-3's boundary rows
differently — flagged, not reconciled by hand here, since this chain's write-set is
read-only reporting, not a second recomputation pass.

**Correction 2 — STALE-BASE beats ORPHANED on overlap.** Does not change a single row in
SOW-3: its own §2a states plainly that **zero branches met SOW-3's strict ORPHANED bar**
in the run — every candidate that might have overlapped STALE-BASE and ORPHANED was
instead reported as the honest third bucket, **UNRESOLVED-owner** (a branch with no
chartered SOW/stream claiming it, distinct from a positive "no owner exists" claim SOW-3
declined to certify). RULING-324's precedence rule is about resolving a tie between
STALE-BASE and ORPHANED specifically; SOW-3 never produced that tie because it never
called anything ORPHANED. No reclassification needed or performed.

**Net:** RULING-324 ratifies the *shape* SOW-3 already used (threshold over equality,
conservative-read-wins over guessed-ownerlessness) without forcing any row in SOW-3's
already-filed tables to change. This is a `FINDING`, not a `SHIPPED` claim — no git command
was re-run to produce it; it is a re-read of an already-landed document against a ruling
that postdates it, stated as such.

## 2 — ownership question RULING-324 explicitly left open, left open here too

`RULING-324` §4 (branch-sweep's own reception paragraph): *"Resume your own Phase 2 ...
or fold into branch-gates if Master/operator prefers one owner — sequencing between the
two sibling chains is not decided here and is a smaller, separate call."* The ruling did
not resolve which chain owns ongoing branch-hygiene reporting going forward; it only
ratified the taxonomy both needed. This SOW does not resolve it either — per the spawn's
own conservative default ("if unsure, file a closing/HELD rev naming the ambiguity"), and
because this chain's actual charter (a one-time recon report, `CHARTER-branch-sweep.md`
"THE JOB" / "NOT THIS") is now **fully met** by the landed SOW-3: there is no remaining
work this chain's own charter obligates it to do. `branch-gates` owns the only *ongoing*
artifact (`--branches`, the trunk-only hook, `check-base-fresh`) per its own charter and
`RULING-324` §4's reception paragraph directed at it. If a future recurring inventory
report is wanted, that is a new charter decision for Master/operator, not an extension of
this one, which was scoped RECON ONLY from its own first line.

## 3 — why CLOSEOUT, not further work

This chain's `CHARTER-branch-sweep.md` DoD — "a filed report a Master can rule
dispositions off... every state derived from a git command quoted in the filing" — is met
in full by the now-landed SOW-3. Nothing in the spawn context or `RULING-324` obligates
this chain to re-run the survey, extend it, or build tooling (that risk belongs to
`branch-gates` alone, and this chain never touched `zero-employee`). `restaufwand: 0`:
there is no remaining declared work in this chain's own unit. Terminal-state rule (§5):
this is the chain's resting word, `CLOSEOUT`, citing the relieving ruling.

## 4 — self-lint attempted; found a fleet-wide tool defect, not a content defect

Per §5 SELF-LINT-BEFORE-YOU-FILE, ran `zeo doctor` against this file before filing:

```
$ zeo doctor projects/org/sow/branch-sweep/branch-sweep-SOW-4-ruling-324-reconciled-closeout.md
SOW NOT READY ... ✗ required fields incomplete: Field required
```

No field name is given, so before treating this as a real content gap it was
A/A-diagnosed against known-good baselines, per §7's falsification discipline:

```
$ zeo doctor projects/org/sow/branch-sweep/branch-sweep-SOW-2-charter-picked-up-recon-only.md
  → SAME failure, on this chain's own already-landed, already-committed SOW-2.
$ zeo doctor projects/org/sow/branch-sweep/branch-sweep-SOW-3-full-branch-inventory-33-repos.md
  → SAME failure, on the SOW-3 just landed this rev at 15f7579.
$ zeo doctor projects/org/sow/branch-gates/branch-gates-SOW-2-phase1-recon-taxonomy-gap-and-cli-shape.md
  → SAME failure, on a sibling stream's SOW, different author, different content.
$ zeo doctor --changed
  → SAME failure on two wholly unrelated untracked SOWs (DEP-LINT-SOW-04, llmals-hud-SOW-60)
    this session never touched or authored.
```

**Every SOW checked fails identically, including already-landed, already-conformant
files from other streams.** This is a `zeo`/`zero-employee` tooling defect (the `doctor`
verb, likely in the Typer-migration path per this session's `git log` showing
`feat(cli): migrate zeo entry point to Typer` and `release: v0.4.0` immediately
preceding today's RULING-319/320 gate-defect findings in the same area), not a defect
in this SOW's own frontmatter. Per §6a/§8 this chain's write-set is its own chain dir
only — `zero-employee` is out of scope to fix here, same reasoning that kept
`branch-gates`' Phase 1 from touching foreign packages under the type-starvation tell.
**Flagged for Master/the tooling stream, not fixed by this chain.** Filing proceeds:
the content-level requirements (dated header, identity block, ledger claim/commit/check
shape, `resolved_by` precision, terminal-state rule) were checked by hand against
`authoring/sow-authoring-SKILL.md`'s own "Before you file" list since the mechanical
gate is not currently trustworthy fleet-wide.

## CHANNEL AUDIT

All decisions this session are filed in this SOW, not chat: yes. The
discovered-unpushed-branch finding, the RULING-324 reconciliation, the
ownership-question non-resolution, and the `zeo doctor` fleet-wide defect are all
recorded here, in the ledger and prose, not left to a transcript. `resolved_by:
"ruling: RULING-324"` set precisely per the spawn's own requirement, closing that
ruling's citation obligation for this chain.

— branch-sweep stream (AGENT, RULING-206), 2026-08-20
