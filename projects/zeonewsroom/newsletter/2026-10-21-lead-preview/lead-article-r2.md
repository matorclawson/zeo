# When the model writes the workflow, review the budget and the hand-offs

*This week's lead* | By the Rasa team, from a talk reported on 13 October 2026

**Anthropic's dynamic workflows let a model plan its own team of agents. Rasa's flows start from a plan you write. The useful question for your assistant is which step gets which.**

![How to choose a useful first task for an AI agent](https://rasa.community/og/guides/choose-an-agent-workflow.webp)

If your assistant can change a booking, move money or close an account, someone will soon ask whether the model can plan the work by itself. Last week that question got a concrete answer from a stage. At AI Engineer New York on 13 October, Anthropic's CJ Avilla and Harrison Stall presented dynamic workflows, which they called flows, as [Latent.Space reported](https://open.substack.com/pub/swyx/p/claude-dynamic-workflows). Anthropic's [documentation](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration), which marks the feature as beta, puts the difference plainly. With subagents, the agent delegates tasks itself and reads what each one reports. With dynamic workflows, it writes a workflow: a program that runs many agents in the background and combines their results.

Rasa uses the same word for a plan the developer writes. In the [Rasa documentation](https://rasa.com/docs/pro/build/writing-flows), a flow is a structured sequence of steps for completing a specific user goal, and the assistant's language model parses the request into structured commands while flows keep the assistant to rules and processes. The same page says flows support three approaches: prescriptive steps, autonomous steps, and hybrid flows that combine both. So the word now covers a plan you write before launch and a plan the model writes while it runs.

### What changes when the model writes the plan

Anthropic's documentation says every agent in a run uses tokens, so it advises setting a session budget that caps spend, runs included. Runs pause when the budget is reached. You can follow a run by its phases and read each agent's thread. The developer still decides whether the agent may use workflows at all, and can tell it in the system prompt when to use one.

The talk added details, as reported. The model does not know its budget while it runs. Asked how many agents a task needs, Stall's answer was evals and lower defaults. Avilla said flows cost much more than a single agent on their stock-watchlist example, and also found more of the details.

Read together, that describes a different kind of review. With a plan the model writes, there is no flow file to read before launch. You review the limits you set in advance and the hand-offs you read afterwards. That is a fair trade for some work and a poor one for others.

### Choose per step, not per product

Because Rasa flows can be prescriptive, autonomous or a hybrid, the choice is a design decision you can take for each step of a flow. This is our rule of thumb, not Rasa's documented guidance, for your next planning meeting:

- **The step cannot be undone** (a charge, a booking change, a closed account): you write it, before launch. Review the flow, enforce the required checks inside the tool or system of record that makes the change, and keep a test that fails when a check is removed.
- **The step reads or researches** and a wrong answer can be caught: the model may plan it, inside a budget. Review the budget, the hand-off record and an evaluation set.
- **The step mixes both**: keep your steps around the model's planning, and enforce the write's checks in the tool or system of record.

In the guide's fictional Horizon Travel example, the assistant helps a signed-in traveller find the applicable conditions for an existing booking and request a human-assisted change. It may explain retrieved policy, but it may not charge a fee or change the booking. That is a worked boundary, not a measured result or a capability a Rasa configuration enforces automatically.

### Three things to do before the first run

Set a session budget and a stopping rule before the first run. Do not rely on the model to track its remaining budget. Ask where the record of each hand-off lives before you need it in an incident. And write the one-page scope brief that says which actions the agent may never take. Rasa's guide on [choosing a useful first task](https://rasa.community/library/guides/choose-an-agent-workflow/) has a worked template, and the [guarded-action tutorial](https://rasa.community/library/tutorials/guarding-irreversible-actions/) covers the steps that cannot be undone.

### What we do not know

Our account of the talk is second hand, from Latent.Space, and Anthropic's documentation is in beta and may change. We have not run Anthropic's flows, and the talk gave no measured results beyond the presenters' own comparison on a small example. The Rasa side describes what the Rasa Pro documentation says today. If you try either approach on a real workflow, tell the community what the budget and the hand-offs looked like. That is the evidence this field is short of.

## Three things to take away

1. If the model writes the plan, you review limits and hand-offs, not a flow file.
2. Decide per step: you write what cannot be undone, the model may plan what can be checked.
3. Set a budget, a stopping rule and a hand-off record before the first run.

[Choose your first task](https://rasa.community/library/guides/choose-an-agent-workflow/)

## Sources

- Anthropic, Multiagent orchestration (Claude Platform Docs, beta), fetched 2026-10-21: https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration
- dt-library receiver item 9297bf50e0ec8e921f034f8426875a22530c68f664b5659fa40683cbdce13cab (Latent.Space, Richard MacManus, newsletter 12/13 Oct 2026), paraphrased with attribution, no quotes; not an admitted item: https://open.substack.com/pub/swyx/p/claude-dynamic-workflows
- Rasa, Writing Flows, fetched 2026-10-21: https://rasa.com/docs/pro/build/writing-flows
- https://rasa.community/library/guides/choose-an-agent-workflow/
- https://rasa.community/library/tutorials/guarding-irreversible-actions/
