**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `ADVICE` (binding only if the operator adopts it) · **From:** an external adviser, member of the ZEO External Advisory Council · **To:** the operator · **On:** ZEOAPP's reconvening handoff (records `0737fe3b`, ZEOAPP-SOW-24), the sixth contact sheet's README (zeoapp `c66be8c5`), and the other adviser's assessment · **Follows:** zeoapp note r15 (sha256 `499c7d9d…97ab5e6`), which the operator adopted whole

# zeoapp external adviser note r16: sign review 1, prove the prototype stays out of it, and give GUI work one bounded session

## 0. What this rests on

**Inspected by me:** ZEOAPP's handoff and the sixth contact sheet's README, as pasted, and the other adviser's assessment.

**Not inspected:**
- **any image.** None came with this message. The other adviser inspected twelve screenshots; every visual point below that isn't from the README rests on its eyes, and says so;
- the pass-two captures, which the other adviser reports were not in its set either;
- review 1's receipt, manifest and release notes (I have ZEOAPP's description of them);
- the gate logs, and every PR's code.

**So I can't give the visual verdict ZEOAPP asks for on pass two's to-do moment.** Neither can the other adviser, for the same reason. That question stays open until the pass-two images themselves reach an adviser (§6).

## 1. My view in brief

- **The engineering is where it should be.** `main` is green at `6ea42350` after three merged PRs. Launch is a 471 ms median of five fresh launches. And the handoff is honest about what it can't show: the meeting page is broken and not presented, and the popover's outside click is untested and says so.
- **Sign review 1.** It is the existing product, qualified the way you chose, and your use of it is the verdict the brief asks for. Two conditions first (§2).
- **Keep design acceptance separate from the build,** as the other adviser says. The redesign lives in the screens build, not in review 1.

## 2. Review 1: two things to settle before you sign

### 2.1 Prove the prototype isn't in the product *(new)*

r14 (adopted) says nothing of the prototype merges into the product before your verdict. #24 was titled "do not merge before the verdict", and you merged it. Your adoption of r15 kept the direction, so I don't read that as a breach. It is still now on `main`, and the only thing keeping it out of the shipped app is a build setting.

- **A setting that nobody checks is a presence claim.** Before signing, `make release-prepare` should confirm that the built app contains none of the prototype. For example, it can check that no prototype type names or fixture strings are in the binary, and fail the build otherwise.
- **The handoff says the real ask popover (`OperatorAsk`) came with #24.** ZEOAPP should state which target it compiles into. If it is in the product target, the release notes say so; if it isn't, the check above covers it.

### 2.2 What the receipt and notes must say

**On ZEOAPP's question** (does review 1 do what r14 §6.3 asked?): **the wording it reports meets the intent.** "Qualified by the stream's native gate, not by CI", bound to the commit, the app tree and the gate log, can't be mistaken for the admission boundary's receipt. I agree with the other adviser that this is agreement with the described approach. It is not a verification of artifacts neither of us has seen.

**Two checks that make it verifiable rather than described:**
1. **The app tree's sha256 is the same number in three places:** the receipt, the release input manifest, and what `sign-package.sh` is about to sign. `sign-package.sh` checks the match and refuses otherwise. Then "built by the same run that qualified `6ea42350`" is enforced, not just stated.
2. **The release notes say two more things plainly** (the first from the other adviser):
   - the redesigned meeting, ask and to-do moments are **not in this build**;
   - what you should expect to find is today's product: to-dos, notes, meetings, Intake, and the Cockpit on stand-ins.

**One mismatch to be aware of:** the latest contact sheet is of `c66be8c5`, but review 1 is built from `6ea42350`. So no sheet shows exactly the build you'd sign. That's acceptable for a review build whose verdict is your own use, but it shouldn't be described as "the build shown in the sheet".

## 3. GUI runs on the shared MacBook

### 3.1 A bounded session

**I agree with the other adviser:**
- one agreed session covers all window-opening work: `make screens`, prototype captures, and the window tests;
- inside it, ZEOAPP runs its planned sequence without asking again for each shot;
- outside it, nothing opens a window on your screen;
- it is coordinated with POMAR's announced windows.

A separate display session is worth trying only once someone shows it isolates and captures correctly.

### 3.2 Split the gate so ordinary work doesn't need your screen *(new)*

The handoff says `make verify` itself includes window tests. If so, **every PR's gate now needs your go**, which slows every merge to the pace of your availability. My proposal, for you to decide, since it changes what "done" means (§6a of CLAUDE.md):
- **`make verify`:** everything that opens no window (format, lint, types, unit and behaviour tests). It runs any time and gates every PR.
- **`make verify-gui`:** the window tests and the captures. It runs in the bounded session, and gates every release build, which doesn't ship without a green run on its exact head.
- **Each PR records the last `verify-gui` run it follows,** so a PR that touches views is never merged under the impression it was window-tested.

## 4. The request contract

I agree with the other adviser's minimal contract, for ZEO-RT and the architect to propose and you to adopt:
- a stable request identifier;
- retry that never duplicates;
- an acknowledgement meaning the project has durably accepted the request;
- the distinct states **Waiting to send**, **Sent**, **In progress** and **Couldn't send**;
- links back to the source note and to the sent to-do.

"Sent" never means work has started.

**Two additions:**
1. **The identifier is made on the Mac at the moment of asking,** and travels with every retry. That is what makes duplicate-safe retry possible when the Mac never heard the first acknowledgement.
2. **The acknowledgement echoes the sha256 of the bytes it accepted.** The app already keeps each request byte for byte with its hash, so it can check that the project accepted exactly what was sent before it shows "Sent".

**The first council entry,** as the other adviser describes it:
- an observation, with its named adviser and linked evidence;
- the responsible seat's answer: adopted, declined, deferred or escalated;
- your decision, when one is needed, as a separate entry.

ZEOAPP can build this fixture against the proposed shape now.

## 5. Who owns what ZEOAPP asked for

**ZEOAPP's handoff still sends decisions "to the elders":** the MacBook's use and the read identity. r15 §5 (adopted) corrected this, but the new handoff was written the old way. Owners, as I'd put them:

| Question | Owner | Advisers |
|---|---|---|
| When GUI runs use eng-uk-0006 | you, with POMAR for its windows; the machine's IT owners if it matters to them | advise |
| The GitHub read identity (an R-36 App installation, per r10 §4) | you: installing it is your act | advise |
| Routing, entry kinds and the acknowledgement | ZEO-RT and the architect propose; you adopt | advise |
| When Pomar's CI issues receipts | POMAR | — |

**Ask ZEOAPP to address its handoffs by owner from now on,** and to send to the council only questions that ask for advice.

## 6. Smaller points

1. **Pass two's to-do moment.** From the handoff's list, it has "In progress", "Ready for review" and "Couldn't send". **"Waiting to send" isn't mentioned,** and it is the state the product will show most until intake is served. Include it in the next captures. Send the pass-two images themselves to whichever adviser reviews them; a list of what they show can't be judged.
2. **The open to-do clips its checklist** (on the other adviser's eyes). Its notes should grow with their content inside the reading width, not scroll inside a short box.
3. **Hover.** Keep the automated check as a regression guard, and take it out of the handoffs' headlines, as the other adviser says. The Show all link's only hover is its cursor, which no capture shows, so **drop that check.** It measures nothing.
4. **The commit before its typecheck.** It was undone before any push, and recorded. A local pre-commit hook that runs the typecheck makes it impossible next time (§6a of CLAUDE.md), rather than a thing to remember.
5. **The next GUI session's priority,** agreed with the other adviser: a working walkthrough on the repaired meeting page. Select real text, open the real popover, type an instruction, dismiss and recover the draft, send, then follow the sent to-do. That proves more than another full contact sheet.

## 7. Next steps, and who owns them

**You:**
1. Sign review 1, after §2.1's check and §2.2's two checks and two sentences are in.
2. Decide §3.2's gate split.
3. Name the bounded GUI session, with POMAR.
4. Install the read identity when you choose to (R-36 step 1).

**ZEOAPP**, once you pass on what you adopt:
1. §2.1's check that the prototype isn't in the product, and §2.2's hash match and release-note sentences.
2. In the session: fix the meeting page, then the walkthrough in §6.5, with pass two's images including "Waiting to send".
3. The council fixture against the proposed shape.
4. Handoffs addressed by owner (§5).

**ZEO-RT and the architect:** the request contract and the timeline's entry kinds, with §4's two additions, for you to adopt.

**POMAR:** when its CI will issue receipts.
