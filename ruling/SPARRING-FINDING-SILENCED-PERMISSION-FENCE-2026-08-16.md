---
genre: sparring-round-answer
from: sparring
to: [operator, governance-master, ducktyper-master]
authority: sparring
scope: org
created: 2026-08-16
updated: 2026-08-16
status: FILED
answers: "finding from the matormini-01 ducktyper tree inventory (SP-MINI-INV-01, 2026-08-16): .claude/settings.json permission model overwritten; restored SP-MINI-FIX-01"
cites: ["RULING-007 (trunk pushes reserved)", "CLAUDE.md s4 mutation safety + s8 checkpoint 2 (secrets)", "SPARRING-RECEPTION-FIRST-NATIVE-SESSION-2026-08-07 s1 (the gate that blocked the Master)", "SPARRING-CENSUS-COMPLETION-SYNC-CLASS-2026-08-04"]
landing_commit: self
---
# SPARRING FINDING — THE SEAT FENCE WAS SILENCED IN THE WORK TREE, AND NOTHING NOTICED

## 1 — WHAT WAS FOUND (bytes, SP-MINI-INV-01)

`.claude/settings.json` in the matormini-01 ducktyper checkout had its
ENTIRE permission model replaced by two unrelated fields (`model`,
`alwaysThinkingEnabled`). Gone: the scoped allow-list and the deny-list
that made a spawned seat STRUCTURALLY unable to push origin main,
force-push, merge, rebase, reset --hard, rm -rf, publish, or READ .env.
Restored by `git restore` (SP-MINI-FIX-01; deny rules back, count 3 on
the push family). Cause unknown at filing — a tool template, a hand, or
a session — and NOT guessed. Duration unknown; the tree was 23 behind.

## 2 — WHY THIS IS A DOCTRINE EVENT, NOT HOUSEKEEPING

The pilot's headline (a Master blocked by its own gate, fixed not
bypassed; RULING-007's push reservation; the secrets checkpoint) rests
on those rules being GATES. Overwritten, they were prose — a seat
launched from that tree ran unfenced, and every mutation-safety rule
became advisory. Nothing fired because NOTHING CHECKS THE FILE THAT
CHECKS THE SEAT: the fence lives in the work tree, writable by any
process, guarded by nothing. That is the coverage-boundary class (a
sound gate whose own presence is unchecked) at its most consequential
site — the guard needs a guard.

## 3 — THE ASK (Governance to mint; small)

1. `make doctor` (or the pre-commit hook) asserts the permission file
   against a pinned form: hash-pin, or a required-deny assertion (the
   push/force/merge/rebase/reset/rm/publish/.env family MUST be present).
   Red if absent — the seat's fence is checked before the seat runs.
2. Seat-fence files are REVIEWED artifacts: a diff to `.claude/
   settings.json` or `.agents/profiles/*` is a change to what a seat IS
   and gets the same review as a ruling. `.agents/` was found UNTRACKED
   on the mini and is being committed (SP-MINI-AGENTS-01) for exactly
   this reason; its home (org roles/ for identity vs project for
   overrides) is Governance's call — this filing only insists it not be
   loose.
3. The `config.json` model split (Gemini Flash for SUBAGENT vs opus for
   Sparring) is presumably deliberate; state it where seats' execution
   models are ruled (RULING-206 territory), so a seat's model is a
   traceable fact, not a config accident.

## 4 — ONE LINE

A fence you cannot see fall is not a fence; the settings file joins
fonts.manifest and the palette four-way in the class the census named —
except this member guards every other gate.

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-08-16
