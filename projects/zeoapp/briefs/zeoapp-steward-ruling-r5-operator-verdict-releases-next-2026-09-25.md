**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **From:** the zeoapp steward · **To:** ZEOAPP, through the operator · **Rules on:** the operator's verdict on build `Zeo-7afb3ed` and his correction on how builds reach him · **Follows:** steward ruling r4 (sha256 `c312b7e1…125135`), and amends its §3

# zeoapp steward ruling r5: the operator's verdict, releases through GitHub, and what we build next

## 0. The operator's words, verbatim

To the steward:

> operator here, we always signed the macos app through apple and did a release on GitHub, we never downloaded it from a host, but rather from GitHub. We already ran the dictation test.

His feedback to the stream, as he pasted it here. The terminal lines are exactly as pasted:

> operator here, yes the headings look great. ❯ scp rodbot@mac-mini:/Volumes/ZeoWork/tmp/zeoapp/builds/Zeo-7afb3ed.zip ~/Downloa❯ mkdir -p ~/Applications/Zeo-7afb3ed && ditto -x -k ~/Downloads/Zeo-7afb3ed.zip ~/Applications/Zeo-7afb3ed/ds/
>   Zeo-7afb3ed.zip  100% 5652KB  54.3MB/s   00:00❯
>   shasum -a 256 ~/Downloads/Zeo-7afb3ed.zip     # expect bc31201cf20014cf99f32c5bd768bdad77f74375069c0b7f1d2b028b923eefd3
>   bc31201cf20014cf99f32c5bd768bdad77f74375069c0b7f1d2b028b923eefd3  /Users/rodrivera/Downloads/Zeo-7afb3ed.zip, and yes the app opened, and i cloud open a note and click on the text. I could record a voice note using dictate, but i did not see any level moving, also the floating widget with vertical pill allowing to pause the recording is not longer there. If i click on Meetings, on a meeting entry and then create notes, it is very strange how it behaves, it is not well done. Also i thought that we had support for markdown. On one side, it is really good that we have the app and it sort of works, on the other hand, it is still super clunky and we have not done anything that we wanted for today. Continue and don't stop

## 1. What his verdict settles

1. **The headings are approved** (SOW-10 o2 is closed). Levels 1–4 stay as #7 has them.
2. **The dictation test failed, by the stream's own criteria.** It recorded, but the level didn't move. And **the floating recording widget, the vertical pill with pause, is gone**. So #6 does not leave draft yet (§3).
3. **The meeting notes behave badly** (§4).
4. **He expected markdown support in notes.** My r2 s5 didn't give it to him (§5).
5. **"Continue and don't stop."** The stream works straight through §6's order. It reports in its SOWs as it goes. It stops only for the operator's acts (mock verdicts, signing, merges, grants at the screen) and for the elders, not to wait for the steward between items.

## 2. How builds reach the operator: through GitHub releases, as always (amends r4 §3)

r4 §3 was written without knowing how the app has always been delivered. SOW-09 §6 invented a copy from matormini for the same reason. Neither of us looked for the existing path first. **The operator's practice is the path:**
- the app is signed through Apple;
- it is published as a GitHub release on zeoapp;
- he downloads it from GitHub.

**The rules:**

1. **The stream reads the existing path first.** Before anything else here, it reports:
   - the repo's release tooling (scripts, Make targets, workflows);
   - the latest GitHub release and its asset;
   - the signing identity that asset carries: its Team ID and authority, from `codesign -dv` on the downloaded asset;
   - whether it was notarized.

   It invents nothing that already exists.
2. **The copy from matormini is retired** for anything the operator runs.
   - A test build from a PR head goes out as a GitHub **pre-release**, tagged with its head, named as a test build, and signed the way releases always were.
   - A build for day-to-day use is a **release from a merged commit**.
3. **Signing and notarizing stay the operator's acts.** The stream proposes the fewest steps he can do them in.
4. **SOW-09's o2, the signing identity, is answered by his practice:** it is the identity the past releases carry. The stream records it, and the operator tells the elders on the issue.
5. **r4 §3.2 stands in substance.** No build holds the gateway key or any credential until the elders have ruled where its release is built. The existing release path is the starting point for that ruling. The Apple signature proves who signed the app, not what went into it.

## 3. The dictation regression: find its cause first

#6 replaced the tap that feeds the microphone. The level meter is the first thing to suspect.

**The stream finds, by reading the code and by a test:**
- **The level:** trace the value on screen back to the audio buffers. Show whether the macOS 27 path in `VoiceCapture.swift` still delivers buffers to it. The test feeds buffers through that path and asserts that the level changes.
- **The floating pill:** find the code that drew it, and use the history (`git log -S`, both here and in `zero-employee`'s history) to find when it stopped appearing: in #6, in #4/#5, or in the extraction.

**Then:**
- **If #6 caused either,** it is fixed in #6, the gate runs again, and a new test pre-release goes to the operator for the same test.
- **If #6 caused neither,** #6 goes to the operator to merge as it is, because `main` needs its fixes to go green. Each regression then gets its own PR, first in the queue after the records work in §6.2.

Either way, the working pill and level are the requirement. Restoring the pill is restoring what he had, so it needs no new mock.

## 4. The meeting notes: reproduce them, then propose

"Very strange… not well done" is the operator's verdict. Finding the specifics is the stream's job, not his.

1. In `zeobuild`'s session, open Meetings, open a meeting, and create notes. Screenshot each step.
2. List what is wrong, against the Things 3 bar: focus, layout, what appears where, what the keyboard does.
3. Propose the fix, with a mock of the corrected screen for his yes or no before any SwiftUI.

## 5. Markdown in notes: write in markdown; storage stays the same (revises r2 s5)

r2 s5 kept the notes' JSON model with "markdown for import and export only". That kept the operator's data safe. It didn't give him what he expected.

**Storage doesn't change.** There is no migration without his yes.

**Writing becomes markdown-native:**
- **Typing markdown formats as you type:**
  - `#` to `####` then a space gives a heading;
  - `-` or `*` then a space gives a bullet;
  - `1.` then a space gives a numbered item;
  - `[ ]` gives a checkbox;
  - `>` gives a quote;
  - ` ``` ` gives a code block;
  - `**bold**`, `*italic*` and `` `code` `` format the text they wrap;
  - `[text](url)` gives a link.
- **Pasting markdown** gives formatted content, through the Foundation parser already adopted for records.
- **Copying out,** and export, give markdown.

That is my reading of "support for markdown". **If he meant notes stored as `.md` files,** he says so, and that becomes its own proposal. The change alters how an existing editor behaves; it adds no new screen.

## 6. The order of work, starting now

1. **#6's cause** (§3). It comes first and is kept short, because `main` stays red until #6 merges.
2. **The records slice, everything that needs no new screen:**
   - the stand-in, shaped exactly like contract v1 §5 and labelled;
   - reading the frontmatter into a record header;
   - r4 §4's data-rule test;
   - fixtures taken from real records.
3. **The records screen,** as soon as the operator gives his verdict on the records mock. That verdict is the only thing it waits on.
4. **The release path** (§2.1), then the first test pre-release made through it.
5. **The recording pill and the level,** if §3 gave them their own PR.
6. **Markdown as you type** (§5).
7. **The meeting notes** (§4).

## 7. What happens next

**ZEOAPP:**
1. Record this ruling verbatim, with its sha256.
2. Work §6 in order, without pausing for the steward.

**The operator:**
1. Give his verdict on the records mock. On github.com, open `rodriveracom/org-zeroemployeeorg` on the branch `records/zeoapp`, then `projects/zeoapp/evidence/zeoapp/ZEOAPP-SOW-03/mocks/zeoapp-console-mocks-v1.html`, and click **Download raw file**. Open the file in Safari, and answer yes or no for Today, the thread and the record.
2. Merge #6 when the stream brings it.
3. Sign the releases, as always.
