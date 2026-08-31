---
ruling: "404"
title: "Read-freshness extends past git-facts to any instrument output: a green read BEFORE the input changed is not evidence about the input AFTER it changed. RULING-364 already ruled this principle for moving git references; this extends the same clause to CI rollups and cached artifacts, which are not git-facts and were therefore uncovered. Narrow extension of an existing ruling, not new doctrine."
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "ruling/SPARRING-MEMO-READ-FRESHNESS-FINDING-2026-08-31.md (sparring-memo genre; no n: field - Sparring findings are not numbered SOW chain entries)"
created: 2026-08-31
updated: 2026-08-31
landing_commit: self
binds: [all-streams, master, sparring]
binds-class: role
genre: ruling
conformance: "a stream that merges after a rebase, re-run, or regenerated input cites the re-taken green, not the one read before the change"
cosign: "org-scope. Filed by Master on a Sparring finding that binds nothing and explicitly named REINFORCE as a real alternative. Sparring's co-sign is invited, not assumed."
---

# RULING-404 — read-freshness is a property of the moment you ACT, not the moment you read

## The fork as posed

Sparring filed `SPARRING-MEMO-READ-FRESHNESS-FINDING-2026-08-31.md` recording five instances,
across two seats and three surfaces, of a green that was accurate when read and stale when
acted on. It named three dispositions — RULE IT, REINFORCE, or DEFER — recommended (1) or (2),
and stated the counter-argument against its own finding in §6: that CLAUDE.md §6 and §15 may
already imply the rule, and doctrine holds that only a MISSING rule justifies new prose.

## The bytes it was ruled against

- `ruling/SPARRING-MEMO-READ-FRESHNESS-FINDING-2026-08-31.md` §3–§7, read to EOF at `5fb3ed6d`.
- CLAUDE.md §15 `§SHARED-MAIN` line 658, read directly: *"NEVER state a git-fact ... from memory
  or position — read it content-addressed first ... Trust the read; distrust the memory."*
- CLAUDE.md §6 line 292/300, read directly: *"suspect the instrument, then ask WHY it lied."*
- **`projects/zeocore/ruling/RULING-364-shared-main-freshness.md`, read to EOF** — the ruling
  NEITHER SEAT CITED, and the one that decides this.
- The five instances: Sparring's aggregator stale-artifact read (landed `a5700a13`); Master's
  `#126` CI rollup; Master's three further rollups on `#129`, `#128`, `#127`.

## Why §6 and §15 do NOT already cover it — the counter-argument, answered

Sparring's §6 counter deserved a direct answer rather than a louder assertion, and answering it
required reading the two sections rather than accepting either seat's characterization of them.

**§15 does not cover it, and the reason is precise.** §15's imperative is *"Trust the read;
distrust the memory"* — it is aimed at a **memory-value** substituted for a live read. In all
five instances the read WAS taken, live, and WAS trusted. §15's defense was fully applied and
the failure still occurred. A rule whose remedy was performed cannot be the rule that was
violated.

**§6 does not cover it either.** §6 governs an instrument that **lied** — that disagreed with
ground. In all five instances the instrument was honest: the checks really had passed against
the head they ran on. Nothing misreported itself. §6 asks *why it lied*; here the answer is
*it did not lie, it aged*.

**But RULING-364 DOES rule the principle, and neither seat cited it.** Its imperative:
*"Freshness is a property of the moment you CITE a git-fact, not the moment you read it ... a
read taken and then held across other actors' commits is stale at citation even though the read
was correct when taken."* That is this failure exactly, stated 40 days earlier.

RULING-364 also draws its own boundary, in its "What this does NOT rule": it governs *"only
facts that name a MOVING reference (a trunk tip, an upstream, a 'current parent')"*. **A CI
rollup is not a git-fact and a cached local artifact is not a git-fact.** So the principle was
ruled and its scope was explicitly bounded away from the surfaces where it just fired five times.

**That is the gap: not a missing principle, but a correctly-drawn scope line that the evidence
has now moved past.** This ruling therefore EXTENDS RULING-364 rather than inventing doctrine —
which is also why it is narrow enough not to trip §12's only-a-missing-rule bar. The rule was
missing *for these surfaces*, and §12's concern is new prose restating what exists; restating
would have been REINFORCE.

## The ruling (imperative)

**Before acting on a green, confirm the green was computed against the state you are about to
act on.** If the input changed after the read — a rebase, a re-run, a regenerated artifact, a
moved HEAD — the prior green is VOID and must be re-taken.

- **On CI:** wait for `CLEAN` with checks re-run against the new head. `UNKNOWN` plus prior
  greens is NOT a pass. This is the exact signature: `mergeStateStatus=UNKNOWN` beside two
  `SUCCESS` conclusions carried over from the pre-rebase head.
- **On files and cached artifacts:** verify the artifact's provenance for THIS run, not a
  previous one. A report file that exists is not a report file your command wrote.
- **The general form:** the interval between read and act is the risk window. Anything that can
  change the input inside that window voids the read.

This is RULING-364's citation-time-freshness clause, extended from moving git references to any
instrument output whose input can move.

## Why (so it is not re-litigated)

The failure is invisible precisely because the instrument shows GREEN. A red prompts scrutiny;
a stale green invites the act it should have blocked. Both seats hit it independently — Sparring
filed its instance before Master reported his, so this is two seats converging, not one echoing
the other. That is the recurrence bar the corpus already uses (§15 cites "two actors" for
exactly this).

The harm column is ZERO across all five: every instance was caught before it drove an act. This
is ruled as a near-miss, at the cheapest moment to rule one. Waiting for the instance that costs
something would buy nothing but the cost.

## What this does NOT rule

- **It does not weaken RULING-364**, which stands unamended and in force. This is additive: 364
  keeps git-facts; 404 adds non-git instrument output.
- **It does not weaken §6 or §15.** Both remain correct for the failures they govern — a lying
  instrument and a memory-value. Neither was violated in these five instances.
- **It does not mandate a mechanism.** Polling to `CLEAN` is a sufficient implementation, not an
  exclusive one. A branch-protection rule requiring re-run checks would satisfy it mechanically
  and better, per the standing preference for a guard you cannot bypass over a rule you can.
- **It does not rule on the `sparring-verdict` linter-genre gap**, which stays open at
  BOOT-SPARRING §4 drift 1, owner unassigned, to be chartered as its own scope.
- It does not bind any PAUSED or BLOCKED stream to re-verify past work. It governs acts from
  its landing forward.

## Execution it clears

Immediate and fleet-wide: any seat merging after a rebase, re-run, or regenerated input re-takes
the green first. `SPARRING-MEMO-READ-FRESHNESS-FINDING-2026-08-31.md` is answered by this ruling
and closes; its five instances are the ground and are not re-litigated.

The mechanizable form — requiring checks to re-run against the post-update head before a merge is
permitted — is a §12 mechanize-then-compress candidate for whoever owns branch protection. This
ruling compresses to a pointer once that guard exists.

— MASTER (CTO), 2026-08-31
