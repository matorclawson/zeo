---
sow: cold-start
project: zero-employee
n: 2
rev: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
status: DRAFT
lifecycle: DESIGN-MEMO
issue_first: true
resolved_by: null
requested_by: "ruling: 278"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: null
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: f23ae82
done_when: "`zeo cold-start <repo-path>` runs checklist items 1, 3, 8, 9, 10 from RULING-278 s3 (identity, existing-gate presence, existing-docs surface, TODO/FIXME/issue scan, secrets presence-only scan) against a real target repo, each item recorded with the exact command run and its literal output/exit code -- NOT summarized or paraphrased -- and writes ONE SOW file, <PROJECT>-COLD-START-SOW-1-ist-aufnahme.md, status: FINDING, lifecycle: RECON, under projects/<project>/sow/cold-start/ in the SOWS repo (never the work repo -- proven by a probe asserting zero commits land in the WORK repo). The SOW's own body states plainly which 5 of the 10 checklist items are covered and which 5 (stack-dependent: test/lint/typecheck runs, dependency health) are deferred to a later charter, not silently omitted. Items 2, 4, 5, 6, 7 are explicitly OUT OF SCOPE -- they need REPO-EQUIP-SOW-1's stack detector, which has not shipped. No RICE scoring, no Soll-Vorschlag SOW, no role definition (roles/agents/zeo-cold-start.md) -- those are a separate, later charter. make verify green; a regression test proves the exact RULING-278 s0 gap (a repo with .claude/ installed but no SOW/ruling at all) now produces a real, non-placeholder partial survey instead of nothing."
restaufwand: 3
---

# COLD-START-SOW-2 — charter: partial Ist-Aufnahme verb, checklist items 1/3/8/9/10 only

## 0 — why this is a NARROWER slice than COLD-START-SOW-1's own full charter

`COLD-START-SOW-1` (read in full — `projects/zero-employee/sow/cold-start/COLD-START-SOW-1-charter-the-ist-aufnahme-role-and-verb-per-ruling-278.md`)
charters the FULL RULING-278 program: a role definition, the complete
10-item checklist, RICE-scored Soll-Vorschlag proposal, and a HANDOVER
filing. Its own §s5 ("first three acts for the seat") already names the
right first slice explicitly:

> "Build and prove checklist items 1, 3, 8, 9, 10 first (no stack-detector
> dependency, fixture-testable immediately)... A working 5-of-10-item
> survey that says plainly what it skipped and why is worth more than
> nothing shipped this session."

This SOW charters exactly that slice, and nothing more. `COLD-START-SOW-1`
remains the standing full charter; this is its first buildable increment,
matching the same "one scoped, independently-landable step" discipline
`REPO-EQUIP-SOW-1`'s own 6-step split has used all session.

## 1 — the 5 items in scope, verbatim from `RULING-278` §3

1. **Identity.** Git remote, default branch, commit count, first-commit
   date, last-commit date.
3. **Existing gate presence.** Does a CI config exist (`.github/workflows/`,
   `.gitlab-ci.yml`, etc)?
8. **Existing documentation surface.** README present and non-trivial
   (more than a title + one line)?
9. **Existing TODO/FIXME/XXX markers and open GitHub issues** (if `gh` is
   available and authenticated; skip cleanly and say so if not).
10. **Secrets/safety scan, presence-only.** Does `.env`/`.env.example`
    exist? Is `.env` in `.gitignore`? (A bounded, known-pattern grep —
    NOT an external scanning service, per `RULING-278`'s own §s4
    exclusion in `COLD-START-SOW-1`.)

## 2 — explicitly OUT of scope

- Items 2, 4, 5, 6, 7 (stack detection, test/lint/typecheck runs,
  dependency health) — all need `REPO-EQUIP-SOW-1`'s stack detector,
  which has not shipped (verify this is still true before building —
  `grep -rn "detect_stack\|def.*stack" src/zero_employee/`).
- RICE scoring, the Soll-Vorschlag SOW, the role definition
  (`roles/agents/zeo-cold-start.md`) — `COLD-START-SOW-1`'s own later
  acts, not this SOW's.
- No auto-chartering of anything the survey finds — this produces one
  `FINDING`/`RECON` SOW and stops. `RULING-278`'s own autonomy boundary
  (its §5, read it) is the single most important property of the whole
  program — do not let a partial slice erode it.

## 3 — output shape

One SOW: `<PROJECT>-COLD-START-SOW-1-ist-aufnahme.md`, `status: FINDING`,
`lifecycle: RECON`, written under `projects/<project>/sow/cold-start/`
in the SOWS repo (`zeroemployeeorg/org`) — **never** the work repo.
`COLD-START-SOW-1`'s own §s3 states why this matters: "The freshly-
equipped WORK repo receives zero commits from this process." Prove this
with a probe — run `zeo cold-start` against a real throwaway target repo
fixture, assert zero commits landed in that target repo, only the SOW
file exists in the SOWS repo.

The SOW body must state PLAINLY which 5 items ran and which 5 are
deferred and why (stack-detector dependency) — not silently omit them.
This is the "5-of-10 that says plainly what it skipped" property named
in COLD-START-SOW-1 §s5.

## 4 — tests required

1. Each of the 5 checklist items proven against a real fixture repo
   (`tmp_path` + `git init`), asserting the SOW body records the exact
   command run and its literal output — not a paraphrase.
2. The zero-commits-in-work-repo probe (§3 above).
3. A regression test reproducing the exact `RULING-278` §0 gap: a repo
   with `.claude/` installed (use `zeo equip` from the now-shipped
   `REPO-EQUIP-SOW-6`/`SOW-8` work if convenient) but no `sow/`/`ruling/`
   content at all — confirm `zeo cold-start` now produces a real,
   non-placeholder 5-item survey where `zeo scaffold` would have
   produced an empty stub (`COLD-START-SOW-1`'s own cited evidence:
   `scaffold.py:215`, `title: 'Initial Workstream SOW'`, body literally
   `'Define objective for workstream <name>.'`).

## CHANNEL AUDIT

Chartered, not Master-executed — real survey-item implementation with
genuine judgment calls (how to detect CI config across multiple CI
systems, how to handle a missing `gh` auth gracefully). Matches the
discipline every other slice in this session's repo-equip/priority-nwa
chains received.

— Master (AGENT, RULING-206), 2026-08-17
