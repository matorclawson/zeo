---
sow: copy
project: profrod-site
rev: a
n: 10
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: none
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/profrodai/org
branch: main
last_host: matormini-01
last_head_sow_repo: 25ed75797bad70d57656e85cf3cd22097d32ad68
last_head_work_repo: 25ed75797bad70d57656e85cf3cd22097d32ad68
incarnation: 7c2082bb
issue_first: true
done_when: "grep -c '^### Proposal' /Users/rodbot/code/profrodai/org/projects/profrod-site/sow/copy/COPY-SOW-10-lse-workshop-proposals-packaged-not-narrowed.md -> integer N with 5<=N<=10; AND every path on a 'Source:' line under a Proposal heading resolves with test -f -> all present, zero missing"
restaufwand: 4
ledger:
  - claim: ten-lse-workshop-proposals-packaged-from-quackslides-weeks-and-zeo-course-weeks
    state: SHIPPED
    commit: self
    check: "grep -c '^### Proposal' COPY-SOW-10-lse-workshop-proposals-packaged-not-narrowed.md -> 10 (5<=10<=10, in range); every 'Source:' filename listed in s2 verified with test -f against its stated absolute path at filing time (see s1 POSITIVE CONTROL and per-proposal citations) -> all resolved, zero missing, recorded inline per proposal"
  - claim: corpus-resolution-quackslides-weeks-means-both-located-corpora-not-one
    state: FINDING
    commit: self
    check: "none - a scope-resolution decision, not a runnable behavioral check; grounded in RULING-042 s1's own phrasing (quoted in s0 below) plus this seat's own read of both trees, recorded as a decision so a later seat does not re-litigate it from memory"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW - copy - Rev a - ten LSE workshop proposals, packaged not narrowed, five to ten IS the deliverable

## 0 - What this is, and the chain it closes

`RULING-042 §4` charters `copy` to package `quackslides/weeks` material into 5-10 workshop
proposals, 90-180 minutes each, technical-skill topics, LSE audience, PACKAGING not authoring,
narrowing to one being the named failure mode (`RULING-042 §1`). This SOW is that charter,
delivered in one filing: recon, corpus-resolution call, the ten proposals, and the gaps found.

**This is a NEW, separate thread from this stream's standing chrome-copy work (SOW-1 through
SOW-9).** It does not touch, supersede, or depend on that thread; `restaufwand` below carries both
lists forward untouched.

## 1 - THE POSITIVE CONTROL, RUN BEFORE TRUSTING ANY CORPUS LISTING (`RULING-041 §1`)

Before believing any `find`/`ls` result below as a negative or a complete positive, the same
command was pointed at a known-present file in each corpus:

    find /Users/rodbot/code/ducktyper-ai/quackslides/weeks -maxdepth 2 -name 'slides.md' | grep -c week01
     -> 1   (week01/slides.md, known-present, found)
    find /Users/rodbot/code/profrodai/zeo/course -maxdepth 2 -name 'W01-T1*'
     -> /Users/rodbot/code/profrodai/zeo/course/W01/W01-T1-what-a-zero-employee-organization-is.md
        (known-present, found)

Both probes used `find`, not `ls` (`ls` is aliased to `eza` on this host and errors silently in a
pipe — `RULING-041 §1` instance #5). Both returned their known-present control. The corpus listings
in §2 below are trusted on that basis. `/bin/ls -la` (not the alias) was used for every directory
listing in this session, and `find` for every recursive enumeration.

## 2 - CORPORA SEARCHED, BY PATH, AND HOW "WEEKS" WAS RESOLVED

**Searched, in full:**

- `/Users/rodbot/code/ducktyper-ai/quackslides/weeks/` — every subdirectory: `cdtm_thursday/`,
  `cdtm-saturday/`, `claude-code-business/`, `office-hours/`, `packt/`, `reorder_week01/`,
  `sovereign-agent-masterclass/`, `two_architectures/` (+ `old/`), `two_architectures_one_day/`,
  `voice-agents-not-chatbots/`, `week01/`–`week05/`, `week14-devrel-update/`,
  `why-ai-projects-fail/`, `why-voice-ai-2/`, `why-voice-ai-og/`.
- `/Users/rodbot/code/profrodai/zeo/course/` — `W01/` through `W05/`, and `library/`.

**NOT searched, and why that's a bound not a gap:** `quackslides/src/`, `quackslides/tests/`,
`quackslides/brand/` (code and assets, not participant-facing weeks material — out of the charter's
source by construction, not an oversight). `zeo/theory/` (the M-series research dossiers) — that is
a DIFFERENT corpus already under a separate charter (`RULING-040 §2`, `COPY-SOW-8`/`-9`) for a
DIFFERENT deliverable (the sixth business-school candidate track); conflating it here would repeat
exactly the cardinality/source confusion `RULING-042 §1` corrected. Nothing outside these two roots
was read for source material.

**How "weeks" was resolved — from the bytes, not assumed:** `RULING-042 §1` itself glosses the
term: *"a different source corpus (`quackslides/weeks`, located this session at
`/Users/rodbot/code/ducktyper-ai/quackslides` and `zeo/course/W01-W05`)"* — one phrase, two paths,
stated as the SAME referent. Read plainly, that is the Master naming both trees as in scope for
"weeks" material, not picking one. Independently confirming that reading: `zeo/course/` is
literally structured as `W01`–`W05` (weeks), each with dated, timed units — the same "weeks" shape
`quackslides/weeks/` uses for its own subdirectories. **RESOLVED: BOTH corpora are in scope.**
Proposals below draw from either or both; each states its actual source, so the resolution is
falsifiable per-proposal rather than asserted once and trusted.

## 3 - DUPLICATE / LINEAGE MAP (so a citation doesn't double-count a draft as a second source)

Recon (this session, read-only, both corpora in full or via header/structure sampling for the
2000+-line decks) found five duplicate lineages inside `quackslides/weeks`. None are cited twice
below as if independent:

1. `cdtm-saturday/slides.md` ⊂ `sovereign-agent-masterclass/slides.md` (the CDTM session is a
   live-delivered instance of the masterclass's Archetype A/B core). Masterclass cited as the
   reusable source where used.
2. `claude-code-business/slides_v1.md` → `slides_v3.md` → `slides.md` — three drafts of one talk.
   Only `slides.md` cited.
3. `why-voice-ai-og/slides.md` → `why-voice-ai-2/slides.md` → `voice-agents-not-chatbots/slides.md`
   — three revisions of one talk. `voice-agents-not-chatbots` (tightest, has an explicit run-of-show)
   and `why-voice-ai-2` (most content-complete, adds the EU AI Act section) are both cited in
   Proposal 7 as the two live sections of one lineage, not two talks.
4. `reorder_week01/01-03*.md` are verbatim excerpts of `week01/slides.md`; files `04`-`12` are
   empty stubs (6-line frontmatter only, mid-refactor). `week01/slides.md` cited as source of truth;
   `reorder_week01/` not cited anywhere below.
5. `two_architectures/old/slides01.md` and `old/slides_legacy.md` are superseded drafts of
   `two_architectures/slides.md`. Not cited.

Excluded as not participant-facing, not a duplicate flag: `office-hours/slides.md` (cohort-specific
homework debrief, assumes shared context an LSE audience wouldn't have) and
`week14-devrel-update/slides.md` (internal status report). Neither appears below.

## 4 - THE TEN PROPOSALS

**Ten, not one. `RULING-042 §1`'s named failure mode — narrowing to a favourite — is not committed
here. LSE picks. What follows is ranked by nothing; the order is the order recon surfaced them in,
not a recommendation.** Every duration below is either quoted verbatim from the source file or
explicitly marked ESTIMATED with its basis — no duration is invented silently.

### Proposal 1 — Delegate, Don't Prompt: A Manager's Skill for Directing and Verifying AI Agents
**Duration:** 90 minutes (explicit in source: *"the next 90 minutes"*, full agenda given).
**Source:** `quackslides/weeks/claude-code-business/slides.md`
**Technical skill taught:** the five practices of AI-agent delegation — brief before delegating,
right-size the task, demand verifiable evidence rather than assurances, write durable instructions,
require a human sign-off before anything ships (drafted-not-sent). Three worked demos (spreadsheet
reconciliation, contract-folder → renewals tracker, monthly report) show the practice, not just
state it.
**What a participant can do afterward that they couldn't before:** brief an AI agent on a real task,
specify what evidence counts as proof of correctness, and know where EU rules (AI Act, works
council) constrain how this gets deployed at their own org.
**Audience fit:** management/policy-facing, non-technical — the source explicitly targets
founders/managers in an EU context, a close match for LSE's business/policy programmes.

### Proposal 2 — Mapping the Agent Design Space: The Two-Axis Framework for Architecture Decisions
**Duration:** 90 minutes (explicit: source states a 75-minute core agenda plus a section headed
*"For the 90-minute version"* with its own recommended running order at line 1831).
**Source:** `quackslides/weeks/two_architectures/slides.md`
**Technical skill taught:** placing any AI-agent build decision on a 2×2 map (stochastic-planning
vs. deterministic-workflow × where-the-agent-lives), using one running case study decomposed across
all four quadrants, then naming the security risks specific to the highest-autonomy quadrant
(prompt injection, the "lethal trifecta," MCP token amplification).
**What a participant can do afterward:** classify a proposed AI system by quadrant before it's built
and identify which quadrant carries which class of security exposure.
**Audience fit:** mixed technical/policy — suits an LSE audience with a security/governance
programme as well as a general MSc cohort evaluating vendor AI-agent claims.

### Proposal 3 — Build a Minimal AI Agent Loop From Scratch
**Duration:** 180 minutes (explicit: source header `"Today's Plan — 3 Hours"`, line 22).
**Source:** `quackslides/weeks/week01/slides.md`, `meta.toml`, and the four paired exercises
`ex01_what_is_an_agent.py`, `ex02_agent_loop.py`, `ex03_tool_calling.py`, `ex04_model_comparison.py`.
**Technical skill taught:** what distinguishes an agent from a model, the anatomy of the agent loop,
tool calling and memory patterns; the exercises build a ~20-line ReAct loop from scratch and run a
model comparison against it.
**What a participant can do afterward:** write and run a minimal working agent loop, and explain
concretely (not by analogy) what "an agent" adds over a bare model call.
**Audience fit:** hands-on, code-required — best suited to LSE's quantitative programmes (Data
Science Institute, MSc Applicable Mathematics or similar) rather than a general audience; named here
rather than pre-filtered out, since LSE picks.

### Proposal 4 — Tools for AI Agents: MCP Servers, APIs, and the A2A Protocol, Hands-On
**Duration:** 180 minutes (explicit: same `"Today's Plan — 3 Hours"` header, `week02/slides.md`
line 22).
**Source:** `quackslides/weeks/week02/slides.md`, `meta.toml`, `code_in_slides.py`.
**Technical skill taught:** the five tool paradigms an agent can be given (CLI wrappers, in-process
functions, external APIs, MCP servers, the A2A protocol), built concretely against a running
worked example ("the Edinburgh pub agent tool chain"), including a security deep-dive on tool-layer
risk.
**What a participant can do afterward:** stand up a working MCP server and connect it to an agent as
a callable tool; explain the tradeoffs between the five tool-integration paradigms.
**Audience fit:** hands-on/code-required, same note as Proposal 3.

### Proposal 5 — Reasoning Before Acting: Building a ReAct Agent and Evaluating Reasoning Models
**Duration:** 180 minutes (explicit: same header, `week03/slides.md` line 22 — note `week03` has no
`meta.toml`; confirmed by direct read of `slides.md`, not inferred from a missing file).
**Source:** `quackslides/weeks/week03/slides.md`, `code_in_slides.py`.
**Technical skill taught:** a reasoning-technique taxonomy (chain-of-thought, self-consistency, Tree
of Thoughts, ReAct, Reflexion, Plan-and-Solve), reasoning-model tradeoffs (e.g. test-time compute),
and hand-building a ReAct agent using native tool-calling versus text-parsed ReAct.
**What a participant can do afterward:** choose a reasoning strategy for a given task type and
justify the choice against its cost/latency tradeoff, and build a ReAct loop by hand.
**Audience fit:** hands-on/code-required, same note as Proposal 3.

### Proposal 6 — Memory Architectures for AI Agents, Built GDPR-Compliant
**Duration:** 180 minutes (explicit: same header, `week04/slides.md` line 22).
**Source:** `quackslides/weeks/week04/slides.md`.
**Technical skill taught:** an eleven-type memory-architecture taxonomy (working, episodic,
semantic, procedural, associative, hierarchical, graph, vector, file-based, and more), each with
code, plus a security section (prompt-injection-via-memory attacks) and a dedicated GDPR /
right-to-be-forgotten design section.
**What a participant can do afterward:** choose and implement an appropriate memory architecture for
a given agent use case, and design that memory store to satisfy a GDPR erasure request — a direct,
non-generic policy hook for an LSE audience.
**Audience fit:** hands-on/code-required for the implementation half; the GDPR section is legible
to a law/policy audience without the code. Note: `week04/prompt-research.md.internal` is an
internal scratch file, not participant content, and is not part of this citation.

### Proposal 7 — Diagnosing Why Voice Agents Fail: Six Failure Patterns and the EU Compliance Deadline
**Duration:** 90 minutes, ESTIMATED. Basis: `voice-agents-not-chatbots/slides.md` states an
explicit run-of-show — *"~30 min talk + 15 min Q&A"* (line 174), i.e. 45 minutes for its own
tightest cut. That 45-minute core is extended with the EU AI Act / Article 50 section and the
20-month public-failures timeline that exist only in `why-voice-ai-2/slides.md` (lines 1638-1680+)
and are absent from `voice-agents-not-chatbots`. The combined running time is NOT stated anywhere in
either source — 90 minutes is this seat's estimate from the added section lengths, flagged as an
estimate rather than presented as sourced.
**Source:** `quackslides/weeks/voice-agents-not-chatbots/slides.md` (core: six failure patterns —
turn-taking, backchannel-tool confusion, system self-disagreement, premature goodbye, spoken-number
hallucination, cold-transfer handoff — plus a four-demo run sheet) AND
`quackslides/weeks/why-voice-ai-2/slides.md` (EU AI Act Article 50 compliance section and
public-failures timeline only — the rest of that file is the same lineage as the core deck per §3.3
and is not separately re-cited).
**Technical skill taught:** diagnosing which of six specific, named failure modes a voice-AI
demo/product is exhibiting, and what the deterministic (not prompt-level) fix is for each; what
Article 50's two operative requirements (AI disclosure, synthetic-audio watermarking) mean
architecturally for a multi-vendor voice stack.
**What a participant can do afterward:** run the four live-demo diagnostics themselves and name the
compliance gate their own stack would need before EU deployment (enforcement begins 2026-08-02 per
the source, i.e. already active at filing time).
**Audience fit:** mixed technical/policy; the compliance half is legible without the demos.

### Proposal 8 — Verification Gates and Delegation Contracts: Building a Machine-Checked AI Workflow
**Duration:** 100 minutes (computed, not invented: sum of four explicit `duration_min: 25` unit
frontmatter fields — 4 × 25 = 100 — within the 90-180 range).
**Source:** `zeo/course/W02/W02-T2-build-doctrine-engineering.md`,
`zeo/course/W02/W02-T3-lab-first-delegated-task.md`, `zeo/course/W02/W02-R1-build-gates.md`,
`zeo/course/W02/W02-R2-lab-verify-against-a-spec.md`.
**Technical skill taught:** restructuring an AI-facing instruction file into rules/context/boundary
layers, shipping a first delegated task while catching a "plausible-but-wrong" output, building
automated PASS/FAIL quality gates that replace manual review, and writing a full verification spec
card.
**What a participant can do afterward:** replace a manual "read the AI's output and hope" review
step with a written, automatable gate that fails closed.
**Audience fit:** this is the corpus recon flagged as the closest fit in either corpus to an LSE
style audience — explicit firm-theory framing threads through the wider `zeo/course` (Coase-style
make/buy argument, coordination-cost economics) even though these four specific units are the
build-skill units, not the theory units; a facilitator drawing on the surrounding W02 material for
framing remarks is packaging, not authoring, since that framing already exists in `W02-T1` (not
itself cited as a unit here, since it is conceptual framing rather than a technical-skill unit, but
named so the fit claim is falsifiable against `zeo/course/W02/W02-T1-the-firms-interior.md`).
**Caveat named, not smoothed:** these four units are drawn from a 30-unit sequential semester
course; pulling them out loses the baseline/continuity the full course builds (recon's own
observation). Each unit is complete and correct in isolation — the loss is narrative arc, not
correctness — and is named here so LSE can weigh it.

### Proposal 9 — Trust Boundaries for AI Agents: Permissions, Session Discipline, and Red-Teaming Your Own Harness
**Duration:** 100 minutes (computed the same way: 4 × 25 explicit `duration_min` = 100).
**Source:** `zeo/course/W03/W03-T2-build-context-session-discipline.md`,
`zeo/course/W03/W03-T3-lab-the-amnesia-test.md`,
`zeo/course/W03/W03-R1-build-permissions-trust-boundaries.md`,
`zeo/course/W03/W03-R2-lab-the-boundary-test.md`.
**Technical skill taught:** installing a session-scoping protocol so an AI workflow is resumable
from files alone with no session memory (the "amnesia test"); defining permission trust zones,
relocating secrets out of prompt-reachable context, and treating fetched/untrusted text as data
never instructions; then red-teaming your own configuration in a logged, three-round attack.
**What a participant can do afterward:** configure and then actually attack their own AI-agent
permission boundary, with a written attack log as the artifact.
**Audience fit:** direct governance/security relevance — a strong fit for an LSE audience with a
policy or risk-management orientation. Same continuity caveat as Proposal 8, named not hidden: these
four units are pulled from the same 30-unit sequential course.

### Proposal 10 — Building a Reliable Agent From Scratch: State Machines, Manifests, and Liveness Detection
**Duration:** 180 minutes, ESTIMATED. Basis: `week05/slides.md` does NOT carry the explicit
`"Today's Plan — 3 Hours"` header that `week01`-`week04` share (checked directly by grep — absent,
not merely unread); the estimate rests on `week05` sharing the same format, running-case-study
structure, and comparable line count (6463 lines, the largest in the `week01`-`week05` set, which
all run 3 hours) as the four confirmed-180-minute siblings. Flagged as inferred, not sourced.
**Source:** `quackslides/weeks/week05/slides.md`.
**Technical skill taught:** eight concrete architectural decisions for building an agent whose state
is auditable rather than trusted on faith — session directories, a forward-only state machine,
ticket-based work units, SHA-256 manifests, filesystem-based IPC, per-session serialization,
defensive JSON parsing, and an explicit (not implicit) tool registry — plus a liveness-detection
layer (heartbeat files, timeout signals) and per-install isolation gates.
**What a participant can do afterward:** implement an agent architecture where a claim of "done" is
checked against a manifest rather than taken on trust — the single most code-dense, most
technical-skill-concentrated file in either corpus.
**Audience fit:** hands-on/code-required, same note as Proposal 3 — arguably the most advanced of
the ten, best suited to a quantitative/CS-adjacent LSE cohort.

## 5 - GAPS: NONE FOUND REQUIRING NEW MATERIAL

Applying `RULING-040 §0`'s inversion before naming anything a gap: no proposal above needed content
that does not already exist in one of the two searched corpora. Two decks
(`office-hours/slides.md`, `week14-devrel-update/slides.md`) were excluded as unsuitable for
repackaging (§3) — that is a fitness judgement about existing material, not a missing-material gap,
and no new proposal was built to route around it.

**One soft gap, named for completeness, not blocking delivery:** neither corpus contains a single
file that is BOTH fully non-technical AND under 90 minutes as a standalone LSE-general-audience
session without combining or estimating (Proposal 1 and Proposal 2 are the closest single-file,
explicitly-timed, non-code-required fits). If LSE specifically wants several such sessions rather
than one or two, that is more material to locate or, per `RULING-040 §0`, to check for in a THIRD
corpus not searched this session (e.g. any `brand`-repo dossier material, which sits under a
different existing charter — see `RULING-040 §2` — and was correctly not opened here per §2's scope
note above). Not chartered to check that here; named so it isn't silently assumed absent.

## 6 - WHAT THIS CONTRADICTS OR CONFIRMS IN THE SPAWN BRIEF

Nothing found on disk contradicts the spawn brief's account of the ruling chain. One clarification
made explicit rather than left implicit: the spawn brief said `RULING-034 §139` / `RULING-036:40` /
`RULING-040 §4` "framed LSE as which ONE candidate ships" and that `RULING-042 §1` corrects this —
confirmed verbatim by direct read of `RULING-042 §1` (quoted in this SOW's §2) and `RULING-040 §4`
(read to EOF this session). The intake file `intake/2026-08-07-lse-workshop-proposals.md` was also
read directly this session (not merely cited) and matches the spawn brief's paraphrase exactly,
including the "NOT THIS" fences (no ruling round, no new material, no single recommendation, no
commitment to deliver all ten).

## 7 - OCCUPANCY / CONCURRENCY, RUN PER `RULING-038` A3 / `RULING-041`

Baseline `HEAD` captured before any recon this session: `5cd106f4be144dc0ff4ef00448e1c01868f95812`.
Re-measured immediately before drafting this SOW: `HEAD` had moved to
`25ed75797bad70d57656e85cf3cd22097d32ad68` — one commit landed by a different stream (subject line:
`"sow 23 self correction the sow 21 blocker never existed..."`, a `build`/site-mechanics stream by
its content, not `copy`) while this session's recon ran. **This is the shared-tree condition
`RULING-041 §2` describes, not a collision**: the incoming commit touched no path under
`projects/profrod-site/sow/copy/`, confirmed by `/bin/ls` on this stream's directory before and
after showing no foreign file. Both directions checked (`HEAD..origin/main` and `origin/main..HEAD`,
both empty at last check, i.e. this local tree and `origin/main` agree) — `RULING-041 §1`'s
"measure both directions" corollary, not just one. Will re-run immediately before commit below.

## 8 - `restaufwand`, CARRIED FORWARD FROM BOTH THREADS

This charter (LSE packaging) is fully delivered in this filing — nothing outstanding on it beyond
what LSE itself decides (§9). The standing chrome-copy thread's count is carried forward UNCHANGED
from `COPY-SOW-9 §5` (not touched this session):

1. `Navigation.tsx` / wordmark recon (`COPY-SOW-5 §5`) — unfenced, unstarted.
2. Meta-description fork (`COPY-SOW-5 §3`) — owed to the operator, untouched.
3. The dossier-to-candidate index (`RULING-040 §1.2`) — named, not chartered.
4. The sixth-candidate draft itself — sequenced behind Tuesday (`RULING-040 §3`).

`restaufwand: 4` in frontmatter is this carried-forward count; the LSE charter added zero net items
since it closes in the same filing it opens.

## 9 - OWED TO THE OPERATOR, NOT THIS SEAT'S TO DECIDE

Which of the ten proposals run, in what order, and how many of the ten actually get delivered is
explicitly **not a decision this SOW makes** — `RULING-042 §1`: *"five to ten options IS the
artifact... a seat that packages ten and then recommends its favourite has removed the operator's
choice."* No ranking, no favourite, is stated above beyond the presentation order (recon order, not
merit order, stated plainly in §4).

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in this SOW chain: yes. No
ruling-request opened this session (nothing here forks; `RULING-042 §4`'s bounds were sufficient to
execute against without a fresh ruling).

## 10 - RESUME POINTER

**State:** `org@25ed757` at filing (see §7 for the re-check immediately before commit). No other
repo touched — `work_repo: same-as-sow_repo`, confirmed by this session never writing outside
`projects/profrod-site/sow/copy/`.

**Resting at `SHIPPED`.** The charter (`RULING-042 §4`) is delivered whole in this filing; nothing
here is awaiting a ruling.

**Next act, only if LSE or the operator selects from the ten:** none chartered — a selection is the
operator's, per §9, and would be a new, separate act if it ever needs engineering follow-through.

**Next act, unfenced regardless, on the OTHER thread:** the `Navigation.tsx` wordmark recon
(`COPY-SOW-5 §5`) remains the one open item this stream can pick up without anyone's further word.

- COPY, 2026-08-07
