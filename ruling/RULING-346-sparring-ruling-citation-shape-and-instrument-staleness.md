---
ruling: "346"
title: "SPARRING-RULING-<SLUG> is a first-class citation target; and a versioned instrument may lie about its own build"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: sparring-ruling-citation-trace#1
binds-class: role
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
binds: [all-streams, master]
genre: ruling
conformance: "a stream citing a Sparring-authored ruling writes resolved_by: 'ruling: SPARRING-RULING-<SLUG>-<DATE>' and its chain leaves NEEDS MASTER without a hand-written closure record"
---

# RULING-346 — the slug-named ruling is citable, and the instrument that said otherwise was stale

**Execution model: AGENT (RULING-206).**

## 1 — What was decided

**§1.1 `SPARRING-RULING-<SLUG>-<DATE>` is a VALID `resolved_by:` ruling target.** It always was
in doctrine — ten such rulings sit on disk and streams cited them correctly. Only the verifier
disagreed. `check_resolved_by()`'s `ruling` branch required a leading digit, so a real, landed,
correctly-cited Sparring ruling returned `ok=False, "resolved_by ruling target has no leading
number"`. Fixed and landed at `zero-employee@c996c04`.

**§1.2 The fix belongs in the verifier, never in the SOWs.** This is affirmed, not invented:
`SPARRING-RULING-CITATION-TRACE-SOW-1` §5 reached it first. Editing a SOW's `status:` or
`resolved_by:` to satisfy a verifier that cannot read a valid citation manufactures a false
record to please an instrument. The ruling genuinely was recorded; the reader was broken.

**§1.3 A hand-written closure record is a workaround, and its need now ends.** Four chains
carry `...-closed-triage-tool-gap-...` SOWs — correct triage under the constraint of the day,
and honest about being workarounds. Streams no longer file these for this cause. The residual
class in §3 is not this cause.

**§1.4 A version string is not evidence of what code is running.** See §4 — this is the finding
with the longest reach, and it binds every seat's first act.

## 2 — Evidence [BYTES-READ]

Root cause was traced, live-reproduced, and scoped by a peer stream before this seat acted; the
fix shape (§4) and required regression proof were specified there. This seat verified rather
than trusted, per RULING-013:

- **Defect, reproduced:** `re.match(r"^(?:RULING-)?(\d+)\s*(.*)$", target)` returns `None` for
  both `SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20` and
  `SPARRING-RULING-COVERS-PALETTE-F3-PRIME-2026-08-20`. Both files exist on disk (`find`).
- **Post-fix, run by this seat against the real corpus:** both → `(ok=True, 'ruling file
  present')`. `RULING-272` and `046` unregressed. Absent-but-well-shaped →
  `'no such ruling on disk'`; shapeless → `'no leading number'` — the two failure modes stay
  **distinguishable**, which is the discipline that made the earlier `RULING-272 (backfilled)`
  bug catchable.
- **Board, end to end:** `NEEDS MASTER` 10 → 2 open questions. 885 tests green on the branch and
  again on `main` before the push.

**BEHAVIOURAL, not textual.** The diff proved only text; each claim above is a command this seat
ran and read.

## 3 — What this does NOT fix, named plainly

`covers-palette-f1-prime-eyes-prep` SOW-1/SOW-2 remain OPEN and **should**. That chain carries
`resolved_by: null` on every rev; it closed by operator verdict (SOW-3) recorded as
`status: CLOSEOUT` (SOW-5). There is no citation for any regex to match. It is a different
mechanism — the board cannot presently see closure-by-operator-verdict — and it is left
**unruled** rather than smoothed. `SPARRING-RULING-CITATION-TRACE-SOW-1` §5 warned precisely
against assuming all items shared one root cause; it was right.

## 4 — The instrument-staleness finding, which outlives this fix

The PATH-installed `zeo` and the source tree **both reported `0.4.4` while disagreeing about the
board: 10 open questions versus 2.** Reinstalling logged
`- zero-employee==0.4.4` → `+ zero-employee==0.4.4` — an identical version across a real code
change.

The stream hit this as a false negative and worked around it. The general danger is larger: every
seat's mandated first act is `zeo --triage`, so a stale binary hands a booting Master a board of
**ghosts** and invites re-ruling settled questions — the RULING-204 failure, arriving through the
instrument rather than through prose. This seat's own first act this session was served by the
stale binary.

**Binding:** a seat that acts on a board reading materially at odds with the chains it then opens
must suspect its instrument before it re-rules the questions. `zeo --version` does not settle it;
only a reinstall from source, or agreement between `uv run zeo` and PATH `zeo`, does. The durable
repair — a build identifier that changes when the code changes — is **not** solved here and is
open work.

## 5 — Reception

- `zero-employee@c996c04` (merged `--no-ff`, gated on branch and again on `main`, then pushed).
- Landing stream: `projects/zero-employee/sow/sparring-ruling-citation-fix/`.
- Closes the successor condition named in `SPARRING-RULING-CITATION-TRACE-SOW-1` §4/§6 — that
  stream deferred the fix only because a concurrent `core.py` edit was in flight; this seat
  re-verified the block had cleared (`4fa172a` on `main`, clean tree) before dispatching.

Credit for the root cause belongs to the tracing stream, not to this seat.

— MASTER (CTO), 2026-08-21
