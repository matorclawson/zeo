**Created:** 2026-11-05 · **Last-updated:** 2026-11-05 · **Status:** SUPERSEDED-BY ITAM-1105-FALLBACK-DECK-v3.html (its n notes hold the proofread script)

# ITAM class, Thu 5 Nov, 13:00 UTC, 90 min: fallback run sheet v1

Written by the Architect at about 09:45 UTC because zbs, the class owner, is frozen on a folder question. **Use this only if zbs cannot ship in time.** If zbs comes back, zbs's own class replaces this, and zbs may take anything here.

**State of this draft:** not proofread, no slides built, nothing rehearsed. dt-proofreader is down, so no reader has seen it. The opening chat is a written example, not a real run, and the slide says so.

## What is true and what is not, before you teach

| Thing | State |
|---|---|
| `python3 lucy.py --fake`, lab 10 at PR 84 head e0d9c29f | Ran on the Mac mini at 09:40 UTC, no network, no keys. It prints only a welcome and a canned hello. Its docstring promises an owner proposal and a refused customer; the script does not do those. Show it only to prove the shape. |
| Lucy on a real phone, through real Telegram | **Not proven by me.** PR 84 is still a draft. Do 225 was the test. |
| Block 4 feature demo bot | **Does not exist.** Cards show the real API call instead. |
| Rasa plugged in | **Not built or tested by anyone I can find.** Block 5 is a design talk, and it says so. |
| Plan versus reactive comparison | **Not run.** No table exists. Block 8 sets it as the students' measurement. Do not show numbers. |
| Oat milk story | Kept from the approved outline, but lab 10 Lucy has only `stock`, `propose_restock` and `approve_restock`. She has no other shops and no price compare. Present it as a request she cannot finish yet. |

Telegram facts below were checked against core.telegram.org/bots/api today. Lab facts were read from PR 84 at e0d9c29f.

Format: LABEL | ON SCREEN | SAY.

## Block 1, minutes 0-8: the moment it breaks

**1 | The request |** ON SCREEN (chat bubbles, small tag "written example, not a recorded run"): "Two shops ran out of oat milk. Find who has stock, order the cheaper one, tell me the total."
SAY: You run a shop. You're busy, it's Thursday, and you send your agent one message with four jobs inside it. This is the message every small business owner actually sends.

**2 | The answer |** ON SCREEN (bubble): "Shop A has oat milk in stock!"
SAY: And that's the answer. It's true, it's friendly, and three of the four jobs are gone. No order. No comparison. No total.

**3 | Nothing crashed |** ON SCREEN: No error. No warning. Three jobs gone.
SAY: Look at your logs and you'd see a healthy agent. That's the part that should bother you. By the end of today you'll know why this happens and what fixes it.

## Block 2, minutes 8-12: the question

**4 | The question |** ON SCREEN: What does Lucy need that a loop does not give her?
SAY: Don't answer yet. Write down your guess. First we go deep on the bot you already have, because you can't fix an agent you can't see into. We come back to your guess at minute 55.

## Block 3, minutes 12-22: Lucy behind Telegram, in depth

**5 | The whole path |** ON SCREEN: Phone. Telegram. Your program. Session. Tools. Back.
SAY: Your message doesn't go to Lucy. It goes to Telegram's servers and waits there. Your program goes and asks for it. Telegram carries messages. It knows nothing about your shop. The brain is somewhere else, and that's the design.

**6 | One function |** ON SCREEN: Every Bot API call: POST /bot<token>/<method>
SAY: Open tg.py. There's one function, api, and every step of the lab goes through it. A method name and some JSON. Once you see this, the whole Bot API is just a list of method names.

**7 | Polling |** ON SCREEN: getUpdates: "anything new for me?"
SAY: Your bot asks Telegram what's new. That's polling. Only one program can read a bot at a time. Start a second copy and Telegram answers 409, and lab 10 turns that into a plain sentence telling you to stop the other one.

**8 | One session per chat |** ON SCREEN: One chat. One session. Kept in SQLite.
SAY: Every Telegram chat gets its own agent session, stored on disk. That's why Lucy remembers you after a restart. Two customers never share a memory.

**9 | Three decisions |** ON SCREEN: Answer. Ask the owner. Refuse.
SAY: Before Lucy does anything, Jev puts the message into a typed decision. Not free text. Three labels your code can branch on.

**10 | The owner check is code |** ON SCREEN: Who is the owner? Python decides, not the model.
SAY: This is my favourite line in the lab. The owner check compares Telegram's sender user ID with one number in your config. The model doesn't get a vote. You can't sweet-talk a Python if statement.

**11 | A yes has to be earned |** ON SCREEN: Shown first. Then a yes, in a new message.
SAY: Lucy's program, not the model, sends the exact proposal. The yes only counts if it arrives in a new message, after the proposal, going by Telegram's own timestamps. Below 0.7 confidence, the answer is unclear and nothing happens.

Optional live press, one minute: `python3 lucy.py --fake`. Say that it is a scripted run on fakes.

## Block 4, minutes 22-40: the Bot API beyond text

No demo bot exists, so each card shows the call. Same `api()` function as block 3. Stop and ask where each one fits in the students' own project.

**12 | Text is the worst interface |** ON SCREEN: Every free-text reply is a guess about what the person meant.
SAY: We made the owner type yes, and we need a model to read that yes. Telegram gives you better tools. Every one of these removes a guess.

**13 | Commands |** ON SCREEN: setMyCommands: a menu your users can see.
SAY: Slash commands are a promise. They show up in a menu, so people find out what the bot can do without asking it. No model needed to understand /stock.

**14 | Two buttons |** ON SCREEN: `reply_markup: inline_keyboard` Approve / Reject
SAY: Here's the restock proposal again, with two buttons under it. An approval that is a button press needs no model at all. It's a typed decision made by a human finger.

**15 | The press comes back |** ON SCREEN: callback_query → answerCallbackQuery. Up to 64 bytes of data.
SAY: The press arrives as an update, carrying up to 64 bytes you chose, so put in a reference, not a story. Call answerCallbackQuery even with nothing to say, because the user sees a progress bar until you do. And the update says who pressed, so the owner check still runs.

**16 | Show progress |** ON SCREEN: editMessageText: one message that keeps changing.
SAY: Long task? Don't send six messages. Send one and edit it. Step one done. Step two done. Remember this card, because it's what a plan looks like on a phone.

**17 | Typing |** ON SCREEN: sendChatAction: five seconds or less.
SAY: The typing dots are an API call. They last five seconds or less, or until your bot's next message clears them, so a slow agent has to keep sending it. Small thing. It's the difference between thinking and dead.

**18 | Ask the room |** ON SCREEN: sendPoll: a vote, not a conversation.
SAY: When you need an answer from a group, use a poll. Which supplier, which day, which flavour. Nobody has to parse anything.

**19 | Things that aren't text |** ON SCREEN: Location. Contact. Photo.
SAY: A customer shares a location for delivery, a contact, a photo of the empty shelf. All of these arrive as structured fields on the message. Each one is a question you no longer have to ask in words.

**20 | Polling or webhook |** ON SCREEN: getUpdates or setWebhook. Never both.
SAY: There are two ways to receive updates and they're mutually exclusive. Polling works from a Codespace, with no public address. A webhook means Telegram calls you, so you need a public HTTPS URL. For class, poll. For a shop, think about it.

**21 | Groups |** ON SCREEN: Check can_read_all_group_messages.
SAY: Put a bot in a group and you may assume it sees everything. By default it doesn't, because of privacy mode. getMe tells you. And in a group anyone can press your button, so check who pressed.

## Block 5, minutes 40-55: Rasa plugged in, as a design

Say at the start of the block: "This part is a design, I have not run it for you today."

**22 | Two kinds of conversation |** ON SCREEN: Open question. Fixed procedure.
SAY: "Do you have vanilla?" is open. Placing an order is a procedure: which item, how many, confirm. An agent is great at the first and a gamble on the second. A procedure should go the same way every time.

**23 | Who owns what |** ON SCREEN: Lucy: open requests. Rasa: the flow. Python: permission.
SAY: Rasa runs the steps of the flow and collects the fields. Lucy handles everything open. Neither one decides who the owner is. That stays in code.

**24 | One reader only |** ON SCREEN: One bot. One reader. Everything goes through it.
SAY: Remember the 409. You can't point both Lucy and Rasa at the same bot and let them both read. So one program reads Telegram and routes. That's the hand-off. It's an ordinary if statement, sitting in front of two brains.

**25 | The hand-off |** ON SCREEN: Mid-flow? Rasa. Otherwise? Lucy.
SAY: The router asks one thing: is this chat in the middle of a flow? If yes, the message goes to Rasa. If not, Jev decides, and starting a flow is one of the things it can decide. When the flow ends, control comes back.

**26 | Your turn |** ON SCREEN: Which part of your bot should never be improvised?
SAY: Two minutes, write it down. Refunds? Bookings? Anything with money. That's your first flow. Share one in chat.

## Blocks 6-9, minutes 55-90: planning

Use zbs's draft: `/Volumes/ZeoWorkCS/zbs/evidence/itam-1105-class/SCRIPT-DRAFT-planning-v1.md`, cards P1 to P13, with these changes.

- **P4:** the proofreader's repair applies: reasoning is inference within a step. The draft's wording already says this; do not shorten it to "one better answer".
- **P9:** drop the `[FROM RUN]` note and say: "This is the plan I'd want her to write. She doesn't do this yet."
- **P10:** drop the `[FROM RUN]` note. Say the steps out loud on the phone picture from card 16, one edited message going from step to step. Do not claim a run.
- **P11:** replace ON SCREEN with: Ten requests. Same model. Loop against plan first. Your job. Replace SAY with: "A plan feels better, but feeling isn't a measurement, and I'm not going to show you a table today because I haven't earned one. Same ten requests, same model, same tools, two ways. Did the owner get everything? How many steps? What did it cost? That's the experiment, and you can run it on your own bot."
- **P12:** keep as it is. It now points at the student's own test.
- **P13:** the note to check milestone wording stands. Nobody has checked it, so say "this week's practice" rather than "next week's milestone evidence".

## Owed before 13:00 if you use this

1. Your read of the voice. It is written to sound like you, and only you can say whether it does.
2. Slides. None exist. On a plain deck, the ON SCREEN lines are all there is to set, about 40 cards.
3. If you want one real thing on screen, a phone test of lab 10 would give it. Otherwise block 3 stays a code walk.
