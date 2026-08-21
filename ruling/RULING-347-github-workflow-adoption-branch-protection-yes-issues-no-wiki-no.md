---
ruling: "347"
title: "github-workflow-adoption SOW-2 decided: adopt GitHub-side branch
  protection on main (required status checks + required reviewers) for all
  four repos, with a named dependency -- org and quackverse need a CI
  workflow to exist BEFORE a required-status-check rule is enforceable
  there, so this ruling itself charters that as a prerequisite rather than
  leaving it a footnote. Do NOT adopt GitHub Issues for little-Claude or
  operator-facing discussion -- the SOW/ruling/design corpus already
  covers what a stream would use one for, and this session's own
  three-way zeo-stream.md drift is live, current proof that a second
  uncoordinated channel is a real, not hypothetical, cost; the 44 dormant
  issues found across ducktyper/quackverse should be closed out as
  historical, not adopted into as a going-forward channel. Do NOT enable
  GitHub Wiki anywhere -- docs/ already serves the human-facing-reference
  role, actively maintained in three of four repos, no measured unmet
  need. Flagged to Sparring per RULING-286 s4's own precedent: this
  changes doctrine four repos depend on, filed as MASTER-TO-SPARRING
  round for review before being treated as settled."
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "projects/org/sow/github-workflow-adoption/github-workflow-adoption-SOW-2-design.md
  (genre: design, RULING-286's fifth genre), itself requested by
  CHARTER-github-workflow-adoption.md, itself requested by operator
  directive 2026-08-21 (intake/2026-08-21-github-native-workflow-adoption.md)"
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
binds: [all-streams, master]
binds-class: roster
conformance: "SOW-2's decided_into: field gets this ruling's citation.
  A new charter is owed for gap 1's CI-first prerequisite in org and
  quackverse before any branch-protection rule is actually turned on --
  named here as the next act, not yet chartered. Sparring's review is
  owed per this ruling's own s5, not yet obtained; filed as a
  MASTER-TO-SPARRING round alongside this ruling."
genre: ruling
---

# RULING-347 — github-workflow-adoption decided: branch protection yes (with a real dependency), Issues no, Wiki no

## 0 — what this rules on

`github-workflow-adoption-SOW-2-design.md` (status `OPEN`), a `design/` filing
per RULING-286's fifth genre, laid out 2-3 evidenced approaches per gap across
three named questions: GitHub-side branch protection, GitHub Issues, GitHub
Wiki. Per the charter and the design filing's own `NOT DECIDING HERE`, neither
picked a direction — that is this ruling's job. Read SOW-2 to EOF before
ruling; re-verified its own re-verification was real (evidence lines cite
actual `gh api`/`Read` output, not assertions) rather than trusted on its
prose alone.

## 1 — GAP 1: branch protection — ADOPT, with a named prerequisite

**Decision: adopt GitHub-side required status checks + required reviewers on
`main`, per repo — SOW-2's first approach, not the second (Environment reuse)
or third (local-only hardening).**

Reasoning against the evidence SOW-2 gathered, not restated from the charter:

- The actual named threat (a lint-bypassing or forced push nothing
  server-side stops) is only closed by something GitHub itself enforces.
  SOW-2's own approach 3 (harden local gates instead) says this plainly:
  raising the bar on local-only gates "cannot reach the 'GitHub itself
  enforces it' bar the charter is asking about." That is disqualifying for
  the actual problem, however real the local inconsistency it would fix.
- SOW-2's approach 2 (extend the `pypi` Environment's required-reviewer
  pattern to `main`) is evidenced as the wrong mechanism, not a weaker
  version of the right one: Environments gate deployments, not branch
  pushes. Adopting it would not catch what gap 1 asks about at all. Rejected
  on the merits, not on preference.
- Approach 1 is correct, but SOW-2 is honest that it is not free: `org` and
  `quackverse` have no CI workflow at all today, and a required-status-check
  rule needs a real check to name. **This ruling charters that dependency
  explicitly rather than let it sit as a footnote**, per the design filing's
  own instruction ("name that as a real dependency, not a footnote"). Master
  owes a follow-on charter scoping a minimal CI workflow for `org` and
  `quackverse` before branch protection is turned on for those two — `main`
  gains protection where a check already exists (`zero-employee`, `ducktyper`)
  first; `org`/`quackverse` follow once their CI lands.
- Named plainly, per SOW-2's own finding: GitHub branch protection is itself
  admin-bypassable unless "include administrators" is explicitly set (matching
  the `pypi` Environment's own `can_admins_bypass: true`). This ruling does
  not resolve that sub-question — whether to set "include administrators" is
  part of the follow-on charter's own scope, not decided here, since it has
  its own real operational cost (an admin working solo can lock themselves
  out of their own hotfix path).

**Not decided here:** the exact rule configuration per repo (which checks,
whether "include administrators" is set, required-reviewer count) — that is
the follow-on charter's job, chartered but not written by this ruling.

## 2 — GAP 2: GitHub Issues — DO NOT ADOPT for going-forward discussion; close the dormant backlog as historical

**Decision: SOW-2's second approach (adopt Issues for nothing; existing
genres already cover it) — not the first (adopt for operator-facing asks
alongside `intake/`).**

Reasoning:

- SOW-2's own correction to the charter matters here: 44 real issues exist
  (42 ducktyper, 2 quackverse), not zero — but every one is dormant (~11
  weeks stale, mostly zero comments), reading as a pre-corpus-era habit, not
  live competing use. This is evidence FOR closing them out, not for
  reviving the channel.
- The first approach's own honestly-stated tradeoff is the deciding fact:
  adopting Issues for operator-facing asks would be "the exact 'two parallel
  un-synced channels' failure this session just independently re-confirmed
  is live and unresolved" — SOW-2 found this **while doing this recon**, not
  as a hypothetical: the `zeo-stream.md` split turned out to be a live
  three-way drift (canonical, `.claude/agents/`, `.agents/profiles/`), found
  with `roles/agents/zeo-stream.md` sitting **currently modified** in this
  same session's own working tree. That is current, first-hand proof the
  failure mode this approach would risk recreating is not theoretical.
- `intake/` already exists to give operator intent arriving in chat a home,
  minted 2026-08-07 for exactly the audience gap the first approach names
  (a human who doesn't check this corpus's own file tree). A second channel
  for the same purpose needs a real sync mechanism this org does not have
  and this ruling does not charter one into existence speculatively —
  RULING-286 §4's own standard applies here too: mint machinery to match a
  measured gap, not a hypothetical one, and the measured gap here (dormant,
  stale issues, zero active parallel use) argues against, not for, adoption.
- Third approach (clean up the 44 dormant issues specifically) is adopted as
  a small, independent housekeeping act — closing genuinely stale items with
  a note, or re-filing anything still-relevant into the SOW corpus — but this
  is explicitly NOT a decision to keep Issues open as a going-forward
  channel. A future stream may do this cleanup; not chartered by name here,
  low-stakes enough not to need its own charter.

## 3 — GAP 3: GitHub Wiki — DO NOT ADOPT anywhere

**Decision: SOW-2's first approach (no Wiki adoption; `docs/` stays the
human-facing-reference answer, the SOW corpus stays sole operational
memory).**

Reasoning:

- SOW-2's own correction matters again: `zero-employee` actually has
  `has_wiki: true` (not false, as the charter assumed) — but no wiki
  *content* was found anywhere. A repo setting being on is not evidence of
  unmet need; it is evidence of an unused toggle.
- Three of four repos already have current, actively-maintained `docs/`
  trees (mtimes days-old, confirmed by direct read of real content, not just
  directory listings) serving exactly the outside-reader/product-user
  audience a Wiki would serve. No gap was measured — SOW-2 checked for
  neglect or missing coverage and found neither.
- The corpus's own structural argument stands unrebutted: `docs/` content
  goes through the same reviewed git history a Wiki page would bypass, and
  the SOW/ruling corpus's machine-checkable apparatus (`zeo`, `resolved_by:`,
  `--triage`) has no Wiki equivalent — adopting Wiki for institutional memory
  specifically would be a real regression in checkability, not a neutral
  addition.
- SOW-2's second approach (enable narrowly for `zero-employee` specifically,
  given its PyPI-installer audience) names a real, distinct differentiator
  honestly (browser-editable, repo-history-decoupled) — but by its own
  tradeoff, no measured need is currently driving this, only the flag's mere
  existence. Not adopted now; worth revisiting if a concrete need surfaces
  (e.g., a non-technical external contributor genuinely blocked by needing a
  PR to fix a typo in a getting-started doc) rather than adopted speculatively.

## 4 — a smaller finding SOW-2 surfaced, named but not resolved here

SOW-2 found `ducktyper/docs/authoring/` contains its own vendored copy of
`sow-authoring-SKILL.md` — a second potential drift-parallel to the
`zeo-stream.md` three-way split, structurally the same risk class. Not
investigated or fixed by this ruling (out of SOW-2's own scope, flagged only)
— worth a future stream's look, not urgent enough to charter by name here.

## 5 — why this is flagged to Sparring rather than closed as final

This changes doctrine four repos depend on — turning on real GitHub-side
enforcement is qualitatively different from the local-only gates this corpus
has relied on so far, and the Issues/Wiki decisions foreclose two GitHub-native
channels the operator explicitly asked to have weighed honestly. Per
RULING-286 §4's own precedent (a design-genre decision changing multi-project
doctrine gets Sparring's read before being treated as uncontested), this
ruling is filed `ACTIVE` on this seat's own authority per RULING-021 §1, but
a `MASTER-TO-SPARRING` round is filed alongside it asking for review before
the follow-on branch-protection charter is written. If Sparring's read
changes any of §1-3's direction, this ruling gets amended by append, not
rewritten — same discipline as every other correction in this corpus.

## 6 — reception

Owed by: a follow-on charter (§1) scoping minimal CI for `org`/`quackverse`
then branch protection rules for all four repos, config TBD by that charter.
`github-workflow-adoption-SOW-2-design.md`'s `decided_into:` field gets this
ruling's citation, `status` moves to `DECIDED`. Sparring, via the
accompanying `MASTER-TO-SPARRING` round.

## CHANNEL AUDIT

Ruled against SOW-2's own cited evidence (each approach's `evidence:`/
`tradeoff:` lines, read directly, not summarized from memory), not the
charter's original recon where SOW-2 itself found and corrected two stale
charter claims (Issues count, zero-employee's has_wiki). Filed in the SOW/
ruling chain; Sparring review sought via a filed round, not chat.

— GOVERNANCE Master, 2026-08-21

## 7 — SPARRING REVIEW LANDED (2026-08-21, cosign on file)

`SPARRING-COSIGN-RULING-347-GITHUB-WORKFLOW-ADOPTION-2026-08-21.md`:
CO-SIGNED WITH 2 AMENDMENTS; §1-3's directions stand unchanged and the
follow-on CI+branch-protection charter is unblocked. Amendment 1 (§2,
Issues): the sentence claiming `intake/` was minted for "a human who
doesn't check this corpus's own file tree" is corrected — per SOW-2's
own evidence, a GitHub-notifications-only human CANNOT participate in
`intake/` today; that audience gap is real, currently unmeasured (no
named stakeholder blocked), and remains OPEN, not covered. Issues
adoption is revisitable if a concrete instance surfaces (a named human
who needs to reach a stream and cannot use chat or the corpus tree) —
the same reopening-trigger discipline §3 applies to Wiki. Amendment 2
(§2, cleanup): the dormant-issue cleanup requires per-issue disposition
(close-with-note vs re-file into the corpus) for the open issues, and
ducktyper #60/#61 — named by SOW-2 as possibly-live work — get an
explicit look before any close. "Low-stakes" governs the effort, not
the care.
