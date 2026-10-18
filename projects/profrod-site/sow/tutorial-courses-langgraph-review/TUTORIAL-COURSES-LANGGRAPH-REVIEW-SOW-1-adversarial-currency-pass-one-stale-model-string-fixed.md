---
sow: tutorial-courses-langgraph-review
project: profrod-site
rev: a
n: 1
schema_rev: 17
incarnation: 06143831
created: 2026-08-20
updated: 2026-08-20
supersedes: none
status: SHIPPED
lifecycle: RECON
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: unknown
last_head_sow_repo: 5dbb85c10157d0da764f58597eadd8fdf7b1e50f
last_head_work_repo: 7ec95a182b7145be284654c45eeb64614c84a8be
issue_first: true
done_when: "every claim category in RULING-069 s2 checked across all 8 lessons + _course.md, verdict named (CURRENT/STALE/UNCERTAIN) for each, every STALE finding either landed at >=89 or named as an open escalation"
restaufwand: 0
ledger:
  - claim: langgraph-course-currency-review-complete-one-stale-finding-fixed
    state: SHIPPED
    commit: profrod-site@7ec95a182b7145be284654c45eeb64614c84a8be
    check: "node scripts/content-lint/index.mjs content/courses/langgraph-agent-orchestration/lessons/01-get-started-with-langgraph-the-current-way.md content/courses/langgraph-agent-orchestration/lessons/05-tools-the-basic-loop.md content/courses/langgraph-agent-orchestration/lessons/06-multi-tool-agent-systems.md --json -> ok:true, scores 94/92/92, all >= RULING-065 s6's 89 floor, zero findings"
    gate: "content-lint-loop at the RULING-065 s6 89 floor (program-specific, not the linter's own generic floor)"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW-1 — Adversarial currency review of `langgraph-agent-orchestration`, RULING-069: one confirmed STALE finding, fixed and landed

**Stream:** `tutorial-courses-langgraph-review` · **Charter:** `RULING-069` (self-lint-clean,
unlanded pending this stream's existence — this SOW is that existence). **Seat:** fresh
`zeo-stream`, no authoring stake in the course under review; did not run `tutorial-courses-langgraph`.

## 0 — Boot notes (a gap flagged, not fabricated)

`roles/BOOT-LITTLE-CLAUDE.md` is confirmed **absent** from this checkout (`test -f` → MISSING).
Covered via `claude-md/CLAUDE.md` + `roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` +
`roles/TOOL-RUNBOOK.md` per the spawn brief's fallback instruction. This is the same known
drift `BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` §0 itself documents (the file is inherited and
gets mechanically overwritten; a session landing between a re-sync and a re-population would
find it missing). Not re-litigated here — flagged per instruction, moving on.

`zeo --locate` / `zeo --inbox` both confirmed: **no chain dir existed** for this stream (this
filing creates it), **zero open questions**, and RULING-069 itself as the sole binding,
not-yet-cited ruling relevant to this scope. `RULING-069` read to EOF off disk before any
other action, per `BOOT-SUPPLEMENT` §1.

## 1 — What was reviewed, and how

Read in full, this session, before forming any opinion: `content/courses/langgraph-agent-
orchestration/_course.md` and all 8 lessons under `.../lessons/`. Then ran the adversarial
checks RULING-069 §2 requires — every named API/class/function re-fetched against LangChain's
own current docs THIS session (not trusted from the authoring session's citations), every code
sample checked for whether it would run against the current package versions today, LangGraph's
own release notes checked for breaking changes since tonight's authoring session, lesson 07's
`Send`-over-`asyncio.gather` finding specifically re-checked, best-practice currency checked
per lesson, internal consistency checked across all 9 files, and a register/receipt scan run
as a secondary lens while reading.

**Live sources fetched or searched this session** (all 2026-08-20): `reference.langchain.com/
python/langgraph.prebuilt/chat_agent_executor/create_react_agent`, `reference.langchain.com/
python/langchain/agents/create_agent`, `reference.langchain.com/python/langgraph.prebuilt/
tool_node/ToolNode`, `reference.langchain.com/python/langgraph.prebuilt/tool_node/
tools_condition`, `reference.langchain.com/python/langgraph/types/interrupt`, `reference.
langchain.com/python/langgraph/types/Send`, `pypi.org/project/langgraph/`, `pypi.org/project/
langchain/`, `docs.langchain.com/oss/python/releases/changelog`, `docs.langchain.com/oss/
python/migrate/langgraph-v1`, `docs.langchain.com/oss/javascript/migrate/langgraph-v1`,
`docs.langchain.com/oss/python/migrate/langchain-v1`, `docs.langchain.com/oss/python/langgraph/
human-in-the-loop`, `docs.langchain.com/oss/python/langchain/models`, `platform.claude.com/
docs/en/about-claude/model-deprecations` (fetched in full — this is the finding), GitHub issue
`langchain-ai/langgraph#6404`, LangChain forum threads on `create_agent` import reports, plus
targeted WebSearch passes on Send/fan-out guidance, LangGraph release notes, and ToolNode
deprecation status.

## 2 — Verdicts, named explicitly, per RULING-069 §3

### Lesson 01 — Get Started with LangGraph, the Current Way

- `langgraph.prebuilt.create_react_agent` deprecated in favor of `langchain.agents.create_agent`
  since LangGraph v1.0 (Oct 22, 2025): **CURRENT**. Re-confirmed verbatim on the live reference
  page this session — the exact deprecation sentence quoted in the lesson's own brief still
  reads the same today.
- `create_agent`'s import path (`from langchain.agents import create_agent`) and its
  `system_prompt` parameter name: **CURRENT**. Directly re-fetched; also cross-checked against
  a GitHub issue (#6404, filed Nov 2025, closed) and two LangChain forum threads reporting
  `create_agent` "missing" from `langchain.agents` in v1.1.0 — both reports resolved as stale
  local environments, not real API removals, confirmed by community reproduction and by the
  migration guide showing no such gap. Chased this thread fully rather than taking the first
  alarming search snippet at face value.
- `StateGraph`/`TypedDict`/`add_messages`/conditional edges unchanged: **CURRENT**. No breaking
  change found in LangGraph release notes from Oct 2025 through the Aug 11, 2026 `1.2.11`
  release (checked the actual PyPI version history and the LangChain changelog page directly).
- **STALE, confirmed and FIXED**: `model="anthropic:claude-3-7-sonnet-latest"`, used in both
  code samples in this lesson's tabs block plus the opening "still runs" example. Anthropic's
  own model-deprecations page (fetched in full) lists `claude-3-7-sonnet-20250219` as
  **Retired**, retirement date **February 19, 2026** — six months before this review. Per that
  page's own lifecycle definition: "Retired: The model is no longer available for use. Requests
  to retired models will fail." Every code sample using this string would error today, not run
  — a direct, high-severity violation of RULING-069 §2.2 ("every code sample is checked for
  whether it would actually run against the CURRENT package version"). Worse: the lesson's own
  opening line about the *import* ("That code still runs... It will keep running for a while")
  was, by coincidence, also now false of that exact snippet for an unrelated reason. Fixed: see
  §3 below.

### Lesson 02 — State as a Typed Contract

`TypedDict`, `Annotated[list[BaseMessage], add_messages]`, reducer semantics: **CURRENT**. No
code samples name a model or a deprecated import. Internally consistent with lesson 01's
framing. No LangGraph-side claims to re-check beyond what lesson 01 already covers structurally.

### Lesson 03 — State Management at Depth

Sliding-window/summarization patterns are plain Python, no LangGraph-specific API surface to
go stale. **CURRENT**. Cross-lesson citation of the Edinburgh cost comparison matches lesson
02's identical citation verbatim in framing (both explicitly label it cross-session memory,
not LangGraph in-graph state) — internally consistent, no drift between the two citations.

### Lesson 04 — Conditional Routing and Confidence-Scored Classification

Conditional-edge mechanism (`add_conditional_edges`, plain function returning a routing key):
**CURRENT**, unchanged in the release history reviewed. No named library API beyond what
lessons 01/02 already cover. No model strings in code samples in this lesson.

### Lesson 05 — Tools, the Basic Loop

- `@tool` decorator from `langchain_core.tools`, `create_agent(tools=[...])` binding pattern:
  **CURRENT**.
- **STALE, confirmed and FIXED**: same `claude-3-7-sonnet-latest` retired-model string, one
  occurrence. Fixed identically to lesson 01's fix.

### Lesson 06 — Multi-Tool Agent Systems with ToolNode

- **CURRENT, and worth stating precisely**: `ToolNode` (`langgraph.prebuilt.ToolNode`) carries
  **no deprecation notice** on its current reference page, re-confirmed by direct fetch this
  session — the lesson's own claim that only the high-level agent factory moved, not every
  `prebuilt` helper, holds. One nuance the lesson does not currently state, checked because it
  surfaced during recon: `ToolNode`'s own reference page carries a usage note, "For standard
  ReAct-style agents, use `create_agent` instead" — this is scope guidance (when to reach for
  `ToolNode` directly vs. the high-level factory), not a deprecation, and does not contradict
  the lesson's claim. Judged **not** a STALE finding: the lesson already frames `ToolNode` as
  "the current, correct way to do it for a graph built directly on `StateGraph` rather than
  through `create_agent`'s own built-in loop" (lesson 06 body), which is the same distinction
  the reference page's note is making. No fix needed.
- `tools_condition` (a `langgraph.prebuilt` helper commonly paired with `ToolNode` for manual
  `StateGraph` wiring) is never mentioned in this lesson. Checked whether this is an omission
  or a legitimate scope choice: the course's primary path throughout is `create_agent`, which
  handles this routing internally; the lesson never claims to teach hand-wired `StateGraph` +
  `ToolNode` + manual conditional-edge routing end to end. Judged a **legitimate scope choice,
  not a STALE finding** — noting it here per RULING-069's instruction to name anything that
  looks off while reading, without treating it as license to expand scope (§4's prohibition).
- **STALE, confirmed and FIXED**: same retired-model string, one occurrence. Fixed.

### Lesson 07 — Parallel Execution the Graph-Native Way (the specifically-flagged lesson)

Re-checked per the spawn brief's explicit instruction: is `Send` still the current
graph-native fan-out primitive over `asyncio.gather()` inside a node, or has guidance moved
again? **CURRENT, re-confirmed independently.** `Send`'s live reference page
(`reference.langchain.com/python/langgraph/types/Send`) shows the identical pattern the lesson
teaches — a router function returning a list of `Send(node, input)` objects — with no
deprecation notice, and the class signature now additionally exposes a `timeout` parameter not
mentioned in the lesson (an addition, not a breaking change — the lesson's code still runs
unmodified against it; not a STALE finding, optionally a future enrichment, not raised as one
here since RULING-069 doesn't ask for feature-completeness against every new optional kwarg).
Independent WebSearch on 2026-dated fan-out guidance corroborates: `Send` remains the
documented mechanism for dynamic parallel fan-out, contrasted with static multi-edge fan-out
for a fixed branch count — the lesson's framing matches current guidance. The `MULTIPLE_SUBGRAPHS`
namespace-conflict rationale for preferring `Send` over `asyncio.gather` inside a node was
independently corroborated against GitHub discussions/issues on that exact error class.
**No model strings, no code that would fail to run.** No STALE finding in this lesson.

### Lesson 08 — Human-in-the-Loop and Production Deployment

- `interrupt()`, `Command(resume=...)`, `InMemorySaver`, the checkpointer-is-mandatory
  requirement: **CURRENT**, re-confirmed by direct fetch of the live `interrupt` reference page
  and a second independent doc page (`docs.langchain.com/oss/python/langgraph/human-in-the-
  loop`).
- **UNCERTAIN-then-resolved, worth recording the reasoning**: current LangGraph docs describe a
  specific, named gotcha the lesson doesn't mention — resuming after `interrupt()` **restarts
  the entire node from the top**, not from the interrupt call site, so any side effect placed
  *before* `interrupt()` in a node re-executes on every resume, and current docs frame
  idempotency-before-interrupt as a "rule of interrupts." Checked the lesson's own code sample
  against this directly: `request_approval` only *reads* state before calling `interrupt()` (no
  side effect), so the sample itself is not broken by this behavior. Judged this a **real gap
  in best-practice completeness** under RULING-069 §2.4 ("does the lesson recommend the CURRENT
  documented idiomatic pattern") but **not a STALE claim** — the lesson makes no false statement
  about resume behavior, it simply doesn't teach a documented gotcha adjacent to the mechanism
  it covers. Decided **not to fix this rev**: RULING-069 §4 bars "rewriting a lesson wholesale
  on a 'this could be better' instinct outside a confirmed STALE finding," and this is exactly
  that shape — a real, addable insight, not a correction of something wrong. Recording it here
  by name rather than silently absorbing it into a CURRENT verdict or quietly patching it
  in-scope. **Escalating as a named, optional follow-up, not blocking this SOW's closeout.**
- `tools-memory-and-multi-agent-systems` lesson 07's side-effect-tier citation (Pure/Read/
  Write/Destructive): not re-verifiable against a live LangGraph source (it's an internal
  cross-course citation, not a library claim) — out of this review's scope per RULING-069 §1's
  framing (this review checks the LangGraph course's claims about LangGraph, not the cited
  sibling course's own content, which would be that course's own review).

### `_course.md`

- `duration: "72 min read"` — **CURRENT**, verified by direct sum: lesson durations are 8+9+9+
  8+9+10+10+9 = 72. No drift.
- `whatYouWillLearn` line on `Send`/`asyncio.gather` matches lesson 07's shipped content, no
  contradiction. `langgraph.prebuilt` framing in `longDescription` ("the prebuilt agent factory
  ... was deprecated in October 2025") matches the verified finding above.
- Internal consistency across all 8 lessons + `_course.md`: **CURRENT**, no contradicting
  version claims found between lessons.

### Register and receipt discipline (secondary lens, RULING-069 §2.6)

No register violations found on read — second-person, direct, receipts credited by name
throughout (Rod Rivera, Nebius Academy, specific lesson/module numbers), no hype vocabulary,
no fabricated numbers. Nothing flagged here beyond the model-string finding already covered
above as a receipts-adjacent (not register-adjacent) issue.

## 3 — The fix (STALE finding, landed)

**Finding:** `anthropic:claude-3-7-sonnet-latest` (Anthropic's own alias for
`claude-3-7-sonnet-20250219`, retired 2026-02-19) appeared in 5 code-sample locations across 3
files — lesson 01 (3 occurrences: the opening "still runs" example plus both tabs-block
samples), lesson 05 (1), lesson 06 (1).

**Fix applied**, through the pipeline RULING-069 §3 requires (author-then-editor interim, same
as original authoring):
- Swapped all 5 occurrences to `anthropic:claude-sonnet-4-6` — Anthropic's own current
  recommended replacement per the live model-deprecations table, and independently confirmed
  as the string LangChain's own current chat-model docs show for Anthropic.
- Added a short in-lesson note in lesson 01 (the only lesson introducing the model string,
  since 05/06 inherit the pattern without re-explaining it) naming the retirement, its date,
  and the replacement — so the fix carries its own receipt in the reader-facing text, matching
  the lesson's own established register of naming exactly what moved and citing a source,
  rather than silently swapping a string with no trace.
- Adjusted the lesson's own "That code still runs" framing around the opening deprecated-import
  snippet, since that exact snippet's model string is now *also* dead for an unrelated reason —
  left the deprecated-import point intact (it's still true: the import itself doesn't error)
  but flagged the compounding staleness explicitly rather than letting an overclaim stand.
- Self-reviewed FORCE-stance: caught my own first draft's redundant double-explanation (the
  retirement fact stated in full twice, once in a parenthetical and once in the dedicated
  paragraph) as padding inconsistent with `first-party-specificity` — cut the parenthetical
  down to a forward-pointer, kept the single full explanation with its receipt in one place.
- Ran `avoid-ai-writing`-adjacent linting via the standard lint gate: my first version of the
  added lesson-01 prose tripped the em-dash-rate rule (2 dashes / 1000 words, over the 1/1000
  hard max) — rewrote to split sentences instead of stacking on em dashes, re-ran clean.

**Lint verdict** (RULING-065 §6's 89 floor, the program-specific bar, not the linter's own
generic `floor: 55`):

```
node scripts/content-lint/index.mjs \
  content/courses/langgraph-agent-orchestration/lessons/01-get-started-with-langgraph-the-current-way.md \
  content/courses/langgraph-agent-orchestration/lessons/05-tools-the-basic-loop.md \
  content/courses/langgraph-agent-orchestration/lessons/06-multi-tool-agent-systems.md \
  --json
-> ok: true, scores 94 / 92 / 92, zero remaining findings on all three
```

Full-course re-lint (all 8 lessons + `_course.md`, confirming no regression on untouched
files): avg 89, min 68 (`_course.md`, a different collection/band, pre-existing, untouched),
max 94; all 8 lessons individually `ok: true` and above 89 (90–94 range).

**Commit:** `profrod-site@7ec95a182b7145be284654c45eeb64614c84a8be` — "Fix retired Claude 3.7
Sonnet model string in LangGraph course (RULING-069 currency review)". Committed by explicit
pathspec (the 3 touched files only), pre-commit hook re-ran the linter independently and
confirmed the same passing scores before allowing the commit through.

## 4 — What was explicitly NOT done, and why (RULING-069 §4 boundaries respected)

- Did not touch the lesson-count or module split (lessons 06/07's "kept as one lesson, not
  two" decisions, both dated inline in their own briefs) — `RULING-066` territory, not reopened.
- Did not touch `content/courses/nvidia-nim-in-production/` or any NIM file — out of this
  stream's scope, belongs to the sibling `tutorial-courses-nim-review` stream.
- Did not touch `tmp/tutorials/` source files — `RULING-065` §3 territory, untouched.
- Did not lower or reinterpret the 89 floor.
- Did not rewrite lesson 08 to add the interrupt-restart-idempotency gotcha, despite finding it
  a real, current best-practice gap — that's an addition, not a correction of a false claim,
  and RULING-069 §4 draws that line explicitly. Escalated by name in §2 above instead.
- Did not add `tools_condition` coverage to lesson 06 — judged a legitimate scope choice given
  the course's `create_agent`-first design, not a gap the charter asks this review to close.

## 5 — Channel audit (mandatory)

All decisions and the one open escalation (lesson 08's interrupt-restart idempotency gap) this
session are filed in this SOW; none were left in chat only. No ruling-request was needed —
RULING-069 already answers every fork this review hit; nothing here rises to a genuine operator
call beyond the one named, non-blocking escalation above.

## 6 — Resume pointer / stand-down

This chain's work is **complete for the charter as understood**: all 8 lessons + `_course.md`
checked against RULING-069 §2's full list, every claim verdicted, the one confirmed STALE
finding fixed and lint-clean, one UNCERTAIN-then-resolved item recorded with full reasoning,
one non-blocking best-practice escalation named. `restaufwand: 0` — nothing left undone against
this rev's own `done_when`. If the operator or a future pass wants the lesson-08
idempotency-note addition, that is new scope for a rev-b, not unfinished rev-a work.

`next_three_acts` for a hypothetical rev-b, if the escalation above is picked up: (1) re-read
`docs.langchain.com/oss/python/langgraph/human-in-the-loop`'s "rule of interrupts" section fresh
off disk before drafting (per `RULING-011 §0(a)`, do not trust this rev's memory of it);
(2) draft a short addition to lesson 08's "Deciding which nodes need this" section naming the
restart-from-top behavior and the idempotency rule, sized to stay inside the lesson's existing
8-15 minute band per `RULING-066`; (3) run the same author-then-editor-then-lint pipeline this
rev used, floor 89.

— `tutorial-courses-langgraph-review`, 2026-08-20
