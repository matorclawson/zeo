---
name: design-authoring
description: "Use this skill whenever you are genuinely weighing 2 or more real approaches to a problem BEFORE committing to one — a Master or stream comparing options with stated evidence and tradeoffs, not yet ready to assign work. Triggers: a real design fork with more than one defensible answer, a spec that needs approaches laid out before a charter can name one, an operator directive broad enough that HOW to do it is still open. Do NOT use for an already-decided marching order (charter-authoring — a charter assigns, it does not compare), raw unconverted operator intent (intake — four lines, no evidence, operator-only), or a routine SOW revision. A design filing COMPARES and binds nobody; it is not a substitute for the charter once a direction is chosen."
---

# Authoring a design/ filing — RULING-286's fifth genre

> **Teaches CLAUDE.md Rev 17 + RULING-286 (2026-08-17: the fifth genre, pre-decision approach
> comparison — proposed and requested by the operator, adopted the same day with a real
> grader, this skill, and boot-doc pointers, Sparring's cosign owed after the fact per
> RULING-286 s4).** If canonical CLAUDE.md moves past Rev 17 and this line has not, treat this
> skill as STALE and re-sync before authoring.

## WHY THIS GENRE EXISTS (read `RULING-286` for the full measurement)

The corpus had four genres — **CHARTER** assigns, **SOW** records, **RULING** binds,
**LEARNINGS** teaches — and (per `intake/README.md`'s own history) once had no genre for
the *operator's* intent either, until `intake/` was minted 2026-08-07. The identical gap
recurred one layer over: **nothing sits between `intake` (too early — four lines, no
evidence, operator-only) and `charter` (too late — already decided, binds work)** for a
stream or Master who has gathered real evidence and is weighing two or more approaches
before choosing one.

**Measured, not hypothesised**, per the same evidentiary bar `intake/` itself was held to:
at least 10 `genre: charter` files across three projects were already being used to hold
undecided design comparisons (commonly `n: 0`, no doctrine anywhere naming the shape) before
this genre existed. That is the improvise-by-hand signal this corpus's own history treats as
proof a genre is missing, not merely convenient.

## WHEN TO USE THIS, AND WHEN NOT TO

| Situation | Genre |
|---|---|
| Operator states raw intent, no evidence gathered yet | `intake` (four lines: WHAT/WHY/DONE WHEN/NOT THIS) |
| You are comparing 2+ real approaches, evidence gathered, **not yet decided** | **`design`** |
| A direction has been chosen; you are handing marching orders to an executing seat | `charter` |
| You are recording ongoing work, claims, and a ledger | `sow` |

**An obvious call still just becomes a charter directly.** This genre is not mandatory
ceremony — file one only when there is a genuine fork with real tradeoffs on both/all sides,
the same restraint `intake/`'s own doctrine applies to itself ("if filing costs more than
saying it in chat, this genre has failed").

## THE FORM

```yaml
---
design: <stream-or-topic-slug>
project: <project>
genre: design
created: <date>
status: OPEN            # OPEN | DECIDED | SUPERSEDED
decided_into:            # required when status: DECIDED or SUPERSEDED — the charter/ruling
                          # path or id this became (or its successor)
---

QUESTION: what is actually being decided — one line, not a restatement of the intake

APPROACHES:
- name: <approach A>
  evidence: <what was measured or read — cite real bytes, not a guess>
  tradeoff: <the real cost/risk of choosing this>
- name: <approach B>
  evidence: ...
  tradeoff: ...

NOT DECIDING HERE: what this document explicitly does not resolve
```

**Every field the linter grades, verified live** (`schemas/design.py`, dispatched from
`core.py`'s `discriminate()`/`lint_file()` exactly like `charter`/`intake`, never falling
through to SOW rules or the genre-unknown SKIP path):

- `design:` (or a legacy `sow:` alias) — required, the filing's identity.
- `status:` — one of `OPEN | DECIDED | SUPERSEDED`, the SAME three-state shape `intake/`
  uses (`OPEN|PROMOTED|...`) but `DECIDED` replaces the `intake`-specific "PROMOTED" name,
  since a design closes into EITHER a charter OR a ruling, not only a charter.
- `QUESTION:` — required. One real question, not a restatement of the problem statement.
- `APPROACHES:` — **two or more entries required.** Fewer than two is not a comparison; it
  is a charter that has not been relabeled, and the linter fails it as exactly that, not a
  soft nudge. Each entry SHOULD carry `evidence:` (a WARN if absent, not an ERROR — a design
  may legitimately still be gathering evidence for one side while another is already
  measured) and MAY carry `tradeoff:`.
- `NOT DECIDING HERE:` — **mandatory even when its value is `none`.** Mirrors `intake/`'s own
  `NOT THIS:` doctrine exactly: the must-not-decide fence is institutionalised at filing
  time, not left to memory. Absence of the section (not merely an empty value) is an ERROR.

## HOW IT CLOSES

Identical mechanic to `intake/`'s own closure (`intake/README.md`, "HOW IT CLOSES"): **a
Master converts** a `DECIDED` design filing into a charter or a ruling whose `requested_by:`
names the design file. That citation IS the receipt — no separate acknowledgment field, for
the same reason `intake/` rejected one (a separate ack act is a kanban card nobody does and
that rots). The design filing's own `status:` is then set to `DECIDED` with `decided_into:`
naming what it became.

**A design does not bind.** It compares; it does not assign, and it does not execute. A
design attempting to be a work order that bypasses charter/ruling review is the same
rejection `intake/`'s doctrine applies to an intake attempting the same thing.

## WHAT THIS IS NOT

- **Not a backlog.** A Master reads OPEN design filings at boot the same way it reads OPEN
  intakes — it is a queue, not a place ideas go to wait.
- **Not a charter.** A charter assigns already-decided work; a design compares options that
  are not yet decided. Filing a design and never resolving it to a charter/ruling is a
  stalled OPEN row, visible on the board, not a silent dead end.
- **Not a ruling.** It binds nobody; it lays out a fork for whoever rules on it.
- **Not required for every decision.** A genuinely obvious call is still just a charter,
  directly — this genre exists for real forks, not as mandatory process weight.

## ADOPTION STATUS (2026-08-17)

Built same-day per an explicit operator instruction to Master, following `RULING-286`'s own
`conformance:` bar (a grader in `schemas/`, this skill, at least one real filing). Sparring's
review is owed after the fact, not obtained before landing — `RULING-286` s4 and
`roles/BOOT-SPARRING.md` §7 both name this plainly. If Sparring's read changes the shape,
that lands as an amendment to `RULING-286`, not a silent edit to this file (append-don't-
revert, same discipline every other doctrine document in this corpus follows).

DESIGN-AUTHORING-SKILL-v1 — Master (AGENT, RULING-206), 2026-08-17
