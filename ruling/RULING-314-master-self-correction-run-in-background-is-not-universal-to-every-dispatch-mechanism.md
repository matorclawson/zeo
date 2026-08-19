---
ruling: "314"
title: "Self-correction to RULING-308: 'run_in_background: true is universal to
  any agent on this harness' was OVERCLAIMED. Behaviorally tested, not merely
  re-read from tool text: an in-process subagent (spawned via the Agent tool)
  does NOT receive an unprompted task-notification for its own backgrounded
  Bash call -- confirmed twice, had to actively read the output file itself.
  A separately-launched peer session (tmux-style, the mechanism the real
  SOW-5 incidents almost certainly used) DOES receive a real, unprompted
  notification -- confirmed once, live, by an idle peer session run as a
  clean test. Net: RULING-308's PRESCRIBED FIX (teach zeo-stream.md to trust
  run_in_background) remains correct for the real-world failure mode it was
  written for; its CLAIM about universality across every dispatch mechanism
  was not tested before being asserted and is now known false for at least
  one real path. Narrowed, not retracted."
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator, live in-session (2026-08-19): 'ok but don't we need a
  task notification subprocess or some form of observer pattern?' -- a
  question that correctly pushed on a claim this seat had not actually
  behaviorally tested before ruling on it"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [all-streams]
binds-class: roster
conformance: "roles/agents/zeo-stream.md's RULING-308 section gets one
  qualifying sentence naming the confirmed exception; RULING-308's own
  frontmatter title is not edited (append-don't-revert, same discipline as
  every other correction this session) but this ruling is the receipt a
  future reader finds via a corpus-wide RULING-308 search"
genre: ruling
---

# RULING-314 — Master's own claim, tested and narrowed, not just re-asserted

## 0 — what prompted this

The operator asked, after RULING-308 landed: "don't we need a task notification
subprocess or some form of observer pattern?" This was not a rhetorical
challenge to wave off — it named exactly the thing RULING-308's own §1 had NOT
done: `run_in_background`'s "universal to any agent" claim was verified by
reading the Bash tool's own description TEXT, never by actually running the
experiment on an agent other than this one. Textual verification and
behavioral verification are not the same act, and this corpus's own standing
doctrine says so (RULING-020's own distinction, cited by this same seat
earlier this session while reviewing a different peer's claim — this ruling
applies that same standard to its own prior output, not just to others').

## 1 — what was actually tested, this time behaviorally

**Test 1, in-process subagent (spawned via this session's own `Agent` tool,
`general-purpose` type):** launched `sleep 15 && echo DONE-MARKER-12345` with
`run_in_background: true`, instructed not to poll. Result, twice independently
(the agent was resumed and asked to check a second time): the command
genuinely completed (`DONE-MARKER-12345` present in the output file), but
**no `<task-notification>` or equivalent ever arrived unprompted**. The agent
had to actively `Read` the output file itself, using a path it happened to
still hold from the original launch response, to learn the command had
finished. Its own tool descriptions, read directly by the agent under test,
say nothing distinguishing subagent from top-level delivery — the silence in
the text is itself notable, since RULING-308 read that same silence and
inferred "universal" from it rather than "untested for this path."

**Test 2, separately-launched peer session** (`org-83`, a genuinely distinct
Claude Code process on this machine, dispatched the way `roles/BOOT-MASTER.md`
s(LAUNCHING A SESSION) documents — `tmux new` + `claude --agent <seat>` — the
mechanism the real SOW-5 incidents almost certainly used, since a multi-hour
production render is not something Master would dispatch as a lightweight
in-process subagent call): same test, same instructions, run cold by an
uninvolved idle peer. Result: **a real `<task-notification>` arrived
unprompted**, carrying task-id, output path, status `completed`, exit code 0 —
no polling, no manual check, exactly as `run_in_background`'s own description
promises.

## 2 — what this means for RULING-308

**The prescribed fix survives.** `zeo-stream.md`'s new section teaches
`run_in_background: true` and trusting the resulting notification. Streams in
this corpus's actual production incidents (the covers/screenwriter dispatches
SOW-5 evidenced) are dispatched as separately-launched sessions, the exact
path Test 2 confirmed works. The doctrine fix is not broken.

**The claim was overclaimed and is corrected here.** "Universal to any agent
on this harness" is false for at least one real, in-use dispatch path (an
in-process subagent spawned via the `Agent` tool). RULING-308's own text is
not edited — append-don't-revert, same discipline as every prior correction
this session — but a future reader who finds RULING-308 should also find
this ruling via a corpus-wide `RULING-308` search, and the seat definition
itself carries the narrowed claim directly (§3).

**What remains genuinely untested, named plainly rather than glossed over
a second time:** whether an in-process subagent's LACK of notification is a
permanent architectural property or something that could be fixed (e.g. by
the parent polling on the subagent's behalf, or a future harness change) is
outside this seat's ability to determine from two behavioral samples. This
ruling does not claim to have found the deepest cause, only to have replaced
an untested assertion with two real, independently-run tests and drawn the
narrower conclusion those tests actually support.

## 3 — the correction, landed

`roles/agents/zeo-stream.md`'s `RULING-308` section gains one qualifying
sentence: `run_in_background`'s notification is confirmed reliable for a
stream dispatched as its own session (the real, documented spawn path this
seat's own doctrine uses) — not confirmed for an in-process subagent a
session spawns internally, which is a different mechanism most streams in
this corpus do not use to dispatch their own long-running work in the first
place. This keeps the fix's practical instruction unchanged (still: use
`run_in_background: true`, still: trust the notification) while no longer
asserting a universality this seat never tested before RULING-308 first
claimed it.

## 4 — reception

Owed by: `roles/agents/zeo-stream.md` (the qualifying sentence, this ruling's
conformance item). The operator, whose direct question is the reason this
correction exists rather than an unexamined claim standing unchallenged.
No further act owed by `agent-alignment` or `ducktyper` — this narrows
RULING-308's own text, it does not reopen the underlying stall pattern,
which remains correctly fixed for the dispatch mechanism that actually
produced it.

## CHANNEL AUDIT

Two behavioral tests run this correction, not text re-read a second time:
an in-process subagent (twice, via `Agent`/`SendMessage` resume) and a
genuinely separate idle peer session (`org-83`, once, live). Both reported
factually, first-person, with no speculation asked for or accepted beyond
what each agent could actually observe in its own transcript. The
architectural question of WHY delivery differs (permanently, or fixably) is
named as unresolved in §2, not answered past what two samples can support.

— zero-employee Master, 2026-08-19
