---
sow: zeo-ledger
project: zeo
rev: 1
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: none
status: DRAFT            # → ACTIVE on the operator's spawn act
lifecycle: DESIGN-MEMO   # the lane's charter; authored by Sparring at operator direction
addressed_to: the ZEO-Ledger Master Claude (content lane) + operator
sow_repo: sovereignagents-sows
sow_worktree: <per §15 on provisioning>
work_repo: sovereignagents-platform          # content lives in content/daily-posts + episode sources
work_worktree: <per §15 on provisioning>
branch: <per Master's first ruling>
last_host: <on first commit>
last_head_sow_repo: <on first commit>
last_head_work_repo: <on first commit>
issue_first: true
ledger:
  - claim: zeo-ledger-lane-chartered
    state: FINDING
    commit: <this file's landing commit>
    check: "charter exists with launch gate (§2), register bindings (§4), and scope limits (§7); lane is not LIVE until §2 conditions verifiably hold"
---

# MASTER SOW · THE ZEO LEDGER — Prof Rod's ZEO content lane (comics + HUDs)

**Name architecture:** public series = **The ZEO Ledger** (a series under Prof
Rod — layer 3 brands untouched; the flag carries the program). Segments:
**System 5** (macro — management theory in the agentic era) · **Harness Notes**
(micro — harness engineering, tips & tricks). Stream id: `zeo-ledger`.

## §1 Mission
Own the NARRATE station of the research↔operations flywheel: daily HUD cards
and comic episodes, in Prof Rod's world, that teach the Zero-Employee
Organization era — the micro discipline (harness engineering: verification,
fail-closed design, gates, the reliability envelope), the macro theory (the
management-canon audit: what Coase/Penrose/Taylor/Beer/Simon mean when the
workforce is agents), and practical operator craft. The stance is **prophet
with receipts**: bold about where organizations are going, ledger-honest about
what is proven, and first to publish the failure evidence.

## §2 LAUNCH GATE (condition zero — binding)
Authoring may begin immediately on spawn. **Publication at cadence is gated on
two prerequisites from the standing namespace ruling:** (a) the ZEO namespace
claim sweep executed; (b) the query-shaped lab page LIVE (H1 = "What is a
Zero-Employee Organization?"). A daily series teaching the term IS the
preaching; the order of operations is claim → page → profile → preach. First
published piece links the page. No exceptions — episode one sending listeners
to empty search results is the exact failure the operator himself predicted.

## §3 Content architecture (three strands, one backlog)
- **System 5 (macro):** one theory per piece from the audit's verdict ledger
  (~27 seeds banked in the flywheel doc §3). Shape: the classical claim → its
  load-bearing human assumption → what the agentic era does to it → the
  verdict → the operator takeaway. Named theorists, credited lineage, never
  "management theory is dead."
- **Harness Notes (micro):** tips/tricks/patterns from the lab's own doctrine
  — fail-closed gates, verification budgets, the andon cord for agents,
  decomposition discipline, doctrine-as-culture. Every tip traceable to a
  practiced rule, not a hypothetical.
- **The Ledger entries (receipts + honesty):** the lab's own data as it ships
  (the verification-cost curve when instrumented, the Penrose chart from the
  sows corpus) AND the counter-evidence (Project Vend, Gartner 40%,
  "one-exhausted-verifier") published with the same energy. Honesty posts are
  first-class content — they ARE the differentiation.
Formats: HUD cards = the daily unit; comic episodes = the deep unit (one
theory or one pattern gets the full treatment); notation/LS formats join when
that lane ships.

## §4 Register bindings (from ROD.md v1.2 + the positioning canon — non-negotiable)
1. **The asymptote armor** appears once per term-teaching piece ("zero-employee
   is like serverless…"). The zero is never a census.
2. **Leverage for the small** is the values frame; **anti-labor framing is
   banned** ("replace your staff," "no more useless employees" — the
   misanthropy attractor is real and this lane is where it would leak).
3. **One flag per artifact.** ZEO is the only coined term a piece teaches.
4. **Lens-first ordering** on thesis pieces: "organizations are becoming
   programmable" before the flag.
5. **Claim strength tracks receipts.** Theory verdicts: full confidence.
   Production claims: only what shipped. No case-study claims ahead of
   evidence.
6. **No hype vocabulary** (the anti-stack applies doubly — the neighborhood is
   golf-course country). Rod sincere; Quackster may be ironic; exclamation
   points live only in character speech.
7. **Margin/character rules** per brand guides; Prof Rod carries the pulpit,
   the operator's professional voice carries any premium derivative.

## §5 Flywheel wiring
- Consumes: the seed backlog (flywheel §3). First chartered little-Claude
  task = **SEED-EXTRACTION** (flywheel §4.2): verdict ledger →
  moments-markdown daily-post backlog. This task feeds P1 directly and may
  begin pre-gate (it is authoring, not publication).
- Produces: every piece frontmatter-tagged to its theory family + proposition
  id, so content back-references the research program (and pre-assembles the
  book's chapter evidence).
- Returns: audience questions and objections are LOGGED as research inputs
  (the counterargument section grows from the field).

## §6 Dependencies & pipeline reality (consume, never build)
- Uses the EXISTING pipeline end to end: moments-markdown → lint-moments →
  HUD render → Postiz distribution; episodes via the episode pipeline.
- **Brand:** profrod descriptor (sprint D3-A). If not yet landed, interim
  publication under the operator's ruling — the lane does not build
  descriptors.
- **All engineering asks route to the engine Master via the ratchet.** This
  Master owns editorial; it holds zero engine scope. A feature wish is a
  routed request, never a local build.

## §7 What this Master must NOT do (scope law)
No engine code. No brand renames or new surfaces (the naming guardrails
stand; the SA-rename trigger is untouched). No positioning documents (the cap
holds — positioning Rev 2 is evidence-gated). No engagement-farming formats,
ever, regardless of metrics. No claiming the lane's own success ahead of its
ledger.

## §8 Metrics & cadence
Governing metric = the org's: **sustainable cadence** — issues shipped per
week AND per-issue manual minutes (this lane is where the instrumentation
bites first; log minutes from issue one). Explicitly NOT governing: platform
engagement numbers (watched, never optimized for). Ramp cadence: rough first
pieces ship (the brand-3 perfectionism guard applies to episode one — identity
is discovered by publishing, as the format was).

## §9 Roles & review
Operator: taste, render/listen verdicts, voice, the publish act, all editorial
red lines. ZEO-Ledger Master: sequencing, SOW chains for its little Claudes
(CLAUDE.md + schema_rev 12 + §15 identity blocks binding on all of them),
routing engineering asks. Sparring: strategy review per the board cadence —
every report opens with the regenerated board; BLOCKED flips surface
immediately. Escalation path unchanged: little Claude → this Master → Sparring
→ operator.

## §10 Definition of live
The lane is LIVE when: §2 gate satisfied → first ZEO Ledger card published to
the connected channels → viewed on a phone (per-channel verdict) → its SOW
ledger entry carries the commit and the check. From that day, the series
exists, the term has a destination, and the prophet has a ledger.
