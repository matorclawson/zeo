---
sow: gsd-adoption
project: org
rev: a
n: 1
schema_rev: 17
seat: RESEARCH
created: 2026-08-20
updated: 2026-08-20
supersedes: GSD-ADOPTION-CHARTER-01-explore-and-propose.md
status: RULING-REQUESTED
lifecycle: RECON
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: f5fb9f5833b1d74d840817b979a7de035ddafc99
last_head_work_repo: f5fb9f5833b1d74d840817b979a7de035ddafc99
done_when: "Master rules on the .zeo/ RULING-REQUESTED below (ADOPT / ADAPT / REJECT); this
  chain then files a CLOSEOUT or HELD-on-ruling citing the ruling number"
restaufwand: 1
ledger:
  - claim: gsd-core-phase1-recon-with-citations
    state: FINDING
    commit: self
    check: "none — recon citation re-grep against ~/code/rodriveracom/gsd-core@adb46cd, not a
      project verify gate; every claim below cites file:line or a grep run this session"
  - claim: zeo-proposal-adopt-adapt-reject-verdicts
    state: FINDING
    commit: self
    check: "none — a written design proposal, not a landed change; verdicts are stated per
      mechanism in S3 below with reasoning tied to this org's own doctrine"
---

# SOW-1 — GSD recon (Phase 1) and the `.zeo/` proposal (Phase 2)

> Filed against `GSD-ADOPTION-CHARTER-01-explore-and-propose.md`. Both phases fit one SOW: the
> Phase 2 evaluation leans directly on Phase 1's `.planning/` findings, and splitting them would
> duplicate the same citations across two files. This SOW ends `RULING-REQUESTED` per the
> charter's §4/§5 — Phase 2 concludes a version of `.zeo/` is worth building, and that is
> Master's call, not this stream's.

## Boot and orientation

`sow-lint --locate gsd-adoption` (this session): chain dir
`/Users/rodbot/code/zeroemployeeorg/org/projects/org/sow/gsd-adoption`, 1 file on disk (the
charter), next `n` = 1 — confirmed against the spawn message, no disagreement.
`sow-lint --inbox gsd-adoption`: 0 open questions, 0 answered-by-ruling; the BINDING RULINGS
section lists org-wide rulings this stream inherits without having asked, three of which are
load-bearing for this filing and are cited where used below: `RULING-076` (state-location — no
maintained state outside git), `RULING-221` (worktree-per-seat; ACKNOWLEDGED), `RULING-319`
(the ghost-binary incident the charter names as the cautionary shape, ACKNOWLEDGED this
session). `sow_repo` boot block confirmed clean tree at `f5fb9f5`, branch `main`, no worktree
provisioning needed — Phase 1 is read-only across two repos I do not own (`gsd-core`) or am not
yet authorized to write to (`org`, until this filing).

`~/code/rodriveracom/gsd-core` HEAD at read time: `adb46cdd85add7928977a5664793267efdfca83f`,
dated 2026-08-20, message `feat(#2734): surface STATE.md commit-age on the statusline (#3700)`.
All citations below are against this commit; GSD is a moving target and this pins what was read.
No file in `gsd-core` was written to — verified by never issuing a mutating command against that
tree this session.

---

## S2 — PHASE 1: what GSD actually is, on its own terms

### 2.1 — The real name of the in-repo store, and the correction this charter's own brief needed

The charter's brief (correctly, per its own §0/§2 framing) treats the operator's `.project/` as
an approximate description to verify, not ground truth. It is wrong as a literal path. GSD's
in-repo project-memory directory is **`.planning/`**, confirmed three independent ways:

- `docs/ARCHITECTURE.md:62` (the architecture diagram's own file-system box: `FILE SYSTEM
  (.planning/)`) and `:687-733` (the full tree listing, reproduced in §2.2 below).
- `docs/explanation/context-engineering.md`, "The role of `.planning/`" section: "Every
  meaningful output is written to `.planning/` as human-readable Markdown or JSON."
- `.gitignore:33` in `gsd-core` itself lists `.planning/` (GSD's own repo ignores its own
  dogfooded planning state — consistent with a tool that treats `.planning/` as
  project-local-by-default, see 2.3).

There is no `.project/` anywhere in `gsd-core` — confirmed by directory listing
(`/bin/ls -la ~/code/rodriveracom/gsd-core`) and by grep across `docs/`. This is exactly the
kind of drift the charter's §2 second bullet asked this stream to catch ("confirm the real name
... this charter is working from the operator's verbal description, not a verified path"). The
correction is now on record; the rest of this SOW and any future design uses `.planning/` as the
verified referent, never `.project/`.

### 2.2 — What `.planning/` structurally is (`docs/ARCHITECTURE.md:687-733`, reproduced faithfully)

```
.planning/
├── PROJECT.md              # Project vision, constraints, decisions, evolution rules
├── REQUIREMENTS.md         # Scoped requirements (v1/v2/out-of-scope)
├── ROADMAP.md              # Phase breakdown with status tracking
├── STATE.md                # Living memory: position, decisions, blockers, metrics
├── config.json             # Workflow configuration
├── MILESTONES.md           # Completed milestone archive
├── research/                # Domain research from /gsd-new-project
├── codebase/                # Brownfield mapping
├── onboarding/               # Brownfield onboarding summary
├── phases/
│   └── XX-phase-name/
│       ├── XX-CONTEXT.md       # User preferences (from discuss-phase)
│       ├── XX-RESEARCH.md      # Ecosystem research (from plan-phase)
│       ├── XX-YY-PLAN.md       # Execution plans
│       ├── XX-YY-SUMMARY.md    # Execution outcomes
│       ├── XX-VERIFICATION.md  # Post-execution verification
│       ├── XX-VALIDATION.md    # Nyquist test coverage mapping
│       ├── XX-UI-SPEC.md / XX-UI-REVIEW.md / XX-UAT.md
├── quick/                    # Quick task tracking
├── todos/{pending,completed}/
├── threads/                  # Persistent context threads
├── seeds/                    # Forward-looking ideas
├── debug/{*.md,resolved/,knowledge-base.md}
├── ui-reviews/                # gitignored
└── continue-here.md          # Context handoff (from pause-work)
```

This is a materially bigger surface than a simple "notes folder" — it is the *entire* durable
state of a GSD project: requirements, roadmap, per-phase specs, plans, execution summaries,
verification records, debug knowledge base, and session handoff notes. Nothing about it is
scoped to "public-safe institutional memory" specifically; it is *all* project memory,
undifferentiated.

### 2.3 — The public/confidential line: GSD does not draw one inside `.planning/` (load-bearing for Phase 2)

This is the single most important Phase 1 finding for the operator's actual proposal, so it gets
its own subsection with full citation trail.

GSD's only visibility control over `.planning/` is a **binary, all-or-nothing** init-time choice
called `commit_docs`, set during `/gsd-new-project`
(`gsd-core/gsd-core/workflows/new-project.md:630`, the `config-new-project` query call) and
applied at `:635-641`:

```
**If commit_docs = No:**
- Set `commit_docs: false` in config.json
- Add `.planning/` to `.gitignore` (create if needed)

**If commit_docs = Yes:**
- No additional gitignore entries needed
```

There is no third option and no sub-path splitting. Either the *entire* `.planning/` tree is
git-tracked (visible to anyone with repo access, including a public repo's public) or the
*entire* tree is gitignored (local-only, never shared even with teammates on the same repo
unless they copy files by hand). GSD's own `.out-of-scope/project-gitignore-for-third-party-agent-runtime.md`
(a wontfix decision record, dated 2026-08-08) confirms this is deliberate and narrow: "The only
project-`.gitignore` write GSD performs is a single `.planning/` line, and only when the operator
answers `commit_docs = No`... There is no template to extend." GSD explicitly declines to own
any finer-grained ignore policy inside `.planning/` — the multi-repo sub-repo path
(`new-project.md:675-678`) auto-forces `commit_docs: false` for the same reason (planning docs
"stay local," full stop, no partial commit).

**Conclusion, stated precisely because the charter asks for a precise answer to this exact
question:** GSD does **not** draw the public-repo-safe / confidential line the operator's `.zeo/`
proposal wants. It draws a **tracked / not-tracked** line, at the whole-directory granularity,
decided once at project init. A GSD user who wants "roadmap and phase history in the public repo,
but debug notes and business-sensitive requirements private" gets no support for that split from
GSD itself — they would have to hand-partition `.planning/` into two directories and reimplement
`commit_docs`-style gitignoring themselves. **This means the operator's proposal is not "adopt
GSD's public/private split" — GSD has no such split to adopt. It is a genuinely new design this
org would be doing itself**, informed by GSD's shape but not copying a GSD mechanism. That
reframes what "adopt vs. copy blindly" even means for `.zeo/`: there is nothing GSD-shaped to
blindly copy on this specific point. (See S3 for what *is* worth taking from `.planning/`'s
directory shape.)

### 2.4 — What problem GSD is actually solving, confirmed and sharpened from the charter's paraphrase

The charter's own reading (context rot, calibrated estimation, halt propagation, a heavily
governed STATE.md) is confirmed accurate, not just plausible-sounding:

- **Context rot** is GSD's stated first-cause. `docs/explanation/context-engineering.md`:
  "Context rot... is a fundamental property of how transformer attention works over long
  sequences... The naive response is to `/clear` and start over. But that loses continuity."
  GSD's answer is structural, not a mitigation: "most of the work in a coding session does not
  need to happen in the main context at all" — a thin orchestrator spawns fresh-200k-token
  subagents per task and never touches source files itself.
- **Spec-driven development + meta-prompting** as the companion disciplines (same doc): a
  `CONTEXT.md` captures Discuss-step decisions, `RESEARCH.md` records researcher findings,
  `PLAN.md` breaks work into dependency-ordered tasks with acceptance criteria — so a fresh
  executor agent "has a precise specification to work from, not a re-interpretation of a long
  conversation." Agent definitions in `gsd-core/workflows/` and `agents/` are themselves
  "carefully engineered prompts... hard-won knowledge about how to scope tasks, what to verify,
  and when to escalate."
- **Calibrated token estimation** — confirmed at `CONTEXT.md:16` (Phase Estimation Module): a
  `PLAN.md` `estimate: {tokens, tasks, confidence}` block is compared against a `SUMMARY.md`
  `actuals: {tokens, tasks, commits}` block; `computeCalibration` derives a correction factor
  (median-of-ratios, clamped `[0.5, 3.0]`, inert below 3 samples) and the over-budget flag is
  explicitly **advisory only** — "a warning plus a split recommendation, never a block." Notably
  the calibration signal is **exogenous by design** — measured actual/estimate ratio, never a
  model's self-rated confidence, because (their own citation) "this project measured self-rated
  confidence and found it weak" (`gsd-core/references/honest-verifier.md:25-29`).
- **Halt propagation over a plan dependency DAG** — confirmed at `CONTEXT.md:35-36` (Plan
  Dependency Graph Module): `computeHaltPropagation` runs one Kahn's-algorithm topological pass
  over each plan's `depends_on` graph and returns which downstream plans are transitively
  `blockedBy` a plan that reached a designed stop (`status: halted` in a SUMMARY frontmatter, as
  distinct from merely incomplete). This exists because two independent readers of the same
  dependency data diverged (issue #2830) — one parsed `depends_on` for wave-grouping only, the
  other never parsed it at all — so the fix consolidated the traversal into one shared engine
  callers resolve into, never re-derive.
- **STATE.md as a heavily governed lifecycle document, with its own transition algebra** —
  confirmed at `CONTEXT.md` "STATE.md Transition Module": eleven named intent-based transitions
  (`beginPhase`, `advancePlan`, `completePhase`, `plannedPhase`, `milestoneSwitch`,
  `milestoneComplete`, `patch`, `sync`, `prune`, `update`, `rebuild`), a **field-classification
  table** (`docs/adr/1769-state-md-transition-module.md:97-98`) giving every STATE.md field a
  `{source: body|disk|external|curated|free, preservation: derive|preserve-when-unchanged|
  preserve-always|clear}` row, and exactly two sanctioned direct-write exceptions under
  ADR-3408 §8.3. This machinery exists to fix a real, named bug cluster (14 scattered
  read-modify-write call sites re-deriving the same field-preservation logic, `#1743`/`#1695`/
  `#1264`/`#1255`/`#1257`/`#3242` — "Every fix is per-call-site and doesn't touch the other 13"
  before consolidation).

**Sharpened beyond the charter's paraphrase:** the charter frames this as "rigor for those who
want to watch/control the process" (§0.3) as the risk read. Having read the actual mechanisms,
the more accurate frame is narrower: GSD's rigor is aimed specifically at **protecting a single
long-running orchestrating session's context budget across a multi-agent pipeline it spawns and
owns end-to-end in one sitting** — estimation calibration, halt propagation, and the STATE.md
transition algebra are all in service of that one session not losing track of a plan DAG it
itself is executing. That is a narrower and more mechanical concern than "process-control for its
own sake," and it is also the concern this org's *relay* structure (§2.5 below) does not share in
the same shape, because no single Claude session in this org owns a multi-phase plan DAG
end-to-end — the SOW chain plays that role, across sessions, by design.

### 2.5 — Where GSD assumes a single active session / single human, in a way this org's structure does not share

- **The orchestrator model is single-session by construction.** `docs/explanation/
  multi-agent-orchestration.md:20-24`: "a thin orchestrator spawns short-lived specialised
  agents... The orchestrator never does heavy lifting itself; it loads context, spawns the right
  agent, collects the result, and updates shared state in `.planning/`." The orchestrator *is*
  one continuous session; subagents report back to it within that same session's lifetime. This
  org's structure has no equivalent single continuous owner — a stream's SOW chain spans many
  independent sessions (§9 of this corpus's own CLAUDE.md: "the chat history is not your memory
  — the SOW chain and the committed files are... If you crashed right now, a fresh Claude reading
  your chain must resume perfectly"). GSD's `continue-here.md` (`docs/ARCHITECTURE.md:733`,
  "Context handoff from pause-work") is a narrower, single-file analog of what this org does with
  an entire dated, append-only SOW chain plus `standdown_cause`/`next_three_acts` frontmatter
  (`authoring/sow-authoring-SKILL.md`).
- **Wave-based parallel execution assumes the orchestrator can spawn and await multiple
  executors live, in one turn.** `docs/explanation/multi-agent-orchestration.md:99-118`: "Each
  executor within a wave... produces atomic git commits on completion... After all executors in a
  wave finish, the orchestrator runs the pre-commit hook once for the wave as a whole. Executors
  commit with `--no-verify`... The hook therefore runs once per wave rather than once per
  commit." This is a live-fan-out-then-join pattern inside a single session's execution turn.
  This org's own worked example of what happens when a structural single-session/single-seat
  assumption silently stops holding is `RULING-221` ("the migration took the worktrees away and
  nobody decided to" — "the relay era gave every seat its own tree BY CONSTRUCTION... so one
  checkout and one index now serve six tmux sessions and five live seats"), cited per the
  charter's own pointer at §2 fourth bullet. GSD's wave-join model would need the same worktree-
  per-seat discipline this org already learned the hard way if it were ever asked to fan out
  executors as *separate relay seats* rather than in-session subagent calls — GSD does not appear
  to need this because its subagents are not separately addressable seats with their own SOW
  identity; they are ephemeral Task calls that report back and vanish.
- **`AskUserQuestion`-driven init is a live, synchronous human-in-the-loop pattern.** The
  `commit_docs` decision itself (§2.3) and the model-profile / PR-section onboarding
  (`gsd-core/gsd-core/workflows/new-project.md`, the `AskUserQuestion` blocks around
  the config-new-project call) assume one human, present, answering interactive prompts inline
  during setup. This org's operator is a single human too, but the doctrine (§8, "the three
  checkpoints") deliberately minimizes when a stream halts for the operator to exactly three
  perceptual/credential/ruling cases — GSD's onboarding flow is far more conversationally
  interactive by design, appropriate for a tool used interactively by "those who want to control
  the process" per the charter's own §0.3 framing, and a worse fit for this org's asynchronous,
  many-seats-many-sessions cadence.

### 2.6 — What GSD gets right that this corpus does not have, independent of `.zeo/`

Evaluated on their own merits, not pre-approved:

- **The verification-status gate — genuinely convergent with this org's own §6 doctrine, not
  a new idea to import, but confirmation this org's instinct is right.** `CONTEXT.md`
  "Verification Module": `readVerificationStatus` reads a `*-VERIFICATION.md` frontmatter
  `status` and fail-closes — only `{passed}` satisfies the canonical gate; `missing`/`unknown`/
  `gaps_found`/`human_needed`/`stale` all route away from "complete." "A ROADMAP checkbox
  carries no machine authority and is never consulted." This is the same shape as this corpus's
  own §14 keystone rule ("A `SHIPPED` claim... MUST prove behavior, not presence") and the SEAM
  failure it was built to prevent. **Verdict: this is a genuine independent convergence worth
  naming in a proposal, not a gap to fill — this org already has the equivalent mechanism.**
- **The "honest verifier" exogenous-abstention pattern is worth citing as convergent design,
  not adoption material either.** `gsd-core/references/honest-verifier.md:1-19`: a verifier
  routes to abstention on a pre-existing external tag (`backstop`), never on its own
  self-assessed confidence, because "a confidence gate cannot reach a blind spot the model does
  not feel." Measured: "confident-false-pass rate on the blind spot drops 100% → 17%." This is
  the same shape as this corpus's own §6 "Never silently pass a blind spot; abstain and say so
  (`human_needed: insufficient_spec` is a valid, honest outcome — a confident hallucinated PASS
  is not)" and §15's own closing convergence note. **Verdict: independently arrived at on both
  sides; nothing to port, worth citing as corroboration in future doctrine work.**
- **The estimate/actuals calibration loop is a genuinely portable idea this corpus does not yet
  have in mechanized form.** This org's `RULING-202` (`sow-authoring-SKILL.md` lines on
  `restaufwand:`/`done_when:`) already tracks remaining-work-as-trend, but nothing in this
  corpus compares a stream's *stated* token estimate against its *measured* actual the way GSD's
  `estimate-calibrate` CLI verb does (pairing every completed phase's PLAN `estimate` against its
  SUMMARY `actuals`, `gsd-core/bin/lib/phase-estimation.cjs`). This is a candidate worth a
  separate, narrowly-scoped charter — outside this SOW's authorization to design, noted here as a
  finding per the charter's own instruction to name candidates on their own merits.
- **The 30-agent narrowly-scoped roster vs. this org's ~3-role roster (`zeo-master`/
  `zeo-sparring`/`zeo-stream`) is not a like-for-like comparison, and porting the roster size
  would be a category error.** GSD's 34 agents (`agents/*.md`, confirmed by directory listing)
  are each a narrow *tool-call* inside one session's pipeline (researcher, planner, checker,
  executor, verifier, mapper, auditor — `docs/explanation/multi-agent-orchestration.md:65-76`),
  spun up and discarded within an orchestrator's lifetime. This org's roles are *standing seats*
  with SOW-chain identity across sessions, not disposable pipeline stages. **Verdict:
  REJECT porting agent-count or roster-shape directly** — the two systems solve different-shaped
  problems (in-session task decomposition vs. cross-session organizational structure) and a
  larger roster in this org's sense would mean more standing seats, not more disposable
  subagent prompts, which is a different design question this charter did not ask and this
  finding explicitly declines to answer.

---

## S3 — PHASE 2: the `.zeo/` proposal, evaluated and designed concretely

### 3.1 — The problem restated precisely, now informed by 2.3's finding

The operator's problem: a seat working inside a public work repo (`ducktyper`, `profrod-site`,
etc.) has no in-repo institutional memory — it must leave the repo, `cd` to `zeroemployeeorg/org`,
or rely on a spawn message citing paths, to find its own stream's history. The operator's fix:
`.zeo/`, in-repo, public-safe, parallel to `org/`'s confidential store.

Per 2.3, this is **not** "adopt GSD's public/private split" (no such split exists in GSD to
adopt) — it is a new design this org would build, using `.planning/`'s *directory-shape* ideas
(phases/, research/, threads/, continue-here.md-style handoff) as inspiration for what to put
inside `.zeo/`, but the visibility mechanism itself (what's safe to expose, and how the split
stays reconciled) is this org's own problem to solve, informed by RULING-076's existing doctrine
rather than by GSD's `commit_docs` binary.

### 3.2 — What exactly would live in `.zeo/` vs. stay in `org/`: a concrete split proposal

The operator's own test, verbatim from the charter: "not confidential," "ready to see the light
of day" → `.zeo/`; everything else → `org/`. Applying that test item-by-item against what this
corpus's own SOW chains actually contain (not GSD's `.planning/` contents, since the split is
this org's own):

**Proposed for `.zeo/<repo>/`  (public-safe, this-repo-scoped):**
- A stream's own SOW chain **for work landed in that specific repo** — the technical narrative
  of what shipped, why, with what verification. SOW prose in this corpus is already written to
  be read by "a fresh Claude, or Master, or the operator" (§5) — nothing in the SOW-authoring
  skill's worked examples (llmals Rev Z, ZEO-RELEASE-SOW-1) contains business-sensitive content;
  they are engineering narratives citing file:line, commits, and checks. This is the strongest
  candidate for the split and the one the operator's own framing most directly names.
- Per-repo `learnings/` (diary) entries — this corpus already scopes diaries per-project
  (`authoring/learnings-authoring-SKILL.md`, referenced at RULING-099's "project-scoped learnings
  path"), so a diary entry about *this specific repo's* code is already naturally this-repo-local
  and rarely secret.

**Proposed to STAY in `org/` exclusively, never duplicated into `.zeo/`:**
- **All RULINGS.** `RULING-076`'s own text is explicit that this org's state-location doctrine
  cares about having exactly one place a fact lives: "no MAINTAINED state outside git, every
  fact the fleet relies on is either a committed file or a computation over committed files."
  A ruling is inherently **cross-project** — it binds via `binds:`/`binds-class: all-streams`
  across repos this org's fleet touches, and the charter's own §3 second bullet already flags
  this: "the org-wide ruling/doctrine layer stay[s] exclusively in `org/` (cross-project, not
  this-repo-scoped, arguably doesn't belong duplicated into every repo anyway)." Confirmed:
  duplicating rulings per-repo would immediately recreate the exact two-sources-of-truth risk
  RULING-076 was written to foreclose, except now across N `.zeo/` copies instead of one.
- **Charters and intake.** Both are Master-authority, cross-stream-visible artifacts; nothing
  about them is repo-scoped by nature (a charter can name a `work_repo` but its authority and
  its home in the chain-of-command are org-wide).
- **Anything the operator has not explicitly cleared** — the default posture must be "stays in
  `org/`," never "ships to `.zeo/` unless flagged private," because the cost of a false-negative
  (a secret accidentally shipped to a public repo) is unbounded and the cost of a false-positive
  (a shippable SOW staying in `org/` one extra day) is just inconvenience. This asymmetry is the
  actual design constraint, more binding than the operator's own "ready to see the light of day"
  phrasing suggests as a simple filter — it argues for an **opt-in allowlist per stream/SOW**,
  not an opt-out denylist, the first time any such mechanism is built.

### 3.3 — Does this fit or fight this org's architecture? Naming the tension explicitly, per the charter's demand

The charter (§3, second bullet) requires this SOW to name the tension explicitly and propose a
reconciliation mechanism, citing `RULING-076` and `RULING-319` as the shape of failure to avoid
repeating (two places claiming to describe one reality, no mechanism keeping them in sync).

**The tension, stated plainly:** `.zeo/<repo>/` living *inside* each work repo is structurally a
**second location** for institutional memory, even though this proposal (3.2) keeps it a single
*authority* per fact (a SOW's true, sourced-from home is either `.zeo/<repo>/` or `org/`, never
both, never a copy of the same fact in two places). RULING-076's actual bar is about
authority/maintenance, not physical location count ("no MAINTAINED state outside git" — a
computation over committed files is fine; a second git-tracked location is not automatically
disqualified by the ruling's own text, since git is git regardless of which repo). But a second
*location* still creates a second place a Claude (or a human) must remember to check, and RULING-
319's actual failure mode (a tool silently pointed at a stale checkout, invisible on PATH, no
mechanism ever noticed) is exactly what happens to institutional memory split across repos if
nothing keeps the split *discoverable* and *current*.

**Where this proposal is safe by construction, and where it is not yet:**
- Safe: **no fact is ever claimed to live in two places** (per 3.2's split, each SOW's home is
  singular) — this avoids the "two places claiming to describe one reality" shape of RULING-319
  directly, because there would be exactly one canonical copy of any given SOW, just distributed
  across repos rather than centralized in one repo, addressed by which repo it's about.
- Not yet safe: **nothing today discovers or lists all `.zeo/` locations across every work repo
  a stream might touch.** `org/`'s own `sow-lint --board`/`--triage` regenerate a whole-corpus
  view from every SOW's frontmatter *inside the org repo*. If `.zeo/` SOWs live outside that
  repo, either (a) the board/triage tooling grows a second discovery pass that walks N work
  repos looking for `.zeo/` dirs — new maintenance surface, new place for staleness to hide,
  the RULING-319 shape recurring in the tool itself — or (b) `.zeo/` content is explicitly
  **out of scope** for `--board`/`--triage`/`--inbox`, and a stream working in `.zeo/` loses the
  fleet-wide visibility RULING-078 (stream inbox) and this org's whole ruling-distribution
  mechanism depends on. **Neither option is free, and this proposal does not resolve which one
  Master should pick — that fork is named here for the ruling request in S4, not decided
  unilaterally per this charter's own §1 restriction.**

**Composing with the existing discovery mechanism, per the charter's explicit instruction to
look before designing from scratch:** `zero-employee/src/zero_employee/orient.py:158-169`
(`_resolve_corpus_root`) already walks up from any cwd for a `claude-md/CLAUDE.md` marker file,
with a sibling-directory heuristic at `:347-350` and a `ZEO_SOWS_ROOT` env-var escape hatch.
Confirmed behaviorally this session: `sow-lint --locate gsd-adoption` run from inside
`zeroemployeeorg/org` correctly derived the chain dir from disk with no hardcoded path. **Any
`.zeo/` convention should reuse this exact walk-up mechanism** (a `.zeo/` dir is itself
discoverable the same way `claude-md/CLAUDE.md` is — by a marker file/dir the tool already knows
how to find), rather than inventing a second lookup path. This is the strongest concrete design
constraint this SOW can state without prototyping: **`.zeo/` should be a second root the same
walk-up logic can resolve, not a parallel mechanism.**

### 3.4 — What does a seat actually DO with `.zeo/` that it cannot already do? Steelmanning the null hypothesis

Per the charter's explicit instruction to distinguish "friction problem" from "genuine
capability gap" before proposing the feature:

`sow-lint --locate`/`--inbox` already let a seat query its own institutional memory from any cwd
once it knows its stream id, confirmed by this very session — I ran `sow-lint --locate
gsd-adoption` and `sow-lint --inbox gsd-adoption` from inside `zeroemployeeorg/org` without
having to `cd` anywhere else, and the charter itself frames this as the counter-example to check
(`RULING-220`, "an instrument names the state it read"). **The gap is not "cross-repo lookup is
impossible."** It is real but narrower than the operator's framing suggests: a seat working
*inside a work repo's own checkout* (e.g., `ducktyper`), not inside `org/`, must still either (a)
know to run a tool that walks up looking for `org/` as a sibling or via env var — a
discoverability/friction cost paid every time, or (b) be told the path in its spawn message,
which is exactly the cross-repo friction RULING-221 named in the worktree-isolation shape. This
IS a real, if narrower, gap: **not "can a seat query its memory" (yes, today) but "does a seat
inside a work repo have zero-configuration, present-by-default access to a project-scoped slice
of that memory without invoking a separate tool or being told a path."** `.zeo/` genuinely closes
that second, narrower gap by *physical presence* — a file `git grep`/`ls`/`Read` finds without
any tool invocation at all, which `sow-lint --locate` cannot offer to a seat that doesn't yet
know to run it. **This is the one part of the proposal that survives the null-hypothesis
steelman cleanly: it is a real, named, narrower gap, not a restatement of a solved problem.**

### 3.5 — Verdict (per charter `done_when`, a stated verdict, not "more to explore")

**`.zeo/` (an in-repo, public-safe, per-work-repo project-memory directory): ADAPT, not ADOPT,
not REJECT.**

- **ADOPT is wrong** because there is no GSD mechanism to adopt (2.3) — GSD has no public/private
  split to copy.
- **REJECT is wrong** because 3.4 finds a real, narrower discoverability gap that `sow-lint
  --locate` does not close today, and 3.2's split is concrete and defensible against this org's
  own doctrine (not a vague "public-safe" gesture).
- **ADAPT** — build this org's own directory convention, informed by `.planning/`'s *shape*
  (phases/research/handoff-note ideas are worth taking as inspiration for what such a directory
  organizes, per 2.6's non-`.zeo/` findings) but solving this org's own visibility problem with
  this org's own mechanism (an opt-in allowlist, not GSD's `commit_docs` binary), and explicitly
  requiring — before any code ships — a Master ruling on the two open forks named in 3.3: (a)
  whether `.zeo/` content is discoverable by `--board`/`--triage`/`--inbox` or explicitly out of
  scope for them, and (b) what marker/walk-up convention makes `.zeo/` resolvable the way
  `claude-md/CLAUDE.md` already is, so the mechanism composes with `orient.py` rather than
  forking it.

**Everything else examined in S2.6:** verification-status gate — no action, already independently
present in this org's own §14/§6 doctrine (cite as convergence, do not port). Honest-verifier
exogenous-abstention pattern — no action, same reasoning. Estimate/actuals calibration loop —
worth a **separate, narrowly-scoped future charter**, not bundled into this one; noted, not
designed here (out of this SOW's authorization). Agent-roster size/shape — REJECT porting
directly; the two systems' "agent" concept is not the same kind of thing in this org's structure.

---

## S4 — RULING REQUESTED

**Fork:** should this org build a `.zeo/<repo>/` in-repo project-memory directory per the ADAPT
verdict in S3.5, and if so, which of the two named sub-forks in S3.3 does Master pick — (a)
`.zeo/` folded into `--board`/`--triage`/`--inbox` discovery vs. explicitly out of scope for
fleet-wide tooling, and (b) the exact marker/walk-up convention (reuse `orient.py`'s
`claude-md/CLAUDE.md`-style marker file, or a new one)?

**This stream's lean:** ADAPT, scoped narrowly first — start with (a) `.zeo/` explicitly
**out of scope** for `--board`/`--triage` v1 (a stream working in `.zeo/` still files its
canonical fleet-visible record in `org/` per 3.2's split; `.zeo/` is a *convenience mirror* of
the this-repo-relevant slice, not a second source fleet tooling must track — this keeps
RULING-076's single-authority property intact with the least new tooling surface) and (b) a
`.zeo/` marker resolvable by the *same* walk-up `orient.py` already implements, extended rather
than duplicated. This lean is offered per this stream's role (§1 of the charter: "you are not a
Master... this charter's own output is a proposal Master rules on, not a decision you execute
unilaterally") — it is not a decision, and this stream will not implement any part of `.zeo/`
without a ruling landing first, per the charter's explicit non-authorization.

**Not authorized and not attempted:** no write to `~/code/rodriveracom/gsd-core` (confirmed
never issued this session). No `.zeo/` implementation in any repo (confirmed: this SOW's own
`work_repo` is `same-as-sow_repo`, `org` only, and the only files touched this session are this
SOW and the charter it supersedes-in-chain).

## Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: **yes** — the single
ruling request is S4 above, in frontmatter (`status: RULING-REQUESTED`) and prose; no decision
was made or implied in chat outside this file.

## Resume pointer

Next act for this chain: **wait for Master's ruling on S4.** On ruling: file a closing rev citing
the ruling number, set status per the terminal-state rule (§5 of this corpus's CLAUDE.md) —
`CLOSEOUT` if `.zeo/` is chartered elsewhere and this stream is relieved, `HELD` if this stream is
asked to hold for a related decision, or a new working rev if this stream itself is chartered to
design `.zeo/` further. No further GSD-core reading is needed before that ruling; this SOW's
citations are sufficient grounding for Master's decision per the charter's own `done_when`.
