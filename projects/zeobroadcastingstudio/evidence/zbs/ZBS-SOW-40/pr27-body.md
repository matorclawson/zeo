This fixes a ZBS error in the Office Hours episode `rasa/2026-09-23-mantle-context`, found while drafting the Agent Concepts series. It's recorded in ZBS-SOW-37 §4.

**The error.** Card 11 ("The fix is one key") showed a skill-level `requires: "session.project.authenticated"`. Mantle's reference says: "Skill-level `requires` is not supported. Use `precondition` when another skill must run first" (`reference/skill-md`). The `skills` overview page says the opposite (a root `requires` "gates the whole skill"); the card followed the overview.

**The fix.** The card now shows the documented form, with every line copied verbatim from the reference pages:
- `precondition: customer_authenticated` in the skill's frontmatter;
- the `orchestrator.preconditions` binding in `agent.yml`, with `satisfied_when: session.project.authenticated` and `resolve_with: authentication`.

**What else changed on the card:**
- The step text and notes now describe what happens: the skill stays in routing, and the engine parks it and calls `authentication` until the key is set.
- It has a third step for the binding.
- The episode gains an evidence entry for the two reference pages, read 2026-09-26.

**Checks:**
- `content:lint` for this episode: no findings.
- `content:market`: pass.
- The card renders in all three steps. ZBS looked at them; the 11 lines fit the wide code panel.

The R-41 record follows as a comment.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01TtP5jfMzS8quR7kJbkniCh
