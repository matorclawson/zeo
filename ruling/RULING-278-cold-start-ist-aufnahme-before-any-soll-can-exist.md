---
ruling: "278"
title: "A new organization's repos arrive with zero SOWs, zero rulings, zero Soll to compare against -- RULING-202's own Soll/Ist-Vergleich instrument is UNDEFINED at that moment because there is no Soll yet. RULED: a new role, zeo-cold-start, runs exactly once per repo between zeo equip and the first zeo-master session. Its whole job is IST-AUFNAHME (survey what exists: stack, tests, lint, typecheck, CI, docs, git history depth, existing TODOs/issues) -- never judgement, never a fix -- followed by a proposed SOLL (a first charter, restaufwand-costed, ranked by a named prioritization method) that a human or Master then RULES on, never auto-executes. The survey is mechanically bounded (a fixed checklist, not open-ended exploration) so it terminates and stays comparable across repos of wildly different maturity"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-08-17: new organizations are coming with repos that have never run zeo; we need a way to cold-start them with no operator hand-holding, and asked explicitly to think in German controlling/management-science terms"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
folds_into: roles/agents/zeo-cold-start.md, roles/BOOT-MASTER.md, claude-md/CLAUDE.md, projects/zero-employee/sow/repo-equip/REPO-EQUIP-SOW-1-charter-equip-work-repos-and-close-the-claude-drift-blindspot.md
binds: [zero-employee, master, all-streams]
binds-class: role
conformance: "a repo cold-started under this ruling has a projects/<project>/sow/cold-start/<PROJECT>-COLD-START-SOW-1-ist-aufnahme.md carrying a full checklist result and a ranked, restaufwand-costed Soll proposal; zeo-master's first session on that repo cites it before chartering anything"
cosign: "org-scope; creates a new role every future org onboarding runs unattended, and its output seeds every first charter a new org gets -- a wrong Ist-Aufnahme or a bad prioritization method compounds across every repo it touches. Three things for the cosigning seat: (1) s4's prioritization method (RICE-with-Wesentlichkeit-floor) is one reasonable choice among several (WSJF, MoSCoW, ICE) -- picked for being cheap to compute from what Ist-Aufnahme already gathers, not because the alternatives are wrong; (2) s5's autonomy boundary (propose, never auto-execute past the first charter) is the load-bearing safety property of this whole ruling and deserves the most scrutiny; (3) whether a FAILED/CANNOT-COMPLETE Ist-Aufnahme (e.g. a repo with no discoverable language at all) should escalate to the operator immediately or file as a bounded finding and wait -- s6 argues wait, matching RULING-217's abstention floor, but this is a judgment call."
genre: ruling
---

# RULING-278 — Ist-Aufnahme before any Soll can exist

## 0 — the gap, named precisely

`RULING-202` gave this org a real Soll/Ist-Vergleich instrument: `next_three_acts` is the
Soll, a successor rev's actual work is the Ist, `abweichung:` codes the variance.
`REPO-EQUIP-SOW-1` gives this org a way to install `.claude/`, hooks, and agent definitions
into a fresh work repo. **Neither answers the question that comes between them.**

A freshly-equipped repo has `.claude/` and a `CLAUDE.md`, and it has **no SOW, no ruling, no
`next_three_acts` — nothing to compare Ist against, because no Soll has ever been stated.**
`zeo scaffold` (checked at charter time: `scaffold.py:215 scaffold_project_stream`) produces
a SOW file, but its content is a placeholder — `title: "Initial Workstream SOW"`,
`requested_by: "unknown - initial scaffold"`, body `"Define objective for workstream
<name>."` It creates the PAPERWORK SHAPE of a first charter; it does not look at the repo and
decide what that charter should say. A human has always filled that gap by hand. **The
operator's ask: new organizations are coming, potentially many repos each, and a human
filling this gap per-repo does not scale and was explicitly named as unwanted.**

## 1 — WHY THIS IS IST-AUFNAHME, NOT SOLL/IST-VERGLEICH (the concept, applied correctly)

German controlling's own sequencing answers this directly, and it is worth stating precisely
because getting the ORDER wrong is the failure mode: **Ist-Aufnahme (as-is survey) is a
distinct, prior discipline to Soll/Ist-Vergleich (target/actual comparison).** You cannot
compare target against actual before you know what actual IS. A controlling system that skips
straight to variance analysis on a repo with no baseline is comparing against nothing and will
either report false 100%-variance (everything looks like drift from an unstated zero) or,
worse, silently invent a Soll nobody chose.

**The survey must be:**
- **Value-free.** It records `pytest: 41 tests, 3 failing, no coverage config found` — it does
  NOT say "this repo needs more tests." Judgement is the Soll-proposal's job (s4), kept in a
  separate, clearly labeled section, so a reader can trust the Ist half as fact even if they
  disagree with the proposal built on it. This is CLAUDE.md §6's presence-vs-behavior
  discipline and §3's charter-cause-is-an-instrument rule, both applied one level up: a survey
  that blends fact and opinion invites the opinion to be re-read as fact later.
- **Bounded.** An open-ended "explore the codebase" instruction does not terminate and is not
  comparable across repos (CLAUDE.md §3's ANALYSIS-PARALYSIS GUARD applies directly — recon
  with no stopping condition is diligence's coat on drift). §3 below is a FIXED checklist,
  not a creativity exercise.
- **Mechanical before interpretive.** Run the actual tools (test runner, linter, typechecker)
  and record their real exit codes and counts before writing a single sentence of assessment.
  A survey that describes "the codebase looks well-tested" without having run the test suite
  is exactly the presence-without-behavior failure RULING-202 s4 and CLAUDE.md §6 both name.

## 2 — RULED: A NEW ROLE, `zeo-cold-start`, RUNS EXACTLY ONCE PER REPO

Not a mode folded into `zeo-master`'s boot sequence. Reasons, decided against the alternative
before ruling (per this org's own discipline of stating what was rejected and why):

- `BOOT-MASTER.md` is read on **every** Master session, cold-start or the 400th. Folding
  first-session-only logic into it means every future Master reads and skips a cold-start
  branch forever — the exact tax RULING-202 s6/A1 measured and warned against (a boot doc's
  length is a per-session cost paid by the whole fleet). A dedicated role, invoked once and
  retiring, pays its cost exactly once per repo.
- The existing `zeo-archaeology-master` / `zeo-fact-finder` pair is the direct precedent: a
  specialized survey role, spawned for a bounded program, that hands its findings to the
  standing Master rather than folding survey logic into the Master's own boot path. This
  ruling's role is the mirror image — surveys a fresh CODE repo instead of this org's own
  governance history — and should follow the same shape for the same reason.

**The role's full lifecycle, three stages, each a distinct filing:**

1. **IST-AUFNAHME** (s3) — the survey. Produces one SOW,
   `<PROJECT>-COLD-START-SOW-1-ist-aufnahme.md`, `status: FINDING`, `lifecycle: RECON`. Records
   only what is true, checked, and runnable — never a recommendation.
2. **SOLL-VORSCHLAG** (s4) — the proposed first charter, ranked. A second SOW,
   `status: DESIGN`, citing SOW-1. Still not executed — a PROPOSAL, explicitly labeled as
   requiring a ruling before anything in it is built (s5).
3. **HANDOFF** — the role's last act is a `status: HANDOVER` SOW naming that `zeo-master` may
   now boot normally against this repo, citing both prior filings. `zeo-cold-start` does not
   run again on this repo; a repo that already has a `cold-start` chain is skipped by future
   invocations (idempotency, matching the archaeology-master's own dir-already-covered check).

## 3 — THE IST-AUFNAHME CHECKLIST (bounded, fixed, mechanical-first)

This is the direct answer to "where do we start — tests? linting? typecheck? enhancements?"
**All of them, in this fixed order, every time, and nothing added ad hoc per repo:**

1. **Identity.** Git remote, default branch, commit count, first-commit date, last-commit
   date, contributor count (from `git shortlog -sn`). Establishes AGE and ACTIVITY, the two
   facts that most change what a sane first charter looks like (a 3-day-old greenfield repo
   and a 6-year-old repo with 40,000 commits need different first charters, and the survey
   must say which one it is looking at before proposing anything).
2. **Stack detection.** Reuse `REPO-EQUIP-SOW-1` s1's detector once built (`package.json` →
   npm; `pyproject.toml`/`Makefile` → Python), do not re-invent it. If no known stack marker
   is found, record `STACK: UNKNOWN` and say so — never guess a language from file extensions
   alone without a manifest to confirm it.
3. **Existing gate presence.** Does a CI config exist (`.github/workflows/`, `.gitlab-ci.yml`,
   etc.)? Does a Makefile/package.json script named `test`/`lint`/`typecheck`/`verify` exist?
   Record presence AND, if present, whether it currently passes — run it, do not assume.
4. **Test suite, run not read.** If a test runner is discoverable, RUN IT. Record: pass/fail
   count, wall-clock time, whether coverage is configured and its number if so. `0 tests
   found` is a valid, important Ist fact, not a survey failure.
5. **Lint / format, run not read.** Same standard. Record tool name, version if discoverable,
   pass/fail/warning count.
6. **Typecheck, if the stack has one.** Same standard. A dynamically-typed stack with no
   typechecker configured records `N/A — no typechecker configured`, not a penalty.
7. **Dependency health.** Lockfile present? Last updated when (from git log on the lockfile)?
   Any dependency manager's own audit command available (`npm audit`, `pip-audit`,
   equivalent) — run it if present, record the count, do not interpret severity yet.
8. **Existing documentation surface.** README present and non-trivial (more than a title +
   badge)? A docs/ dir? Inline comment density is NOT measured (too noisy a signal to be
   useful) — presence of real, human-written docs at the repo-entry level is.
9. **Existing TODO/FIXME/XXX markers and open GitHub issues (if `gh` is available and
   authenticated).** Count and bucket by rough age (from blame on TODO comments; from issue
   creation date for issues). This is the single richest source of "what does the PREVIOUS
   maintainer already think needs doing" and must not be skipped in favor of the surveying
   Claude inventing its own opinion from nothing.
10. **Secrets/safety scan, presence-only.** Does `.env`/`.env.example` exist? Is `.env` in
    `.gitignore`? Any obviously-committed credential-shaped string (a bounded, known-pattern
    grep — API-key-shaped tokens, private-key headers — NOT a full secret-scanning tool
    integration, which is out of scope for a survey). This is a safety-relevant Ist fact
    that must surface before any first charter is proposed, per CLAUDE.md §3's Must-NOT probe.

**Each item is a checklist row: `ITEM: <what was found>`, with the exact command run and its
literal output/exit code cited.** A row the survey could not complete (tool missing, timeout,
permission denied) is recorded as `CANNOT-COMPLETE: <reason>`, per RULING-024's own doctrine
that uncertainty is a verdict — never silently skipped, never guessed.

## 4 — RULED: THE SOLL-VORSCHLAG IS RANKED BY RICE-WITH-A-WESENTLICHKEIT-FLOOR

The survey alone does not produce a charter — a repo with 40 findings needs them RANKED, or
the "first charter" becomes "fix everything," which is not a charter, it is a wish. Ruled
method, and why:

**RICE** (Reach × Impact × Confidence ÷ Effort — a standard product-prioritization frame,
chosen here for a specific reason: every one of its four inputs is DERIVABLE from what the
Ist-Aufnahme checklist already gathered, so scoring costs no new investigation.** Reach ≈
how much of the codebase/how many future sessions touch this (a failing test blocking `make
verify` reaches every future commit; a single stale TODO in a dead file reaches nothing).
Impact ≈ severity if unaddressed (a committed secret is catastrophic; a missing docstring is
cosmetic). Confidence ≈ how sure the survey is this is real, not a false read (a tool that
ran and printed an exit code is HIGH confidence; a guess from file naming alone is LOW).
Effort ≈ `restaufwand`, already this org's own unit (RULING-202 s3) — reuse it, do not invent
a second effort scale.

**The Wesentlichkeit (materiality) floor, per RULING-202 s5:** items scoring below a stated
threshold are NOT proposed as charter line items — they are recorded in the survey (s3) and
named, in the proposal, as a single "below materiality, not chartered" list with counts. A
first charter proposing forty trivial items is the report-nobody-reads failure RULING-202 s5
already ruled against, one layer up.

**Output shape**: the Soll-Vorschlag SOW ranks its top N (suggested N=5, not ruled as a hard
number — the implementing role states and justifies its N) items by RICE score, each with a
one-line reason, a restaufwand estimate, and — critically — **each phrased as a charter a
`zeo-stream` could execute**, not as a vague direction (RULING-202 s4's `done_when:`
discipline applies to the PROPOSAL's own items: an unchartereable finding is not ready to
propose, it needs another survey pass or an explicit "needs human judgment" tag).

## 5 — RULED: PROPOSE, NEVER AUTO-EXECUTE (the safety property this ruling exists to protect)

**`zeo-cold-start` does not build anything.** It surveys and proposes. The Soll-Vorschlag SOW
is `status: DESIGN`, not `CHARTERED` — it becomes a real charter only when a `zeo-master`
session (or the operator) reads it and RULES, exactly the same authority boundary this org
already enforces everywhere else (CLAUDE.md §8 checkpoint 3: "a design fork... is Master's
ruling," not a stream's unilateral act).

**This is deliberate and is the single most important property of this ruling.** The
operator's own framing — "without requiring any human intervention... once we initialize it,
it should have its seated master claude creating a workplan" — could be read as "let it start
building unsupervised." **That reading is rejected.** A survey role that both diagnoses AND
autonomously starts executing on a repo it has never been reviewed against is the RULING-277
incident's own shape at a larger radius: a seat deciding, alone, that its own judgment of what
a repo needs is sufficient authority to act on it. RULING-277 ruled that even a NARROW,
locally-reasonable judgment ("this config should be synced") needs a citation and a filed
record before landing. A survey role inventing an ENTIRE first work program for a repo it
just met carries categorically more risk than a config sync, and gets categorically MORE
scrutiny, not less, from this org's own stated principles.

**What "no human intervention" correctly means, per this ruling:** no human has to WRITE the
survey or DRAFT the first charter — that work is real and automatable. It does not mean no
human or Master ever RULES on what gets built. `zeo-master`'s first session on a newly
cold-started repo reads the Soll-Vorschlag, applies the SAME ruling discipline it applies to
any other charter request, and may accept it whole, modify it, or reject it and ask for a
different survey angle. **The autonomy this ruling grants is in the SURVEY and the PROPOSAL
draft, not in the DECISION.**

## 6 — WHAT THIS DOES NOT DECIDE

- **A repo where Ist-Aufnahme cannot complete** (no discoverable language, a monorepo shape
  the checklist doesn't anticipate, a completely undocumented internal DSL) — whether this
  escalates to the operator immediately or files as a bounded `CANNOT-COMPLETE` finding and
  waits for the next session is a genuine open question, flagged for cosign (see frontmatter).
  This ruling's lean is WAIT (matching RULING-217's abstention floor — a stuck survey is not
  an emergency), but it is a lean, not a ruling.
- **Multi-repo organizations** (the `--all` sweep REPO-EQUIP-SOW-1 s1 item 5 already charters)
  — whether `zeo-cold-start` runs once per repo independently or once per ORG with cross-repo
  awareness (a monorepo-adjacent multi-service org might have a Soll that spans repos) is not
  decided. Default assumption, stated so a future reader knows it was assumed not ruled: one
  repo, one Ist-Aufnahme, one Soll-Vorschlag, no cross-repo reasoning in v1.
- **The exact RICE-score formula/thresholds** (s4) are a starting proposal, not a fixed
  standard. A future ruling may sharpen them once real cold-starts have run and their
  proposals can be graded against what the operator actually chose to charter.
- **Whether `zeo-fact-finder`/`zeo-archaeology-master` (already live in `.claude/agents/` but
  ABSENT from `roles/agents/` and from BOOT-MASTER §5a's routing table) should be formally
  canonicalized at the same time as this new role ships** — noted as a found gap, not fixed
  by this ruling. A future SOW should close it; it is not this ruling's scope.

## 7 — reception, and the next act

**Chartered: a new SOW under `zero-employee`**, building `roles/agents/zeo-cold-start.md`
(the role definition, matching the shape of `zeo-archaeology-master.md`/`zeo-fact-finder.md`),
the checklist-runner mechanism (likely `zeo cold-start <repo>`, a new verb, reusing
`REPO-EQUIP-SOW-1`'s stack detector once it exists rather than duplicating it), and the two
SOW templates (Ist-Aufnahme, Soll-Vorschlag). Sequenced BEHIND `REPO-EQUIP-SOW-1`'s stack
detector specifically (item 2 of the checklist depends on it existing) but may otherwise
proceed in parallel with the rest of SOW-1/SOW-2's work.

— Master (AGENT, RULING-206), 2026-08-17
