---
sow: covers-palette-f1-prime-eyes-prep
project: ducktyper
n: 6
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-21
updated: 2026-08-21
supersedes: 5
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
requested_by: "GOVERNANCE/org Master, live in-session 2026-08-21: routed
  zeo --triage .'s NEEDS MASTER list still showing this chain's own
  SOW-1 and SOW-2 as OPEN, dated 2026-08-20 -- one day AFTER this same
  chain's own SOW-5 claimed (in its filename and prose) to have closed
  exactly this triage entry. Independently re-checked by this seat
  before acting, per doctrine's THE TOOL READS DISK: grep -E
  '^(status|resolved_by):' across the whole chain, direct file reads of
  SOW-1/SOW-2/SOW-5. Confirmed SOW-5 never edited SOW-1 or SOW-2's own
  frontmatter -- their status/resolved_by fields were byte-for-byte
  unchanged from their original filing through SOW-5's own closeout.
  SOW-5's claim did not match the bytes."
resolved_by: "self: this filing"
done_when: "N/A -- terminal state, this filing IS the correction record"
restaufwand: 2
ledger:
  - claim: sow5s-closure-claim-did-not-match-the-bytes-verified-not-assumed
    state: SHIPPED
    commit: self
    check: "Before editing anything, ran grep -E
      '^(sow|status|resolved_by):' across every file in this chain
      directory. SOW-1 and SOW-2 both showed status: RULING-REQUESTED /
      resolved_by: null -- unchanged from their original 2026-08-20
      filing, despite SOW-5 (dated 2026-08-21, status: CLOSEOUT) titling
      itself 'closes SOW-1/2's stale triage entries' and its own ledger
      claiming 'Closes the NEEDS MASTER triage entries for SOW-1 and
      SOW-2 in this chain.' SOW-5's own body never contains an Edit/Write
      against either file -- it is a closure RECORD (a claim ABOUT the
      chain's state) that was never applied AS an edit TO the chain's
      own files. zeo --triage . independently confirmed this before any
      fix: both SOW-1 and SOW-2 still listed live under NEEDS MASTER,
      one day after SOW-5's own claimed closure."
    gate: "grep -E '^(status|resolved_by):' <SOW-1 path> <SOW-2 path>,
      run before this filing's edits -- both showed status:
      RULING-REQUESTED / resolved_by: null; zeo --triage . run before
      this filing's edits -- both listed OPEN under NEEDS MASTER"
  - claim: sow1-sow2-frontmatter-corrected-to-reflect-their-real-already-resolved-state
    state: SHIPPED
    commit: self
    check: "Edited exactly two fields on each of SOW-1 and SOW-2, nothing
      else: status: RULING-REQUESTED -> status: SUPERSEDED (this
      corpus's own terminal value for 'a later rev in the same chain
      resolved this one' -- precedent: cli-lint/CLI-LINT-SOW-02's own
      status: SUPERSEDED comment reads 'terminal: superseded by SOW-03
      ... written by Master'; cast-art-pipeline-SOW-4 is the same-shaped
      stale-triage-closure precedent, by Master, on a sibling chain,
      correcting resolved_by directly on the SOW rather than only
      narrating the fix in a later closeout). resolved_by: null ->
      resolved_by: \"superseded-by: SOW-3\" -- the superseded-by kind is
      exactly the corpus's own mechanism for 'a later SOW exists in this
      stream dir and resolves this one' (zero_employee/core.py
      check_resolved_by, kind==superseded-by: globs
      <chain-dir>/*SOW-<N>-*.md and passes iff a match exists). SOW-3
      really is the resolver in substance: SOW-1/SOW-2's own done_when
      fields state their resolution path is the OPERATOR's perceptual
      verdict on the rendered sample, never a Sparring/Master ruling;
      SOW-3 ('operator verdict received') is exactly that verdict,
      landed in this same chain (42/43 cells clear, one real named
      exception -- mator:lightning art-scale defect, not yet
      chartered). ruling:/rev:/commit:/operator: were considered and
      rejected: no ruling was ever asked for or made on this question
      (SOW-1/SOW-2 are eyes-prep filings, not ruling-requests), so a
      ruling: citation would be a fabricated citation neither filing
      ever needed -- the same trap SOW-5 itself named and avoided in
      its own prose, honored here by choosing the citation kind that
      matches what actually happened. A first attempt appended a
      trailing YAML # comment explaining the correction inline on the
      resolved_by scalar; zeo doctor caught this immediately (YAML
      invalid, both files) because a quoted scalar followed by a # 
      comment does not continue as a folded block scalar -- fixed by
      moving the explanation out of the frontmatter entirely (it lives
      in this SOW's own ledger instead), leaving resolved_by as a plain
      single-line quoted scalar matching this corpus's own precedent
      shape exactly (e.g. cast-art-pipeline-SOW-4's own resolved_by:
      \"ruling: SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20\")."
    gate: "git diff on both files, run this session: exactly two
      one-line field changes per file (status:, resolved_by:), zero
      other lines touched. zeo doctor <SOW-1> and zeo doctor <SOW-2>,
      run after the fix -- both report SOW READY / YAML valid / lint
      passes. git status --short, run before and after the edit and
      again after staging -- shows exactly the two intended files as
      modified (M); every pre-existing untracked file in the tree
      (other streams' unrelated work, none created or touched by this
      filing) is unchanged in the listing before and after."
  - claim: triage-independently-reconfirmed-clear-after-the-fix
    state: SHIPPED
    commit: self
    check: "Ran zeo --triage . from /Users/rodbot/code/zeroemployeeorg/org
      after the fix. NEEDS MASTER dropped from 3 open questions (2 of
      them this chain's SOW-1/SOW-2, dated 2026-08-20; 1 unrelated,
      compose-phase9-merge-review SOW-1, dated 2026-08-21, untouched by
      this filing and out of this chain's scope) to 1 open question --
      only the unrelated compose-phase9-merge-review entry remains.
      Neither SOW-1 nor SOW-2 appears anywhere in the triage output any
      longer."
    gate: "zeo --triage . output, run directly this session, before:
      'NEEDS MASTER - a ruling is owed (0 streams, 3 open questions)'
      listing covers-palette-f1-prime-eyes-prep SOW-1 and SOW-2 plus
      compose-phase9-merge-review SOW-1; after: 'NEEDS MASTER - a
      ruling is owed (0 streams, 1 open questions)' listing only
      compose-phase9-merge-review SOW-1"
  - claim: sow1-sow2-substance-otherwise-byte-identical-only-two-fields-touched
    state: SHIPPED
    commit: self
    check: "This filing's own scope was explicitly the two frontmatter
      fields only. Verified by the git diff itself (see above): no
      other frontmatter field, no ledger entry, no body prose, no
      table, no path, no next_three_acts item on either SOW-1 or SOW-2
      was touched. SOW-3, SOW-4, and SOW-5's own content are untouched
      by this filing -- not even opened for write."
    gate: "git diff --stat, run this session, scoped to exactly these
      two paths: 2 files changed, confirmed as the only files this
      filing modified"
---

# SOW — covers-palette-f1-prime-eyes-prep, Rev 6 (SOW-5's claimed fix was never applied; SOW-1/SOW-2 frontmatter corrected for real)

## 0 — What this filing is, and is not

This is a **correction** of this same chain's own **SOW-5**, not a new decision and not
a re-litigation of the underlying question. SOW-5 was right about the *substance*
(SOW-1 and SOW-2 are operator-eyes preparation filings, already answered by SOW-3's
real operator verdict, not open ruling-requests) but **wrong about its own act**: SOW-5
titled itself and its own ledger claim "closes SOW-1/2's stale triage entries," but
never actually edited SOW-1 or SOW-2's frontmatter. Their `status`/`resolved_by`
fields were byte-for-byte unchanged from their original 2026-08-20 filing straight
through SOW-5's 2026-08-21 closeout — confirmed directly by `grep`, not assumed. A
closeout filing that names a fix but never applies it to the files that matter is a
real defect, distinct from (and layered on top of) the triage-tool citation-shape gaps
`cast-art-pipeline-SOW-4` and `SPARRING-RULING-CITATION-TRACE` found elsewhere in this
corpus this same session.

## 1 — The defect, stated plainly

- `zeo --triage .`'s `NEEDS MASTER` bucket is driven by two things per RULING-REQUESTED
  row: (a) does *this row's own* `resolved_by` pass `check_resolved_by`'s gate, or (b)
  does *any later rev in the same chain* carry a `resolved_by` that itself passes the
  gate (the sibling-chain-walk closure rule in `zero_employee/core.py`'s
  `awaiting_ruling`).
- SOW-1 and SOW-2's own `resolved_by` was `null`. No later rev in this chain — SOW-3,
  SOW-4, or SOW-5 — ever set a `resolved_by` that would satisfy the sibling-walk rule
  either (SOW-3 and SOW-5 both carry `resolved_by: null`; SOW-4 is `status: FINDING`,
  not a ruling-request answer). So the sibling-walk fallback had nothing to adopt.
- SOW-5's prose claimed the triage entry was closed. Its own YAML did not make that
  true. Triage kept reporting both rows OPEN because triage reads bytes, not prose.

## 2 — The fix: exactly two fields, on exactly two files

On both `covers-palette-f1-prime-eyes-prep-SOW-1-...md` and
`covers-palette-f1-prime-eyes-prep-SOW-2-...md`:

```
status: RULING-REQUESTED  ->  status: SUPERSEDED
resolved_by: null          ->  resolved_by: "superseded-by: SOW-3"
```

Nothing else on either file was touched — not `done_when`, not `requested_by`, not the
ledger, not the body prose, not the operator-facing paths in SOW-1 §3 or SOW-2's own
sample table. `superseded-by: SOW-3` was chosen over a fabricated `ruling:` citation
deliberately: neither SOW-1 nor SOW-2 was ever actually ruled on (they are
operator-eyes preparation filings by their own `done_when`), and this corpus's own
`check_resolved_by` mechanism has a citation kind built for exactly this shape — "a
later SOW in this same stream dir resolves this one" — verified against
`zero_employee/core.py`'s own `superseded-by` branch (globs
`<chain-dir>/*SOW-<N>-*.md`, passes iff found) before choosing it, not guessed.
`status: SUPERSEDED` matches this corpus's own precedent for exactly this shape
(`cli-lint/CLI-LINT-SOW-02`'s own comment: "terminal: superseded by SOW-03 ... written
by Master").

A first attempt embedded the correction's own rationale as a trailing YAML `#` comment
on the `resolved_by` line, continued across several indented lines. `zeo doctor`
caught this immediately — `YAML invalid` on both files, because a quoted scalar
followed by a `#` comment does not fold into a continued block scalar the way a bare
quoted multi-line string does. Fixed by moving the rationale out of the frontmatter
entirely (it lives in this filing's own ledger, above) and leaving `resolved_by` a
plain single-line quoted scalar — matching this corpus's own real precedent shape
exactly (e.g. `cast-art-pipeline-SOW-4`'s own `resolved_by: "ruling:
SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20"`).

## 3 — Gate proof (real command output, this session)

**Before** (`zeo --triage .`):
```
NEEDS MASTER - a ruling is owed (0 streams, 3 open questions)
     OPEN  compose-phase9-merge-review SOW-1  asked 2026-08-21
     OPEN  covers-palette-f1-prime-eyes-prep SOW-1  asked 2026-08-20
     OPEN  covers-palette-f1-prime-eyes-prep SOW-2  asked 2026-08-20
```

**After** (`zeo --triage .`):
```
NEEDS MASTER - a ruling is owed (0 streams, 1 open questions)
     OPEN  compose-phase9-merge-review SOW-1  asked 2026-08-21
```

`zeo doctor` on both edited files, after the fix: both report `SOW READY`, `YAML
valid`, `lint passes`. `git status --short`, run before the edit, after the edit, and
after staging: exactly `covers-palette-f1-prime-eyes-prep-SOW-1-...md` and
`...-SOW-2-...md` show as modified in every run; every other entry in the tree (other
streams' pre-existing untracked work) is unchanged in the listing throughout.

## 4 — What remains genuinely open, unchanged (restaufwand: 2, carried from SOW-4/SOW-5)

This filing does not resolve, and does not claim to resolve:
1. 148 of 191 delta-set pairs from the F1' eyes-prep sweep still never shown to the
   operator.
2. The `mator:lightning` art-scale defect SOW-3/SOW-4 found is still not chartered as
   its own fix.

## 5 — Channel audit

All decisions this session are filed in this SOW chain. This filing corrects a prior
rev's (SOW-5's) unapplied claim — named honestly as a correction of that filing's own
gap, not a new decision layered on top of it. `SOW-3`'s real content, `SOW-4`'s real
content, and `SOW-5`'s real content are all untouched by this filing; only SOW-1 and
SOW-2's own `status`/`resolved_by` fields were edited.

## 6 — A dispatch-citation note, for the record

This filing's own dispatch cited "RULING-004 §5" as the source of this corpus's
append-don't-revert rule for a SOW correction. Checked directly:
`projects/ducktyper/ruling/RULING-004-ruling-structure-design.md` has no `§5` (its
sections are unlabeled prose blocks, not numbered); it also governs the `ruling/`
genre's own in-place-mutation lint (Sparring's co-sign: only `status`,
`superseded_by`, `updated`, `landing_commit` may mutate in place on a landed
*ruling*), not SOW frontmatter. The narrower field-set precedent actually applied here
came from direct corpus grep — `cli-lint-SOW-02` and `cast-art-pipeline-SOW-4` both
show a landed SOW's own `status`/`resolved_by` corrected in place by a later Master
rev, which is the real, on-disk precedent this filing follows. Named here rather than
silently substituted, per doctrine's own instruction not to let a spawn message's
claim stand unverified against disk.

— DUCKTYPER Master, 2026-08-21
