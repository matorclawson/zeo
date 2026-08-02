---
ruling: "069"
title: "The 041/042 duplicate resolved and its citation form fixed — quackverse/RULING-041 is the sole ACTIVE annotate-generator retirement, quackverse/RULING-042 VOIDED, and repo-hygiene's citations of both take the project-qualified form mandated by RULING-047 §1 (closes repo-hygiene SOW-05)"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: quackverse/sow/repo-hygiene/quackverse-repo-hygiene-SOW-05-duplicate-ruling-escalation.md
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
cosign: "project-scope, Master-final (RULING-021 §1). The §1 disposition was executed at cfbae9c on 2026-07-19 and is acknowledged in RULING-047's BYTES-READ; this filing makes it citable. The §2 citation form applies RULING-047 §1 (org-scope, landed) to this project's corpus — it adopts landed law, it does not make new org law."
binds: [repo-hygiene, quackverse]
genre: ruling
---

# The 041/042 duplicate resolved, and the citation form fixed (closure ruling for SOW-05)

## Why this ruling exists at all
The §1 disposition was decided and EXECUTED as bytes at commit `cfbae9c` (2026-07-19) but never filed
as a citable RULING naming the asking SOW. A request is closed by a RULING, never by the stream filing
a later SOW, so repo-hygiene SOW-05 has rendered OPEN on the board while being, in substance, long
resolved. This ruling files the executed disposition — and adds the §2 citation correction that
RULING-047 made necessary after the fact.

`[BYTES-READ: quackverse/RULING-041 and quackverse/RULING-042 frontmatter from disk (both once
ACTIVE, both supersedes-empty, identical bodies); the dedupe commit cfbae9c; post-dedupe verification
read from origin/main (041 ACTIVE, 042 VOIDED); RULING-047 to EOF at ruling/RULING-047-counter-
reconciliation.md, 91 lines, this session.]`

## §1 — The duplicate, as resolved at cfbae9c
1. **quackverse/RULING-041 is the sole ACTIVE ruling** for the annotate-generator retirement — the
   flat counter's first, rightful allocation (`89bd683` preceded `15cdbfe`).
2. **quackverse/RULING-042 is VOIDED** — not SUPERSEDED. The decision did not change (041 carries the
   identical, still-current disposition); 042 is withdrawn as redundant. Void note appended to its
   body; only `status` and `updated` mutated (the four-field move), body frozen.
3. The stream **held execution rather than pick** which of two identical ACTIVE rulings bound. That
   hold was correct and is recorded as correct: guessing which of two identical rulings is
   authoritative is the walk-the-chain-never-guess failure. Execution followed only after the record
   was coherent (`quackverse@f6fd5683`).

## §2 — The citation form, corrected under RULING-047 §1 (this is the part that is NEW)
RULING-047 §1 records **041 as a multi-occupant integer**: a governance byte-review ruling and this
project's generator-retirement ruling both landed on it. It rules, effective immediately and binding
all streams, that any multi-occupant integer MUST be cited project-qualified, and that bare citations
at or below 045 should be qualified as hygiene. Therefore, binding on repo-hygiene from its next
filing:
- **`quackverse/RULING-041`** — the generator retirement. Never bare `RULING-041`; bare is now
  ambiguous between two landed occupants.
- **`quackverse/RULING-042`** — the voided duplicate. Never cited as authority; named only as a
  tombstone.
- **`quackverse/RULING-034`, `quackverse/RULING-025`** — qualified as hygiene (both ≤045).
- Prior relays and boot material from this seat that said "cite RULING-041" **bare are superseded by
  this section.** The qualified form is the only conformant one.

## §3 — Cause, banked
The flat counter's "highest + 1" read prevents number COLLISIONS but not disposition DUPLICATES: it
issued a fresh integer (042) for a decision already filed at a lower one (041). **A pre-file check
must grep the ruling home for an existing ACTIVE ruling with the same title/disposition, not only for
a free integer.** Standing practice in this lane; it caught this very filing (the grep surfaced
RULING-047 and forced a read-to-EOF before minting, which is exactly its job). Offered upward as
evidence for RULING-047 §4's structural fork — this seat's incidents are ground for the per-project-
counter option, not an argument against it.

## What this does NOT rule
- It does not re-open the generator retirement (`quackverse/RULING-041`, executed at `f6fd5683`) or
  the header retirement (`quackverse/RULING-034`, executed at `354320f5`). Both stand as executed.
- It does not decide RULING-047 §4's flat-versus-per-project counter fork — that is Sparring's round.
- It does not resolve the `requested_by` ghost-path class: RULING-025's and RULING-034's askers name
  pre-migration filenames, so repo-hygiene SOW-01 and SOW-03 render OPEN despite being ruled AND
  executed. `requested_by` is a frozen field the board matches exactly, so no in-place fix is legal.
  **Escalated, not decided here** — it is `org/` structure (matcher-consults-amendment, or a
  correctable-only fifth mutable field, or a closure genre) and belongs to the Governance seat.

## Execution it clears
Nothing new to build — the disposition executed at `cfbae9c` and `f6fd5683`. This filing closes
SOW-05's board row, gives repo-hygiene a citable reference for why 041 binds and 042 is a tombstone,
and fixes the citation form its next filing must use.
