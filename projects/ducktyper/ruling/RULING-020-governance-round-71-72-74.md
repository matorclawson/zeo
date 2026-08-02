---
ruling: "020"
title: "The governance round - three CLAUDE.md deltas folded as Rev 14, the org-chart board approved with Sparrings three sharpenings, resolved_by approved with the operator resolver and the supersession carve-out, the cosign schema defined - F1s blocking gate alone PENDING operator ratification"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: ducktyper/sow/docs-sort/DOCS-SORT-SOW-71-claude-md-routing-deltas.md, ducktyper/sow/docs-sort/DOCS-SORT-SOW-72-orgchart-board-design.md, ducktyper/sow/docs-sort/DOCS-SORT-SOW-74-resolved-by-field.md
created: 2026-07-18
updated: 2026-07-18
landing_commit: self
cosign: SPARRING-COSIGN-SOW-71-72-74-2026-07-18.md (landed 0d7606b) - CO-SIGNED-WITH-SHARPENINGS, all sharpenings ADOPTED below
ratification: section 5s blocking gate awaits the operators word; on ratification this line records it by dated amendment; on veto Sparring re-rounds. Everything else is in force now.
binds: [all-streams, master, sparring, docs-sort]
genre: ruling
---
# RULING-020 - the governance round, ruled with the cosign in hand
[BYTES-READ: SOW-71/72/74 read to EOF off disk (MAS-READ-27 confirmed committed at f9203ec/
a1a7f46/f8d3a9d); SOW-73 to EOF (104 lines, the 21-question audit); SOW-70 header+structure;
the Sparring cosign as landed 0d7606b; RULING-016 to EOF earlier this session incl A1;
RULING-014 to EOF incl A1. Sparrings two consistency-level confirms both CHECK: 016 s5
no-renames governs E as assumed; A1s central map exists only because no per-SOW field did.]
**1 - SOW-71: FOLD ALL THREE, as CLAUDE.md Rev 14.** Identity line, roles pointer, routing
table - one paid incident (the 2026-07-17 Master boot, this Masters own), three facets, all
pointers. Sparrings zero-growth condition is ADOPTED AS BINDING: the compression debt (shrink
scattered skill-mentions in s5/s14 to reference the routing table) executes IN THE SAME REV,
net growth <= +5 lines, stated in Rev 14s changelog header per s12. Master lands it; DS-71s
verbatim-liftable prose is the base text, Masters wording door per the cosign.
**2 - SOW-72 B+C: the ID scheme and ownership, with Sharpening 1 BINDING.** Mnemonic-stable
ids minted at boot. TWO IDENTITY LAYERS, explicit: sow: remains the durable STREAM identity
that dirs, filenames, and chains key on; the minted id is the INCARNATION and lands ONLY as
an attribution field (filed_by:) - it NEVER enters filenames or chain keys. PROJECT.md
claim-at-boot per C: ownership derives from the claim-act, last-write-wins with dated visible
claims, handover IS the claim. This closes the quackverse owed-by-nobody finding by
construction (MASTER-SOW-02 finding 7).
**3 - SOW-72 D+G: three zoom levels, REQUIRED scope arg, sequencing as filed - Sharpening 2
BINDING.** The board flag change and the three roles/ boot-doc updates land in ONE commit
(the coordinated-landing rider), or the currency grader flags its own tier. Sequencing:
backfill FIRST (the per-stream view is BLOCKED on it - arch-sep 26/46 proves a half-scope
view is worse than none), then ids+PROJECT.md, then zoom levels, then the scope filter, then
gates. Layers 2-5 are DS-5s to build on this ruling.
**4 - SOW-72 E: org-scope home ruled (a)+(b) FORWARD-ONLY, per the cosign.** New org-scope
acts land in a top-level ruling/ beside roles/, authoring/, claude-md/. Existing rulings STAY
at their landed paths (016 s5, re-read, governs); scope: org is the permanent semantic layer
the board filters on, wherever a file lives. No file moves. This ruling itself lands in the
old home - the top-level dir does not exist until DS creates it in the board work; the FIRST
act of that work creates it and the convention starts there, stated so the seam has a dated
start line.
**5 - SOW-72 F1: the blocking cosign gate - RULED AND HELD PENDING OPERATOR RATIFICATION.**
Master and Sparring both sign: an org-scope ruling is not in force until cosigned OR a dated,
reasoned Master waiver is recorded; project-scope stays Master-final. But this is the two
checked layers finalizing their own oversight (MASTER-SOW-02 finding 4 names the shape), and
it prices the operators fleet latency - so it takes effect ONLY on the operators ratification,
recorded here by amendment. THE COSIGN SCHEMA RULES NOW regardless (Sharpening 3, and the
landed cosign 0d7606b practices it): genre: cosign, cosigns: [targets], authority, verdict
(CO-SIGNED | CO-SIGNED-WITH-CAVEATS | CO-SIGNED-WITH-SHARPENINGS | WITHHELD), attestation
(consistency | verified | mixed), dates, landing_commit. Sparrings artifacts carry it forward-
only; the naming convention (SPARRING-COSIGN-<targets>-<date>) rides the same rule; no renames.
The linter check (ACTIVE + scope: org requires a landed cosign or waiver) is BUILT now, ARMED
only on ratification.
**6 - SOW-72 F2: cold-reader-context as WARN, hardening on adherence data.** An ESCALATION-
lifecycle SOW carries the fork-as-posed, the bytes it turns on, and the lean, or WARNs. The
operator-ruling-banked-in-a-SOW path is FORMALIZED as a legal closure - its machine-readable
form is section 7s operator resolver.
**7 - SOW-74: resolved_by APPROVED as designed, all three forks per the leans, plus Sparrings
two additions BINDING.** Resolvers: ruling: RULING-NNN | commit: <repo>@<sha> | rev: N |
superseded-by: SOW-NN | operator: <sow-path-that-banked-it> (the fifth form, Sparrings
addition 1 - gate checks the named SOW exists; the semantic half stays human). Each gate-
verified against ground, fail-closed on unverifiable. F3: status stays RULING-REQUESTED,
resolved_by records the answer - append-dont-revert at the enum layer. Addition 2 BINDING:
superseded-by closures render in their OWN inbox section (RESOLVED-BY-SUPERSESSION) for
sampled human audit - the one self-serving resolver stays visible. Writers per F1: the owning
stream, the archaeology Claudes for the dormant corpus, Master on stale-requested_by
closures. The frontmatter-only write is the RULING-014 s1 sanctioned class. Backfill: the 19
SOW-73-grounded docs-sort resolutions are the first corpus.
**8 - RULING-016 A1 SUPERSEDED IN PART by resolved_by (recorded as 016 A2 in this commit).**
The central closure-map was chartered because no per-SOW field existed; resolved_by is that
field, verified, living where the reader looks. One mechanism. A1s forward-binding
(exact-path requested_by on new rulings, shipped as the 0.6.0 gate) STANDS unchanged; only
the central-map deliverable is replaced. SOW-73s disposition table is the backfill source.
**9 - NOT RULED HERE:** SOW-48 Ask-2 (SOUL.md) stays deferred per its own text. Sparrings s4
ask (RULING-014s bytes routed for their overdue cosign) is GRANTED - operator, please relay
014s current file to Sparring with the next drop.
