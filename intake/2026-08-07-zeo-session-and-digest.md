---
intake: 2026-08-07-zeo-session-and-digest
project: governance-layer
genre: intake
created: 2026-08-07
status: CHARTERED   # -> projects/governance-layer/sow/ds-6/DS6-CHARTER-03-the-unbuilt-rulings-register.md item 4, GOVERNANCE Master 2026-08-07. Body untouched (append-only, operator-verbatim).
---
WHAT: two verbs. `zeo --digest` replaces tools/hooks/zeo-digest.sh, and `zeo --session <name>`
launches a seat with the tmux-then-unlock-then-cd-then-claude order baked in.
WHY: both are rules that currently live in a chat message and a loose script, and today proved
what happens to those - the launch order was paid for three times, the digest exists only
because someone remembers to run it, and the operator has no way to review a session without
being told the incantation. A rule in the tool is a rule; a rule in a message is a suggestion.
DONE WHEN: `zeo --digest` prints the session-bounded report from any repo, and
`zeo --session governance` opens a working seat with no unlock typed in the wrong place -
both verified by running them, and both named in the runbook and the boot docs.
NOT THIS: not a wrapper that hides what it runs - a seat and an operator must both still be
able to see the tmux and the claude invocation. Not a scheduler: `--session` opens a session,
it does not decide when one should run. And not the keychain problem itself, which is filed
separately at intake/2026-08-07-unattended-sessions.md.
