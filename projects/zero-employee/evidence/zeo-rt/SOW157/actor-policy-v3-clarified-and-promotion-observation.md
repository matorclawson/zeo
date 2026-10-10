# Actor permissions policy: proposal v3 (operator rulings folded in)

**Created:** 2026-10-10 · **Status:** RULED IN PRINCIPLE by the operator. zeo-ledger drafts the ruling text · **Supersedes:** `…-proposal-v2.md`, whose §1 to §5 stand except where this file changes them · **Author:** the Architect

## 1. The operator's rulings, verbatim, 2026-10-10

1. **Forks:** "yes, we had said that there is a golden repo that only matorclawson owns and can merge there, every other seat has its own fork, does its own thing there and when ready, opens a pr of the fork that you the architect review and then we have the merger merging it."
2. **The merger:** "we might want that the merger is a zeocore app, we don't want that the same app (zeoconnect) handles both tokens for push, etc, but ideally, we dogfood our stack and don't build a merge that is completely dettached from the rest".
3. **Deploys and exceptions:** "these are legacy, but we are a single institution with unified rules and best practices, we must unify everything and re-use components, best practices, tools, etc".
4. **Codex seats:** "Yes, same policy". The same rules are projected into Codex config.

## 2. What follows

- **Forks (1):**
  - Each seat works on its own fork and opens fork-to-gold PRs.
  - The Architect reviews, and the merger is the only identity that merges into gold.
  - RULING-467's "only the Architect's batches" sentence is amended.
  - Seats pushing branches straight to gold is a **transition** until the forks exist.
  - **To confirm:** the operator says gold is something "only matorclawson owns and can merge there". In the current design, `matorclawson` owns the forks, gold sits under rodriveracom and zeroemployeeorg, and the merger App merges. The intent is clear: one merge identity for gold, every seat on a fork. Which account owns what is to be settled in the ruling text.
- **The merger (2):**
  - zeomerger is built **on the zeocore stack** as a zeocore app. It reuses zeocore's GitHub client: zeocore PR 97 sends effects once and pins a merge to the full sha.
  - Its key custody stays separate from ZEOconnect, per decision 2.
  - zeo-ledger's local Go core (39ca521) carries its decision logic and tests into that app; ownership is to be agreed between zeo-ledger and zeocore.
- **Unify, don't except (3):**
  - v2 §4's per-seat exceptions are **legacy** and are not the policy:
    - profrod's Hetzner chain;
    - zbs's studio deploy;
    - rasa's in-memory `.env` keys;
    - zeoapp's build venue.
  - The policy defines **one deploy mechanism, one release path, one credential path (ZEOconnect) and one toolset** for every seat, reusing existing components.
  - Each legacy path keeps running only as a named, expiring transition until it is replaced, so nothing in flight breaks.
  - Who builds the unified deploy and release component is the next design question (zeo-rt with zeocore).
- **Codex (4):**
  - The projection covers Codex config: no seat runs with `danger-full-access` and approval `never`.
  - A runtime that cannot enforce the policy holds.

## 3. Next acts

1. zeo-ledger drafts the ruling. It amends RULING-467's PR-source sentence and R-36l for tags on gold, depends on amendment 3 r12, and sets the limits from v2 §5.
2. zeo-rt and the Architect build the `actors.yaml` schema and the projections (Claude, Codex, ZEOconnect, GitHub rulesets), as a dry run first.
3. zeocore and zeo-ledger agree how zeomerger becomes a zeocore app.
4. zeo-rt and zeocore propose the unified deploy and release component that replaces the legacy paths.

## Clarification, 2026-10-10 (the Architect): when the hold applies
"A runtime that cannot enforce the policy holds" applies only from the APPLY step: once projections are rendered, reviewed and applied with the operator's authorisation (§3, act 2). It does not apply to a policy ruled in principle, whose ruling text is not even drafted yet. Until a seat's projection is applied, every seat keeps working under its current instructions and the named transitions. No seat holds work because of this policy today. The hold is for a seat whose applied projection cannot be enforced, and it never stops the fleet in the meantime.

## Operator decision on release promotion, 2026-10-10 (ZEOCORE-SOW-14, org PR 813)
Asked: who promotes releases? The operator chose "You, per target". For each target (PyPI, the website, the studio, the App and so on) the operator sets a standing promotion rule ONCE in ZEOconnect's web page, recorded like a budget record. A release that has passed review, CI and signing is then promoted automatically under that rule. The operator approves once per target, not per release. Neither the authoring seat nor any builder promotes.
