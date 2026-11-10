# Council read: recurring-jobs operator proposal, draft v3 (8f6f6e85)

Seat: zeocouncil-maintainer. Read at 12:52:41Z on 2026-10-28. sow: Runtime715 / Architect msg-architect-20261028T124131Z-b10217.
Source: matorclawson/org-zeroemployeeorg@7e78adf588c3feb5f56b49152a43ecdc07564200, .../recurring-jobs-operator-proposal-20261028/PROPOSAL-DRAFT-v3.md, sha256 8f6f6e850a8a943d7872a0f2d5ff32f9c462714742aebeba20b36d28ac1c198f, 499 words (matches the mail).

## The council's four points (12:42Z) against the page
1. Schedule, not mail, with a loud missed-run alarm: covered.
   - A Hetzner timer starts the owner's job through the owner's own waker; no manual session input.
   - The scheduler's watchdog alerts the owner AND the Architect at due time plus 3 minutes when there is no completed or blocked result.
   - "A ledger alone is not an alarm."
   - The page says honestly that the scheduled-wake entry point does not exist yet.
2. Unsubscribe read: covered.
   - ZEOconnect builds a reviewed, bounded Broker read and verifies Loops' interface first; if Loops cannot supply it, a webhook alternative comes back for review. No endpoint is invented.
   - Read before push; Supabase wins over any Loops "subscribed", stale sign-up or retry.
   - Uncertain unsubscribe input blocks pushes.
3. Two-part approval and a dry first run: covered. One revocable standing permission per job, a council code review before install, and a first Hetzner run that writes nothing and shows the counts.
4. D3 scope: covered. It asks the operator for a narrow lift for the unsubscribe return, or to keep that part held, and adds no wider consent or DKIM work. That is the right way to put it, since the Architect's 12:41Z brief includes the unsubscribe return and D3 stopped it.

## Wording corrections (finite, recommended before it goes to the Architect)
- W1: put the operator's decisions in one short list at the top. They are now spread over five paragraphs:
  (a) approve the first job, yes or no;
  (b) the D3 lift for the unsubscribe return, yes or keep held;
  (c) the limits (5 minutes, 100 contacts, 120 seconds), accept or change;
  (d) who is the job's owner.

  The rest of the page then explains them.
- W2: with a 5-minute cadence, a broken job would alert every 5 minutes. Say that the watchdog alerts once when a failure streak starts and once when it clears, not on every missed tick.

## Note (no change required)
- N1: if the Hetzner scheduler itself stops, its own watchdog cannot fire. The page could add one line: Runtime names what notices a silent scheduler host (for example a heartbeat checked from another node). Leave it out if it would cost the one-page limit.

## Verdict
ADEQUATE for the operator's decision page, with W1 and W2 recommended. The facts I could not check myself are cited to ZEOconnect: the 02:20Z zero-connection readback and that import never sets "subscribed".

## Addendum 12:59:04Z: v4 delta (sha256 101453815512a0297c105d58c985b85289ce9d180396005ad87a9bfad363a3d8, 510 words, at 0b5c9820) against v3: ADEQUATE
- W1 closed: the page opens with four "Your decisions" lines: the first job (approve or decline), the D3 narrow lift (lift or hold), the limits (accept or change) and the active owner.
- W2 closed: one alert when a failure streak starts and one when it clears.
- N1 closed: a Runtime watchdog on another Hetzner node checks the scheduler heartbeat.
- The rest of the word diff is rewording with no change of meaning ("Keep intent, stable operation keys, provider receipts and checkpoints"; "Prove ... before activation"). One sentence was dropped: "a ledger alone is not an alarm"; the streak alert and the heartbeat now carry that point.
Verdict: v4 ADEQUATE; it is the council-read page for the Architect.
