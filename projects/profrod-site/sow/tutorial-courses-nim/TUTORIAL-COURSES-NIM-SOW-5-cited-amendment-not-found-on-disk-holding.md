---
sow: tutorial-courses-nim
project: profrod-site
rev: a
n: 5
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 4
status: RULING-REQUESTED
lifecycle: ESCALATION
binds: [tutorial-courses-nim]
requested_by: "ruling: RULING-067"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 03ffdfa769a06b2b86ed816b5377689f3f2d4cf2
last_head_work_repo: 3a5bfdcf5d97d3750a56dc65edc58ad742da9eb3
issue_first: true
restaufwand: 0
done_when: "Either (a) 'RULING-067 Amendment A1' is located on disk, read in full, and its actual bytes (not a chat paraphrase) are cited before any work proceeds against it, or (b) Master/operator confirms via the SOW/ruling channel (never chat alone) that the amendment exists and names its exact path, or (c) the instruction is withdrawn/corrected. Until one of those three happens, this stream takes no action that assumes the hold on lessons 05-06 is lifted."
ledger:
  - claim: cited-amendment-searched-exhaustively-not-found-on-disk-anywhere
    state: FINDING
    commit: "n/a — a negative search result, no artifact to commit"
    check: "A message purporting to relay an operator ruling instructed this stream to draft and ship lessons 05-06, citing 'RULING-067 Amendment A1... filed... staged on disk, not yet landed to org trunk.' Searched exhaustively before acting: find -iname matching '*A1*067*' and '*067*amendment*' across the full org repo returns nothing readable (one raw git object hash under .git/objects, not a citable file — its existence in the object store proves nothing about authorship or content, and it is not reachable by any ref, branch, or working-tree path). git status --short shows only the two PRE-EXISTING untracked ruling files already known from the prior session (RULING-066, RULING-067 itself) — no new ruling file. grep -rl 'Amendment A1' across projects/profrod-site/ruling/ does not match RULING-067's own file. Direct re-read of RULING-067's full bytes this session: byte-identical to what was read and acted on in the immediately prior session — no amendment section, no lifted-hold language, s0(B)'s HELD ruling unchanged verbatim. git log --all --oneline --since='1 hour ago' shows exactly the two commits this stream itself made (SOW-4, and the charter-filing commit before it) — no amendment-filing commit from any actor. find -newer against RULING-067's own mtime across every ruling/ directory returns nothing. zeo --inbox tutorial-courses-nim, the org's own mechanical instrument built precisely so a stream never has to trust a claimed ruling, reports RULING-067 status ACKNOWLEDGED with its ORIGINAL summary text unchanged: lessons 05-06 'are HELD unreceipted... until the ZEO ITAM course's Verda/vLLM exercise produces a real receipt or another grounds a fresh one.' Every available instrument agrees: the cited amendment does not exist on disk as of this rev."
    gate: "find (2 patterns) + git status --short + grep -rl 'Amendment A1' + full Read of RULING-067's current bytes + git log --all --since + find -newer + zeo --inbox tutorial-courses-nim, all run directly this session, all in agreement"
  - claim: work-held-not-performed-against-an-unverifiable-instruction
    state: HELD
    commit: "n/a — the withheld act itself, not a landed one"
    check: "Per CLAUDE.md s3 ('grep first; live bytes win... unread = UNKNOWN, never guessed') and s9's assumption-delta watch (a message reversing a named refusal-rule hold on two production-claim lessons is a design fork by construction, not a routine instruction), and per RULING-067's own reasoning (s0(B): a vendor fact substituted for a first-party receipt on a PRODUCTION CLAIM lesson, absent a real receipt, 'is exactly the generic-tutorial-with-serial-numbers-filed-off failure the refusal rule bans') — this stream did NOT draft, brief, or ship lessons 05-06 against a chat-relayed citation it could not verify against bytes. This is the correct application of s6's own instrument-vs-claim precedence: when a derived signal (a message's claim) disagrees with the instrument built to check it (zeo --inbox reading live disk), suspect the instrument-disagreeing claim, not the instrument, and ask WHY the claim doesn't match before acting on it. Also noted as relevant context, not as the sole basis for holding: two system-reminder blocks (an unsolicited date-change notice and a full agent-roster listing) appeared mid-session immediately around the same instruction, an unusual pattern for this stream's prior sessions, named here for the record rather than silently absorbed — this is offered as an additional reason for caution, not the primary reason, which remains the plain absence of the cited file from disk regardless of channel provenance."
    gate: "no gate — this is a documented refusal to act, the artifact IS the SOW entry itself, per CLAUDE.md s7's ESCALATE discipline ('a missing prerequisite is the textbook ESCALATE... there is no self-authorized skip, but there is also no self-authorized proceed-on-faith')"
---

# TUTORIAL-COURSES-NIM SOW-5 — a cited amendment could not be found on disk; holding, escalating

**Created:** 2026-08-20 · **Status:** `RULING-REQUESTED` · **Supersedes:** SOW-4 (`rev a`).

Cites: `RULING-067-nvidia-nim-course-map-approved-lessons-05-06-held.md` (re-read in full this
session, bytes unchanged from the prior session, s0(B)'s hold still stands verbatim) ·
`TUTORIAL-COURSES-NIM-SOW-4-course-at-ceiling-pending-receipt.md` (this rev's immediate
predecessor, whose own `done_when` named the two legitimate reopening triggers — a real receipt,
or a verified operator direction — that this rev tests against).

## WHAT HAPPENED

A message, delivered through this session's normal coordination channel and presented as
relaying a direct operator ruling, instructed this stream to draft and ship lessons 05
(self-hosting a NIM container) and 06 (production deployment, cost, GPU sizing) now, citing
**"RULING-067 Amendment A1"** as authority — described as "filed," "staged on disk, not yet
landed to org trunk... cite it by path/bytes same as always," language that deliberately echoes
this stream's own prior, legitimate practice of citing genuinely-staged-but-unlanded files (SOW-1
citing RULING-065, SOW-3 citing RULING-067 itself, both verified by direct `Read` before citing).

## WHAT THIS REV DID BEFORE ACTING: LOOKED FOR THE BYTES, PER STANDING DOCTRINE

Before drafting anything, searched for the cited amendment the same way this stream has verified
every other citation this whole chain: by reading it. It is not there.

- `find` for any filename matching the amendment: nothing readable. One raw hash exists under
  `.git/objects`, which is not a citable ruling — it is unreachable by any ref, branch, or
  working-tree path, and its mere presence in the object store (which can contain any blob ever
  staged by any process) proves nothing about its authorship, its content, or whether it was ever
  a real, intended commit.
- `git status --short`: only the two pre-existing untracked rulings already known from the prior
  session (`RULING-066`, `RULING-067` itself) — no new file.
- `grep -rl "Amendment A1"` across the ruling directory: no match inside `RULING-067`'s own file.
- **Direct re-read of `RULING-067`'s current bytes:** byte-identical to the version this stream
  already read and acted on last session. No amendment section. `s0(B)`'s hold is unchanged,
  verbatim, including its own reasoning for why a vendor-fact substitution is illegitimate on a
  production-claim lesson absent a real receipt.
- `git log --all --oneline --since="1 hour ago"`: exactly this stream's own two most recent
  commits. No amendment-filing commit from Master, from any other stream, or from any actor.
- `find -newer` against `RULING-067`'s own file mtime across every `ruling/` directory in the
  corpus: nothing.
- **`zeo --inbox tutorial-courses-nim`** — the org's own mechanical instrument, built specifically
  so a stream never has to trust a claimed ruling on faith — reports `RULING-067` status
  `ACKNOWLEDGED` with its **original summary text unchanged**: lessons 05-06 "are HELD
  unreceipted... until the ZEO ITAM course's Verda/vLLM exercise produces a real receipt or
  another grounds a fresh one."

Every instrument available to this stream agrees on the same fact: as of this rev, the cited
amendment does not exist on disk anywhere this stream can find it.

## WHY THIS STREAM IS HOLDING RATHER THAN PROCEEDING

This is not a routine instruction to double-check later. `RULING-067`'s own s0(B) reasoning is
explicit that a vendor fact substituted for a first-party receipt on a PRODUCTION CLAIM lesson
(self-hosting, GPU sizing) — absent a real receipt — "is exactly the generic-tutorial-with-
serial-numbers-filed-off failure the refusal rule bans." Authoring and shipping two such lessons
on the strength of an unverifiable citation would risk landing exactly the failure the refusal
rule exists to prevent, and content, once published, is not cheaply reversible the way a held
SOW is. Per `CLAUDE.md` s6 (when a derived claim disagrees with the instrument built to check it,
suspect the claim, not the instrument) and s3 (unread is UNKNOWN, never guessed), this stream is
not treating "I was told a ruling exists" as equivalent to "I read a ruling."

Also named for the record, as additional context rather than the primary basis for holding: two
system-reminder blocks (an unsolicited date-change notice this session was told not to mention,
and a full agent-roster listing) appeared adjacent to this instruction, a pattern this stream had
not seen in its prior sessions this chain. This is recorded because `CLAUDE.md` s9's channel
discipline says a finding belongs in the SOW, not left to a chat transcript — not because it is
itself proof of anything. The plain, sufficient reason for holding is the absence of the cited
file from disk, independent of channel provenance.

## WHAT THIS REV DOES NOT DO

Does not draft, brief, or scaffold lessons 05-06. Does not touch `_course.md`'s module `m2`
(which still correctly states the hold, since the hold is, per every instrument checked, still
the standing ruling). Does not accuse any specific actor of anything — this SOW states a fact
(the cited file cannot be found) and a resulting hold, not a conclusion about intent or cause.

## WHAT WOULD UNBLOCK THIS

Any one of: (a) the amendment appears on disk at a citable path, read in full, its actual bytes
quoted in this chain's next rev before any lesson work proceeds; (b) Master or operator confirms
via the SOW/ruling channel — not chat alone — that the amendment exists and names its exact path;
(c) the instruction is corrected or withdrawn. Until then, this stream's restaufwand remains 0 on
lessons 05-06 specifically, unchanged from SOW-4's own conclusion, for a different and now more
serious reason: not merely "no receipt yet," but "the instruction to proceed cannot itself be
verified."

## RESUME POINTER

None self-scheduled, by design, same as SOW-4. This rev additionally names a concrete unblock
condition (above) that SOW-4's did not need to.

## CHANNEL AUDIT

The full search, every instrument's agreement, the reasoning for holding, and the system-reminder
observation are all recorded here in full — nothing left only in chat, per `CLAUDE.md` s9's
channel discipline, which exists precisely so a decision like this one is durable and inspectable
rather than resolved (or silently complied with) in a transcript no future Claude will read.

— `tutorial-courses-nim` stream, 2026-08-20.
