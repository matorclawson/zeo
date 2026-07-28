---
ruling: "009"
title: "Shared motion machinery - the interim is COPY-WITH-PROVENANCE under a drift gate, gated on the target repo's visibility; the engine-code question is NOT this seat's to rule and routes to the DuckTyper Master with a lean; weakening the boundary gate for deploy convenience is REJECTED; and the operator's re-scoping of motion-elements is recorded"
authority: master
scope: program:profrod-site
status: ACTIVE
supersedes:
requested_by: projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-4-shared-motion-code-and-vercel.md
created: 2026-07-29
updated: 2026-07-29
landing_commit: self
binds: [motion-elements, build, master]
genre: ruling
---
# RULING-009 - how shared machinery reaches profrod.ai, and who decides what

[BYTES-READ: `MOTION-ELEMENTS-SOW-4` to EOF as relayed, including its seven ledger claims and its
six-option table; `profrodai/RULING-004 §5/§7`; `authoring/stream-instruments-SKILL.md` to EOF.
NOT READ and expressly not characterised: the site Makefile's literal `ENGINE_PKGS` value,
`packages/dynamics/package.json`'s dependencies block, `sovereignagents/RULING-090` and
`RULING-053` in their own bytes - all cited here only as the SOW reports them or as inherited
through `roles/BOOT-PROFROD-MASTER.md §11`.]

## 0 - WHAT THIS RULES, AND THE LINE IT WILL NOT CROSS

`SOW-4 §2` asks whether a brand-neutral maths package is "engine code" under
`sovereignagents/RULING-090` and `RULING-053 §2`. **That question is not this seat's to answer,
and answering it would be the exact overreach `profrodai/RULING-003 §3` forbids**: the package
lives in another org's repo, under another Master's lane, governed by rulings this corpus cites
QUALIFIED because it does not own them.

What this seat CAN rule is what binds its own streams: **how they proceed while that question is
open.** That is §2 below, and it needs no cross-org permission.

## 1 - THE ENGINE-CODE QUESTION: ROUTED, WITH A LEAN, NOT RULED

**Routes to the DuckTyper Master by the operator's relay**, citing `SOW-4 §1-§2` and its ledger
claims 3-5.

**This seat's LEAN, offered as a lean and binding on nobody:** `RULING-053 §2`'s rule - the engine
imports no brand, brands import the engine - describes a DIRECTION of coupling. A package with no
`@sa/*` dependency, no React and no Remotion is not on either side of that arrow; it is substrate
the engine happens to sit beside. **But a lean is not a finding**, this seat has not read
`RULING-090` or `RULING-053` in their own bytes, and the DuckTyper Master may hold context that
makes the enclosing repo the relevant boundary rather than the package's dependency list.

**Nothing in this corpus proceeds on that lean.** §2 is deliberately constructed to be correct
whichever way the question resolves.

## 2 - THE INTERIM, RULED: COPY WITH PROVENANCE, UNDER A DRIFT GATE (SOW-4's option D)

**Shared machinery arrives in `profrod-site` as a COPY carrying a provenance header and a gate
that fails when the copy drifts.** Concretely, per copied unit:

    // PROVES: <the exact capability this file supplies>
    // SOURCE: ducktyper@<sha>:<path>
    // proven-at: ducktyper@<sha>

plus a `make check-vendor` target that re-reads the source at the recorded SHA and **fails the
build when the copy and its origin have diverged.** Rot becomes a red gate rather than a
discovery.

**The stream is right that this needs no new doctrine, and half-right about which doctrine.**
`authoring/stream-instruments-SKILL.md` rules that proven instruments live at ONE home, are
**copied never rebuilt**, carry a three-line provenance header including `proven-at: <repo>@<sha>`,
and are re-proven when the source moves. **That skill governs PROOF-INSTRUMENTS, not shipped
product code** - it says so in its own description. §2 adopts its SHAPE BY ANALOGY, and this
sentence exists so a later reader does not cite the skill as though it already covered this case.
It did not; this ruling extends it.

### 2a - A GATE ON THE GATE: verify the target repo's visibility FIRST

**`@sa/dynamics` is `private: true`** (SOW-4 ledger claim 3). Copying its source into
`profrod-site` **publishes another org's private code if `profrod-site` is public.** The
stream-instruments skill's load-bearing clause - *instruments NEVER land in a public work repo* -
arrives here from the direction nobody was watching: not our secrets leaking out, but a sibling
org's source leaking through us.

**BINDING, before any copy lands:** confirm `profrod-site`'s visibility on the remote
(`gh repo view profrodai/profrod-site --json visibility`, or the operator's own check). If it is
public, **option D is BLOCKED** and the question routes to the DuckTyper Master as a licensing and
disclosure matter, not a build one. **Unread is UNKNOWN**: this seat has not checked, and neither
had the SOW.

## 3 - OPTION F IS REJECTED

Switching to `vercel build && vercel deploy --prebuilt` so the build runs where the monorepo
exists **is not adopted.** The stream's reasoning is correct and is ratified: the remote build is
not the problem, it is what keeps the boundary honest. `check-boundary`'s second assertion - the
`../../` path-escape grep the SOW found and had not previously read - fails a workspace link
mechanically, independent of any ruling. **Do not weaken a gate in order to import something a
ruling may forbid anyway.** A gate defeated for convenience is a gate that was never load-bearing.

**Option B is likewise not available from this side:** the SOW measures `@sa/dynamics`'s name as
present in `ENGINE_PKGS`, so publishing it under that name fails assertion 1. That is a fact about
our gate, not a judgement about their package.

**Option C remains the preferred DESTINATION** if §1 resolves toward "not engine" - a new
brand-neutral published package consumed by the engine and every brand site. It is not ruled here
because it depends on a ruling this seat does not own.

## 4 - THE SCOPE RE-SCOPING, RECORDED (SOW-4 §3)

`profrodai/RULING-004 §5` fence 1 states that a local primitives module in the site repo is not
this stream's job - *"that stream produces a GAP MAP and nothing else."* **The operator directed
otherwise on 2026-07-28** (*"your task is to create the motion elements"*), and the stream
complied and shipped four `ChalkDustPuff` revisions.

**The operator's direction governs and is not re-litigated.** But fence 1 is now FALSE ON DISK,
and a future Claude reading it against those commits would correctly conclude a fence was
breached. **`RULING-004` takes Amendment A1 recording the change with a `valid_to`**, filed in the
same commit as this ruling.

**The stream filing this rather than proceeding quietly is the behaviour to copy**, and it is
`RULING-008 §0`'s own principle applied by a stream to itself: name the act, do not tidy it away.

**What fence 1 still does:** it separates SITE work from ENGINE work. Element creation in
`src/brand-local/` remains site work needing no ratchet; **element creation in the ducktyper
monorepo remains outside this stream's authority entirely**, and no operator instruction about
Prof Rod's elements has changed that. The `motion-elements` stream now does BOTH assessment and
site-local implementation; it still does not touch the engine.

## 5 - THE COMPOSITION LAYER (SOW-4 §4)

The primitives-then-compositions pattern the recon found is **adopted for `profrod-site`**: pure
components taking props and holding no arrangement opinion, and a composition layer arranging them
per surface. `ChalkDustPuff` is a primitive; **Prof Rod has no composition layer**, and the SOW is
right that this is the gap between "an element exists" and "a page uses it."

Adopting a structural pattern is not importing code and raises none of §1's question.

## 6 - WHAT THIS DOES NOT DECIDE

- **Whether `@sa/dynamics` is engine code** (§1) - routed, not ruled.
- **Whether `profrod-site` is public** (§2a) - unread, and it gates §2.
- **The `ENGINE_PKGS` literal** - `SOW-4 §6` names it unread; options B and C turn on it.
- **The v5 analytic-continuum approach** (`SOW-4 §5`) - a technical choice inside a now-unfenced
  scope; it needs no ruling and the operator's eyes remain the verdict on every frame.
- **Whether the element work should continue at all versus the build stream's step 4** - a
  sequencing question for the operator, not a rule.

## 7 - RECEPTION

`motion-elements`: cite `profrodai/RULING-009` in your next rev - the citation is the receipt.
**Before any copy: §2a.** Your §2 lean is recorded as a lean and routed; do not build on it.
The operator: §1 and §2a both need your relay - the first to the DuckTyper Master, the second is
one command. `build`: §5's composition layer is shared ground; coordinate rather than duplicate.

- PROFROD Master, 2026-07-29
