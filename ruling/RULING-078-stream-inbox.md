---
ruling: "078"
title: "The stream inbox - unread rulings addressed to a stream print in the output that stream is ALREADY generating, self-lint and pre-commit becoming delivery moments at zero operator turns, the receipt staying the citation so the inbox self-empties and no acked_by field is ever created, WARN-never-BLOCK with one exception at stand-down where unread mail must be cited or handed to the successor, NO new announcements genre because rulings and charter amendments already are the channel, and the work folding into the --triage build that already computes it"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: operator directive 2026-07-23 (shorten the information flow; the operator should not be relaying Master's rulings to little Claudes; can the hook notify them)
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
cosign: "org-scope, changes how every stream receives law. Rides the Sparring bundle. The operator's relay burden is the recorded ground."
binds: [all-streams, master, ds-6]
genre: ruling
---
# RULING-078 - the mail rides the output the stream already asked for

## 0 - THE PROBLEM, named exactly
Every ruling currently reaches its stream through the OPERATOR: a Master writes "relay
this", the operator carries it into another session by hand. That is a human bottleneck
on the org's only feedback loop, it scales with the number of streams times the number of
rulings, and it fails silently - an unrelayed ruling is indistinguishable, from the
stream's side, from a ruling that was never made. The board reports the backlog (34
ruled-but-maybe-unread at this filing) and reports it to a file nobody opens mid-session.

## 1 - THE CONSTRAINT THAT DETERMINES THE DESIGN
A Claude has NO input channel except the operator's paste. It cannot read a file, poll a
queue, or receive a signal; it writes a block, the operator runs it, and the OUTPUT comes
back. Therefore a notification can only arrive at one of two moments: the boot paste, or
the output of a block the Claude already wrote. THE SECOND ONE IS FREE. Streams run
blocks constantly, and two of those runs are MANDATORY - the self-lint before filing (s5,
binding) and the commit (SOW-COMMIT). Print the mail there and it arrives with no extra
operator turn, no new artifact, and no new habit for anyone to forget.

## 2 - THE MECHANISM (existing logic, missing projection)
`sow-lint <path>` and the pre-commit hook BOTH print, for the stream owning the file(s)
in question, an INBOX block:
```
INBOX for <stream> - 2 rulings addressed to you, uncited:
  RULING-077  governance-layer/ruling/RULING-077-enforcement-checks.md  (binds you)
  RULING-052  ruling/RULING-052-terminal-state.md  (answers your SOW-04)
  Cite them in your next filing; the citation is the receipt.
```
ADDRESSED means either: the ruling's `requested_by` names a SOW of this stream, OR its
`binds:` names this stream (or all-streams). UNCITED means: no SOW in this stream's dir
filed AFTER the ruling landed cites that number. Both computations EXIST TODAY in
`cli.py _inbox` and `core.py answered_by`/`check_resolved_by` - this is projection, not
new classification, exactly as ARCHIVE-ARCH SOW-13 found for --triage. Print nothing when
the inbox is empty; silence is the common case and noise is how a banner gets ignored.

## 3 - THE RECEIPT REMAINS THE CITATION - and there is still no acked_by
The inbox EMPTIES ITSELF when the stream's next SOW cites the ruling, because that
citation is already the receipt in doctrine. NO `acked_by:` FIELD IS EVER CREATED: it
would be a kanban card - a separate act from the work, so nobody does it and it rots -
and this org refused it once already on that exact reasoning (SOW-22's diagnosis, carried
in every boot doc). The inbox is a VIEW over acts that already happen. If a stream never
cites, the inbox keeps saying so, and that persistence is the signal.

## 4 - WARN, NEVER BLOCK - with one exception, and its reason
The inbox PRINTS. It does not fail a lint or refuse a commit: blocking work because mail
is unread would trap a stream mid-block over something it can read in one command, and a
gate that punishes the obedient is worse than no gate (RULING-077 s5's rule, applied
here).
THE ONE EXCEPTION: at STAND-DOWN (HANDOVER, or CLOSEOUT without a relieving ruling),
unread mail must be EITHER cited in that filing OR listed in `next_three_acts` so the
successor inherits it. A stream that hands off with unread rulings hands off an invisible
debt, and the successor pays it as a surprise three blocks in. This composes with
RULING-077 s2's `--standdown-check`: same check, one more condition, and satisfying it
costs one line.

## 5 - NO NEW ANNOUNCEMENTS GENRE (the tempting wrong answer)
A free-text announcements channel is REJECTED. This org's genres are settled: a CHARTER
assigns, a SOW records, a RULING binds, LEARNINGS teaches - and a Master with something
to tell a stream is always filing one of them. A fifth genre would be prose with no gate,
no schema, and no receipt, and it would immediately become the place decisions go to
avoid being rulings - the chat-leak this corpus closed at s9 CHANNEL-DISCIPLINE, rebuilt
inside the tool. THE INBOX PROJECTS THE EXISTING GENRES AND CREATES NOTHING.
Consequence a Master must accept: if you want a stream to know something, FILE IT. The
inbox delivers filings, not intentions.

## 6 - WHERE THE WORK GOES
It folds into DS-6 QUEUE ITEM 2 (`--triage` + board-echo, RULING-060) - the same
`_inbox` computation, the same SOW, one build. It does not become a fourth item, and it
does not move ahead of `--migrate`. The hook half is the same one-line invocation
RULING-077 s3 already adds.
SCOPE HONESTLY STATED: this removes the operator from relaying CONTENT. It does not
remove the operator from SPAWNING - a new incarnation still needs a human to start it and
paste its boot. The bottleneck this closes is the recurring one, not the structural one.

## 7 - RECEPTION
DS-6: s2 and s4 fold into item 2's SOW; cite this ruling there. All Masters: your rulings
now reach their streams without you asking for a relay - which raises the standard on
`requested_by` and `binds:` being EXACT, because a misaddressed ruling now silently
misses its reader instead of being hand-carried past the error. All streams: when the
inbox prints, read the file and cite it; that is the whole protocol.

- GOVERNANCE Master, 2026-07-23
