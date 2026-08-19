---
ruling: "301"
title: "The screenwriter stage, ADOPTED and CHARTERED as a new stream: a compiler stage
  upstream of LLMaLS that resolves a brief into a SCREENPLAY-IR (one arc, zero-to-two
  frames, a cited beat map with a fortune curve) from a finite versioned catalog -- the
  screenwriter emits STRUCTURE and never prose, RULING-87's selects-never-authors law
  extended one stage up, not relitigated; a spike (four arcs, three frames, three briefs,
  one must ABSTAIN) is chartered now, the full build is not"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "projects/ducktyper/ruling/SPARRING-MEMO-SCREENWRITER-STAGE-01.md (genre:
  sparring-memo, pre-schema for n: — memos in this corpus do not carry a SOW n:; this is
  the correct citation form for that genre, not an omission)"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [screenwriter, llmals-ls]
binds-class: stream
conformance: "screenwriter's first SOW (screenwriter-SOW-1) exists, carries a done_when
  matching this ruling's s3 spike DoD verbatim, and cites this ruling; llmals-ls's next
  filing that touches the selection contract cites this ruling if it interacts with beat
  coverage or fortune coherence, acknowledged otherwise"
genre: ruling
---

# RULING-301 — the screenwriter stage: a compiler, not a co-author

## 0 — the fork as posed

Operator direction, 2026-08-16 (relayed live in-session, per the memo's own `answers:`
field): a screenwriter module that frames a brief within a tested story arc upstream of
LLMaLS, replacing the current hard-coded single arc. Sparring's memo
(`SPARRING-MEMO-SCREENWRITER-STAGE-01.md`, ACTIVE, addressed to `[operator,
ducktyper-master]`) is the charter-prep round answering HOW: a full pipeline design (five
gated stages), a catalog taxonomy (arcs/frames/devices harvested BY FUNCTION from the Pip
Decks taxonomy, in this corpus's own words, never card text), a feed-distance-shaped
freshness mechanism reused as a story-bank penalty, and an evaluation plan riding the
existing comparison program. This ruling adopts it, charters the stream that builds it,
and corrects one citation error found while grounding the memo against real bytes (s2).

## 1 — the ruling (imperative)

**1. The memo is ADOPTED IN FULL as the design ground for a new stream, `screenwriter`.**
Its five-stage pipeline (brief intake -> arc selection -> framing -> LLMaLS under the IR
-> downstream fortune-curve consumers), its catalog taxonomy (s1 of the memo: ARCS,
FRAMES, DEVICES, INTAKE QUESTIONS, STORY BANK), and its two founding decisions (the
screenwriter emits structure and never prose; the arc is a data type resolved from a
finite versioned catalog, not free generation) are BINDING on the stream, not merely
advisory. A future rev may sharpen mechanics; it may not relitigate these two decisions
without a new ruling, per the amend-vs-supersede discipline (`authoring/
ruling-authoring-SKILL.md`).

**2. RULING-87's law extends one stage up, unchanged at its own seam.** The memo cites
this as "RULING-087"; the real file is `ruling/RULING-87-spoken-bubble-register-
mechanism.md` (two digits, no leading zero — the three-digit form does not exist in this
corpus; also mis-cited the same way in RULING-093 and RULING-094, neither corrected here,
out of this ruling's scope). RULING-87 itself is scoped to the spoken-bubble register, not
to the selects-never-authors law by name — the precise language the memo means ("the
model selects verbatim-verified spans and labels intent; it never authors prose") is
`SPARRING-COSIGN-EP01-LLMALS-ROUND-2026-07-21.md`'s own formulation, adopted into force by
RULING-044 s1/s5. **The citation this ruling actually rests on on for that law is
RULING-044, not RULING-87.** The screenwriter stage is bound by the same law one stage
upstream: it emits `arc`, `frames[]`, `beats[]` with cited `sourceLines[]` — never a
sentence of narration. A beat whose `sourceLines` do not resolve as a verbatim substring
of the brief carries `gap: true` and is never silently filled. The day the screenwriter
writes prose, it is a different product, per the memo's own s6, and needs a different
ruling — not an amendment to this one.

**3. Chartered NOW: the spike only, per the memo's own s5.** Four arcs (man-in-a-hole,
rags-to-riches, voyage-and-return, five-ts) and three frames encoded as the seed catalog;
selection + framing run against three existing briefs — one clearly narrative, one a pure
fact-list, one ambiguous; LLMaLS runs under the resulting IR; midpoints render; operator
eyes on all three. **The fact-list brief must ABSTAIN (`arc: none-of-fit`) — this is a
pass/fail condition of the spike, not an optional nice-to-have** (memo s3: forcing an arc
onto a pure fact list produces the tonal falseness the VLM-judge critique already named).
Spike `done_when` (verbatim, binding on `screenwriter-SOW-1`):

```
1. content/definitions/story/ exists: a zod-schema'd catalog package (arcs.ts, frames.ts,
   devices.ts) carrying exactly 4 arcs and 3 frames per this ruling's s3, drift-gated like
   every other registry in this repo (grep the drift-gate pattern from an existing
   registry, e.g. content/definitions/characters/, before inventing a new one).
2. A selection+framing compiler stage runs deterministically given (brief, seed, catalog
   version) and emits a SCREENPLAY-IR: arc, frames[], beats[] with
   name/question/fortune/mustAnswer/sourceLines[]/devices[].
3. The citation gate fires: every beat's sourceLines resolve as a verbatim substring of
   its brief, or the beat carries gap: true -- proven by a fixture test, not asserted.
4. Run against three real briefs (one narrative, one fact-list, one ambiguous, named in
   the spike SOW by path). The fact-list brief emits arc: none-of-fit. Failure to abstain
   on the fact-list brief fails the spike outright, independent of any other result.
5. LLMaLS runs under the IR for the two non-abstaining briefs; the two new checks fire:
   BEAT COVERAGE (every beat has >=1 span or a declared gap) and FORTUNE COHERENCE (each
   beat's labeled emotional direction agrees in sign with the arc's fortune curve at that
   beat) -- both proven by a runnable check, not eyeballed.
6. Midpoints render for both non-abstaining briefs; operator eyes on all three outputs
   (two arc'd, one abstained) is the acceptance act, named per the memo's own honest-abstain
   framing -- a perceptual verdict, check: "none -- operator render judgment", not a gap in
   the gate.
```

**4. NOT chartered now: the full 13-arc/10-frame catalog, the story bank, the studio
intake-block UI, or the K=3-candidate selection-record UI.** These are the memo's s5 "New"
items beyond the spike. They are named, not built, until the spike's DoD closes and a
follow-on SOW rev scopes them — the memo's own sequencing discipline (its s6 "half-doors
honestly labeled") applies to this charter too: a four-arc spike is a real half-door, not
the finished room.

**5. LLMaLS's existing contract is UNCHANGED except for two additive checks.** Nothing in
this ruling touches the selection contract itself (rev-Z, still: selects verbatim-verified
spans, labels intent, never authors). Beat coverage and fortune coherence are NEW checks
that consume the screenplay-IR as an additional input; they do not alter what LLMaLS
already does with a span it selects.

## 2 — the bytes this was ruled against (channel audit)

Read to EOF: `SPARRING-MEMO-SCREENWRITER-STAGE-01.md` (all 139 lines, this session).
Cross-checked its cites: `RULING-044-llmals-gold-seed-adoption.md` (real, ACTIVE-turned-
AMENDED, s1/s5 do carry the selects-never-authors framing via the adopted co-sign) exists
and reads as claimed. `SPARRING-MEMO-LLMALS-CADENCE-PATH-01.md` and `SPARRING-MEMO-
COMPILED-MEDIA-PROGRAM-02-c2v-amendments.md` (the memo cites `-02` bare; the filed name
carries a `-c2v-amendments` slug tail, same file, confirmed by content) both exist. **"
RULING-087" does NOT exist under that three-digit name anywhere in this corpus** — grepped
`RULING-087` across `projects/ducktyper/ruling/`: four hits, all citations, zero filings.
The real file is `RULING-87-spoken-bubble-register-mechanism.md` (`ruling: 87` in its own
frontmatter, two digits). This is a ghost citation of the exact shape this seat's own boot
doctrine names (18 ghosts measured, RULING-206 preamble) — surfaced and corrected in s1.2
above rather than silently propagated into a fifth citing document. `content/definitions/`
confirmed to exist in the ducktyper work repo (`actions/ brand/ characters/ props/
README.md templates/ voices/`) — no `story/` subdirectory yet, consistent with the memo's
own s5 "New" framing; not independently verified that a drift-gate pattern is trivially
copyable from an existing registry, left for the spike stream to confirm against real
bytes rather than assumed here. `sow-lint --locate screenwriter` confirms no chain dir
exists yet under any `<project>/sow/` — this is a genuinely new stream, not a collision.
Highest landed ruling at filing time: RULING-300 (`git log --oneline`, `projects/ducktyper/
ruling/RULING-300-covers-v3-...md`) — `ruling-index.md` is stale as of this filing (last
entry 276) and is not authoritative; disk is. Not read: the LS rev-Z/rev-AG source files
themselves (relied on RULING-044's and the cadence memo's own characterization of the
selection contract, both already-adopted corpus law); the full Pip Decks taxonomy (not
needed — the memo's own s6 line is binding: our words and structure, never their card
text, and this ruling does not touch that boundary).

## 3 — reception

Owed by: **screenwriter** (its SOW-1 charters the spike per s1.3 above, cites this
ruling and `SPARRING-MEMO-SCREENWRITER-STAGE-01.md` both); **llmals-ls** (acknowledges
this ruling on its next filing; cites it specifically if that filing touches beat
coverage or fortune coherence); **Sparring** (memo reception — this landing IS the
reception of the
2026-08-16 memo, no separate ack act, per this corpus's own citation-is-the-receipt
doctrine). The operator's live in-session direction of 2026-08-16 is the underlying
ratification this charter executes.

— DUCKTYPER Master, 2026-08-19
