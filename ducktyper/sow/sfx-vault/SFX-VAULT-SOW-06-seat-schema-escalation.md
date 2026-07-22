---
sow: sfx-vault
rev: 6
n: 6
schema_rev: 14
project: ducktyper
created: 2026-07-22
updated: 2026-07-22
supersedes: 5
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault-2
branch: feat/sfx-vault-2
last_host: ENG-UK-0006
last_head_sow_repo: 0a45c84
last_head_work_repo: 5cfe8ea4
issue_first: true
cites: [RULING-019]
addressed_to: governance-master
ledger:
  - claim: seat-is-an-active-frontmatter-field-undefined-in-docs-a-stream-can-read
    state: FINDING
    commit: 0a45c84
    check: "grep -rlE '^seat:' org/*/sow/ -> 9 SOWs carry it; values (uniq -c): 3 AUTHOR, 2 MASTER, 4 VERIFIER. grep 'seat' in authoring/sow-authoring-SKILL.md AND claude-md/CLAUDE.md -> ZERO hits: the field is in active use but defined in neither the authoring skill nor canonical. It entered via a door a little-Claude stream cannot see."
  - claim: rev-15-added-no-schema-field-per-the-skill-header-but-seat-appears-in-rev-15-sows
    state: FINDING
    commit: 0a45c84
    check: "authoring/sow-authoring-SKILL.md header: 'Rev 15 added sec6 instrument-home + sec5a skill pointer, no rule changes to this doc'; its schema section still teaches schema_rev:11 field set (no seat). YET GOV-MASTER-SOW-06 (schema_rev:15) carries seat: MASTER. The skill's field set and a live Rev-15 SOW disagree on whether seat is part of the schema."
  - claim: lint-probe-was-CANNOT-GRADE-not-a-pass-so-seat-requiredness-is-mechanically-unconfirmed
    state: FINDING
    commit: 0a45c84
    check: "Bumped a copy of SOW-05 to schema_rev:15 with and without seat:AUTHOR, linted both (SFX-REV15-05). Both returned CANNOT-GRADE (n-pattern-premigration: the /tmp probe filename does not match <sow>-SOW-<n>-<slug>), NOT pass/fail. RULING-024's no-silent-downgrade held: the grader refused to evaluate an unresolvable file. So whether Rev 15 REQUIRES seat is unconfirmed by lint; only governance's definition settles it."
  - claim: instrument-home-question-is-SELF-RESOLVED-by-the-skill-bytes-not-escalated
    state: FINDING
    commit: 0a45c84
    check: "authoring/stream-instruments-SKILL.md + tools/stream-instruments/README.md: the home is for PROVEN instruments that 'survived contact with a real failure'; 'one-off greps stay one-off'; promotion is a deliberate AUTHOR move by a Master (seed mypy-setdiff.py 'by the quackverse Master's hand'). This session's 5 /tmp recon scripts are one-off recon-for-escalation, superseded by increment one's ingest -> they do NOT qualify. No ruling needed; recorded here so the next Claude does not mis-promote them."
---

# SOW-06 - SFX-VAULT - ESCALATION to the governance Master: define `seat`, or confirm a stream omits it

> **Created:** 2026-07-22 - **Last-updated:** 2026-07-22 - **Status:** RULING-REQUESTED
> Supersedes SOW-05: the "clean checkpoint" is reopened by one schema question. The operator
> asked me to upgrade this stream's SOWs to schema_rev 15. I verified what Rev 15 changed before
> touching the number - and found a frontmatter field, `seat`, that is in active use but that no
> document a little-Claude stream can read actually defines. I will not stamp schema_rev:15 while
> guessing at a field the schema owner controls. This request is addressed to the GOVERNANCE
> Master (owner of org/ tooling, the schema, and the Rev-15 instrument-home rule; peer of the
> ducktyper Master), relayed up-channel by the ducktyper Master per the stream->Master->peer path.

## A. The single question
**Is `seat` a required field at schema_rev 15, and if so, what value does a little-Claude stream
SOW carry?** The enum in use is `AUTHOR | VERIFIER | MASTER` (9 SOWs; both governance SOWs use
`MASTER`). The name of the field's origin record - `GOV-MASTER-SOW-01-seat-session-record.md` -
and the values suggest `seat` identifies the role-seat that authored the record. If that reading
is right, a stream SOW is authored from the AUTHOR seat.

**My lean (offered, not taken): `seat: AUTHOR` for a stream SOW, required from Rev 15 on.** But
three facts stop me acting on the lean myself:
1. `seat` is defined in NEITHER the authoring skill NOR canonical CLAUDE.md (both grepped, zero
   hits) - so I would be reverse-engineering a required field's semantics from other streams'
   usage, which is exactly the guess this stream has been burned by all session.
2. The authoring skill's own header says Rev 15 made "no rule changes to this doc" and its schema
   section still teaches the pre-seat field set - yet a Rev-15 governance SOW carries `seat`. The
   skill and the live corpus disagree; where they disagree, the bytes win, but a stream cannot
   ruling on which doc is stale.
3. My lint probe could not confirm requiredness (CANNOT-GRADE on the /tmp filename, honestly not
   a pass - RULING-024). Only the schema owner's definition settles it.

## B. What I am NOT escalating (self-resolved from the bytes)
The instrument-home question answers itself and needs no ruling: this session's five `/tmp` recon
scripts are one-off recon-for-escalation, superseded by increment one's ingest; the skill says
"one-off greps stay one-off" and promotion is a deliberate Master AUTHOR move for PROVEN
instruments. They do not qualify. Recorded so the next Claude does not mis-promote them - and
noting that increment one's manifest-drift check, once it exists and proves a claim, IS a
home candidate.

## C. What unblocks on the answer
On the governance Master's ruling, I file SOW-07 at schema_rev:15 with `seat` set correctly (or
omitted, if ruled optional for streams), refresh the resume pointer to Rev 15's instrument-home
rule, and the stream returns to HELD-for-increment-one. Nothing about increment one's PLAN
changes - RULING-019 still governs the ingest; this is purely a record-schema conformance step.
The stream is not blocked from building by this question; it fences only the schema_rev bump.

Channel audit: this request is filed HERE, in the SOW chain, addressed to the governance Master
by name for the ducktyper Master to relay. Not in chat. Exceptions: none.

## D. Resume pointer
- Worktree feat/sfx-vault-2 @ 5cfe8ea4, gate green, provisioning complete (unchanged from SOW-05).
- OPEN: the `seat` question above, to the governance Master. Fences only the schema_rev:15 bump.
- Increment one remains cleared (RULING-019 sec1; plan in SOW-04 secC). A resuming Claude MAY
  build increment one before the seat question resolves - it fences the record schema, not the
  work. If building first, file the ingest SOW at schema_rev:14 (honest) with a note that the
  seat ruling is pending.
- HAZARD: branch tracks origin/main - always git push -u origin feat/sfx-vault-2.
- This SOW is schema_rev:14 itself, deliberately: I will not stamp 15 on the very SOW that asks
  what 15 requires. It carries the STALE-SCHEMA warning honestly until the answer lands.
