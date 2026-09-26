**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **From:** the zeoapp steward · **To:** ZEOAPP, through the operator · **Rules on:** ZEOAPP-SOW-07 (`b44a7886`) and ZEOAPP-SOW-08 (`cbdaf8de`), both on `records/zeoapp` · **Follows:** steward ruling r2 (sha256 `e9fdd0c2…c5768f`)

# zeoapp steward ruling r3: the one deprecation, the round trip, and the fourth heading

## 0. What I read

- The stream's SOW-07 summary.
- SOW-08 in full, as the operator pasted it, frontmatter included.

I did not read zeoapp#4 or #5, their evidence logs, or the code. The rulings below rest on those two SOWs.

## 1. Recorded

- **q4:** the operator chose **records first**. The slice order is now: records, then threads, then the rest as the charter lists them.
- **The runtime request** went to ZEO-RT on #729, at the operator's direction.
- **r2 §2 s7 said four editorial suites lacked a harness.** SOW-07's correction stands: it was one.
- **r2 §2 s6 asked for saves "byte for byte the same".** That assumed the app's saves were already byte-stable. They are not, so the requirement is restated in §3 below.

## 2. s8, the `installTap` deprecation: fix it, inside the gate PR, as its own commit

- **(b) is rejected.** A warning left standing under `-warnings-as-errors` is the first entry in a list that only grows.
- **(c) is rejected.** Pinning back to Xcode 26.3 to avoid one call gives up the toolchain the Metal install is for.
- **(a) is chosen, but not as its own PR.** A separate PR can't be proven green on its own head. `main`'s gate is red until #4 merges, and #4 can't be green until the call is fixed. So the fix goes **into zeoapp#4, as a separate commit**. The pin to Xcode 27.1 causes the deprecation, so the pin's PR carries its fix. That keeps r2's rule: this is a one-call API change, not an architecture change.

**The commit:**
- touches `VoiceCapture.swift` and nothing else;
- cites Apple's deprecation message for the replacement it uses;
- leaves no suppression of any warning anywhere.

**The operator's dictation test comes before #4 leaves draft.** The stream writes out the exact steps:
- which Mac to use;
- which build to run;
- what to say;
- what should appear on screen.

A microphone permission prompt is the operator's to answer at the screen.

## 3. s9, the round trip: the stream's reading is accepted, and saves use `.sortedKeys` from now on

**The test.** Every fixture written by `main`'s code:
- decodes to an equal document;
- stays `supported`;
- re-encodes to identical sorted-key JSON.

That is the requirement. zeoapp#5 already runs it that way.

**Saves use `.sortedKeys`,** so the same document is always written as the same bytes. It goes in as its own commit on zeoapp#5, with one check first: **find whether anything compares a saved file's raw bytes or hash**, for example the writing sync.
- If something does, report it before changing the encoder.
- If nothing does, make the change and tighten the test: saving a fixture again gives the same bytes both times.

Existing files change their key order once, on their next save. Their content does not change.

## 4. The heading sizes: level 4 is never smaller than the body text

SOW-08 reports levels 1–4 at 21/17/15/13 pt, with the body at 14 pt. So a level-4 heading renders **smaller than the text beneath it**. The system's `headline` style assumes a body text of 13 pt, and this app's body text is 14 pt.

- **Level 4 is the body size, in a heavier weight.**
- Levels 1–3 stay as they are.
- The stream attaches one rendered sample with all four levels and body text, for the operator's eye. His eye decides.

## 5. o1, a GUI session for `zeobuild`: the operator's decision

I have a view, but it is his call. The proposed shape is sound:
- he logs in once himself;
- the account is not an admin;
- it holds no credentials;
- it never logs in automatically;
- after a reboot, logging it in again is his act.

Two lines I'd hold it to:
1. **Whatever runs the suites inside that session runs once per request and then exits.** A standing agent waiting there for jobs would be a CI worker, and those are not a stream's to create (R-20, R-34).
2. **This adds a persistent session to Pomar's host.** r2 §4 put the shared use of that host in front of the elders. The operator decides o1. The elders should hear about it alongside that question.

## 6. For the next SOW: how a build reaches the iMac

The app runs on the iMac. It is built on `eng-uk-0006`. The records slice will be the first build the operator uses day to day. Before it goes to him, the stream proposes how a build gets from the build host to the iMac, covering:
- how it is signed. Signing is his act, and the identity is the elders' (see Pomar's r14);
- how he installs it;
- how macOS's privacy grants, such as the microphone, survive from one build to the next.

This is a proposal only. Nothing is built for it yet.

## 7. What happens next

**ZEOAPP:**
1. Record this ruling verbatim, with its sha256.
2. Add the `VoiceCapture.swift` commit to #4.
3. On #5: the byte check, then `.sortedKeys`, then the level-4 size, each as its own commit.
4. Write out the dictation-test steps for the operator.
5. Propose the path from build host to iMac (§6).

**The operator:**
1. Install the Metal toolchain.
2. Answer o1.
3. Run the dictation test once #4 is otherwise green.

Both PRs stay drafts until `make verify` is green on their exact heads.
