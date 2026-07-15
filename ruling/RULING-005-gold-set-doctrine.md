---
ruling: 005
title: "Gold-set doctrine refined - human-authored seed, human-blessed growth, never unblessed machine output"
authority: master
scope: org
status: AMENDED
supersedes:
requested_by: operator directive 2026-07-14 (cadence concern on firewall section 8)
created: 2026-07-14
updated: 2026-07-14
landing_commit: ff7e894
binds: [all-streams]
genre: ruling
---

# RULING-005 — the gold-set doctrine, refined for cadence (operator-directed)

**The rule (all eval lanes: HUD pairs now, episode/moments gold sets when they come):**
1. **SEED — human-AUTHORED.** The initial gold corpus is human-drafted (firewall §8's purpose,
   preserved: the ceiling the model is graded against must be set by a human, or the first eval
   measures self-agreement — the circular test, §6). Cost: one sitting, once. For HUD pairs the
   seed is the kit as filed (sow/llmals/GOLD-PAIRS-KIT-hud-authoring.md): ~7 retro-briefed
   hand-authored posts + 2-4 fresh pairs.
2. **GROWTH — human-BLESSED, zero marginal cost.** Under D2 §4's novelty gating the operator
   already samples outputs at L5 (1-in-5 decaying). Every sampled output the operator APPROVES
   is human-blessed by that act and is PROMOTED into the gold corpus; every sampled output the
   operator rejects feeds the taste ratchet as a gate gap (D2 §8). One glance, two ledgers. The
   gold set grows as a byproduct of production, at the exact rate production runs — the cadence
   objection is dissolved by construction, not by weakening the ceiling.
3. **NEVER — unblessed machine output.** No provider-authored artifact enters gold without a
   human blessing act. The two render-proof posts stay excluded from the HUD seed (they were
   authored BY the provider under eval and never blessed AS gold); a future blessed output of
   the same provider enters through door 2 legitimately.

**Provenance fields (lintable):** every gold entry carries `provenance: seed-human |
promoted-blessed` and, for promoted entries, the date + the blessing act (the L5 spot-check
reference). The eval MAY weight or partition by provenance; it MUST be able to.

**Lineage, append-don't-revert:** firewall §8 / LS Decision D ("an LLM-drafted gold set is
forbidden") is not overturned — its letter said "drafted," its purpose was "the ceiling is
human-endorsed." This ruling is the purpose restated with the growth door the letter lacked;
the LS chain's Decision D carries a pointer to this ruling at its next touch (valid_to on the
letter, not the purpose). Prior art: the growth door is DOCTRINE-RECON P1's recorded Louie
design idea — "the gold set is a byproduct the loop deposits" — ruled into force, and it is the
jetpack-Quackster / AG pattern (machine proposes, human blesses, artifact enters the library)
applied to eval data.

**What this deliberately does NOT change:** production authoring is machine-run at cadence with
eyes at novelty (D2 §4) — that was never gated on gold-set authorship. The seed sitting is the
one upfront human act, and it is the act that EARNS template-run: the first eval against a
human seed is what justifies retreating the operator's eyes to sampled spot-checks.

**Routing:** Sparring for awareness/co-sign (rider on the 002/004 drop). LLMALS-HUD: the kit
stands for the seed; the eval harness adds the provenance field + the promotion path when built.
The operator's approval of a sampled output should be capturable in seconds — the promotion
tooling (a one-command "bless into gold") rides the wrapper-mechanization charter, so the
compliant path costs nothing (META-FINDING: friction-parity, not exhortation).


---
**SPARRING CO-SIGN 2026-07-14 — RULING-005 CO-SIGNED with two amendments (Master recorded verbatim):**
- **AMENDMENT (Sparring) — blessed-PASS is not blessed-GOLD:** an L5 approval means "good enough to publish"; gold means "the ceiling we grade against." Promoting every approval sinks the ceiling toward the average — §8's self-agreement failure through the approved door. The bless tooling offers TWO acts at identical friction: **approve** (publishes, feeds provenance, NOT gold) and **approve+gold** (one extra keystroke: "this is exemplary"). Only the second grows the ceiling corpus. Friction-parity preserved.
- **AMENDMENT (Sparring) — the seed is the canary:** the human-authored seed partition never shrinks and is never diluted; eval reports MUST report seed-only scores (the MAY-weight clause upgrades to MUST-report-the-seed-partition). Drift tell: scores rising against promoted-gold while stalling against seed-human = ceiling-drift → gold-corpus review.
