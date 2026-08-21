# Source material — Rasa Heroes office-hours call, local vs global tools + memory boundaries

Operator-supplied transcript summary + raw transcript, 2026-08-20. Use this as the
factual substrate for a brand-new content brief. Do not invent facts beyond what's here;
where content needs a concrete example, prefer the ones already present below
(get-customer-info as a global tool, transfer-money as a skill with local tools, the
bank-department-re-authentication scenario, the authenticated/preferred-language/
customer-ID project-memory example).

## Summary

### Local vs Global Tools

- Why it came up: Rod's own agent had tools that should have been local but were
  global — Dash (Rasa PM/eng) flagged it.
- Skill as the unit: skills are meant to be composable and portable across agents;
  tools encapsulate what a skill can do.
- Local tools live in a skill's own tools folder and are relevant to that skill alone.
  Porting the skill to another agent needs nothing fetched or discovered — everything
  is inside the folder.
- Global tools live in a Python file at the project root and are imported explicitly by
  each skill that uses them. Example: a get-customer-info tool shared across skills,
  with an explicit boundary on what each skill needs.
- Multi-team rationale: enterprise agents are built by several teams each contributing
  skills, so bounded working areas reduce conflicts.
- Decision rule: make a tool global when multiple skills call it and it's skill-agnostic
  (e.g. end-user-facing info retrieval).
- Design choice: global tools were chosen over always-local-plus-import because shared
  tools stay explicit and discoverable at the project root.
- No type limits: tools can be MCP tools or regular ones.
- MCP servers coming: hook up MCP servers and import remote tools, expected soon.
- Rod's scenario: a tool that shouldn't be exposed to every skill because it accesses a
  sensitive system — Dash's answer is the same rule of thumb (relevant to one skill only
  → local).
- Feedback invited: if most of a builder's tools end up global, Dash wants to know — it
  would question the purpose of local tools.

### Memory and State

- Rod's scenario: bank calls where each department re-authenticates the user — no
  delegation or state sharing between systems (the pain point this maps onto).
- Two memory layers: project memory (widely shared, end-user facts) and skill-scoped
  memory (skill-specific state).
- Project memory: facts like authenticated, preferred language, customer ID; all skills
  can read and write it.
- Immutable once written (within a session): a skill that sets authenticated to true
  keeps it true for the rest of the session, so later skills skip re-authentication.
- Skill-scoped memory: split into public (readable by other skills) and private (e.g.
  PII the skill itself generates).
- Enforced boundaries: the runtime enforces these memory boundaries — the agent cannot
  bypass them.
- Portability payoff: explicit project/public/private memory plus explicit tools make a
  skill folder portable between agents.
- More coming: more functionality is being wrapped as skills over time.

## Tone / register notes for adaptation

This is a technical office-hours Q&A between a practitioner (Rod) and a vendor PM/eng
(Dash), not marketing copy. The useful narrative hook for Ducktyper's cast is the
concrete failure mode Rod names: **a tool that should have been scoped to one skill was
instead globally visible**, and the fix is a portability/boundary discipline — local
tools live inside the skill folder, global tools live at the project root and are
explicitly imported. The bank-department-re-authentication anecdote is the natural
second beat: state that should carry across a conversation (authenticated) didn't,
because there was no shared memory layer — Maestro's project-memory/skill-memory split
directly answers that.
