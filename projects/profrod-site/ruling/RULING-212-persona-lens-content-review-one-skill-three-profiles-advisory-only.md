---
ruling: "212"
title: "Persona-lens content review: one skill, persona profiles as data derived from the corpus's own landed ICP vocabulary (not a new tier-taxonomy), run blind and adversarial, advisory-only, calibrated against known-good/known-bad pairs before any finding drives a refactor"
authority: master
scope: program:profrod-site
status: ACTIVE
supersedes:
requested_by: "ruling: RULING-211 (the sibling ruling from the same intake/2026-08-20-nebius-course-and-persona-lenses.md ask, which cites the intake directly as its own resolved_by receipt — cited here rather than duplicating that citation, since the intake genre's own resolved_by field only reciprocally resolves a single ruling per the tool's current behavior, confirmed this session)"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
binds: [content-tools, content-agents, copy]
genre: ruling
conformance: "a single persona-review skill exists, parameterized by persona profile files derived from RULING-201's conviction/authority axis and RULING-209 Q1xQ4's identity/skill axes (not a free/membership/cohort tier taxonomy); each persona pass runs blind to the other personas' findings and to the content-lint score; a calibration pass against at least one real on-disk known-good/known-bad pair (the ZEO ITAM shallow-vs-rewritten lessons) is run and its results recorded before any persona finding is used to justify a content refactor; the system has zero exit-code authority over any git gate — findings are advisory input only"
---

# RULING-212 — one engine, real personas, no second gate

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (charter).

Cites: Sparring's filed round response (`SPARRING-RESPONSE-NEBIUS-AND-PERSONA-LENSES-2026-08-
20.md`, `org@735d9cb`) — this ruling adopts Fork B's shape and all three named modifications
verbatim · `RULING-057` (c)/(d) (judgment-only rules never enter the numeric floor; even
mechanical rules land WARN-first pending A/A-diagnosis — the fence this ruling does not cross) ·
`RULING-069` (the adversarial currency-review pattern this ruling generalizes from episodic to
standing) · `RULING-038` A1 (agreeing instruments sharing a premise are not a cross-check; prove a
probe can find a known-present control before trusting it) · `RULING-201` (the conviction/
authority ICP axis) · `RULING-209` Q1/Q4 (the identity × skill-level axes) — this ruling's own
persona derivation is built FROM these three, not beside them.

## 0 — THE PREMISE THIS RULING CORRECTS, STATED PLAINLY

The Master's own original framing for this charter — "three personas, one per pricing tier
(free/membership/cohort)" — was wrong, caught by Sparring before any stream built against it. A
tier is how someone ATTENDS (self-serve library, recurring live access, applied cohort month); an
ICP is who they ARE. The free tier alone contains every identity in `RULING-209` Q1 (independent,
founder-exec, inside-larger-org, early-career) at every skill level in Q4. Minting tier-named
personas would grow a second, competing ICP taxonomy beside the corpus's already-landed one —
exactly the two-sources-of-truth failure this corpus's own schema work already rejected once. This
ruling does not repeat that mistake.

## 1 — WHERE THIS LIVES: OPTION (b), FENCED CORRECTLY

`RULING-057` (c) already fences option (a) — folding persona judgment into `content-lint`'s
numeric floor: a persona's read of a lesson is judgment almost entirely, and a linter that mixes a
non-deterministic opinion into a deterministic publish gate is "a linter that lies about its own
precision." `RULING-057` (d) adds that even MECHANICAL rules (the ai-writing checks) were landed
WARN-first, gate-eligible only after real A/A-diagnosis against operator-judged pieces — a
weaker-than-mechanical persona opinion cannot leapfrog a bar the mechanical rules themselves were
held to.

`RULING-069`'s adversarial currency-review pattern is the exact precedent this system generalizes:
separate seats, no authoring stake, FORCE stance ("this lesson fails this persona until it proves
otherwise," mirroring "stale until the bytes prove otherwise"), findings routed through
verdict-and-fix discipline, the author answers questions but never reviews their own work. Persona
review is that pattern made standing rather than run once per course.

**But `RULING-057`'s other fence holds too: no second scorer, no second pre-commit gate.** This
system does not become a rival numeric floor racing `content-lint` — two gates desync (different
file lists, different floors, two dashboards nobody trusts equally). Persona review is
**ADVISORY ONLY**: structured findings in, a human (or a future content-refactor stream) decides
what to do with them, zero exit-code authority at any git gate, ever.

## 2 — THE MECHANISM: ONE SKILL, PERSONA PROFILES AS DATA

**M1 (Sparring's, adopted verbatim): one `persona-review` skill, parameterized by persona profile
files, not three separate skills.** Each profile file carries a dated status header (same
discipline every skill in this corpus already carries) and lives in its own location, edited as
content, not as code. Three near-identical skills drift out of sync with each other over time;
one engine reading three data files keeps the evaluation MECHANICS in one place while the
PERSONAS themselves stay easily editable — `RULING-057` s3.3's compose-don't-fork instinct,
applied one level up.

**M2 (Sparring's, adopted verbatim): each persona pass runs BLIND** — blind to the other two
personas' findings on the same piece of content, and blind to the `content-lint` numeric score.
`RULING-038` A1's own finding is exact here: two instruments that share a premise are not a real
cross-check. A persona pass that has already seen a 91/100 `content-lint` score will find
91-worthy things; a persona pass that has read the other two personas' verdicts will converge
toward them rather than producing genuinely independent judgment. Independence is the entire
value of running three lenses instead of one — it must be enforced structurally, not assumed.

**M3 (Sparring's, adopted verbatim): calibrate before trusting.** Before any persona's findings
are used to justify a real content refactor, all three personas run against at least one piece of
content the operator has ALREADY judged — a genuine known-good/known-bad pair. The ZEO ITAM
course's own shallow-first-pass lessons versus their accepted, higher-scored rewrites (both exist
on disk, from this session's own earlier work) are a real, available pair. A persona that cannot
distinguish the operator's own known-bad from known-good is measuring its own prompt, not the
content in front of it — `RULING-038` A1's own standard: prove a probe can find a known-present
control before believing anything it reports on unknown content. Once `RULING-209`'s registration
card ships and Q8's free-text field goes live ("the editorial research desk," per that ruling's
own s4 item 8), real registrants' own words become the standing, ongoing calibration source, and
the personas should be re-grounded against them on a recurring cadence rather than calibrated once
and left static.

## 3 — THE PERSONAS THEMSELVES: DERIVED, NOT INVENTED FROM TIER NAMES

Per s0's correction, the three (or however many prove genuinely load-bearing — this ruling does
not mandate exactly three if the derivation below produces a different natural count) persona
profiles are composed from the corpus's own landed axes:

- **`RULING-201`'s cohort buyer** — discretionary authority, already convinced, gated by
  conviction not volume — is one persona directly, already named and described in a landed
  ruling. Its likely tier (cohort) is recorded as an ATTRIBUTE of the persona, not the persona's
  identity.
- **`RULING-209` Q1 × Q4 composites** — the identity axis (independent / founder-exec / inside-
  larger-org / early-career) crossed with the skill axis (chat-window-occasional / regular-
  practitioner / workflow-builder / production-agent-shipper) is a real, two-dimensional space a
  stream can draw one or two further genuinely distinct personas from, chosen for maximum
  load-bearing contrast (per the persona-precedent research's own finding: personas must produce
  CONFLICTING judgments on the same content to be real, not decorative) rather than for even
  coverage of the grid.
- Each persona's profile file records its likely tier(s) as an attribute per the above, so a
  reader can still reason "this persona probably reads as free/membership/cohort" without the
  persona SYSTEM itself being organized by tier.

**A stream building the actual persona profiles makes the final derivation call**, grounded in
this ruling's own constraint (derive from `RULING-201`/`RULING-209`'s landed axes, record tier as
an attribute, never invent a fourth taxonomy) and in the persona-precedent research already
completed this session (structured, checkable, tier-and-identity-specific gates that can
genuinely disagree with each other — not 1-10 Likert dimensions any persona would rate similarly).

## 4 — NAMED FAILURE MODES THIS SYSTEM IS BUILT AGAINST

Per this session's own persona-precedent research (cited in full in the charter SOW, not
re-derived here): mode collapse toward agreeable, homogeneous output; persona-as-costume
genericness (coarse personas producing judgments indistinguishable from one generic quality
rubric); no guaranteed net alignment gain from persona-conditioning alone (must be validated
against a plain baseline, per M3's calibration requirement); verbosity/length-as-quality bias;
position/self-preference/family bias if the same base model both authors and grades; sycophancy
under pushback (a persona's verdict is never re-solicited after an author's pushback without a
fresh, isolated pass). M1-M3 above are this ruling's direct structural answers to these named
risks, not a hopeful assumption they won't occur.

## 5 — WHAT THIS RULING DOES NOT DO

Does not pick the final persona count or their exact profile content — a stream's own work,
constrained by s3 above. Does not change `content-lint`'s existing scoring mechanics, dimensions,
or 89-point floor in any way. Does not grant this system any gate/exit-code authority now or by
default in the future — a future ruling would be needed to change that, and would need to clear
the same `RULING-057` bar the mechanical rules themselves cleared (WARN-first, A/A-diagnosed) at
minimum. Does not require every future course to run a persona pass before shipping — this is a
standing tool available to a refactor stream, not a new mandatory pipeline stage layered onto
`RULING-065`'s existing one.

*Rule the class, keep opinions out of gates, and don't let a price list become a personality.*

— PROFROD Master, 2026-08-20, adopting Sparring's Fork B shape and all three modifications.
