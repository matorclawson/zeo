# DOCS-SORT/RECONCILE · SOW-06 · SCOPE ESCALATION: audit → standing harness · Rev1
**Created:** 2026-07-10 · **Last-updated:** 2026-07-10 · **Status:** BLOCKED-AWAITING-MASTER-RULING (scope + schema ownership) (§13)

## WHY THIS ESCALATION (the census falsified the charter's core assumption)
RECONCILE charter assumes: audit completion claims, one-time findings ledger. The census (269 SOW files @ sows 5e052f0) shows the corpus is not auditable as-is, for reasons the charter didn't anticipate. Surfacing before spending checks, because a ranked findings ledger built now would launder a miscalibrated instrument — the exact sin the charter names.

## WHAT THE CENSUS PROVED (evidence, not opinion)
1. NON-MONOTONIC CHAINS. "Latest rev = current claim" is FALSE (operator: rev-N can drop what rev-(N-1) held; little Claudes are inconsistent). speechbubble=58 revs, llmals=36, master=29, worldprops=24, hud=16. Auditing only chain-heads LOSES ideas/proposals/nuance stranded in mid-chain revs. Distilling a chain requires per-rev "what's unique here" extraction, not tail -1.
2. NO CANONICAL FORMAT. Of 269: only 4 state a parseable DoD heading; status is ad-hoc (🟢/🟡/🟠 lights, "ACTIVE & AUDITED", "COMPLETE", prose, or absent); §13 timestamps uneven; doctrine compliance unenforced. There is no schema to lint against because none was ever defined.
3. BLAST-RADIUS NOT GREPPABLE. Master doc (Rev-39) references work in PROSE, not by SOW-id/phase-token. Automated citation scoring = noise (grep returned "27 brand, 8 spawn, 7 sparring, 2 dgment" — English, not citations). Machine-ranking priority off the master doc is unsound; the dependency graph lives in the operator's/Master's head.

## THE REFRAME (operator-confirmed): four artifacts, not one ledger
- A — CANONICAL SOW SCHEMA (doctrine; belongs in CLAUDE.md): required status + kanban, §13 timestamp, DoD/acceptance, lifecycle markers, doctrine fields. The thing B lints against. **Master owns this** — it encodes the project-management doctrine learned running little Claudes this epoch (status lights, ESCALATION/RULED/HANDOVER lifecycle, issue-first, per-file kanban).
- B — LINTER (deterministic, scriptable): does a SOW conform to A? Validates FORM. The gaps the census found (no status/timestamp/DoD) become B's rule set.
- C — CLAIM-VERIFIER / HANDOVER PROCESS (productizes RECONCILE's principle): when a little Claude declares DONE, a repeatable process spawns a verifier Claude to check the SOW's claims against repo bytes (falsifiable check per claim). This is the harness that would have caught SEAM.
- D — CHAIN-DISTILLER: across a rev chain, extract what is unique/live per rev so collapsing N revs to canonical current-state loses nothing. Solves the non-monotonicity problem.
RECONCILE-as-chartered = C, run once, by hand. Operator wants A+B+C+D as durable tooling. That is a charter expansion, not my call.

## PROPOSED APPROACH (de-risk before building; operator-endorsed)
1. SCHEMA IS HARVESTED, NOT INVENTED. Go through the corpus, extract how the BEST SOWs already encode status/kanban/lifecycle/DoD → propose A as descriptive-then-prescriptive. The corpus is data on how ~15 Claudes organize work under load; mine its best practice. (Gaps found = B's lint rules, and are themselves findings.)
2. PROVE THE DISTILLER (D) ON ONE CHAIN BY HAND FIRST. Take worldprops (24 revs, bytes already known from Phase 1). Produce the extended per-rev table: what is unique in each rev that no other rev states. If deterministically mechanizable → core of D + B's data model. If it needs per-rev judgment → learn THAT now, before scoping a tool on a false determinism assumption.
3. THEN scope A+B+C+D from what (1)+(2) teach, rather than by feel tonight.

## ASK OF MASTER (rule each)
1. Does RECONCILE EXPAND into the A+B+C+D harness charter, or stay a one-time audit with tooling as a separate follow-on charter?
2. Own/commission the CANONICAL SOW SCHEMA (A) — the keystone; propose it yourself or task me to harvest-and-propose for your ratification. What PM doctrine (kanban shape, status vocabulary, lifecycle states) must it encode?
3. Non-monotonicity (D): distill-and-preserve (extract every unique claim/idea across a chain into one canonical record) vs archive-and-flag (keep all revs, mark the live one)?
4. Approve the de-risk-first sequence (harvest schema + prove distiller on worldprops) before any tool is built.

## STATE (nothing audited, nothing built, no check spent)
Census done @ 5e052f0 (269 files, calibration bugs in the tool found+documented: wrong master-doc pick, substring-noise citation grep, over-strict DoD probe — NOT to be shipped as a ranking). No findings ledger produced — deliberately, pending this ruling. Phase-1 relocation stands (f24095db, leave/amend still open). Closeout hygiene still parked.

uid: DS-06-RECONCILE-SCOPE-ESCALATION-Rev1
