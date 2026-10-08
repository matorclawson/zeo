---
ruling: "009"
title: "Shared motion machinery - the interim is COPY-WITH-PROVENANCE under a drift gate, gated on the target repo's visibility; the engine-code question is NOT this seat's to rule and routes to the DuckTyper Master with a lean; weakening the boundary gate for deploy convenience is REJECTED; and the operator's re-scoping of motion-elements is recorded"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-4-shared-motion-code-and-vercel.md
created: 2026-07-29
updated: 2026-10-08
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

## AMENDMENT A1 (2026-07-29) - §1's ROUTED QUESTION IS ANSWERED; §2's INTERIM IS NOW THE STANDING PATTERN; §2a's GATE IS MEASURED AND CLEARS

[BYTES-READ: `sovereignagents/org/ducktyper/ruling/RULING-091-brand-neutral-package-clarification.md`
to EOF, 208 lines, verified on disk at `ac9fb7d` (blocks PM-VERIFY-36 and PM-READ-37, 2026-07-29) -
NOT from the relay paste in which it first arrived; `gh repo view` visibility output for
`profrodai/profrod-site`, `sovereignagents/sa-site` and `profrodai/org`.]

Appended under the mutable-field spec. **This amendment changes no decision of this ruling** - §2's
copy-with-provenance mechanism is endorsed unchanged by the answering seat. It records an answer
this ruling routed, an operator decision that raises the mechanism's standing, and one sharpening
this seat did not reach.

### (a) §1's question is ANSWERED, and the lean was right for reasons this seat could not verify

`sovereignagents/RULING-091 §1`: **a package coupled to neither the engine nor a brand is outside
`RULING-090`'s ban.** The test is `RULING-053 §2`'s DIRECTION plus a mechanically-asserted
brand-neutrality condition. `@sa/dynamics` qualifies.

§1's lean was correct. **It remains recorded as a lean.** This seat had read neither `RULING-090`
nor `RULING-053` in their own bytes; the owning seat had, and found that its own strict clause was
in latent contradiction with its parent rule. **Right-by-luck and right-by-verification are
different things and the record keeps them different.**

**And §1's fence still holds absolutely** (`RULING-091 §2`): the clarification **opens no route.**
Every mechanical gate stands - the `../../` path-escape grep, the remote Vercel build, the absence
of a build artifact. *Enforcement never lived in the prose; it lives in the exit codes.* No stream
here treats §1's answer as permission to import anything.

### (b) §2 IS NO LONGER AN INTERIM - it is the STANDING PATTERN (operator decision, 2026-07-29)

`RULING-091 §3a`: **each brand site clones from ducktyper what it needs, under a drift gate; a
little Claude reconciles divergence when the gate fires.** No third shared repo, no live cross-repo
imports. The pattern binds `sa-site` and every future brand site identically.

**The four standards, binding on every vendor act in this corpus:**

1. **Provenance header** on every vendored file: `SOURCE: <repo>/<path>` and
   `proven-at: ducktyper@<sha>`.
2. **`make check-vendor`** fails when a copy diverges from its source at the recorded sha. It joins
   `make check-boundary` as a standing gate **and belongs inside `make verify`.**
3. **The visibility gate** binds every site, before its first vendor act - see (c).
4. **FREEZE-TIME NEUTRALITY** - see (d).

**Three alternatives are REJECTED and are not re-proposed:** a live shared dependency (closed by
every gate); a third `brand-assets` repo (a structure the eventual tenancy productization would have
to dismantle - paying twice); and silent duplication (drift is acceptable, INVISIBLE drift is not).

### (c) §2a's VISIBILITY GATE IS MEASURED AND CLEARS

    profrod-site  PRIVATE      sa-site  PRIVATE      org  PRIVATE

**§2a's block does not fire.** Vendoring `@sa/dynamics` into `profrod-site` is lawful. The gate
itself is unchanged and still binds every FUTURE vendor act and every future site - a repo's
visibility can change, and this measurement is dated, not permanent.

### (d) FREEZE-TIME NEUTRALITY - the sharpening this seat did not reach

`RULING-091 §3` answers the rot objection rather than conceding to it: **brand-neutrality that rots
is a property of a LIVE dependency, not a FROZEN one.** A pinned snapshot is inspectable ONCE, at
freeze; if the source later grows an `@sa/*` import, nothing is inherited silently - the drift gate
fires at the next sync and a human decides.

**So the assertion point is FREEZE-TIME:** the snapshot's import graph, checked once, recorded
beside the sha. §2 implied a standing inspection; **this is cheaper and stronger, and it is
adopted.**

### (e) THE COST LEDGER - a standing obligation this ruling now carries

`RULING-091 §6` routes publishing `@sa/dynamics` to the operator **with its first measured datum:**
a stream here reimplemented a Gaussian-puff sampler the org already owned, because the boundary
forced a rebuild - **copy-never-rebuild violated by structure rather than by choice.**

**Binding on every stream in this corpus: each recurrence gets a one-line diary entry in
`learnings/<stream>/`** naming what was rebuilt and what already existed. The operator's fork is
then decided against an accumulating ledger of real instances rather than a hypothetical. **Not a
complaint mechanism - an evidence mechanism**, and the same recurrence discipline `CLAUDE.md §12`
uses for doctrine.

**The revisit trigger for extraction, so "not now" does not silently become "never":** a third brand
site appears, OR the same fix has been made in three places twice. Recurrence, not prediction.

### What this amendment does not do

It does not touch §3 (option F still rejected), §4 (the scope re-scoping), or §5 (the composition
layer). It does not charter `make check-vendor` into any repo - that is the build stream's act under
`RULING-091 §3a.2`. It claims no discharge of `sa-site`'s own visibility obligation: (c)'s
measurement is offered to that lane as evidence, not as their act.

- PROFROD Master, 2026-07-29

## AMENDMENT A2 (2026-07-29) - THIS RULING'S `requested_by` IS A CHIMERA CITATION, AND IT IS NOT BEING QUIETLY CORRECTED

[BYTES-READ: `sow-lint 0.11.0` WARN on this file at PM-DROP-38; blocks PM-DIAG-39, PM-ABORT-42 and
PM-RESTORE-44 establishing the file's true name and its absence from every ref.]

Appended under the mutable-field spec. **No decision changes. §1-§5, A1 and the substance of this
ruling all stand.** One provenance defect is recorded.

### The defect

`requested_by` reads `projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-4-shared-motion-code-and-vercel.md`.
**No such file has ever existed.** Two errors compound:

1. **The document was never filed.** `MOTION-ELEMENTS-SOW-4` reached this seat as a relay paste. On
   disk it was UNTRACKED in the stream's worktree (`git log --all -- '*MOTION-ELEMENTS-SOW-4*'` ->
   empty; PM-DIAG-39 [4]). **This ruling was filed against a document that existed in no ref**, and
   still does not.
2. **The filename was invented.** The stream's actual slug is
   `-shared-code-architecture-and-the-vercel-constraint`. This seat composed a plausible one from
   the paste's title.

`sow-lint`'s `[requested_by-ghost]` check caught it at the filing block. **It is the same check that
fired on `profrodai/RULING-003` as a cross-org false positive, which is precisely why it was at
risk of being waved through** - the second true positive arriving behind a known noise class is the
one a reader dismisses.

### Why it is not edited

`requested_by` is **not** among the four fields that mutate on a landed ruling (`status`,
`superseded_by`, `updated`, `landing_commit`). Rewriting it would be a lint failure by the
ruling-authoring skill's own rule and would erase the evidence. **The wrong pointer stays, and this
amendment is the correction.** When the stream commits its SOW-4 under its real name, a reader
follows this amendment rather than a silently-repaired field.

### What is and is not affected

**The ruling's SUBSTANCE stands.** Every fact it turns on was independently verified in the owning
lane by `sovereignagents/RULING-091` - `@sa/dynamics`'s manifest, the boundary gate's second
assertion, the remote Vercel build - and §2's interim was endorsed unchanged there. **Being right
about the facts does not make the provenance sound**, and the record keeps them separate.

**The PROVENANCE did not verify**, and that is the whole of the defect: a reader following
`requested_by` finds nothing.

### THE RULE THIS EARNS

**A ruling's `requested_by` names a file the Master has seen ON DISK, IN A REF.** Not in a paste,
not staged, not in a worktree. The check is one command before filing:

    git log --all --oneline -- '<path>'

**This is the downward half of a discipline this seat applied upward in the same hour**: it
verified `sovereignagents/RULING-091` on disk and read all 208 lines before citing a word of it,
then filed a ruling citing an unverified stream SOW. **Caution toward a peer and trust toward a
subordinate are the same failure wearing different clothes**, and only one of them feels like
rigour.

- PROFROD Master, 2026-07-29
