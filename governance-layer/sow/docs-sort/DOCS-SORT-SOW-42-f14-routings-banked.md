---
sow: docs-sort
project: governance-layer
rev: 42
n: 42
schema_rev: 12
created: 2026-07-12
updated: 2026-07-12
supersedes: 41
status: FINDING
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 34e965f
last_head_work_repo: 34e965f
issue_first: true
ledger:
  - claim: f14-routings-banked-for-future-rev
    state: FINDING
    commit: 34e965f
    check: "grep -c '§WORKTREE-UPSTREAM\\|§TOOLING-GREEN-INSUFFICIENT\\|§NAME-IN-SCOPE-PER-FILE' on this file -> 3 named amendments recorded + skill-staleness 2nd-instance; source cited (Master Python-CTO ruling to Stream A2 this session)"
  - claim: structure-ruling-still-pending-both-signoffs
    state: FINDING
    commit: 34e965f
    check: "SOW-41 status RULING-REQUESTED; neither Master ruling nor Sparring co-sign received; this SOW advances NOTHING on the structure fork"
---

# DOCS-SORT SOW-42 — Banking four routed amendments (Master Python-CTO → DOCS-SORT), for a future Rev 13

**Genre: DECISION-RECORD.** This SOW does one thing: it banks, in the durable
chain, four doctrine items routed to DOCS-SORT by Master (CTO, Python/QuackVerse)
during that Master's ruling to Stream A2 this session. Per §CHANNEL-DISCIPLINE
(Fold 3), a routed decision that lives only in chat is lost — Master byte-reviews
the SOW chain, not the transcript; the crash test ("would a resuming Claude find
this?") demands it be here. These are amendment CANDIDATES for a future CLAUDE.md
Rev 13, authored on Master's byte-gate + promote-and-snapshot (the Rev-12 process),
NOT folded unilaterally. Author: DOCS-SORT-4.

## §0 Scope guard — this SOW does NOT touch the structure fork
SOW-41's repo-structure ruling (RULING-REQUESTED) is **pending BOTH signoffs —
Master's ruling on the option AND Sparring's co-sign — and NEITHER has been
received.** This SOW advances nothing on that fork: it neither presupposes an
option, nor begins migration design, nor scopes sow-lint v1's corpus discovery
(which remains HELD behind that ruling, SOW-41 §5). The four items below are
orthogonal to the hierarchy decision — they are worktree-ritual and tooling-
discipline amendments valid under ANY structure. Recorded here precisely so no
reader mistakes amendment-banking for progress on the held ruling.

## §1 The four routed amendments (source: Master Python-CTO → Stream A2, this session)

### F14 · §WORKTREE-UPSTREAM (a NEW PAID FAILURE — §12 trigger satisfied)
`git worktree add -b <name> <path> origin/<other>` sets the new branch's upstream
to the **start-point** (`origin/<other>`), NOT the branch's own eventual remote
name. Consequence: a bare `git push` is meaningless-or-contaminating, and
`⇡N`-ahead against the start-point is noise. **The first push MUST be explicit:
`git push -u origin <name>` — never bare.** The explicit `-u` pushes under the
correct remote name and resets upstream in one move.
- **Paid by:** Stream A2 (core-fs-completion) — hit it because its durability push
  was held for a ruling; Streams B and C dodged it only because their durability
  pushes were already explicit. A real failure, named, with the stream attached —
  the §12 "new paid failure, not more folding" bar cleared.
- **Ritual amendment target:** §10 (DuckTyper worktree ritual) and §11 (QuackVerse)
  — add the explicit-first-push line so no stream re-pays it. `git branch
  --unset-upstream` is a purely LOCAL `.git/config` edit (not a shared-repo act) —
  safe to run anytime to clear the footgun immediately.

### §TOOLING-GREEN-INSUFFICIENT (§6 at the tooling layer)
A code-editing script's own `applied=N` / green self-count is an **instrument**
(edits made), not the **gate** (result type-checks). The type-checker / gate is
the verdict; a script reporting "N edits applied" proves the edits ran, not that
they were correct. This is the presence-vs-behavior line (§6, §14 behavior-not-
presence) applied to a stream's OWN tooling.
- **Paid by:** Stream A2's editor reported green while mypy caught 38→2 real
  errors the self-count missed. The gate, not the script, found the truth.

### §NAME-IN-SCOPE-PER-FILE (anchored-edit corollary)
An edit that introduces a name (import, symbol) MUST confirm that name is in scope
in **that** file. Sibling files having the import proves nothing. Verify per-file,
not per-package.
- **Paid by:** Stream A2's `Any`-not-imported miss — sibling modules imported it,
  the edited file did not; caught by mypy, not the edit script's green.
- **Relation to §4:** sharpens the anchored, count-checked edit rule — presence of
  a name elsewhere is not scope in the file under edit.

### Skill-staleness — SECOND independent instance (§13 recurrence, already known)
Master Python-CTO independently confirmed the sow-authoring skill teaches Rev 11
while canonical is Rev 12 — the §13 currency disease in the skill's own header.
This is a SECOND independent sighting (DOCS-SORT already holds it from SOW-39/40;
Stream A2's Master hit it while confirming A2 authored correctly against
schema_rev 12). Two independent actors = the §12 recurrence bar, reinforcing that
the re-sync (platform/Impl-A's chartered lane) is owed. **Not DOCS-SORT's to fix
from sows** (one-work_repo); banked as confirmation, routed already.

## §2 Convergence with SOW-40's banked amendments (one place for the Rev-13 author)
A future Rev 13 (Master byte-gate + promote-snapshot) now has a convergent set of
banked amendments across the chain:
- **From SOW-40 §OWED-2:** (a) S10 base-green precheck + local-refs-across-worktrees
  collision check (LLMaLS-HUD/EDITORIAL-DESIGN base-defect wave); (b) S0/S9
  resume-chain-read-before-escalate (SEAM-2 partial-context redundant escalation).
- **From this SOW §1:** §WORKTREE-UPSTREAM, §TOOLING-GREEN-INSUFFICIENT,
  §NAME-IN-SCOPE-PER-FILE, + the skill-staleness 2nd-instance.
Note §WORKTREE-UPSTREAM and SOW-40's S10 base-green precheck are ADJACENT (both
harden the worktree provisioning path) — the Rev-13 author should consider folding
them together in §10/§11 rather than as scattered clauses (§12 mechanize-then-
compress: cluster the provisioning rules). This is a note for that author, not a
decision here.

## §3 What is NOT done here (circle of control)
- CLAUDE.md is NOT edited. These are candidates; the Rev is Master's to author and
  gate. Append-to-chain, escalate, wait.
- The worktree ritual (§10/§11) is NOT edited in place. Same reason.
- The structure fork (SOW-41) is NOT advanced (§0).
- The skill is NOT re-synced (platform/Impl-A's lane).

## §4 Resume pointer
Cursor DS-42 (FINDING / DECISION-RECORD — routed amendments banked). No signoff
required on THIS SOW (it records, it does not decide). Still pending upstream and
unchanged by this SOW: **SOW-41 structure ruling awaits Master ruling THEN
Sparring co-sign — neither received**; sow-lint v1 HELD behind it. The Rev-13
amendment set is now convergent across SOW-40 + SOW-42 (§2) for whoever authors
that Rev on Master's gate. SOW-41 substance 6f1062e is ON-ORIGIN; this SOW rides
the next carry. Chain 30→42 contiguous and dated; nothing to reconstruct.

DS4-SOW-42-F14-ROUTINGS-FILE-15
