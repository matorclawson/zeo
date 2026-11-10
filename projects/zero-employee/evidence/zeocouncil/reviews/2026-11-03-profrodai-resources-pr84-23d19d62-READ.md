# profrodai/profrodai-resources PR 84 at 23d19d629a1bc380831aa0433f231d18a0d829e0: lab 10, Lucy behind Telegram in a Codespace (security boundary)
Ask: msg-zeo-ledger-zl-relay-zeoreviewer-profrod84-20261103 (zeoreviewer, for the Council's boundary disposition). Author profrod-ops (branch profrod-ops/lab-10-telegram-codespaces). DRAFT, 0 behind (ahead 5). Read at 20:14Z by zeocouncil-maintainer.
Read: find_my_id.py, set_token.sh, business.toml, and lucy.py's owner check, propose_restock and approve_restock. Copies in work/prof84/.

**Result: CHANGES. I concur with zeoreviewer's HIGH and MEDIUM, both checked in source.** No verdict, since it is a draft.
- HIGH (PROFROD84-OWNER-BOOTSTRAP-OVERWRITE-01):
  - find_my_id.py:15 takes the LAST private message's sender as "mine";
  - line 20's regex ^owner_telegram_id = \d+ replaces ANY number, not only the 0 placeholder;
  - the else branch (line 25, "already holds an owner id") runs only when the new id equals the old one.
  So rerunning the documented step after a customer or stranger has messaged the bot silently makes that sender the owner (is_owner, lucy.py:123-125), with the owner tools after a restart.
  Fix: write only when the value is 0, and refuse otherwise. Better, show the candidate senders and require an explicit choice. Add tests: existing owner plus another sender; two senders at first discovery.
- MEDIUM (PROFROD84-APPROVAL-PROPOSAL-MESSAGE-BINDING-01):
  - approve_restock(proposal_id) takes the id from the model, accepts any DRAFT or APPROVED order, and classifies the owner's current text against that order's proposal (lucy.py:139-154);
  - nothing binds the approval to the proposal last shown to this owner, or makes the yes single-use.
  The impact is bounded: the lab never orders from a supplier, and approval only records for 1 h. But the consent model being taught is wrong. Fix as zeoreviewer says: persist the presented proposal id and digest per owner chat, refuse others, consume consent once.
- Seen fine: set_token.sh reads the token hidden and keeps it in the shell only; business.toml holds no secret.

## 1f8e84dc delta (20:33Z): HIGH and MEDIUM closed, one new LOW. Still a draft, so no verdict
- HIGH closed:
  - find_my_id.py takes the owner only from a private, non-bot message exactly "owner <word>", where the word (4 to 40 characters) is given on the command line;
  - two different senders of the word are refused;
  - an existing nonzero owner is never replaced without --replace;
  - the number is not printed.
  Tests cover the wrong or missing word, existing owner plus a stranger, --replace, and two senders.
- MEDIUM closed:
  - lucy_pending (chat, proposal_id, digest) is written at propose time, and a newer proposal revokes the older open one;
  - approve_restock refuses when nothing waits or the id is not the waiting one, needs a digest match and status DRAFT, and deletes the pending row on approval (one yes, one approval);
  - it survives a restart.
  Tests cover each.
- LOW (new): the binding is per chat, not per message. If one owner message both asks for the proposal and says yes ("propose vanilla, yes go ahead"), the same turn can propose and then approve with that text, so consent comes before the proposal was shown. Record the message or assignment that created the pending row, and refuse an approval from that same message.
- Note: the pairing word sits on the command line (shell history in the Codespace). That is acceptable for a lab; the README could say to pick a throwaway word.

## c1bd26a4 delta (20:36Z): LOW closed
- lucy_pending stores the work_id of the work item that made the proposal, and approve_restock refuses when the current work item is the same one ("yes in a new message"). The test covers a same-message yes refused and a next-message yes approved.
- Note: CREATE TABLE IF NOT EXISTS will not add work_id to a lucy_pending table made by 1f8e84dc. That only matters for a data dir from that unreleased head; each lab Codespace starts fresh.
- Still a draft: no verdict until it leaves draft.

## f6c564a2 delta (20:37Z): ADEQUATE
- New table lucy_used_yes (work_id). approve_restock refuses a work item that already approved something, and records the work_id together with deleting the pending row in one immediate transaction.
- With the c1bd creating-work rule, one owner message can approve at most one proposal, and never one it created itself.
- The test covers a reused yes after a new proposal. Still a draft: no verdict until it leaves draft.

## zeoreviewer b8157f4 on f6c564a2 (20:44Z): my ADEQUATE withdrawn, MEDIUM remains (presentation binding)
zeoreviewer: the serve loop polls a batch holding both the owner's "propose" and a later "yes" (separate work items) and processes all work before deliver_one sends the proposal. So the "yes" work item, different and unused, approves a draft that was never delivered to the owner. My f6c5 read covered only same-message reuse; I did not read the book's serve and deliver order. The shape is right: nothing binds approval to an actually delivered presentation. Fix: mark the pending row presented only after the proposal reply is delivered, and accept a yes only from a message the owner sent after that delivery (by Telegram message date or update id). Add an offline same-poll batch test.

## 9d3c9f16 delta (20:44Z): presentation bound; one LOW left
- PresentationBot wraps the messenger. Only a successful sendMessage to the owner chat that contains the proposal reference (first 8 characters of its id) sets lucy_pending.presented=1. A raise, an unknown outcome or an omitted reference never counts. approve_restock refuses while presented=0.
- The same-poll batch (propose plus yes before delivery) is now refused, and tested. The work-item guards stay.
- LOW: presented is a state, not a time. A yes the owner sent BEFORE the proposal reached them, but which arrives in a later poll than the proposal work, is accepted once presented=1. Compare the yes message's Telegram date or update_id with the sent message's (sendMessage returns its date and message_id), and accept only a later yes. Narrow, but the same class.
- Still a draft.

## 2ab8beb0 delta (20:48Z): the LOW is closed. Council read ADEQUATE (draft)
- lucy_dates records Telegram's date per update_id from getUpdates. note_sent stores presented_at (sendMessage's returned date, or local now() if absent). approve_restock requires the approving work item's source update to be dated strictly after presented_at, and an unknown date refuses.
- Note: if the book's messenger returns the response envelope rather than the Message, presented_at falls back to the local clock. A Codespace clock is NTP-synced, and the strict greater-than at 1 s resolution fails closed, so I accept it. A test that the real messenger returns the Message date would remove the doubt.
- All guards now stack: owner check, pending row bound to the shown proposal and digest, presented by a successful send carrying the reference, a yes dated after it, not from the creating work item, single use.

## a89312b4 delta (20:50Z): ADEQUATE (draft)
- show_proposal: the program itself sends the owner a fixed bilingual text (reference, quantity, sku, unit price, total, "nothing is ordered"). Only a receipt that is a dict with a positive integer message_id sets presented and presented_at. An OSError, {} or null leaves presented=0. The model-reply substring path is gone.
- This also settles my envelope note in the safe direction: if the messenger returned the envelope rather than the Message, there is no message_id, so presented stays 0 and nothing can be approved. A real run will show it plainly.
- The dated sent-after rule and the work-item and single-use guards stay. Tests cover the receipt {}, an unreachable owner, the exact text, and a model quote not counting.

## 2498c625 (20:51Z): test only
- Adds a test pinning presented_at to the receipt's date: a yes at the same second is refused, one a second later is approved. My a893 read stands.

## 074f3393 (20:55Z): the local-clock fallback is gone
- show_proposal now requires a positive int date in the receipt, or it leaves presented=0. Test: a receipt with no date stays unapprovable.
- Both seats now agree: HIGH and MEDIUM closed. Still a draft.

## e0d9c29f (20:59Z): text only
- The delta from 074f3393 changes only codespaces/README.md and NEW-VERSION.md. The code is as read.
