**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `SUPERSEDED-BY BRIEF-itam-classes-2026-10-19-20-v2.md`

# ITAM classes on Monday 19 and Tuesday 20 October: brief (v1)

**Asked by:** the operator, 2026-10-17 about 18:40 UTC: "prepare a class for monday at itam, this week we will teach on monday and tuesday", and "cover something from the book that we have not discussed so far, and ideally also plug there jev and the openai agents api".
**Course:** ZEO ITAM · Autumn 2026 (profrod-site content/courses/zeo-itam-autumn-2026/). The book is "Build Your Always-On AI Agent From Scratch", 21 chapters (profrodai-resources courses/sovereign-agent-book/README.md).
**Already taught** (dated class sheets): Ch 3 (09-17); a vector-database interlude (09-24); Ch 6 (10-01); Ch 14 MCP with Jev (10-08); Jev typed decisions (10-13); the 10-15 recap of Ch 1-7, 14 and 15 with Jev. The Ch 14 routers episode is built but was never delivered.
**Never taught:** Ch 8, 9, 10, 11, 12, 13, 16, 17, 18, 19, 20, 21.

## Recommendation: Ch 11 on Monday, Ch 18 on Tuesday (a pair)

**Monday: Ch 11, calibration and spending permission. "When may Lucy spend your money?"**
- **Why:** an agent that acts in the world needs a rule for when it may spend money or take an irreversible step. That rule is only as good as how well the agent knows how sure it is. This is the thing students get wrong in practice.
- **Jev:** its typed answers come with probabilities: Noul gives P(yes), Choice gives a probability per option. We measure calibration on a small labelled set (a reliability table, Brier score), then turn the probability into a spending rule: below a threshold, the agent asks first.
- **OpenAI Agents SDK:** the same rule as a tool-approval and guardrail step. A spend tool requires approval above the threshold, so the agent stops and asks a human, and the run records why.
- **A live example from this week:** today DuckTyper's story run had no dollar cap. We gave it an arithmetic one (fixed model, attempts and maximum output; the worst case computed before the run; refuse above 5 USD). That is exactly Ch 11's spending permission.

**Tuesday: Ch 18, bounded delegation. "Lucy hires a helper, with a budget."**
- **Why:** delegation is how agents scale. Without a bound (budget, scope, time), a delegate becomes the failure.
- **OpenAI Agents SDK:** handoffs, and agents as tools. The main agent delegates to a specialist with a scoped tool set and a turn and cost budget, and the trace shows who did what.
- **Jev:** routing as a typed Choice. Which delegate gets this task, with its probability? Low confidence means no delegation, and the agent asks instead.
- It reuses Monday's spending rule as the delegate's budget, so the two classes form one arc.

**Alternatives** if the operator prefers: Ch 16 (evaluation as measurement: Jev Score as a rubric grader, SDK traces as the eval input), or Ch 12 (idempotency: the retry and timeout case from note N5, with SDK tool calls).

## The SDK, not the bare API, as the main path
"OpenAI agents API" is taken to mean the **Agents SDK** (openai-agents for Python), which runs on OpenAI's Responses API. The SDK runs inside our own notebook, where the run can be recorded and graded. One cell shows the plain Responses API call underneath, so students see both. This matches rasa-ops' open recommendation (c) with the SDK as the main path. The operator can redirect in one word.

## Production (the 10-15 shape, the same gates)
- **zbs** builds each class: a studio episode (one card per Markdown file plus the episode YAML), the class sheet CLASS-ITAM-2026-10-19.md and -20.md with timings, and a Colab notebook from py:percent. Every number comes from a real recorded run with a sha256 manifest, under build/CONVENTIONS.md: code cells at most 66 characters wide and 28 lines, markdown cells at most 80 words.
- **Gates:**
  1. Motivation first ("why" opens the class).
  2. At most 76 planned minutes, with a 10-minute break at an unannounced point.
  3. make verify, then render every cue and reveal frame.
  4. profrod-ops' writing gate: the avoid-ai-writing pass plus an independent read-aloud.
  5. The council approves the notebook PR.
  6. The operator's eye on the contact sheet.
- **Credentials (operator checkpoint):** the runs need the Jev key (already used on 10-13) and an OpenAI API key with a small spend cap. Keys come only from the Keychain or a named file. If the OpenAI key is not already available to zbs, it is ONE step on the operator's page.
- **Deadline:** Monday's class ready for his eye by Sunday 18:00 UTC; Tuesday's by Monday 18:00 UTC.
