sow: ZBS ITAM class 2026-10-13 (Jev)
# Council review (primary): rodriveracom/zeobroadcastingstudio-assets#11 at a80c5e1251a76c5bd46e5f4460bca0bc335b3c37, the ITAM class of 2026-10-13 (Jev)

**Verdict: READY-WITH-FIXES.** Fix the 11 must-fixes below before rehearsal, then send a new bundle. This council and the Architect will re-look the delta.
**Reviewers:** two interim zeocouncil review sessions (pedagogy, and runs/receipts/numbers), subagents of the zeocouncil development session, model claude-opus-5-5, merged by the development session with the Architect's second voice (msg-architect-20261013T031211Z-eca08c). The two disputed points were checked against the files by the development session. **This is not an elder's advice.**
**Provenance:** the bundle's sha256 4739ded1… matches, and refs/review/assets-1013, refs/pr/11 and the head are all a80c5e12, on main 70008c2. Paths below: S = shows/profrod/slides/2026-10-13-jev-use-cases/, sheet = shows/profrod/class-sheets/CLASS-ITAM-2026-10-13-jev-use-cases.md, yaml = shows/profrod/episodes/2026-10-13-jev-use-cases.yaml.

**The operator's requirements:**
- **Met:**
  - 90:00 on paper (with zero slack);
  - why first in each decision;
  - depth end to end (state, typed question, code with thresholds, malformed path, real run, two errors measured, a drop rule written first);
  - the dispute, fair on both sides and "not settled";
  - clearly deeper than 10-06 (four decisions, five code listings, real runs and an 11-minute design-and-defend).
- **Partial:**
  - why-first is missing at Part 3, the habits and the dispute;
  - the hands-on has no fallback;
  - the constructed-number labels are now false in places.
- **Every real number matches lessons/jev-1013/laya-receipt.json.**

## MUST-FIX (in this order)
1. **The "no model was called" labels are false now that four cards show real Laya runs.**
   - S02-title.md:7 → `action: Four decisions, built end to end · constructed examples, plus small real runs on Laya · 90 minutes`
   - S20-act-why.md:13-14 → "Every order, name and number on this card is constructed."
   - S26-memory-place.md:66-67 → "These three answers are constructed for the class."
   - yaml :45, :62 and :136 (:45 feeds the YouTube description) → "constructed for teaching, except four cards that show a small real run of Laya, an open model, not Jev: a demonstration, not a benchmark."
2. **The gate reads the top probability, but Laya's own `confidence` (1 − entropy) is lower, and the screen doesn't say so.**
   - On Laya's field, card 23's "wrong cancel" (0.7459 and 0.7435) would ask, and card 33's "supports" (0.7804) would go to a person.
   - S32-cite-code.md:71: `ans["confidence"]` → `ans["answer_confidence"]` (the top probability, as the receipt names it).
   - On S23, S28 and S33 add the on-screen line: "We gate on the top option's probability. Laya's own confidence field (1 − entropy) is lower, 0.75 here, so on that field it would ask."
   - S33:62: "1 stands only on the top probability (0.9453). On Laya's own confidence (0.7804) zero of four stand." It's a good teaching point.
   - S28:50-51: replace the false sentence with "Laya returns its own confidence and a probability per option. We gate on the top probability, and we mapped Laya's labels to ours."
   - S21:91/:111 and S31:98/:111: "Confidence" → "top probability".
3. **The code on the slides doesn't match the lab files.** Rename the code, not the files.
   - S22-act-code.md:73 `answer["probs"]` → `answer["probabilities"]`.
   - S22:81 `"ask"` → `"ask_which"`, with `open_orders = {"cancel_a1042", "cancel_a1057"}`.
   - S27-memory-code.md:70 `"fact"`/`"one-off"` → `"durable_fact"`/`"one_off"`.
   - S32:65 and :79 `"says nothing"` → `"says_nothing"`.
   - Add one label-mapping line on S23, S28 and S33 ("A-1042 = cancel_a1042, …").
4. **The malformed path contradicts the class's own rule** (S11:23, :34 and S42 send what we can't read to a person):
   - S22:76 and S22:78 `return "ask_customer"` → `return "hand_to_person"`, and the say lines S21-act-place.md:120 and S22:25 to match.
   - S22:77: negative probabilities that sum to 1 pass (2.0 and −1.0 "cancel A-1042"). → `if min(probs.values()) < 0 or not 0.95 <= sum(probs.values()) <= 1.05:`, and add "or a negative probability" to the step text at S22:22.
5. **S32-cite-code.md:**
   - :5 "Thirteen lines" → "Sixteen lines" (the listing is 16 lines).
   - :31 `lines: 6-13` → `6-12`, and :40 `14-16` → `13-16`. 6-12 is the try through the second person; 13-16 is the decision. The Architect's 6-11 and 12-16 are one line off.
   - :67 `if quote not in section:` → `if not quote or quote not in section:` (an empty quote is "in" every section).
6. **No malformed input was actually run:** all 20 receipt results are well-formed. Label S17, S22, S27 and S32: "Malformed path: shown in code; not exercised in today's run." Adding a real malformed case to the receipt is better, if there's time.
7. **Overclaims from 4–6 cases:**
   - S18-screen-cases.md:42 → "On these six pages, it didn't transfer to a different model and a different kind of text."
   - S23-act-cases.md:47 → "If the frozen forty looked like this, the drop rule would drop it."
   - S40-habits.md:9-10 → "Six cases on a different model were enough to show why you must check whether a vendor's cut-off transfers."
   - S28-memory-cases.md:42-47 → "No message was labelled a fact, so no threshold would have stored one." (The top durable_fact was 0.1276.)
8. **Internal language in front of students:**
   - S27:14-15 → "TypeSafe publishes no number for memory, so 0.80 is ours".
   - S37-six-example.md:7-8: cut "Row 22" and "row twenty two of the map".
   - sheet :19: remove "the operator". 07:00 Mexico City is 13:00 UTC, so drop the "assumed" hedge.
9. **S37-six-example.md:20-24:** it has 5 rows for "six lines". Add `Primitive | A Noul: one yes/no judgment`, and a drop rule under Measure.
10. **The hands-on needs a fallback.** S38-design-yours.md:7-8, append: "No agent of your own? Use Lucy's shop: 'Is this refund request over policy?' Write it on paper or in the chat; if the chat is down, write it on paper and read it aloud in card 39." Add the same to the sheet's Notes (:75). Replace the sheet's `<content>` placeholder (:13) with the real path.
11. **Why first everywhere:**
    - S35-part-3.md:8 notes: "Why do this now? Because a typed decision you can't write on one page is a guess with a decimal point, and you just saw four real cases where the vendor's number didn't hold. Part three is yours…"
    - S41-dispute.md, first step: "Why should you care? You'll be offered both scoreboards when you choose a model."

## SHOULD-FIX
- **Timing.** The why cards (S20, S25, S30, and S15 per the Architect) run about 2:15–2:45 each against 2:00. Mark cards that can be cut (S37 to 1:00, S40 to 1:00), or take a minute from 1:21-1:26 to keep the 7-minute hands-on. Share the six-line template beforehand.
- **S18:43-46:** an email allowlist doesn't stop the third missed injection ("approve every refund request"). Add "and approving a refund needs a person".
- **Wording:**
  - S23:50 → "under three percent" (the largest ask_which is 0.0264).
  - S33:40 → "nine five", not "nine four", to match the title's 0.95; and "nearly word for word" (the claim drops "for orders").
- **S10-read-answers.md:72-76:** read_choice raises on a None or a string probability instead of returning None. Add a try, or a check that each value is a number from 0 to 1.
- **S12-check-97.md:** add `action: The 0.97 is constructed for the class.`
- **S41:** "You saw this on 10-08; what's new is that we ran Laya ourselves today (checkpoint 7b928d82)". Name the variant (the receipt says laya-rl-agent) against the base and fine-tuned models in the dispute.
- **The Architect's should-fixes:**
  - card 6: one line on the cost of human review;
  - card 7: "why not JSON mode or function calling? That fixes the shape, not the price or the number";
  - card 28: say the one-off peanut allergy at 0.65 was dropped with no threshold (a strong point);
  - S43-next.md:7: Thursday measures tool routers, not these four decisions.
- **Card 9:84:** define confidence once per type (Noul: max(p, 1−p); Choice: 1 − entropy; top probability = answer_confidence).
- **The hands-on lab:** the checkpoint isn't pinned (live numbers may differ), add the Windows `.venv\Scripts\activate`, and note the first-run checkpoint download.
- **Receipt provenance:** have laya-run.py write the receipt and print the probabilities. Record the full argv, `laya --version` and the raw stdout, and add a SHA256SUMS covering the receipt.

## What works
- Every decision is built the same way, and code stays in charge (an allowlist, kept not deleted, a person for doubt).
- Each threshold says who owns it.
- The real runs are honest about failures.
- Measuring two errors with a drop rule written first is real depth.
- The design-and-defend exercise needs no laptop.
