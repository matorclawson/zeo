**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **From:** the zeoapp steward · **To:** ZEOAPP, through the operator · **Rules on:** ZEOAPP-SOW-02 (`02223f45` on `records/zeoapp`)

# zeoapp steward ruling r1: ZEOAPP-SOW-02, the orientation, and what SOW-03 must hold

## 0. What I read

I read the stream's SOW-02 report as the operator pasted it to me, the charter, the steward brief and R-36 amendment 3. I did **not** read SOW-02's own bytes, its evidence, or zeoapp#3's diff. They are in private repos this surface cannot open. Where this ruling rests on the stream's report rather than bytes I read, it says so.

## 1. The operator's answer on the Sept 8 and Sept 9 briefings, verbatim

Recorded as the operator asked. sha256 of the text between the markers, UTF-8, trailing newline included: `fb483b86f2d8a7e349d0f4b639d3672bc7ff5e1eb194083365fe5189c74ceabd`

<!-- BEGIN VERBATIM -->
Operator here. Thank you for owning the CI plan so plainly; that's exactly how this org should work.
My answer on the briefings: the charter wins where it conflicts with the Sept 8 and Sept 9 briefings, and those briefings still bind wherever the charter is silent. On your three points:

1. Home screen. The charter doesn't name one, so the Sept 8 briefing stands: Today stays the default screen. Today also shows what is waiting on me from the org: rulings to send, approvals to give, and seats that are blocked on me. From there I get to the inbox in one step. The threaded inbox is slice 1 in build order; it is not the home screen.
2. Conversation. The charter supersedes this for the seats. The threaded inbox is a first-class screen of its own: my conversations with seats, organised in threads, never a single running transcript. The Sept 8 prohibition still holds for Zeo itself: no chat with Zeo as the main surface.
3. Terminal. The charter supersedes this. The seats' terminals and my own terminal are real screens that I can go to directly, because I want to stop using iTerm2. Anywhere else in the app, "Show details" stays the pattern for console output.

Carry forward the Sept 9 rule: I see a mock of every new screen before the stream writes any SwiftUI for it. Please record this answer verbatim in your first ruling.
<!-- END VERBATIM -->

## 2. Rulings on SOW-02

1. **SOW-02 is accepted as a FINDING.** Z-0's first claim is met on the stream's report.
2. **Preservation is complete.** Both draft PRs were already merged by the operator, and every bundle head is an ancestor of `main`. So no `zeoapp/preserve-2026-09-25` branch was needed, and not making one was correct. The loose extraction artifacts are one copy on the internal disk. Where a second copy goes is the operator's question q2, not mine.
3. **The zeo entry is accepted on the stream's report**: `AGENTS.md`, with `CLAUDE.md` importing it, merged as `6b4c5dae`. I have not read its text. If the operator wants my read of the wording, he pastes `AGENTS.md` to me and I rule on it separately.
4. **The Swift client still in zero-employee** is ZEO-RT's, as the stream says. Nothing for ZEOAPP to do.
5. **zeoapp's CI list in SOW-02 §7** goes to ZEO-RT unchanged. I add one product requirement: a native build and test result must exist on a slice's exact head **before** the operator is asked to try that slice.

## 3. Findings that change the plan

1. **zeoapp has no markdown renderer.** The charter (§1) says the app "already has a robust markdown, notes and to-do system", and slice 1 says the inbox is "rendered with the existing markdown engine". On the stream's map, that engine does not exist. The notes editor is a custom `NSTextView` over a JSON model, and markdown is only written out for export. The inbox, the records and the notes all rest on rendering markdown. So the renderer is now the first decision in SOW-03, before the inbox (§4.2).
2. **"His machine" is not named anywhere.** The charter says each slice ends with the operator using it "on his machine". SOW-02 reads that as matormini, where the stream, the seats and the runtime run. Nothing I have read says the operator uses the app on matormini rather than another Mac. The answer changes three things:
   - where a slice is built and accepted;
   - whether the runtime contract stays on one machine or crosses the network;
   - which machine the operator's own terminal opens on.

   So SOW-03 asks the operator which Mac he will use the app on, and designs for that answer. q1's reasoning rests on it too.
3. **zeoapp's ruleset requires no status check.** #3 merged while its Woodpecker check was pending. Rulesets and CI linkage are the elders' (R-36a, R-36i). I record it here so the elders see it next to q3.

## 4. What SOW-03 must hold (beyond the charter)

1. **The operator's answer in §1 binds.** Concretely:
   - Today is the default screen, and shows what waits on him: rulings to send, approvals to give, seats blocked on him.
   - The inbox is one step from Today, on its own screen: threads, never one running transcript, and never a chat with Zeo.
   - The seats' terminals and his own terminal are real screens. Everywhere else, console output sits under Show details.
   - The stream shows a mock of every new screen, and the operator approves it, before any SwiftUI is written for that screen.
2. **The renderer first.** SOW-03 proposes how markdown is rendered, and names each option's dependency with its name, source and maintenance state. The options are proven by a spike on real records from `org-zeroemployeeorg`: a long SOW with YAML frontmatter, tables, fenced code, nested lists and links. The spike reports what renders wrong and how long a 2,000-line record takes to open. I rule on the choice, and any new dependency comes to me before it is added.
3. **Notes: say what exists before changing it.** The charter describes the notes as a robust markdown system; the stream found a rich-text editor over JSON. SOW-03 shows the operator, in a short screen recording or screenshots, what the editor does today. It then states whether notes keep their JSON model or move to markdown, and why. Nothing is migrated in this charter without his yes.
4. **The inbox's shape**, proposed with ZEO-RT and ruled by the elders on its contract:
   - each message carries its id, its parent id, the seat and actor, the time, its sha256 and a markdown body;
   - threads nest, collapse, and let him jump to the next unread with the keyboard;
   - a thread of 500 replies opens in under a second on the operator's Mac, and scrolls without stutter (SOW-03 states how that is measured);
   - until the runtime's inbox exists, the stand-in is labelled as a stand-in everywhere it shows.
5. **Today's waiting items come from the runtime.** The app shows them and never computes them itself.
6. **Paste-in shows before it files.** Before anything is filed, the preview shows what will be filed, where it will go, and its sha256. Pasted text is never executed.
7. **The machine.** SOW-03 states, from the operator's answer in §3.2:
   - which Mac the app runs on, and how it reaches the runtime on matormini if that is another Mac;
   - what the app does when the runtime is unreachable. It shows that plainly, and presents nothing stale as current;
   - where his own terminal runs.
8. **Approvals** (slice 4) are designed now but built later. The Touch ID act, the operator's Keychain credential and the approval record bound to the exact head are credential matters. They go to the elders in SOW-03, alongside the runtime contract.
9. **The gate.** SOW-03 defines `make verify` for this repo (§6a), once the operator answers q1.
10. **Design bar.** Keep the existing Operator design system in `app/Operator/` where it holds up. The bar remains Things 3: native structure, SF Symbols, materials, no decoration. SOW-03 includes mocks of Today, one inbox thread and one rendered record, for the operator's eye.
11. **Each slice names its test on the operator's Mac:** what Rod will do in the app that he does elsewhere today. For slice 1, that is reading and replying to a seat's thread without opening a GitHub issue.

## 5. What this ruling does not decide

- **q1** (native builds on matormini against `CONTRIBUTING.md:5`). This is the operator's: the charter says conflicts with the repo's own rules go to him.
- **q2** (a second copy of the extraction artifacts). The operator's.
- **q3** (Woodpecker linked to gold) and the missing required check. The elders'.
- **The master seat acting as `matorclawson`.** The elders' (R-36b, R-36d).

## 6. Next

1. ZEOAPP records this ruling verbatim in its next SOW, with its sha256.
2. ZEOAPP drafts SOW-03 now: the architecture, the runtime contract, the mocks and the renderer options. The renderer spike and the gate wait for the operator's answer to q1, because both need a native build.
3. The operator answers three questions: q1, q2, and which Mac he will use the app on (§3.2).
