---
sow: screenwriter
project: ducktyper
n: 1
rev: 1
schema_rev: 17
created: 2026-08-19
updated: 2026-08-19
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
supersedes:
resolved_by: null
requested_by: "ruling: 301"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 53c0de81
done_when: |
  1. content/definitions/story/ exists in the ducktyper work repo: a zod-schema'd catalog
     package (arcs.ts, frames.ts, devices.ts) carrying exactly 4 arcs (man-in-a-hole,
     rags-to-riches, voyage-and-return, five-ts) and 3 frames, drift-gated like every other
     registry in this repo -- confirm the drift-gate pattern against a real existing
     registry (content/definitions/characters/ is the nearest neighbor) before inventing a
     new mechanism; if no reusable pattern exists, say so plainly rather than assume one.
  2. A selection+framing compiler stage (new package or module, sited per the stream's own
     recon of packages/ conventions) runs deterministically given (brief, seed, catalog
     version) and emits a SCREENPLAY-IR: arc, frames[], beats[] each with
     name/question/fortune/mustAnswer/sourceLines[]/devices[].
  3. The citation gate fires: every beat's sourceLines resolve as a verbatim substring of
     its brief, or the beat carries gap: true -- proven by a fixture test asserting both
     the pass and the fail case, not asserted in prose.
  4. Run against three real briefs, named by path in the next SOW rev: one clearly
     narrative, one a pure fact-list, one ambiguous. The fact-list brief MUST emit
     arc: none-of-fit. This is a pass/fail condition of the spike, independent of every
     other item -- failure to abstain on the fact-list brief fails the spike outright
     (RULING-301 s1.3, memo s3's honest-abstain framing).
  5. LLMaLS runs unchanged-in-contract under the IR for the two non-abstaining briefs; two
     NEW checks fire and are proven by a runnable test: BEAT COVERAGE (every beat has >=1
     span or a declared gap) and FORTUNE COHERENCE (each beat's labeled emotional
     direction agrees in sign with the arc's fortune curve at that beat).
  6. Midpoints render for both non-abstaining briefs. Operator eyes on all three outputs
     (two arc'd, one abstained) is the acceptance act -- check: "none -- operator render
     judgment", a perceptual verdict named honestly, not a gap in the gate.
restaufwand: |
  Undeclared at genesis -- this is the stream's first filing. The next rev (recon-scoped)
  must declare a real integer in its own unit (RULING-202 s3) once the six done_when items
  are broken into buildable units; DO NOT leave restaufwand undeclared past that rev.
ledger: []
---

# SOW — screenwriter, Rev 1 (charter: the compiler-stage spike)

## Why this stream exists

The operator directed (2026-08-16, live in-session) a screenwriter module that frames a
brief within a tested story arc upstream of LLMaLS, replacing the current hard-coded
single arc. Sparring answered HOW with a full design round
(`SPARRING-MEMO-SCREENWRITER-STAGE-01.md`), adopted in full by `RULING-301`. This SOW
charters the stream that builds the FIRST, bounded slice of that design: the spike named
in the memo's own s5, not the full 13-arc catalog or the studio UI. Read `RULING-301` and
the memo itself, in that order, before writing code — the ruling states what is binding
now versus named-but-deferred; the memo carries the full design reasoning the ruling
compresses.

## The two decisions that bind this stream (RULING-301 s1.1, do not relitigate)

1. **The screenwriter is a compiler stage, not a creative agent.** It emits arc, frames,
   beats, constraints — structure — and never prose. A beat with no brief citation is a
   declared gap (`gap: true`), never a sentence the model wrote. RULING-044's
   selects-never-authors law (the memo's own citation of this law names it "RULING-087";
   the real file is `RULING-87`, and the precise language extended here is RULING-044's,
   not RULING-87's own — see RULING-301 s1.2 and s2 for the full correction) extends one
   stage upstream unchanged.
2. **The arc is a data type resolved per brief from a finite, versioned catalog.**
   Uniqueness comes from selection and framing over a bounded catalog, not from free
   generation. The catalog version rides the provenance tuple on every selection record.

## Scope: the spike, and only the spike

In: four arcs, three frames, the selection+framing compiler stage, the two new LLMaLS
checks (beat coverage, fortune coherence), three real briefs run through the pipeline
end-to-end, operator eyes on the output. Out (named, not built, this rev): the remaining
9 arcs and 7 frames of the full catalog, the story bank, the brief-intake studio panel,
the K=3-candidate selection-record UI, the devices catalog beyond what the spike's three
briefs actually exercise. `RULING-301` s1.4 is binding on this boundary — a follow-on SOW
rev scopes the rest once this spike's `done_when` closes, not before.

## Recon owed before the first line of code

- Confirm the exact drift-gate mechanism an existing `content/definitions/` registry uses
  (grep, don't assume) and either reuse it or name plainly why a new one is needed.
- Confirm where a new compiler stage sits relative to the existing brief -> Script Writer
  -> LS pipeline named in `SPARRING-MEMO-LLMALS-CADENCE-PATH-01.md` s1 — this stream
  inserts BEFORE LLMaLS's selection step, per the memo's own five-stage pipeline (s2 of
  the screenwriter memo); confirm the real insertion point against the actual LLMaLS
  source, not the memo's characterization of it alone.
- Locate the three fixture briefs (one narrative, one fact-list, one ambiguous) from real
  existing content under `content/episodes/` or equivalent before proposing to author new
  ones — reuse over invention, this corpus's own standing preference.

## Resume pointer

First act: `sow-lint --locate screenwriter` (will now resolve, this file is the genesis),
then `sow-lint --inbox screenwriter` to confirm this SOW and RULING-301 are visible as
binding. Then the recon block above. File the recon as `screenwriter-SOW-2`, status
FINDING or PROGRESS as appropriate, before writing the compiler stage itself — no charter
on vibes, this corpus's own standing rule (`SPARRING-MEMO-LLMALS-CADENCE-PATH-01.md` s1).

## Channel audit

This charter's entire ground is filed: `RULING-301` (this session, landed self) and
`SPARRING-MEMO-SCREENWRITER-STAGE-01.md` (Sparring, 2026-08-16, landed prior to this
session). No decision in this filing was made in chat and left unfiled.
