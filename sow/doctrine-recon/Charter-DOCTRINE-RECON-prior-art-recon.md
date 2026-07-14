# CHARTER — DOCTRINE-RECON: prior-art recon on Loopy Louie, the Narration Engine, and worldprops

**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** ACTIVE — charter issued, awaiting stream boot
**Issued by:** Master Claude (CTO) · **For:** DOCTRINE-RECON (fresh stream) · **Axis:** cross-cutting (reads all three axes of Directive 2)
**Store SOWs in:** `sow/doctrine-recon/` (this directory) · **Deliverable:** one FINDING SOW (`status: FINDING`, `lifecycle: RECON`)

---

## Why this stream exists (the failure it prevents)

Sparring's **Directive 2** and **Directive 2a** specify Loopy Louie (a three-loop iteration design), a Narration Engine (structure-selection from a library), and reference worldprops. But the SOW chains have **already** discussed all three — we envisioned them, forked on specifics, and got stuck in places.

If Directive 2's version and the SOW version diverge — same name, different design, or a fork we already ruled being re-opened — then building on the new version **silently discards prior decisions** (and prior *reasons*, which is worse: a future Claude re-derives a bug we already found and recorded).

The operator's concern, exactly: *"so that we are talking about the same things and not reinterpreting everything."* This stream surfaces the prior art so adjudication happens **against** it, not around it.

**This is recon-before-build applied to our own doctrine.** Before we let Directive 2's fresh framing become canonical, we read what the SOW chains already specified.

---

## DoD

A byte-grounded FINDING document that, for **each** of the three concepts, states:

- what the SOW chain already **DECIDED** (with citations),
- what it **PROPOSED** but didn't rule (with citations),
- where it got **STUCK** (open forks, abandoned approaches, recorded blockers — with citations),

…so a reader can tell prior canon from prior speculation, and so Directive 2 can be **checked against** it rather than silently overwriting it.

---

## The three concepts to trace (read the bytes, cite `SOW:section`)

### 1. Loopy Louie — the iteration loop
What did the SOW chains say it **IS**? Search the corpus for where it was specified: its shape, its stopping condition, what it iterates over (moments? IR? frames?), whether we ruled a round budget, whether we specified the dissent/persona mechanics, where we got stuck.

Directive 2 §8 now specifies **three nested loops** (script / staging / render), a **stopping condition** ("best possible" banned; halts on gates-green + no-veto + budget-reached-or-cosmetic-only), a **dissent ledger** (append-don't-revert for creative calls), and a **taste ratchet** (Rod's L5 spot-checks are ground truth; disagreement with green gates → a new countable check).

**Does the SOW chain's Louie match this, extend it, or contradict it?** Cite the prior specification; flag every AGREEMENT and every DIVERGENCE.

### 2. The Narration Engine — structure-selection
What did the SOWs specify? Directive 2 §6/§7 now frames it as an **orchestrator** selecting narrative structures from a **library** (five-beat, problem/solution, hero's-journey, definition-first, frustration cold-open, claim-context-verdict, learnings-list, monologue) **keyed to content type**, with a **Script Writer** specialization.

**Did the SOW chain already define the Narration Engine?** With what structures, what selection logic, what relationship to the five-question spine? Find where it was discussed, what was decided, what was left open.

### 3. worldprops — the real stream
worldprops is a real stream with a SOW chain (CLAUDE.md references "worldprops Rev R" as the self-correction exemplar; it is in the corpus). What is worldprops actually **about**? How does it relate to the asset manifest (Directive 2 §5 / 2a §0), the character-life system (the "moat"), the staging engine?

Directive 2 references it obliquely — **trace what the worldprops chain actually specified and where it landed**, so we know whether Directive 2's asset-manifest / staging framing aligns with or diverges from what worldprops already built or planned.

---

## Method (this is recon — the discipline is byte-grounding)

- **Search the SOW corpus by content, not memory.** Use conversation-search / SOW-chain reads to find where each concept appears. Start broad (the concept name), then read the **actual SOW sections** — never summarize from a filename or a memory of a discussion.
- **For every claim, cite `<SOW-file>:<section>` and classify it:**
  - **DECIDED** — a ruling, a Master/operator decision, a SHIPPED ledger claim.
  - **PROPOSED** — a lean, a design-memo, a fork raised but not ruled.
  - **STUCK** — a recorded blocker, an abandoned approach with a `valid_to`, an open `RULING-REQUESTED` never closed.
  The classification is the whole value — a reader must be able to tell "we ruled this" from "someone suggested this once."
- **Flag DIVERGENCES from Directive 2 explicitly.** Where the SOW prior art and Directive 2 disagree (different design under the same name, a re-opened fork, a contradicted decision), call it out as a `DIVERGENCE` with **both sides cited** — those are exactly what Sparring needs to adjudicate.
- **Flag CONVERGENCES too** — where Directive 2 independently arrived at what the SOWs already specified, that is confirmation (and it means we can build with confidence).
- **Note the STUCK points specifically** — where we got blocked before is where we'll get blocked again if we don't remember why. An abandoned approach with a recorded reason is more valuable than a clean slate.

---

## Scope fence (§7)

- **Read-only. You produce a FINDING, you build nothing, you rule nothing.** You don't resolve the divergences (that's Master + Sparring); you *surface* them. You don't re-decide any fork; you *report* what was decided and what's open.
- **Don't reinterpret — report.** If a SOW section is ambiguous, quote it and say it's ambiguous; don't resolve the ambiguity by guessing what we meant. The point is to *stop* reinterpretation, so your own document must not add a layer of it.
- **Circle of control:** if you find a SOW that's stale, mislabeled, or contradicts another, **flag it in the finding** — don't fix it.

---

## The deliverable

A FINDING SOW (`status: FINDING`, `lifecycle: RECON`) with a section per concept (Loopy Louie / Narration Engine / worldprops), each containing:

1. what the SOW chain **DECIDED** (cited),
2. what it **PROPOSED** (cited),
3. where it got **STUCK** (cited),
4. the **DIVERGENCES** + **CONVERGENCES** against Directive 2.

The ledger claim binds to your recon's own recording commit, with a `check:` that is the **citation set** — the falsifiable proof is that a reader can `grep` the cited SOW sections and find what you claim. **Self-lint before you file** (sow-lint is live; governance not exempt).

This document goes to **Master**, then to **Sparring** for adjudication — so write it for an audience that will *rule* on the divergences: every divergence needs both sides cited crisply enough to decide.

---

## Boot + first move

Boot first (§0/§1). You have no work worktree to provision — this is read-only recon in the sows repo. Confirm where the SOW corpus lives, content-address the chains for the three concepts, and **read before you write**. Your first real work is the search: find every SOW section touching Louie, the Narration Engine, and worldprops → read them → classify DECIDED / PROPOSED / STUCK → flag the DIVERGENCES and CONVERGENCES against Directive 2.

Recon-before-report: read the bytes, cite the bytes, classify, flag. Chart your SOW in `sow/doctrine-recon/`, search the corpus, produce the FINDING.

---

## Frontmatter template for your FINDING SOW (fill from disk, don't copy blindly)

```yaml
---
sow: doctrine-recon
rev: a
n: 1
schema_rev: 12
created: 2026-07-14
updated: 2026-07-14
supersedes: none
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: read-only-recon-no-branch
last_host: riverar
last_head_sow_repo: <verify at file-time from a clean cd>
last_head_work_repo: <same-as-sow_repo>
issue_first: true
ledger:
  - claim: "prior-art-documented — Loopy Louie / Narration Engine / worldprops as the SOW chains specified them (DECIDED vs PROPOSED vs STUCK), with divergences + convergences against Directive 2, each byte-cited"
    state: FINDING
    commit: <this recon's recording commit>
    check: "every claim carries a <SOW-file>:<section> citation a reader can grep to verify; the citation set IS the falsifiable proof (read-only provenance recon, no code)"
    gate: "none — read-only doctrine recon; the citations are the ground"
---
```

*— Master Claude (CTO), 2026-07-14. Read what we already know; document it byte-grounded; flag where the new directive agrees and diverges. We adjudicate Directive 2 against ground, not vibes.*
