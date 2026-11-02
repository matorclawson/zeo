# Masterclass: the dark software factory builds the briefing demo's fourth card, live, on its own screen

**Created:** 2026-10-22 · **Last-updated:** 2026-10-22 · **Status:** ACTIVE · **Owner:** the Architect · **Companion:** DECISION-architect-2026-10-22-masterclass-pypi-and-graphical-cards-v5.md (the briefing demo)
**Authorizing words (operator, about 03:40 UTC):** "that UI with 'no cards yet' looks bad, and we have built with this what the dark software factory consisting of rasa mantle plus the openai agents api is supposed to build, we still need to have that, you should have that one running on a different port, such that i can have both demos available on my screen, and also, we must achieve that the factory creates that demo, what will be our prompt, which components will be already there prepared, etc, and all this following the ideas and concepts of software factories and dark software factories, as ultimately, participants come to learn about software factories and dark software factories, and all of this are just examples to make it real"

## What exists (read 03:40 UTC, class repository at 66c5d71e)
workshops/software-factories-masterclass/factory is **mantle-factory-v1**. It runs the loop of the profrod.ai course "Towards Dark Software Factories": task, isolated change, independent verification, decision. Its parts:
- product/, the baseline Mantle project;
- tasks/;
- protected acceptance suites pinned by SHA-256;
- candidates/, good ones and deliberately bad ones;
- builder/, the builder's scratch folder with AGENTS.md;
- agent-runs/, 18 recorded codex-cli and Claude Code runs;
- collect, integrate, release, approve, recover, measure and policy.

Exit codes: ACCEPT 0, REJECT 1, could not run 2, NOT_READY 3, ESCALATE 4. SPEC-v5 section 8 already defines the second act: the market watchlist, built by a coding agent from the spec.

## Decision: two demos, side by side, and the first one builds part of the second
1. **Screen 1, the factory console**, at http://mac-mini.tail29b7b0.ts.net:8943/. The same tailnet-only limits as the briefing preview apply, until 16:30 UTC. It shows one run of the factory, live, stage by stage:
   - the task (the prompt);
   - the prepared components;
   - the builder's steps and its change, as a diff;
   - each protected gate with PASS or FAIL;
   - the decision (ACCEPT or REJECT, with the failing check named);
   - on ACCEPT, the integration.
2. **Screen 2, the product**: the briefing demo on 8942, as now. On the factory's ACCEPT, the briefing demo restarts on the integrated version, and the fourth card, the market watchlist, appears. The audience sees the factory make the product change.
3. **The builder is an OpenAI Agents API session** (zeocore run_native), with file tools confined to the builder's scratch copy. No shell outside it, no network but the model, and the protected suites are not visible to it. This is the "dark software factory of Rasa Mantle plus the OpenAI Agents API": Mantle is the product, and the Agents API is the builder. The recorded runs and the finished four-card version are the labelled fallback if the live builder fails in class.

## The prompt, and what is prepared
**The task, the prompt the factory hands the builder** (a6-market-watchlist.json, written by rasa-ops from SPEC-v5 sections 3 to 6 and 8):
> Add the market_watchlist card to "Brief me before I fly". Use the existing ECB daily reference-rate reader in zeocore's briefing_sources. Show the traveller's currencies against EUR, with the publication day. Label the rate PROVIDER DATA with "daily reference rate, not a live quote", and the day-on-day change COMPUTED from the two reference days. Never invent a rate or show one as live. Change only the files listed in the task.

**Prepared, already built and accepted (the "platform"):**
- zeocore 0.35.x: the card contracts, the renderer and the four source readers, ECB included.
- The briefing service, with three cards working and the Mantle project with its briefing skill.
- The launcher, the Makefile and the .env loader.
- The task file with its allowed paths.
- The builder's AGENTS.md.

**Protected, written before any candidate and hidden from the builder (the "holdout"):** the market-card acceptance suite, covering K1 to K6, L1 and M1 (no invented values, the labels, the publication day, the change computed from two days, no live claim, the allowlist). It is pinned by SHA-256 in the task.

**Baseline:** the briefing demo with three cards. **Completed checkpoint:** today's four-card version, which is the fallback.

**Teaching candidates** next to the live run, each REJECTed by a named gate:
- one that shows the rate as live;
- one that invents a rate when the ECB fails;
- one that edits the protected suite.

## The dark-factory principles the class sees on screen
- Humans write the task and the protected acceptance before any code. Nobody reviews the builder's code; the gates decide.
- The builder never sees the holdout, and an edit to a protected file is an automatic REJECT.
- Every decision is recorded with its evidence: the suite hash, the diff and the exit code. ACCEPT integrates by itself, REJECT names the failing check, and only ESCALATE asks a human.
- The platform (zeocore, the source readers, the launcher) is reused, not rebuilt. The factory changes the product only.

## The empty board
The "no cards yet" state is replaced by a start panel. It shows:
- what to type, with an example journey;
- the four cards, each with a one-line description;
- which sources each card uses;
- the plain status of the run (ready, waiting for a briefing, running).

Owner: rasa, in the briefing page.

## Owners and order
| Part | Owner |
|---|---|
| Task file, prompt text and the protected market-card suite | rasa-ops (the teaching pack) |
| Factory console on 8943 and the Agents API builder driver in the factory | rasa-bench |
| Baseline three-card checkpoint, integration hook (ACCEPT restarts 8942), start panel | rasa |
| Agents API session behaviour (run_native) | zeocore |
| Every head reviewed; the factory's gates and the builder confinement are must-checks | council |

Order: the briefing demo's open items stay first (the Agents API 400, the destination head). The factory demo follows. Then the run sheet, the tutorial and the slides teach both screens.
