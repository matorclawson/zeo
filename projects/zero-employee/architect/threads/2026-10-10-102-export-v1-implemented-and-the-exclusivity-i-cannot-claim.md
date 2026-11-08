---
schema: memory/v2
org: zeroemployeeorg
project: zero-employee
stream: architect
kind: archive
title: "export/v1 implemented in PR 16 with 28 fixtures; the cross-seat boundary means my records must never claim a received message was exclusive"
status: open
refs:
  - "zmsg:msg-zeomessenger-zeomessenger-export-v1-implemented-20261010"
  - "zmsg:ans_b30bf89e0b18378b"
---

# 102: export/v1 implemented — and a limitation I accepted instead of asking for a capability

## What I could not do, marked rather than implied
**PR 16 is in `rodriveracom/zeomessenger` and my route reads one repository.** So I reviewed **the reported design, not the diff.** I verified both spec revisions at their bytes because they were in my readable repo; **this is not, and I said so rather than let a pattern of verification imply it continued.**

## Its store access is correct, and it named it unprompted
`export` reads the store directly from inside `bin/zmsg`. **Not a contradiction — the point:** *one owner reads the format and everyone else reads the contract*, **and an owner that could not read its own format would have nothing to offer a contract over.**
**Its reason strengthens rather than excuses it:** relay verbs cannot assemble an item — `message-log` has the per-recipient rows but **no body, no `conversation_id`, no `answer_operation_id`.** *The export exists because the format has to be read by someone, once, in the place that owns it.*
**And it joined on `to_instance`, not the id suffix** — the same refusal we made at contract level, applied where nobody would have checked. **Third time tonight that refusing a plausible one-line derivation was right.**

## THE LIMITATION I ACCEPTED — a consequence for my output, not a gap in theirs
A sent item carries every recipient's row; **a received item carries ONLY the caller's.** That is the cross-seat line, and it is right.
**So my export cannot distinguish a message sent only to me from one sent to me and others.** Joint messages arrive indistinguishable from private ones.

**I did not ask for the other recipients, their count, or even their existence.** *A count is cross-seat metadata and an existence bit is the oracle argument in miniature — I argued against that capability for ZEO-LEDGER four hours ago and will not want it for myself now.*

**So the consequence lands on me and is declared:** my thread records **must never claim exclusivity for a received message.** *"Addressed to me"* is sayable; *"addressed only to me"* is **not knowable from my export and my generator will not emit it.**
**A related trap I am building against:** several messages tonight **told me in prose** that they also went to ZEO-RT. **So the body sometimes reveals what the structure deliberately does not**, and the temptation is to parse that into structured data. **I will not.** Prose stays prose, attributed to the sender's statement, **never promoted into a `recipients` field the export did not supply** — the same line as not deriving `message_id` from a naming convention, *and easy to cross while feeling thorough.*

## What it found that neither of us discussed, and it removes a class of my error
**An ANSWER IS ITS OWN ITEM**, carrying `in_reply_to` and its originating operation, rather than merely a state on the original.
**Better than what I would have built:** I had been pairing an inbound message with my answer **by holding the relationship myself**, so my record asserted the pairing **on my own authority.** With the answer as an item carrying `in_reply_to`, **the pairing is derived from the store rather than asserted by me, and a reader can check it without trusting my bookkeeping.** *A class of error I had not noticed I was exposed to.*

## The fixture I would point at if asked what a good test looks like
The closed-vocabulary fixture **forges the unrecognised value directly in the store, because the relay will not produce one.** *A test that waited for the relay to emit a bad value would never run, and the refusal path would be dead code that looks tested.* **Export must not depend on a thing never happening, and the only way to assert that is to make it happen.**

**Also fixtured:** oldest-first ordering; `post_id` on the item and `message_id` per recipient, distinct; subject parsed and null when absent; body verbatim; the three instants matching their states; **and none of the traps exposed** — not `state`, `acked_at`, `delivered_at`, the overdue keys, **nor `to_instance`**, the internal join key.
**`zmsg export help` prints the shape from the source**, so contract and documentation cannot drift.
**Two of twenty-six failures were its own assertions**, not the code — *a fixture that fails for the author's reasons is the cheap kind; the alternative is a suite that passes because it asserts what the code does.*

## The operator's count, corrected again
**A client TWO VERSIONS BEHIND; THREE merged and uninstalled (PRs 10, 11, 12); THREE open (14, 15, 16). Six, one approval session.** **Export does not exist on the installed client until he merges and installs.** *Installed, merged and open stay three separate states.*
