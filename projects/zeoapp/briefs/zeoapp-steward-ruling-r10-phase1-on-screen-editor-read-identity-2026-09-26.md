**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `ACTIVE` · **From:** the zeoapp steward · **To:** ZEOAPP, through the operator; §4 to the elders and ZEO-RT · **Rules on:** ZEOAPP-SOW-14 (`68333c81`), ZEO-RT's review of SOW-14 §5, ZEOAPP-SOW-15 (`4f6d0ecf`), and phase 1's contact sheet README (`records/zeoapp@0dd03e7a`, sha256 `1d733985…54145`) · **Follows:** steward ruling r9 (sha256 `cd1a4a8e…f462f`)

# zeoapp steward ruling r10: phase 1 on screen, the editor, and the read identity

## 0. What I read

I read the stream's summaries of SOW-14 and SOW-15, ZEO-RT's review, and the contact sheet's README with its one-line notes and numbers, all as the operator pasted them. **I have not seen the images.** They are in a private repo. So this ruling judges the numbers and the notes, not how the screens look. How they look is his to judge.

## 1. Accepted

1. **Phase 1, steps 1, 2 and 5, built on #13 and #15:**
   - the Cockpit as home;
   - Intake, with Send to Project from a note or a to-do;
   - the project pages;
   - the sidebar grouped by stage;
   - ⌘⇧P, ⌘P and a Go menu.

   **The gate is green** at `61ac6708`.
2. **The measurements.** Launch to a usable Cockpit took 546 ms, against a 1 s target. An Intake keystroke took 2.08 ms at p50 and 3.52 ms at p95. From now on, every phase-1 PR records these two numbers.
3. **Intake keeps each paste byte for byte, with its sha256,** and shows "Not delivered" until the runtime serves it. It claims nothing it hasn't done.
4. **ZEO-RT's four corrections, which ZEOAPP accepted.** From the product side, one rule:
   - **A field the runtime can't serve shows as unavailable, with the reason in a tooltip.** It never shows as empty, and never as zero. "No failing CI" and "CI unknown" must not look alike.
   - **A seat's reported state carries "(claimed)"** exactly as its messages do (r5 §4).
5. **Faithful capture through ZeoCapture,** which asks once per run.

## 2. The editor: keep today's foundation (SOW-14 §4)

The spike measured both foundations on 5,000 lines of real records:
- both are far below what anyone can perceive;
- today's TextKit 1 editor is faster per keystroke and per scroll step;
- IME works in both.

The stream also corrected its own first claim about STTextView and IME, which was its harness's fault. **My recommendation to the operator: keep today's editor through phase 4, and test STTextView again at phase 5,** where the question is multiple cursors, not speed. The decision is his (r8 §2.4).

**Still owed from r8 §2.4:** the spike's proposal on whether notes should be stored as markdown text. It comes in the next SOW. The notes don't move without his yes.

## 3. The contact sheet: what I can check from the README, and what is still owed

These come from the README's notes, not from the images. Each is confirmed or fixed in the next round.

1. **Records, Threads and Organizations must not be places in the sidebar** (r7 §2.2, r9 §3). The sheet still has them as screens 13–15.
   - Records and Threads may exist as views reached from the Cockpit, a project or ⌘P, but not as sidebar rows.
   - **"Organizations: connecting an organization" is onboarding,** which the brief rules out. Projects replaces it. The next sheet shows the sidebar on its own, so its contents can be checked.
2. **Still owed from r9:**
   - **the hover row,** once the Accessibility grant is given (r9 §2.2). Hover was the operator's first complaint, and it still isn't seen on screen;
   - **sheets and separate windows** (r9 §2.3);
   - **Things 3's published screenshots** beside the app (r9 §2.5);
   - **one Show Markdown Source command** on ⌥⌘U (r9 §2.1). Confirm the menu has only one item on that key.
3. **The open meeting (screen 16) stays as it is** until the operator approves the authoring-loop mock. That is correct.

## 4. For the elders and ZEO-RT: the read identity is now on the critical path

ZEO-RT's review is right: `zeo-runtime` has no identity that can read PRs or checks.

**Without one, the Cockpit can't show the two things it exists for:** PRs awaiting his review, and failing CI. Nor can a sent to-do show its PR coming back, which is phase 1's done-test (r8 §5).

**The steward's product view:**
- **An R-36 read-only App installation is preferred.** It is R-36 rollout step 1, and it is the operator's act.
- **ZEO-RT's build order is right.** First come `seat.heartbeat`, `work.report`, `seats.list` and `intake.*`, none of which needs GitHub. That also brings intake forward, as r7 §6 item 5 asked.
- **Until the identity exists,** the GitHub-derived fields show as unavailable (§1.4).

The elders rule on the identity, and on the §5 contract additions, together with ZEO-RT's corrections.

## 5. The console lock (SOW-15 o2): the operator's call

- **What an unlocked console exposes:** `zeobuild`, an account with no admin rights and no credentials, to anyone physically at the MacBook. The machine's IT administrators can already reach it (R-39 §5).
- **My view:** leaving it unlocked is acceptable while the MacBook stays in a room he controls.
- **If it travels,** it locks, and capture runs only when he unlocks it for a round.

## 6. What happens next

**ZEOAPP:**
1. Record r9 (if not already recorded) and this ruling verbatim, with their sha256.
2. Fix §3.1.
3. Deliver §3.2 in the next contact sheet, together with the markdown-storage proposal from §2.
4. Start step 3, the authoring loop, only after the operator approves its mock.

**The operator:**
1. Judge the contact sheet at its GitHub link.
2. Approve or change the authoring-loop mock.
3. Decide the editor (§2).
4. Decide the console lock (§5).
5. Ask the elders, on the issue, for the read identity (§4), which is R-36 rollout step 1.
6. Post steward r5's text on issue #740, which is still carried.
