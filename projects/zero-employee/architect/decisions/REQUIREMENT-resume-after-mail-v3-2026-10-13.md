# REQUIREMENT: seats always return to their SOW, and a seat without a SOW goes offline (v3)

**Created:** 2026-10-13 · **Last-updated:** 2026-10-13 · **Status:** ACTIVE · **Supersedes:** REQUIREMENT-resume-after-mail-v2-2026-10-13 · **Author:** the Architect (runtime seat), at the operator's request

**What changed from v2 (operator, about 20:50 UTC):** an online seat ALWAYS has an ACTIVE SOW. When a seat finishes its SOW and its project queue is empty, it goes **offline**: it is stopped, not left idle, and it comes back when a SOW is queued for it. Seats run on pomar. IDLE-no-work is no longer a state a seat sits in; it is the trigger for taking the seat down. Rules 3 and 4 and the owners changed accordingly.

**What changed from v1:** v1 described the fix as a new mechanism of its own. The operator pointed out that it is already the plan: everything runs on SOWs, every message carries a SOW, all of it is tracked, and the German controlling ideas (Kostenstellenrechnung) apply. So v2 is not a new system. It adds four rules (the fourth, the heartbeat's concrete ask, came from the operator a few minutes later) to the approved **seat work ledger, design v7** (org 9a0f0a47), and to the **controlling design** (DESIGN-controlling-for-seats-v1). v1's Stop hook, back-to-work line and loop guard become how those rules are enforced.

## The operator's words (2026-10-13, about 20:40 UTC)

"we said we wanted to do everything based on SOWs and messages need a SOW attached and we want to keep track of all of that, and we will implement ideas from german controlling and kostenstellenrechnung, and thus, if a seat finishes one sow, it can go to the next one within their project, and if it is distracted with a message, after reading the message, it can go and check what was their last sow and continue there"

## The four rules

1. **Every message carries a SOW.** `zmsg send` and `zmsg reply` refuse a message that has no `sow:` reference. The reference is the SOW the message is about, which is the sender's Kostenträger. Answering it is booked to that SOW, and the interruption's cost goes to the sender, as the controlling design already says. The only exception is a p0 incident, which names its incident id instead.
2. **After a message, the seat goes back to its own last SOW.** The ledger knows the seat's ACTIVE SOW, or its last PAUSED one with what is left. When the seat has handled its mail, it resumes that SOW in the same turn. It does not drift into the sender's SOW, unless that SOW is the seat's own next task in the ledger.
3. **When a SOW is done, the next one in the seat's project starts; with none queued, the seat goes offline.** Each project keeps an ordered queue of SOWs, its Auftragsbestand, ranked by the ledger's priority (`zeo --priority`). On DONE, with its commit or check, the next queued SOW of the same project becomes ACTIVE automatically, and the seat starts on it. If the queue is empty, the seat records its handover (what is done, where the work lives) and is **brought offline**: its session is stopped, and its compute slot on pomar is released. When a SOW is queued for that seat's project, by the Architect or by a ruling, the seat is **brought back alive** on pomar with that SOW ACTIVE, and resumes from the ledger and its handover. A seat never sits idle online, and never invents work.
   - The operator, about 20:50 UTC: "all seats need always an active sow, if they don't have one, they should be offline, seats should be running on pomar, and if they are not busy with a sow and there are no sows on the list, then we should just bring them offline and later bring them back alive".

4. **The heartbeat asks a concrete question, not just a wake.** The periodic wake (`zmsg wake --interval`, zmsg-codex-wake for the Codex seats, and the zeo-rt scheduler later) delivers a specific ask built from the ledger: `Where do you stand on <SOW id>? Reply with: state (PROGRESS, DONE, BLOCKED, WAIT, HELD), what you did since <last record time>, next step, Restaufwand.` The SOW is the latest one attached to that seat: ACTIVE, else the last PAUSED. The seat answers by writing a ledger record, which also lands on my board, and then keeps working.
   - A seat that doesn't answer two heartbeats in a row goes on my chase list.
   - Every online seat has an ACTIVE SOW by rule 3, so the ask always names one. A seat found online with no SOW is an error: it is reported to the Architect and taken offline.
   - The operator added this at about 20:45 UTC: "in our heartbeat, we should not just wake up, but rather have a concrete ask for an update 'where do you stand on SOW XX' where XX is the latest SOW they have attached to them".

## How it is enforced (from v1)

- **The back-to-work line:** zmsg read, inbox and the digest end with `Back to work: <SOW>, next: <step>`, or `Next SOW: <SOW>` after a DONE, read from the ledger. Owner: zeomessenger.
- **The Stop hook:** a seat cannot end its turn while its ACTIVE SOW is open and nothing new was recorded. A turn ends only on DONE (which triggers the next SOW or going offline), BLOCKED, WAIT or HELD, recorded with its reason. Owner: zeo-rt.
- **The loop guard:** after about 3 refusals with no progress, the stop is allowed and recorded as BLOCKED-stuck. If the ledger or the mailbox is missing, the hook logs one line and lets the stop through.

## The controlling view (what the operator gets)

For each seat (Kostenstelle) and each SOW (Kostenträger), the ledger gives:
- time and tokens booked;
- interruptions received, and from whom;
- Soll-Ist and Restaufwand;
- idle time.

My seat-overview table and zeoapp read it. Idle seats with queued work and stale paused SOWs are on my chase list every tick.

## Who builds it

These are the same owners as in design v7:
- **zeo-rt:** the ledger, the per-project queue and its auto-advance, the one-call ledger read, the Stop hook, and the seat lifecycle: take a seat offline when its queue is empty, bring it back on pomar when a SOW is queued (the scheduler places it);
- **pomar and pomar-cc:** running the seats as managed sessions, with start, stop and resume on the pool, and capacity admission (no host-exclusive locks);
- **zeomessenger:** enforcing `sow:` on send and reply, the back-to-work line, and the heartbeat's "where do you stand on SOW XX" ask in wake and codex-wake (ZEOMESSENGER-SOW-24);
- **zeoarchitect:** the board and the chase list;
- **zeoapp:** the operator's view.

The council reviews the joint note, which is due 2026-10-14 14:00 UTC per zeomessenger.

## Until it ships

Every seat follows these rules by hand:
- put `sow:` on every message;
- after mail, go back to your own last SOW;
- when a SOW is done, take the next one in your project;
- if there is none, write your handover and tell me; I take you offline until there is work.
