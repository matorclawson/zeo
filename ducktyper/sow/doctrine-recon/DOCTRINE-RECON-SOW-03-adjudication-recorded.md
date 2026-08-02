---
sow: doctrine-recon
project: ducktyper
rev: b
n: 3
schema_rev: 12
created: 2026-07-14
updated: 2026-07-14
supersedes: a
status: FINDING
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: eefb52bb7b36c24ed4cf34b34825051ef8239112
last_head_work_repo: eefb52bb7b36c24ed4cf34b34825051ef8239112
issue_first: true
ledger:
  - claim: "adjudication-recorded — every SOW-01 X row RULED per RULING-002 against VERIFIED directive bytes (landing note: provisional lifted, newline-stripped byte identity); each row carries the three-part cite (corpus side from SOW-01 / directive file:line hinge / RULING-002 verdict); C1-C4, E1, N1 ratified; finding 0 CURED; H2/H3 assigned to Master's queue; H4 partially cured with the residue routed as named Louie-charter inputs; charter DoD complete"
    state: FINDING
    commit: "self — the commit landing this file; content-address: git log -1 -- sow/doctrine-recon/DOCTRINE-RECON-SOW-03-adjudication-recorded.md"
    check: "each RULED row below greps to (a) SOW-01's cited corpus line, (b) the named ruling/<directive>:<line>, (c) RULING-002's verdict text; ruling/LANDING-NOTE-Directives-2-2a-provisional-2026-07-14.md verification addendum confirms the directive bytes are canonical"
    gate: "uv run sow-lint (v0.3) — run pre-commit on this filing"
---

# DOCTRINE-RECON SOW-03 — the adjudication, recorded (SOW-01 rev-b: every X row RULED)

**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** FINDING (chain-closing record; supersedes SOW-01 rev-a as the current statement — SOW-01 stays as the pre-adjudication evidence base per append-don't-revert)

Ground status first: Directives 2/2a are LANDED and VERIFIED — ruling/LANDING-NOTE-Directives-2-2a-provisional-2026-07-14.md, verification addendum: provisional LIFTED, double-transmission diff identical, newline-stripped byte identity (13472/11965), declared line counts (85/156) match. Finding 0 is CURED; the caveat on SOW-01's Directive-2-side citations is retired. Adjudication: ruling/RULING-002-directive-2-adjudication.md (Master, requested_by SOW-01). Abbreviations: D2 = ruling/Sparring-to-Master-Directive-2-Authoring-Architecture-and-Format-Doctrine.md; D2A = ruling/Sparring-to-Master-Directive-2a-Work-Order-Routing-Spec.md.

## The X rows, RULED

**X1 (Louie spectrum) — RULED: DISSOLVES TO E1; D3 not re-opened.** Corpus: SOW-Rev-38:293 (the spectrum ruling). Directive hinge: D2:54 — specialization charters "are written AFTER EDITORIAL-RECON reports ... no charters on vibes"; D2A Case B (D2A:92-96) — the daily path is thin-end, L2 pre-satisfied, "the machine never rewrites Rod" (D2A:154). Verdict: RULING-002 X1 — buffer discipline preserved; BINDING on the future Louie charter: opens by answering WHICH END, cites D3, deep end stays buffer-gated absent an explicit Sparring+operator re-pricing.

**X2 (render loop) — RULED: COMPATIBLE READING ADOPTED, BINDING.** Corpus: invariant #11 (SOW-Rev-38:226, freeze is sacred). Directive hinge: D2:33 (the five-level ladder, L4 iteration BEFORE L5 render+release; "no upward relitigation" past an approved gate — escalation, not quiet rewrite); D2:58 (render loop = frames extracted as fitness function). Verdict: RULING-002 X2 — the render loop sits at L4 pre-freeze; frames are instruments, frozen IR is ground; a post-freeze problem is an ESCALATION reopening the correct level, never re-render churn. My SOW-01 ambiguity (pre-freeze staging iteration vs post-freeze churn) resolved to the compatible reading, now bound.

**X3 (Script Writer vs Phase-5 D6) — RULED: D2 RE-PHASES D6, ACCEPTED with three reconciliations.** Corpus: D6 = SOW-Rev-38:466 (§25 one-shot horizon) + :311 (Phase 5); A1 = llmals rev-z:3 (§F.2(a), "never authors prose"). Directive hinge: D2:54 (Script Writer as bounded Axis-2 specialization); D2A:16 (operator-ratified: the five-question spine carries the comic lane ~50 episodes; beyond it is FIRST-OF-KIND with full gating). Verdict: RULING-002 X3 — re-phasing on Sparring's operator-interviewed authority, bound by: (1) the LS selection contract UNTOUCHED at its seam — Script Writer output enters the spoken-span path only through it; (2) the Script Writer charter cites D6 + RULING-002 as re-phasing authority, D6's phase marker gets a dated valid_to (not deletion); (3) the first-of-kind human L2 gate is load-bearing — machine-drafted scripts ship only through Rod's L2 approval while the lane is first-of-kind.

**A4 (name collision) — RULED: DISAMBIGUATED BY DECREE.** "Narration Engine" is a doc-level concept (Axis-2 structure selector); its future package MUST NOT be named @sa/narrative-engine or @sa/narrative-author; a live package-registry collision grep is a mandatory charter gate; the charter states the three-way relationship (Narration Engine selects structure/realization; @sa/narrative-author suggests at moments level; the LS contract governs the span seam). RULING-002 A4.

**X4 (asset manifest) — RULED: IS the AG registry under a new name; AG's rulings CARRY.** Corpus: AG = SOW-Rev-38:295 (§13.9 propose->bless->fingerprint->register->freeze), :226 (invariant #11), §16; recipe table = W3/W4 (rev-q §E, rev-t §D). Directive hinge: D2:45 (§5 the asset-manifest contract — composes ONLY against the manifest; ASSET REQUEST, never silent substitution; "formalize the manifest ... if it doesn't exist as one file today"); D2A:12 (§L3 RECONCILE: APPROVE -> generated, curated, loaded, enters the library permanently). Verdict: RULING-002 X4 — manifest-formalization = giving AG's registry one queryable contract face, NOT a new system; home stays @sa/assets; fingerprint/freeze load-bearing; complementary with worldprops (manifest = the LIBRARY, recipe table = per-scene COMPOSITION, L3 reconciles composition against library). No worldprops fork re-opened.

**X5 (which moat) — RULED: BOTH MOATS NAMED.** R-MG5's moat = engine character-life FEATURES (code-native); the corpus's moat = CA cast-as-IP + taste + the verifier (SOW-Rev-38:391). Distinct assets, both protected; every charter citing "the moat" names which. RULING-002 X5.

**Ratified as SOW-01 classified them:** C1-C4 (convergences), E1 (extension — now byte-homed: the three-loop decomposition D2:58, the halt triple D2:59 with the "best possible banned" ruling, the dissent ledger D2:60, the taste ratchet D2:61), N1 (structure library green-field; D2A:16 sequences the library's growth beyond the five-question spine as first-of-kind).

## Hygiene disposition (from RULING-002's closing block)

- H1/finding 0: CURED (this document's premise).
- H2 (Engine-Doctrine v0.2 missing) + H3 (Rev-39 SUPERSEDED-BY headers): assigned to Master's queue — not this stream's.
- H4: PARTIALLY CURED — the five-question spine and the halt triple now have byte homes (D2/D2A). Residue routed as named inputs to the future Louie charter: converge-or-surrender diagnostics detail, episodic-memory-as-loss-signal, the two-return-paths design (still chat-only; the charter must give them SOW homes or drop them knowingly).
- project: backfill for sow/doctrine-recon: with DOCS-SORT migration-design (SOW-02 flag stands).

## Chain state + resume pointer

The charter's DoD is COMPLETE: prior art documented (SOW-01), disposition recorded (SOW-02), adjudication recorded against verified bytes with every row RULED (this file). Chain: SOW-01 rev-a (evidence, stands) -> SOW-02 (disposition, HELD-now-resolved) -> SOW-03 rev-b (current statement). No open triggers remain for this stream. A future reader adjudicating any Louie / Narration Engine / staging / manifest charter starts from RULING-002 + this record; SOW-01's corpus citations remain the ground for the prior-art side and need no re-derivation.
