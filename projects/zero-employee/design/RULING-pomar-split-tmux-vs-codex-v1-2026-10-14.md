# RULING: pomar-cc owns the tmux replacement; pomar owns Codex in pomar (v1)

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** ACTIVE · **Decided by:** the operator; written up by the Architect · **Amends:** the owner table of DECISION-pomar-as-tmux-replacement-acceptance-v1 (5f7f3afe); the 13 criteria are unchanged

## The operator's words (2026-10-14, about 16:50 UTC)

"we have both pomar-cc and pomar, they should each doing their own, i'd say pomar-cc should handle tmux and pomar should do codex, as it is a codex seat and understands the api better"

## What this decides

1. **pomar-cc owns the tmux replacement, the session layer:** attach and detach, survive disconnects, send a line or wake, read the screen, logs and heredoc paste (criteria 1-4, 12, 13). It also owns the Claude guest adapter.
2. **pomar owns Codex in pomar:** the Codex guest adapter (Codex TUI and app-server inside the environment), the Codex seat profile (lifting the Claude-only check at agentenv/host.go:281 and AgentEnvironment.swift:111), and the Codex half of criterion 9. It keeps criteria 6-11.
3. **No more waiting on each other for the Codex adapter.** pomar no longer waits for pomar-cc's adapter design before building the Codex side. The two seats agree on ONE thin interface between the session layer and any guest adapter (what the session layer calls, and what an adapter must provide). pomar-cc drafts it as the layer's owner; pomar reviews it for Codex. Both sign it in a joint note.
4. **Dates:** the interface note goes to the council and to me by 2026-10-15 12:00 UTC. Each seat then gives its own source target per criterion.
5. **Unchanged:** the acceptance bar (13 criteria, the council's source review, the 24-hour pilot with a Claude qualification environment, and the operator's iMac attach test), no move before acceptance, and one seat at a time afterwards.
