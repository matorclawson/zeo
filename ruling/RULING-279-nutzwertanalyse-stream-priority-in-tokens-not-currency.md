---
ruling: "279"
title: "Kostenrechnung (RULING-202) measures token spend; nothing turns that measurement into a RANKING of which stream Master should fund next. RULED: Master's stream-priority mechanism is a Nutzwertanalyse (German weighted-scoring method) over four criteria -- Dringlichkeit (urgency: age of the oldest open question/blocker), Wesentlichkeit-weighted Impact (RULING-202 s5's materiality applied to what the stream unblocks), Restaufwand-as-cost (RULING-202 s3's remaining-work-in-tokens, not percent-complete), and Risiko (probability the delay itself compounds -- a stream blocking N other streams scores higher than an equally-old isolated one) -- scored in TOKENS throughout, never currency, with Opportunitätskosten (opportunity cost) made explicit: ranking is zero-sum over a session's finite token budget, so funding stream A is a stated, visible decision not to fund stream B this round. This is DESIGN, not yet mechanized -- chartered as zero-employee/sow/priority-nwa for a stream to build against zeo --kosten's already-real (if presently broken for this session's own auth) count_tokens instrument"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-08-17: continue in a constant loop improving zero-employee with a focus on German controlling methodology; specifically requested a token-denominated mechanism for Master to prioritize streams, using Anthropic's token-counting endpoint rather than currency"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
folds_into: projects/zero-employee/sow/priority-nwa/PRIORITY-NWA-SOW-1-charter-nutzwertanalyse-stream-ranking.md, src/zero_employee/cost.py, claude-md/CLAUDE.md
binds: [zero-employee, master, all-streams]
binds-class: role
conformance: "zeo --priority (or equivalent verb) exists, ranks every OPEN/PAUSED/BLOCKED stream by Nutzwert score, and a Master session's next ruling-round cites the ranking as its stated reason for which stream it picked, per RULING-202 s4's done_when discipline applied to the ranking's own inputs"
cosign: "org-scope; changes how every future Master session decides what to work on next, which is a governance-load-bearing act even though it does not touch the commit gate. Three things for the cosigning seat: (1) the four Nutzwertanalyse criteria and their weights (s2) are a first cut, not validated against real prioritization outcomes yet -- Sparring should sanity-check the weighting logic itself, not just approve the concept; (2) s4 finds a real, live defect in the ALREADY-EXISTING count_tokens wiring (this exact session has no working credential path to it) and proposes a narrow fix -- that fix is in scope for THIS ruling's charter, not a separate one, since a priority mechanism built on a silently-broken cost instrument would rank on stale local-proxy numbers without saying so; (3) whether Nutzwertanalyse is the right method versus alternatives (WSJF/RICE, both already used elsewhere in this corpus -- RULING-278 chose RICE for a different problem) is addressed in s2 but deserves a second look."
genre: ruling
---

# RULING-279 — Nutzwertanalyse: ranking streams by token-denominated utility, not currency

## 0 — the gap, and why it is a gap Kostenrechnung alone cannot close

`RULING-202` gave this org real controlling instruments: Soll/Ist-Vergleich (target vs
actual), Abweichungsanalyse (variance with reason codes), Restaufwand over
Fertigstellungsgrad (remaining work, not percent-done), Wesentlichkeit (materiality
floor), and Kostenrechnung (a real cost function — tax/waste/investment, in tokens,
never a target to minimize). All of it **measures**. None of it **ranks**.

Checked before ruling (`grep -n "def kosten\|def.*priorit" src/zero_employee/core.py`):
`zeo --kosten` computes a token/USD figure for a repo or a stream. Nothing in the
tool, and nothing in doctrine, takes the fleet's set of open streams and says
**which one a Master should spend the next session's tokens on.** `zeo --triage`
sorts by *age* (oldest-first, per BOOT-MASTER §10) — a real signal, but a single
one, and age alone cannot distinguish "old and blocking six other streams" from
"old and nobody is waiting on it."

**The operator's ask, read precisely**: use tokens (not currency) as *both* the
unit of effort *and* the basis for prioritization, via Anthropic's real
token-counting endpoint. That is two asks in one — a measurement-accuracy fix
(s4) and a ranking mechanism (s2) — and this ruling addresses both, because a
priority ranking built on top of a silently-wrong cost estimate would rank
confidently on bad numbers, which is worse than not ranking at all.

## 1 — WHY GERMAN CONTROLLING, SPECIFICALLY, FOR THIS PROBLEM

RULING-202 already established this org's fluency with the vocabulary (Soll/Ist,
Abweichungsanalyse, Restaufwand, Wesentlichkeit) — this ruling is not introducing
the discipline, it is extending it to the one function German controlling has
that RULING-202 didn't yet borrow: **Nutzwertanalyse** (utility value analysis),
the standard method for ranking competing options against multiple weighted
criteria when no single number (cost, or age, or size alone) captures the
decision. It exists precisely for "which of these several real, different,
partially-incommensurable things should we do first" — which is exactly Master's
recurring problem across every triage.

**Why not RICE** (which `RULING-278` used for a *different* ranking problem —
cold-start survey findings)? Checked deliberately, not assumed: RICE fits
`RULING-278`'s problem because every input (Reach, Impact, Confidence, Effort)
was cheaply derivable from a bounded, one-time Ist-Aufnahme checklist with no
ongoing recomputation. Stream prioritization is a **recurring, live** ranking
over a **changing** set of streams, re-run every session — Nutzwertanalyse's own
convention (an explicit weighted-criteria table, re-scored each round) fits a
recurring decision better than a one-shot scoring formula, and it is the more
natural fit to what this org already tracks per-stream (age, restaufwand,
blocking relationships) without inventing new fields. Both are legitimate;
this is not "RICE was wrong," it is "different shape of ranking problem, different
tool from the same toolbox." Named here so a future reader does not read the two
rulings as contradicting each other.

## 2 — RULED: THE NUTZWERTANALYSE, FOUR CRITERIA, SCORED IN TOKENS

**RULED: every OPEN, PAUSED, or BLOCKED stream is scored on four criteria, each
weighted, summed to a single Nutzwert (utility value), highest score = highest
priority for the next session's tokens.** Concrete first-cut weights (revisable,
per the cosign note — these are a starting proposal, not calibrated):

| Criterion | German term | Weight | What it measures | Where the number comes from |
|---|---|---|---|---|
| Urgency | **Dringlichkeit** | 0.30 | Age of the oldest unresolved open question/blocker on the stream, in days | `zeo --triage`'s own `asked <date>` field — already computed, not new |
| Impact | **Wesentlichkeit-gewichtetes Impact** | 0.30 | What unblocks if this stream is funded — RULING-202 §5's materiality floor applied HERE: a stream whose completion is below the materiality threshold (cosmetic, no downstream dependents) scores near zero regardless of age | New: count of OTHER streams/rulings that cite this stream's `resolved_by`/`requested_by` as a dependency, plus a binary "touches a live production/EP-01-class path" flag from the stream's own `issue_first:` field |
| Cost | **Restaufwand** | 0.25 (inverted — lower cost raises score) | Remaining work in TOKENS, not percent-complete, per RULING-202 §3's own standing rule | The stream's own `restaufwand:` field, converted to a token estimate via `zeo --kosten <stream>` (s4 fixes the instrument this depends on) |
| Risk | **Risiko** | 0.15 | Probability the delay itself compounds — a stream blocking N other streams' `RULING-REQUESTED` status scores higher than an equally-old isolated one, because every session it stays unranked, the blocked set grows | New: count of streams currently `RULING-REQUESTED` whose `requested_by` traces back to this stream, or whose own charter names this stream as a prerequisite |

**Every input is either already computed by an existing `zeo` verb (Dringlichkeit,
half of Restaufwand) or a straightforward corpus-wide count** (Impact, Risiko,
the other half of Restaufwand) — this table was built to avoid inventing new
per-stream bookkeeping the way `RULING-278`'s RICE table was built to reuse
Ist-Aufnahme's outputs.

**Scored in TOKENS throughout, never currency**, per the operator's explicit
instruction — this is the direct answer to "we wanted tokens as our unit of
effort." Restaufwand is token-denominated at the source (`RULING-202 §3`
already does this). Dringlichkeit, Impact, and Risiko are unitless multipliers
on that token cost, not separate currency figures — the Nutzwert formula is:

```
Nutzwert = (0.30 x Dringlichkeit_norm + 0.30 x Impact_norm + 0.15 x Risiko_norm)
           / Restaufwand_tokens
```

Dringlichkeit/Impact/Risiko are each normalized 0–1 across the current ranking
round (min-max over the live stream set, recomputed every run — this is why it
is a Nutzwertanalyse and not a fixed formula: the scores are relative to what
else is competing for tokens THIS round, not to an absolute scale). Restaufwand
sits in the denominator directly — the German controlling convention of scoring
a "nutzen pro kosten" (utility per cost) ratio, not utility minus cost, because
the two are not on comparable scales here and division avoids inventing an
exchange rate between them.

## 3 — RULED: OPPORTUNITÄTSKOSTEN IS STATED, NOT IMPLIED

**The ranking's output names what it is NOT funding, explicitly, every time.**
A session has a finite token budget (this org's own — RULING-202 §6's own
"NO TOKEN TARGET IS EVER SET ON A STREAM" still holds; the finiteness is the
SESSION's, not an individual stream's quota). Picking stream A is a real,
zero-sum decision not to pick stream B, C, D this round — German controlling's
own Opportunitätskosten concept, and CLAUDE.md's own doctrine already gestures
at this without naming it (§7's "an open question fences one direction; it
does not halt a stream" — work is not sequential, but MASTER'S ATTENTION is,
and attention spent ruling on stream A is attention not spent on stream B).

**Mechanically**: every ranking run's output names the top-N funded streams
AND the next-M streams that scored close but were not picked, with their
Nutzwert delta — so a Master (or the operator) can see what was traded off,
not just what was chosen. A ranking that only shows the winner hides the
decision's real cost.

## 4 — RULED: THE count_tokens INSTRUMENT NEEDS A REAL FIX, MEASURED THIS SESSION

**Before scoring anything against a token-denominated Restaufwand, the
instrument computing that number must actually work.** Checked directly, this
session:

    $ echo "ANTHROPIC_API_KEY is set: ${ANTHROPIC_API_KEY:+yes}"
    ANTHROPIC_API_KEY is set:        <- empty, unset
    $ which ant
    ant not found

`cost.py:207 anthropic_count_tokens` reads `api_key or
os.environ.get("ANTHROPIC_API_KEY")` and raises `RuntimeError` if both are
empty (`cost.py:215-217`). **This session — a live Master session, currently
running, genuinely authenticated (this response exists) — has NO working path
to `--count-via anthropic`,** because Claude Code's own session credential is
not exposed as `ANTHROPIC_API_KEY` in the shell environment, and the `ant` CLI
(which resolves the same credential chain the SDK does) is not installed here.

**This is not a hypothetical edge case — it is the default state of a Claude
Code session**, which is by far this tool's most common execution context.
`--count-via anthropic` and the calibration path (`calibrate_ratio`,
`cost.py:248`) are effectively **dead code in the environment they are most
likely to run in.**

**RULED: this is in scope for the SAME charter as the priority mechanism**,
not deferred to a separate ticket, because a Nutzwertanalyse whose Restaufwand
input silently falls back to the chars/3.6 proxy (`cost.py:30`, `CHARS_PER_TOKEN
= 3.6`) — with NO error, just a quieter, less accurate number — would rank
streams against numbers the operator was told were being replaced by a real
measurement. Concretely chartered (s5 below): make the failure loud and
actionable rather than silently degrading, and give the calibration path a
real fallback credential source.

## 5 — WHAT THIS RULING DOES NOT DECIDE

- **The exact weights (0.30/0.30/0.25/0.15) are a first cut**, explicitly
  flagged for cosign scrutiny (frontmatter). They should be revisited once a
  few real ranking rounds exist to check against — did the top-ranked stream
  actually turn out to be the right call, in retrospect (a Soll/Ist-Vergleich
  applied to the ranking mechanism's own predictions, one meta-level up, is a
  natural future ruling, not decided here).
- **Whether Nutzwert should also feed `--triage`'s default sort order**
  (currently oldest-first) or stay a separate `--priority` verb a Master
  consults deliberately is not decided. Leaning separate verb, so triage stays
  the fast unopinionated read and priority is the considered one — but this is
  a UX call for the implementing stream, not ruled here.
- **How to handle a stream with NO restaufwand-in-tokens estimate available**
  (the count_tokens fix in s4 fails, no credential anywhere) is not decided —
  named as an open implementation question in the charter (s6), likely a
  fall-back-to-local-proxy-with-a-visible-flag, matching this org's existing
  ESTIMATE-labeling discipline (`cost.py`'s own `tokenizer_label`), not a
  silent one.
- **A full ANTHROPIC_API_KEY credential-resolution rewrite matching the `ant`
  CLI's precedence chain** (API key → auth token → profile → WIF → default
  profile) is NOT chartered here. The narrow fix (s4/s6) is: fail LOUDLY with
  an actionable message naming what's missing, and accept a credential via an
  explicit flag/env-var the caller controls — not silently degrade. A full
  multi-source credential resolver is real future work, not this charter.

## 6 — reception, and the next act

**Chartered: `PRIORITY-NWA-SOW-1`**, in `zero-employee`, citing this ruling.
Builds: (a) the Nutzwertanalyse scorer as a new `zeo` verb, consuming existing
`--triage`/`--kosten` data plus the two new corpus-wide counts (Impact, Risiko);
(b) the count_tokens loud-failure-and-explicit-credential fix from s4, as a
prerequisite the scorer depends on for its Restaufwand input; (c) the
opportunity-cost display (s3) as part of the ranking's own output, not a
follow-up. Sequenced: fix the instrument (s4) before or alongside building the
scorer that depends on it — building the ranking first against a broken cost
input would mean re-deriving every early ranking once the fix lands.

— Master (AGENT, RULING-206), 2026-08-17
