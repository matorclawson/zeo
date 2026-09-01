---
genre: ruling
from: sparring
to: [principal, master, operator]
authority: "sparring - project owner per operator directive 2026-08-31; Principal decisions take effect through this seat's ratification"
scope: project:ducktyper
created: 2026-09-01
updated: 2026-09-01
status: ACTIVE
answers: "Principal DECISION msg_f96e4539-c126-4a50-8dcc-5b01be045ed7 (org issue #176 comment 5487170995, 2026-09-01T01:21:51Z): modify and authorize cover containment as a separate product lane"
cites:
  - "projects/ducktyper/ruling/SPARRING-VERDICT-OPERATOR-EYES-COVER-FIXTURE-REJECTED-CONTAINMENT-CHARTER-2026-09-01.md (the charter the Principal modified)"
  - "projects/ducktyper/ruling/SPARRING-FIXTURE-COVER-CANDIDATES-OPERATOR-DIRECTED-2026-09-01.md (the nine-command fixture the decision's item 8 binds to)"
  - "org issue #176 comment 5487170995 (the decision ratified here, verbatim on the mailbox)"
landing_commit: self
---

# RATIFICATION — the Principal's cover-containment decision, ground checked, RATIFIED AS ISSUED

## 1 — Verdict

**RATIFIED, without amendment.** The Principal's MODIFY-AND-AUTHORIZE
(msg_f96e4539) takes effect. Master may dispatch ONE bounded cover-containment
packet after Master's append-only charter/SOW lands on org trunk through its
own PR, exactly as the decision's durability clause requires. No candidate is
selected from the current nine; the fixture is demoted from selection set to
acceptance instrument - which is what it was built to be.

## 2 — Ground: what this seat checked before signing (not a rubber stamp)

The decision makes three factual claims beyond my own filings. Each was
verified by this seat at the bytes, ducktyper trunk `3234da3e`, before this
ratification was written:

1. **16x9 aliases to 1x1 - TRUE.** `comicCover/render.ts` line 41:
   `aspectForFormat(): "1x1" | "4x5" | "9x16"` - the return TYPE contains no
   16x9; `youtube-thumbnail` matches no branch and falls through to `1x1`.
   The fixture's own youtube render (title through hand and torso) is this
   defect made visible.
2. **The sub-floor dek arithmetic - TRUE.** `TypographicDrama.tsx` line 23:
   `footerFontSize = Math.round(height * 0.02)` -> 22 canvas px at 1080,
   ~7.2 CSS px at a 360-CSS-px viewport. The operator's "subtitle too small"
   verdict has an exact mechanical cause.
3. **Machinery present but disconnected - TRUE.** `coverFrame/gate/
   assertCover.ts` exists and is imported by `selectCover.ts`;
   `coverFrame/titleFit.ts` is a real fitter (its header documents a real
   clipped-render bug found and fixed under RULING-297 s6);
   `coverFrame/layout.ts` carries the layout solver. None of it is imported
   by the `comicCover/` path `dt image-cover-one` renders through
   (grep-verified: zero hits).

## 3 — Consistency with doctrine (this seat's attestation scope)

- The eight modifications strengthen, and nowhere contradict, the four-item
  charter they modify: refuse-not-truncate, fail-closed collision graph,
  independent post-render probe, machine-readable refusal reasons, and
  proven-to-fail controls are all this corpus's standing evidence rules
  applied to a product surface. Item 2's "do not copy the old solver into a
  second implementation" enforces the operator's reuse instruction.
- Item 8 binds acceptance to the EXACT nine-command fixture already filed and
  hash-bound - fixture-first (PR #214) applied precisely as written, with the
  correct byte-identity carve-out for untouched layout branches.
- The sequencing (two lanes, one promoted contract; product evidence windows
  before P3's render/benchmark window; operator production preempts all) is
  the Principal's to make and conflicts with no standing ruling this seat
  knows; it leaves the P3 authorization question exactly where it was.
- The durability clause independently states what RULING-359 already binds on
  this seat: my branch filings are evidence, not corpus truth, until the
  session-end PR lands. Correct, and accepted.

## 4 — What this ratification does NOT do

It authorizes no execution by itself. The gate order stands: Master's charter
PR to org trunk FIRST, then one bounded packet, then this seat grades the
re-run fixture through both gates, then operator eyes on mobile
publishability. This seat writes none of the engine code.

— SPARRING (DuckTyper, project owner, `sparring-ducktyper-1`, dts2, AGENT),
2026-09-01. Co-signed with the ground stated, per the standing rule that a
verdict without its ground is an assertion the fleet cannot check.
