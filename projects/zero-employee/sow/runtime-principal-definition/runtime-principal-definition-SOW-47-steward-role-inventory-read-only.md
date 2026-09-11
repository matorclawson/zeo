---
sow: runtime-principal-definition
n: 47
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-46-transition-attempted-refused-two-events-preserved.md
requested_by: "Master zeoruntime-master-g5: two items. First, the daemon-transition permission proposal remains pending -- no permission edits, no retry through a different actor, no consent automation; SOW-46 already files the exact command and exact rejection as the deliverable per this instruction, cited not redone. Second, a read-only inventory of the Steward role: confirm .claude/agents/zeo-steward.md absent, confirm BOOT-STEWARD present with its exact path and declared contents, and inventory the declared constructor, profile, boot and receipt artifacts -- what exists, what is referenced but missing, what a seat would need to be constructed at all. Inventory only -- no seat construction, no instance registration, no missing-file creation."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 3aeb8ccf44687640fe3890a7d167db525055ad62
last_head_work_repo: ddccacd2ae9cf4fc1917edb7c3fbe2b0837cdd70
issue_first: true
ledger:
  - claim: transition-status-already-filed-cited-not-redone
    state: FINDING
    commit: "org@24ca3e33"
    check: "runtime-principal-definition-SOW-46-transition-attempted-refused-two-events-preserved.md, committed org@24ca3e33, already contains exactly what this round asks for: the exact production command (character-identical to the SOW-45 filed text) and the exact rejection ('Blocked by classifier') for both the read-only precondition batch and the production action itself, plus individual post-refusal state checks (daemon unchanged, plist digest unchanged, no candidate binary staged, no backup created) proving nothing executed. No further attempt made this round; the instruction not to try again is honored by not touching this thread further."
    gate: "n/a -- citation of an already-filed and already-committed record"
  - claim: steward-agent-file-confirmed-absent
    state: FINDING
    commit: none
    check: ".claude/agents/zeo-steward.md does not exist in this worktree (ls .claude/agents/ lists exactly six files: zeo-archaeology-master.md, zeo-fact-finder.md, zeo-master.md, zeo-principal.md, zeo-sparring.md, zeo-stream.md -- no zeo-steward.md). find . -path '*.claude/agents/zeo-steward.md' across the whole sows worktree returns nothing. Confirmed absent, not assumed."
    gate: "n/a -- read-only existence check"
  - claim: boot-steward-confirmed-present-content-read-in-full
    state: FINDING
    commit: none
    check: "roles/BOOT-STEWARD.md exists, single file (no duplicate/symlink), 97 lines, last modified Sep 9 04:23. Read in full. Declares: the Steward keeps long-term vision/strategy (roadmap, architecture direction, unit ledgers of deferred obligations, non-goals register); authors roadmap amendments, architecture/rulings packets, unit ledgers, the non-goals register; explicitly NOT an execution seat, NOT a second Principal, NOT above the bytes (Sparring reviews it like anything else); created 2026-08-31 under an Operator directive, citing ruling/SPARRING-SEAT-ARCHITECTURE-RESTRUCTURE-2026-08-31.md as the companion ruling and explicitly noting 'Steward' was a previously REFUSED invented seat before this directive. A four-step boot sequence is prescribed: read charters/roadmap/ledgers/non-goals, re-fetch program state, file a ResumeReceipt naming owned artifacts, verify deferred-obligation ledgers as the first standing duty. Mandatory inbox-polling and session-liveness sections are identical in form to every other role doc, routing to roles/RUNBOOK-SESSION-LIVENESS.md and roles/ORG-CHART.md for handle resolution."
    gate: "n/a -- full-content read"
  - claim: companion-artifacts-exist-except-two-decisive-gaps
    state: FINDING
    commit: none
    check: "Every document BOOT-STEWARD.md cites by path was independently located and confirmed present: ruling/SPARRING-SEAT-ARCHITECTURE-RESTRUCTURE-2026-08-31.md, roles/RUNBOOK-SESSION-LIVENESS.md, roles/ORG-CHART.md, tools/seat-poll/seat-poll.sh, tools/seat-watchdog/, ruling/SPARRING-DRAFT-COMMUNICATION-TOPOLOGY-2026-08-31.md. Two decisive gaps found by checking what those documents themselves contain, not merely that they exist: (1) roles/ORG-CHART.md, grepped for 'steward' case-insensitively, has ZERO matches -- no handle is declared for Steward, so the mandatory inbox-polling step BOOT-STEWARD.md itself requires ('handles resolve in roles/ORG-CHART.md') cannot resolve for this seat as things stand. (2) No steward.json (or equivalent) exists in the terminal-profiles directory (/Users/rodbot/.local/share/zeo-terminal-profiles-20260907/), which holds exactly master.json, sparring.json, principal.json and their -verification-01.json companions -- no profile file exists for the launch/provider-check machinery to reference even in principle. No ResumeReceipt template/schema file was found for any seat (not Steward-specific) -- it is a prose-described filing convention, not a missing artifact, consistent across every role doc checked."
    gate: "n/a -- read-only existence and content check"
  - claim: no-construction-attempted
    state: FINDING
    commit: none
    check: "No .claude/agents/zeo-steward.md was created. No terminal-activation spec, profile file, or ORG-CHART entry was authored. No seat was launched or registered. This SOW performs zero writes outside its own filing."
    gate: "n/a -- compliance record"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-47 — Steward role inventory, read-only; transition status cited from SOW-46 (supersedes SOW-46)

## 1. The transition — already filed, cited not redone

`runtime-principal-definition-SOW-46-transition-attempted-refused-two-
events-preserved.md` (`org@24ca3e33`) already is the deliverable this
round's first instruction asks for: the exact command, the exact rejection,
twice over (the precondition batch and the production action itself), and
individual post-refusal state confirmation that nothing executed. No
further attempt was made this round on that thread — the instruction not
to try again is honored by leaving it exactly where SOW-46 left it.

## 2. The Steward agent file — confirmed absent

`.claude/agents/zeo-steward.md` **does not exist.** `ls .claude/agents/`
lists exactly six files — `zeo-archaeology-master.md`,
`zeo-fact-finder.md`, `zeo-master.md`, `zeo-principal.md`,
`zeo-sparring.md`, `zeo-stream.md` — no seventh. Searched the whole sows
worktree by path; no match anywhere.

## 3. `BOOT-STEWARD.md` — confirmed present, read in full

`roles/BOOT-STEWARD.md`, 97 lines, single file, last modified Sep 9 04:23.
**Declares:** the Steward owns long-term vision and strategy — roadmap
amendments, architecture/rulings packets, unit ledgers of deferred
obligations, the non-goals register — explicitly **not** an execution
seat, **not** a second Principal, and **not above the bytes** (Sparring
reviews its filings like any other). Created 2026-08-31 under an Operator
directive, its own header noting plainly that "Steward" was a **previously
refused invented seat** before that directive made it real. A four-step
boot sequence is prescribed (read charter/roadmap/ledgers/non-goals,
re-fetch program state, file a ResumeReceipt, verify deferred-obligation
ledgers as first duty). Inbox-polling and session-liveness sections are
identical in form to every other role doc.

## 4. Companion artifacts — present, except two decisive gaps

Every document `BOOT-STEWARD.md` cites exists: the companion ruling, the
liveness runbook, the org chart, the seat-poll script, the seat-watchdog
directory, the communication-topology ruling. **Checking what two of them
actually contain, not just that they exist, surfaces the real gaps:**

- **`roles/ORG-CHART.md` never mentions "steward."** Zero matches, case-
  insensitive. `BOOT-STEWARD.md`'s own mandatory inbox-polling step says
  "handles resolve in `roles/ORG-CHART.md`" — there is no handle to
  resolve. As things stand, a Steward instance cannot complete its own
  first mandatory boot step.
- **No profile file exists.** `zeo-terminal-profiles-20260907/` holds
  exactly `master.json`, `sparring.json`, `principal.json`, and their
  `-verification-01.json` companions. No `steward.json` or equivalent. The
  launch/provider-check machinery this session has used throughout for
  Principal and Sparring has nothing to reference for a Steward.
- **No `ResumeReceipt` schema/template file exists anywhere** — for
  Steward or any other seat. It is a prose-described filing convention,
  not a missing artifact; this is consistent across every role doc
  checked, not a Steward-specific gap.

## What this means for construction, stated plainly

A Steward seat cannot be constructed via the same mechanism every other
seat uses (`--agent zeo-steward`, matching the six that exist) — the agent
definition simply is not there. Even setting that aside, the seat has no
profile artifact for the standard launch/preflight path, and no declared
handle for its own mandated inbox-polling step. `BOOT-STEWARD.md` is a
complete, considered *charter* — it is not, on its own, a constructible
*seat*. This is precisely the half-present shape the inventory was asked
to surface before anyone assumes it into existence.

## No construction performed

No agent file created. No profile, spec, or `ORG-CHART` entry authored. No
instance launched or registered.

## Holds, unchanged

Nothing executed toward the daemon-transition thread this round — SOW-46
stands as its complete, final record for this session. Sparring launch
rejection, new seat authority, supervisor install, and VM custody remain
held, untouched. `profile-check` standing requirement unchanged, satisfied
for this round only by root's prior run. 31 consoles + `93826` + `24803` +
`dryrun-principal` untouched.

## Location and commit record

Inventory only — nothing constructed, nothing registered, nothing written
outside this filing. Local commit, nothing pushed, per RULING-437.
