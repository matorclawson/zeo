---
sow: doctrine-amend
project: org
rev: 3
n: 3
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 2
status: SHIPPED
lifecycle: DECISION-RECORD
execution_model: AGENT
issue_first: true
done_when: "n/a - this rev's DoD is met: the one first-act line lands on BOOT-SUBAGENT.md, diff is minimal, re-verified against fresh base"
restaufwand: 6
abweichung: "none - this rev executes exactly what SOW-2's next_three_acts and the operator's
  own charter-scoping message named: item 2's remaining half (the first-act fetch/rebase/
  report-delta line), and nothing else. Items 1 and 3 remain sequence-blocked behind
  branch-gates per SOW-2's finding and are untouched this rev."
write_set: "roles/BOOT-SUBAGENT.md only - the declared write-set (authoring/*SKILL.md,
  roles/BOOT-*.md) permits this; no other file in the write-set touched this rev"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 15f7579d3b3a3171199b8d10352113d86af545c5
last_head_work_repo: 15f7579d3b3a3171199b8d10352113d86af545c5
ledger:
  - claim: reverify-boot-little-claude-still-absent-and-boot-subagent-header-still-present
    state: FINDING
    commit: self
    check: "ls roles/BOOT-LITTLE-CLAUDE.md -> No such file or directory (exit 1); sed -n 3p
      roles/BOOT-SUBAGENT.md -> 'Teaches GEMINI.md / CLAUDE.md Rev 17 ...' unchanged since
      b976970, git log -3 -- roles/BOOT-SUBAGENT.md confirms no touch between SOW-2's read and
      this rev's start - SOW-2's two findings both re-confirmed against the fresh base before
      this rev built on them, per the operator's own instruction not to trust a few-hours-old
      finding blindly"
    gate: "recon — grep/git/read against live corpus, no code gate applies"
  - claim: first-act-fetch-rebase-report-delta-line-added-to-boot-subagent-8
    state: SHIPPED
    commit: self
    check: "git diff -- roles/BOOT-SUBAGENT.md shows exactly 2 added lines, 0 removed, appended
      as item 4 of section 8 YOUR FIRST THREE ACTS: 'Fetch, rebase, and report the merge-base
      delta before trusting any not-yet-landed finding against the fresh base - GEMINI.md /
      CLAUDE.md section SHARED-MAIN.' wc -l before/after: 160 -> 162 (matches the 2-line diff,
      no truncation). One clause, cites section SHARED-MAIN rather than restating it - no
      canonical CLAUDE.md line yet states fetch/rebase/report-delta as doctrine itself (grepped
      'merge-base\\|merge_base\\|fetch\\|rebase' in claude-md/CLAUDE.md - no prior first-act
      instance to duplicate), so the line points at the nearest load-bearing mechanism it is an
      instance of (content-addressed commit-finding on a busy trunk, section SHARED-MAIN,
      claude-md/CLAUDE.md:658) rather than inventing new canonical prose, matching the charter's
      NOT THIS clause"
    gate: "manual diff read - no code gate in this doc-only repo; DoD's own gate (zeo --skill)
      is separately reported broken below, see the FAILED-GATE claim"
  - claim: zeo-skill-flag-gate-is-broken-post-typer-migration-cannot-produce-the-charters-named-check
    state: FINDING
    commit: self
    check: "zeo --skill roles/BOOT-SUBAGENT.md -> exit 2, 'zeo: path does not exist:
      --skill roles/BOOT-SUBAGENT.md' (Typer positional-arg parsing swallows the flag; same
      failure with --skill=path and with `zeo lint --skill path`). zeo roles/BOOT-SUBAGENT.md
      (the bare file-or-dir form usage line names) does NOT narrow to that file either: byte-
      identical GOVERNANCE-sweep output for `zeo roles/BOOT-SUBAGENT.md`, `zeo roles/BOOT-
      MASTER.md`, and `zeo .` (diffed all three, identical). Within that sweep, BOOT-SUBAGENT.md
      is the ONE governance doc silently ABSENT from the per-file checklist (BOOT-MASTER,
      BOOT-SPARRING, and all 5 authoring skills print explicit checkmark lines; BOOT-SUBAGENT
      does not appear by name anywhere in the output) - in its place sits an unlabeled
      '[skill-rev-missing] skill has no Teaches CLAUDE.md Rev N header' warning, which is FALSE:
      sed -n 3p roles/BOOT-SUBAGENT.md plainly carries 'Teaches GEMINI.md / CLAUDE.md Rev 17'.
      Byte-diffed line 3 of BOOT-SUBAGENT.md against BOOT-MASTER.md's line 3 (which DOES grade
      green): the only difference is the 'GEMINI.md / ' dual-compat prefix before 'CLAUDE.md
      Rev 17' - the grader's header regex almost certainly anchors on 'Teaches CLAUDE.md Rev'
      at the start of the bold span and the GEMINI.md prefix breaks the match. git log -p -1
      -- roles/BOOT-SUBAGENT.md on its origin commit shows this prefix was present from the
      file's creation (b976970, predates this stream and today's edit) - not caused by this
      rev's 2-line addition. This is a zeo tool defect outside this stream's write-set and
      circle of control (I do not own zeo's grader source) - recorded per Chesterton's-fence /
      circle-of-control doctrine, not fixed here. My own edit is separately, manually verified
      correct (see prior claim) since the mandated gate cannot currently render a verdict on
      this specific file."
    gate: "recon — the gate itself is the subject of this finding; no substitute gate exists in
      this stream's scope"
next_three_acts: ["report to Master both open blockers: (a) the zeo --skill flag regression
  (parsed as a positional path, exit 2) and the header-regex miss on the GEMINI.md-prefixed
  Teaches line (BOOT-SUBAGENT.md silently absent from the governance sweep's checklist) - this
  likely also affects any other dual-compat-prefixed boot doc and should be triaged as a tool
  defect, not a doctrine-amend scope item", "once branch-gates ships --branches, resume items 1
  and 3 per SOW-2's sequencing finding", "this stream's own remaining charter scope (item 2) is
  now fully closed pending only the broken gate's eventual fix - no further doctrine-amend work
  is owed on item 2"]
---

# doctrine-amend — SOW-3 — item 2's remaining half: the BOOT-SUBAGENT first-act line

## Why this rev exists

SOW-2 (Phase 1 measurement, this same chain) found item 2 of the charter split into two
independent sub-parts: the `Teaches CLAUDE.md Rev N` header gap (already closed, incidentally,
by unrelated role-tree work `b976970`) and the first-act fetch/rebase/report-merge-base-delta
line (still fully owed, no dependency on `branch-gates` or anything else unbuilt). This rev
executes the second, buildable-now half only. Items 1 and 3 remain untouched — both are
sequence-blocked behind `branch-gates` shipping its `--branches` verb, per SOW-2's finding,
and the operator's scoping message for this rev explicitly excluded them.

## Re-verification against the fresh base (not trusting my own prior SOW blindly)

Per instruction, I did not simply trust SOW-2's hours-old findings — I re-ran both checks this
rev, before writing anything:
- `roles/BOOT-LITTLE-CLAUDE.md` — still absent (`ls` → No such file or directory). Confirmed
  again, not assumed from the prior rev.
- `roles/BOOT-SUBAGENT.md` line 3 — still carries the `Teaches GEMINI.md / CLAUDE.md Rev 17`
  header, unchanged since `b976970`. `git log -3 -- roles/BOOT-SUBAGENT.md` shows no commit
  landed on this file between SOW-2's read and this rev's start. Ground held.

Both of SOW-2's load-bearing findings for this rev's scope stood up to re-verification.

## The edit

One clause appended as item 4 of `roles/BOOT-SUBAGENT.md` §8 ("YOUR FIRST THREE ACTS" — now
four, but renumbering the section header was out of scope and not requested):

```
4. Fetch, rebase, and report the merge-base delta before trusting any not-yet-landed finding
   against the fresh base - GEMINI.md / CLAUDE.md section SHARED-MAIN.
```

Diff is exactly 2 lines added, 0 removed (`wc -l`: 160 → 162). Register matched to
`roles/BOOT-MASTER.md`'s own first-act phrasing (terse imperative, numbered-list item, a
pointer citation rather than restated doctrine — e.g. BOOT-MASTER's own "FIRST ACTS UNCHANGED
... plus one:" pattern at its §11 tail).

**Why it cites §SHARED-MAIN and not a more literal "fetch/rebase" doctrine line:** I grepped
`claude-md/CLAUDE.md` for `merge-base|merge_base|fetch|rebase` before writing anything (recon
before build, §3). No existing canonical line states the fetch/rebase/report-delta discipline
itself as doctrine — that is precisely why the charter chartered this amendment; the substance
is new. Per the charter's DoD ("do not restate fleet doctrine — cite it"), I pointed at the
nearest load-bearing mechanism this instruction is an instance of: §SHARED-MAIN
(`claude-md/CLAUDE.md:658`) — "find your commit by content, never by position" on a busy
multi-stream trunk, and its explicit tie to re-verifying a base before trusting a git-fact. The
alternative (writing new canonical prose) would have failed the charter's own "CLAUDE.md itself
gains nothing" clause.

## The DoD's gate is broken — reported, not worked around

The charter's DoD requires `zeo --skill <path>` to grade the amended doc CURRENT at canonical
Rev. I ran it. It does not work:

1. **`--skill` itself errors.** `zeo --skill roles/BOOT-SUBAGENT.md` → exit 2, `"zeo: path does
   not exist: --skill roles/BOOT-SUBAGENT.md"`. The flag is being parsed as a positional file
   argument, not recognized as a flag — consistent with the recent CLI migration to Typer
   (`16544f5 feat(cli): migrate zeo entry point to Typer`, visible in this repo's recent log).
   `roles/TOOL-RUNBOOK.md` (synced 2026-08-02, sow-lint 0.23.0) and the charter both still name
   `--skill` as current; the installed `zeo 0.4.1` no longer honors it under any spelling I
   tried (`--skill <p>`, `--skill=<p>`, `zeo lint --skill <p>`, `zeo doctor --skill <p>`).
2. **The bare `zeo <file-or-dir>` form (the usage line's stated replacement) does not narrow
   either.** `zeo roles/BOOT-SUBAGENT.md`, `zeo roles/BOOT-MASTER.md`, and `zeo .` all produce
   byte-identical output — a fixed, corpus-wide GOVERNANCE sweep regardless of the path
   argument given.
3. **Within that sweep, `BOOT-SUBAGENT.md` is the one governance doc that never appears by
   name.** `BOOT-MASTER.md`, `BOOT-SPARRING.md`, and all five `authoring/*SKILL.md` files each
   print an explicit `✓ <name> current at Rev 17` line. `BOOT-SUBAGENT.md` does not — in its
   place is one unlabeled `⚠ [skill-rev-missing] skill has no 'Teaches CLAUDE.md Rev N' header`
   warning. That warning is **false**: line 3 plainly carries the header. Byte-diffing line 3
   against `BOOT-MASTER.md`'s (which grades green) shows the only difference is the dual-compat
   `GEMINI.md / ` prefix before `CLAUDE.md Rev 17` — the grader's regex almost certainly anchors
   on `Teaches CLAUDE.md Rev` at the very start of the bold span, and the prefix breaks it.
4. **This is pre-existing, not caused by this rev.** `git log -p -1 -- roles/BOOT-SUBAGENT.md`
   on the file's origin commit shows the `GEMINI.md / ` prefix was present at creation
   (`b976970`), well before this stream touched the file today.

Per circle-of-control (I do not own `zeo`'s grader source, and it is outside this stream's
declared write-set), I recorded this rather than fixing it. My own edit is separately verified
correct by direct diff/`wc -l` inspection (above) since the mandated gate cannot currently
render any verdict — true or false — on this specific file.

## What remains open

Item 2 of the charter is now closed on this stream's side: the header sub-part was already
done (SOW-2), and the first-act line is done (this rev). Items 1 and 3 remain sequence-blocked
behind `branch-gates` per SOW-2's unchanged finding — not touched this rev, per explicit scope.
The one loose end is the broken `--skill` gate / header-regex miss, which I'm flagging to
Master as a tooling defect (likely belongs to whichever stream owns `zeo`'s CLI/grader code,
not `doctrine-amend`).

## Channel audit

All decisions/findings this session are filed in this SOW; none live only in chat. No new
ruling-request opened this rev — the gate-defect finding is reported as a FINDING for Master's
triage, not escalated as a blocking ruling-request, since it does not block this stream's own
scope from closing (item 2 is done regardless of the gate's ability to confirm it).
