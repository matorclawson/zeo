---
sow: zeoapp
n: 13
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-26
updated: 2026-09-26
requested_by: "projects/zeoapp/briefs/zeoapp-steward-ruling-r6-sow-11-design-reset-own-screens-2026-09-25.md (steward ruling r6, steps 2–4 and §5), operator 2026-09-26 (§1, verbatim)"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 1536d6f6
last_head_work_repo: f1d5d45a
open_questions:
  - id: zeoapp#13#o1-contact-sheet
    q: "To the operator: judge the redesign on its contact sheet (§8), before and after, light and dark, every screen. It is the mock for the redesign of the existing screens (r6 §7). A build follows only after he has seen it."
    status: OPEN
  - id: zeoapp#13#o2-zeocapture
    q: "To the operator: Screen Recording for the rebuilt ZeoCapture (§3). Faithful shots work today through the screens app's own grant; ZeoCapture is the one meant to keep it across builds."
    status: OPEN
  - id: zeoapp#13#o3-carried
    q: "Carried from ZEOAPP-SOW-12: steward r5's text (o2), the elders on the trusted build path (o3), and the Things 3 reference (o4)."
    status: OPEN
next_three_acts:
  - "operator: the contact sheet (o1)"
  - "ZEOAPP: what he finds, fixed and re-shot; then a test build, after he has seen the sheet"
  - "ZEOAPP: r6 §7 steps 5 and 6: the pill check on the redesigned build, and the meeting notes"
ledger:
  - claim: redesign-gate
    state: FINDING
    commit: 1536d6f6
    check: "evidence ZEOAPP-SOW-13/gate-runs/gate-f1d5d45.result: make verify on zeoapp PR #12 head f1d5d45a70f777a44a9b7d44e38c7cedf0ffc943, eng-uk-0006, as zeobuild, with app-test: exit 0 in 459 s; log sha256 8517cfb74de3fc7d136e41df8921113b4f5c8cabdd8c2244e4f33d3e0c250393"
    gate: "make verify with app-test, recorded per the elders' SOW-41 ruling B.1"
  - claim: redesign-screens
    state: FINDING
    commit: 1536d6f6
    check: "evidence ZEOAPP-SOW-13/contact-sheet/: make screens on 0a0b2a3 (the screens are unchanged at f1d5d45a), every shot faithful per contact-sheet/full-screens.log; the review in §5 cites each image"
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` on the operator's judgment of the contact sheet · **Lifecycle:** HANDOVER · **Rev:** a

# ZEOAPP-SOW-13: the redesign, iterated on its own screens until it passed

## 1. The operator's words, verbatim

- 2026-09-26, after the first grant: "done, approved screen recording".
- 2026-09-26, in the middle of the work: "operator here, and you can't get back to us until you have really fixed the UI, so do as many interations of this as you want".
- 2026-09-26, after the host went offline: "operator here, zeocapture have been removed and added again, also eng-uk- is running on power. Continue and don't stop, and once you finish, the elders have spoken and have more orders and guidelines for you".
- 2026-09-26, a note from the operator via POMAR (pasted in chat):
  - eng-uk-0006 was off Tailscale on purpose, part way through POMAR's switch to Tailscale's background service (#728, POMAR-SOW-04 §16);
  - reach it over the LAN (`eng-uk-0006.local`, 10.136.146.108) with `-o HostKeyAlias`;
  - don't touch Tailscale on that Mac, and don't log `zeobuild` out (the r18 interim rules).
- 2026-09-26: "operator here, tailscale is back".

**What that changed.** r6 §7 had the operator approve step 2's contact sheet before steps 3 and 4 were applied. The operator waived that checkpoint for himself: the stream iterates, then comes back with the whole redesign. So steps 2, 3 and 4 and §5 are in this SOW, and the contact sheet (§8) is still what he sees first, before any build.

## 2. How the work went: capture, look, fix, capture again

Every round ran `make screens` on eng-uk-0006, and I read the images before changing anything. What each round found, and the fix:

| Round | What the images showed | Fix (zeoapp commit) |
|---|---|---|
| 1 (`e761cfb`) | Opening a record pushed the whole Records page up, so its title went off the window. A seat's name was in link blue. | `695b681` (the seat's name in plain text) |
| 2 | The page still shifted; the Info inspector (SwiftUI `.inspector`) never appeared | `1f01d8e`: the reader scrolls only itself, and Info became a trailing panel |
| 3 | still shifted; the Info panel worked (all frontmatter, sha256, "exact bytes, sha256 matches") | `003c271`: a fixed text inset, with the column centred by SwiftUI |
| 4 | still shifted, and the page was clipped at the bottom too, so it was a height overflow, not a scroll | the record's title had `.fixedSize(vertical:)`, which reports a runaway height when the split view measures it narrow; now `.lineLimit(3)` (`894fe52`) |
| 5 | fixed: the header and column sat in place | — |
| 6 (full set) | an open meeting was titled by its date, on a grey card; the "empty" run still had stand-in data | `6ed35df`: the meeting's name with a quiet date line, on a plain page; the empty run has no stand-ins |
| 7 (full set) | each meeting row had a vertical line (a `Divider` beside the label, not under it); empty Records floated its title mid-window and showed dead controls; the disabled + in Logbook and Trash read as live | `e534481`, `7a1ccc1`, `b6ead92`: the divider in a `VStack`; the empty state fills the height, and its controls are hidden; no + in Logbook and Trash |
| then | a code check found 41 `.plain` buttons with no hover state, and the notes field didn't look like an input | `8fde218`, `31d6453`: `OperatorHoverButtonStyle` in place of every `.plain`; the notes get the editable role |

## 3. Capture: ZeoCapture's bug, and what makes shots faithful

- **ZeoCapture crashed before capturing anything.** It asserted with `CGS_REQUIRE_INIT`, because it called ScreenCaptureKit before opening a window-server connection. Rebuilding it with that fix (`NSApplication.shared` first, a window-server fallback, blank frames refused) changed its signature, so it needs the grant again (o2). The old build is kept as `ZeoCapture.app.replaced-20260926T021146Z`, not deleted.
- **Two more bugs in my own harness:**
  - ZeoCapture was given a relative output path while it runs from `/`;
  - it quits before `open -W` can attach to it, so the driver now waits for its file.
- **What works today:** the screens app's own window-server capture is permitted on this host, and it stays permitted across rebuilds. Every shot in §6 says "window server (faithful)". The operator's grant evidently covers the screens build.
- **The host went offline once,** mid-gate, after round 7. It was POMAR's planned Tailscale switch.
  - Over the LAN, the host key matched (checked with `HostKeyAlias=100.125.183.112`), but `zeobuild`'s key only allows matormini's Tailscale address, so the LAN address (10.136.146.103) was refused. Changing that is a credential act, the operator's.
  - I touched nothing on that Mac and waited; Tailscale came back.
  - The gate re-ran then (§7).
- **ZeoCapture is still refused** after the operator re-added it: "The user declined TCCs". It isn't needed for faithful shots today. macOS may honour the new entry only once ZeoCapture has asked for it itself.

## 4. What the redesign changed, by r6 §4's rules

- **Controls.**
  - Only native controls respond to a click; a code search finds no `onTapGesture` in `app/Operator`.
  - Everything clickable has a hover state: icon buttons use `.accessoryBar`, and rows use `OperatorRowButtonStyle`. The 41 `.plain` buttons now use `OperatorHoverButtonStyle`, which looks the same at rest.
  - Disclosure is the system's triangle, in `DisclosureGroup` or `OperatorDisclosureTriangle`.
  - A draggable row shows a handle on hover.
  - There is one selection style.
- **Status and metadata.**
  - A status is a dot and a word.
  - Commits, shas, snapshot ids, frontmatter and "taken at" all live in the Info panel (⌥⌘I, View ▸ Show Info).
  - "Stand-in" is one quiet line at the foot.
  - "(claimed)" is secondary text with a tooltip.
- **Page structure.**
  - Every screen opens with the same title.
  - Today: the title, then "Waiting on you", then the to-dos.
  - Record and Capture are toolbar icons.
  - The sidebar is unlabelled.
  - Logbook and Trash offer no +.
- **Reading surfaces.**
  - A record's header gives the title once, then status, place and date, then the body in a column at most 680 points wide. The body's repeated first heading is dropped.
  - Threads parse frontmatter into one line, with every field in Info, and show nesting with a guide line. There are no quote bars.
- **Today's "Waiting on you".** Human titles and ages, five rows per group then "Show all", and each row opens its record.
- **The to-do card.** No formatting toolbar; Dictate is a microphone icon in the card's own row of controls. The notes look like an input.

## 5. My review, image by image

All images are in `contact-sheet/`, faithful per `full-screens.log`. **light** and **dark** mean the after images; **before** is #11's head.

| Image | r6 §4 rules checked | Result |
|---|---|---|
| `01-today` | the title first, then "Waiting on you" (human titles, ages, five and Show all), then the to-dos; one selection; toolbar icons | pass. Before: the band above the title, file names, a pill of commit and time. |
| `02-todo-open` | no formatting toolbar; Dictate is a microphone icon in the card's row; the notes look like an input | pass. Before: an `Aa▾` toolbar, and Dictate as a blue text link. |
| `03`–`06` (Inbox, Upcoming, Anytime, Someday) | the same title; one selection style | pass |
| `07-logbook`, `08-trash` | no +, no new-to-do editor | pass |
| `09-meetings`, `13-meeting-open` | the same title; rows with hover and a divider under them; a meeting named by its name, with a quiet date, on a plain page | pass. Before: stray vertical lines, a date as the title, a grey card. |
| `10-records`, `14-record-open` | folder rows under the system triangle; status as dot and word; the header with the title once; the column at most 680 pt | pass. Before: grey capitals, bordered pills, and a frontmatter strip running off the edge. |
| `15-record-info`, `18-thread-info` | developer data only in the Info panel | pass |
| `16-record-source` | Show Source: the raw markdown, in monospace, selectable | pass |
| `11-threads`, `17-thread-open` | frontmatter parsed; "(claimed)" in secondary text; no quote bars; a Reply icon; the column | pass. Before: raw YAML as one paragraph, a quote bar on every message, and the sha inline. |
| `12-organizations` | the same title | pass |
| `pill` | the recording pill (value-driven) | as before; it is not part of r6 |
| `empty/*` | empty states: no invented data; the titles at the top | pass. Records and Threads hide the controls that need data. |

**Not captured, and why:**
- **Hover.** Moving the pointer doesn't make macOS send a hover event without an Accessibility grant, so those shots were dropped rather than kept showing nothing. Every clickable control is covered in code instead: `.accessoryBar`, `OperatorRowButtonStyle` or `OperatorHoverButtonStyle`, with no `.plain` buttons and no `onTapGesture` left in `app/Operator`.
- **Dictation running.** It needs a microphone grant and live audio.
- **Sheets:** Settings, Capture and Edit as Markdown. They are separate windows, and the capture takes the main window.
- **Things 3 alongside.** Still owed (SOW-12 o4).

## 6. Markdown both ways (r6 §5)

| Where | Command | What it does | Test |
|---|---|---|---|
| Records, messages | Copy as Markdown ⇧⌘C | the exact source bytes. The records snapshot now carries each file as written (`source_markdown`), and the app checks it against the index's sha256. | `OperatorRecordsStoreTests` ("exact source bytes checked by sha256") |
| Records, messages | Show Source ⌥⌘U | the raw markdown in monospace, selectable | the `record-source` screen |
| Notes | Copy ⌘C | markdown as the plain-text flavour, whenever the selection carries formatting | — |
| Notes | Paste as Markdown ⌥⇧⌘V | formats what it pastes | `OperatorMarkdownTypingTests` (rendered paste) |
| Notes | Edit as Markdown ⌥⌘U | the note's source, editable only when the round trip loses nothing; otherwise read-only, naming what would be lost | `OperatorMarkdownSourceTests`: four note fixtures round-trip exactly and stably; underline and blank lines are named as losses |

- **All four commands are in the Edit menu.**
- **This changes #8's key:** ⌥⇧⌘V now means "Paste as Markdown", following r6 §5, where before it pasted literally.
- **Steward r4 §4's test is in `OperatorMarkdownSourceTests`:** a record with a remote image and a link renders no attachment, fetches nothing, and keeps both only as links.

## 7. The gate: three failures, each caught and fixed

All runs are `make verify` (with `app-test`) on eng-uk-0006, as `zeobuild`. Every log is in `gate-runs/` and hashes to its result's sha256. `gate-8fde218` is gzipped with `-n` because of one line with trailing whitespace; its uncompressed bytes hash to the recorded value.

| Head | Exit | What stopped it | The fix |
|---|---|---|---|
| `b6ead92` | 2 | Four test recipes compile `OperatorRichEditor.swift` without the design-roles file. I found this by reading the recipes while the host was offline, before its log arrived. | `8fde218`: `OperatorPalette` moves into `OperatorDesignRoles.swift`, which the four recipes now compile |
| `8fde218` | 2 | `OperatorHoverButtonStyle`'s inner view was named `Body`, which `ButtonStyle` reserves. **My mistake:** I committed without the typecheck, because the host was down. | `0a0b2a3` |
| `0a0b2a3` | **0** | 474 s, log `66b05160…`; the contact sheet was taken on this head | — |
| `fd7871e` | 2 | the companion test: "companion was placed off every screen", every time | the real pill bug (§7.1), `f1d5d45` |
| **`f1d5d45`** | **0** | 459 s, log `8517cfb74de3fc7d136e41df8921113b4f5c8cabdd8c2244e4f33d3e0c250393` | — |

### 7.1 The recording pill: the real cause of "No pill appears"

- **SOW-11's hypothesis was only part of it.** It guessed at a place saved on a missing display.
- **The real sequence, which the test showed:**
  1. The panel's hosting view shrank the panel to its content, and that frame (80 × 16) was saved.
  2. On the next launch the saved frame was restored, grown to 206 points from its top edge (so it landed at y = 17, below the Dock), and correctly moved on screen.
  3. Then `setFrameAutosaveName`, called last, restored the stored frame again, over the placement.
- **The fix (`f1d5d45`):**
  - the panel keeps its size (`sizingOptions = []`);
  - the autosave name is set first;
  - the place is chosen after it.

  On the host the test now saves `1958 587 80 206`, on screen at full height.
- **The operator's check** of the pill on a build from this head is r6 §7 step 5.

## 8. The contact sheet: what the operator sees first

- **Where:** `evidence/.../ZEOAPP-SOW-13/contact-sheet/index.html`, with 65 images (JPEG, 1440 px wide).
- **Each row:** before (#11's head, light), after (light), after (dark).
- **At the end:** the empty states.
- **Two ways to open it:**
  - in a checkout of `records/zeoapp`, open `projects/zeoapp/evidence/zeoapp/ZEOAPP-SOW-13/contact-sheet/index.html`;
  - or on the iMac: `scp -r rodbot@mac-mini:/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp/projects/zeoapp/evidence/zeoapp/ZEOAPP-SOW-13/contact-sheet ~/Downloads/zeo-contact-sheet && open ~/Downloads/zeo-contact-sheet/index.html`.

**No build goes to the operator until he has seen it** (r6 §3.4). After his verdict comes a test build from #12's head, which holds no key (steward r4 §3).

**The merges, from GitHub:**
- the operator merged #9 at 00:57:56Z, #10 at 00:59:33Z and #11 at 01:01:21Z;
- `main` is `e2256bca`;
- #12, the redesign, is a draft against `main`.

## 9. Resume pointer

- **Resting status:** `HELD` on o1, the operator's judgment of the contact sheet.
- **Then:**
  1. his findings, fixed and re-shot;
  2. a test build for his Mac, holding no key (steward r4 §3);
  3. r6 §7 steps 5 and 6.
- **Channel audit:** the operator's words are in §1, the pointer goes on #740, and no decision exists only in chat.
