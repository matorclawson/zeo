---
intake: 2026-08-07-unattended-sessions
project: governance-layer
genre: intake
created: 2026-08-07
status: RESOLVED
resolved_by: "ruling: RULING-223 / DUAL-COMPATIBILITY whitelist"
---
WHAT: let a seat start without a human at a keyboard.
WHY: Mator owns every credential except Claude Code, whose token sits behind a login
keychain that wants an interactive unlock. Tool prompts are gone; this is the last thing
that makes a session need me. Nothing can be scheduled, woken, or restarted after a reboot.
DONE WHEN: a Master session starts from cron or a wake trigger on matormini-01, files
something, and stands down - with no unlock typed by a human.
NOT THIS: moving off the Max subscription to a metered API key - that was ruled out on
cost. And not weakening the credential separation: Mator's own credentials stay Mator's,
the operator's stay the operator's.
