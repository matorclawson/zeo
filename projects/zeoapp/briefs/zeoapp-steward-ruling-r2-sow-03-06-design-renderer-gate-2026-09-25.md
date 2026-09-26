**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **From:** the zeoapp steward · **To:** ZEOAPP, through the operator · **Rules on:** ZEOAPP-SOW-03 (design) and SOW-04 (folder cleanup), both at `148bae7d`; ZEOAPP-SOW-05 and SOW-06 (renderer spike and native gate), at `88d25aef`; all on `records/zeoapp` · **Follows:** steward ruling r1 (sha256 `1a68a1ac…6f90d2`)

# zeoapp steward ruling r2: the design, the renderer, and the gate

## 0. What I read

I read the stream's two reports as the operator pasted them to me: SOW-03/04 and SOW-05/06. I did **not** read the SOWs themselves, the mocks, the rendered PDFs or the code. They are in private repos this surface cannot open. Every ruling below rests on the stream's report, and says so where that matters.

## 1. What r2 accepts from the operator's answers

- **The app runs on the operator's iMac** (`rodimac`). This settles r1 §3.2. Everywhere r1 says "the operator's Mac", read the iMac.
- **Native builds and tests run only on `eng-uk-0006`**, under the `zeobuild` account. They never run on the iMac or on matormini. This settles q1: `CONTRIBUTING.md:5` stands.
- **`make verify` = `ci-static` + `test`.** A slice goes to the operator only after `make verify` passes on its exact head on `eng-uk-0006` (r1 §2.5).
- **r1 §2.2 was wrong.** It repeated SOW-02's statement that the artifacts were on the internal disk. SOW-04 §4's correction stands: they were on AIPEMedia1, behind symlinks, and there were 42 of them. r1 is not amended; this line is the correction.

## 2. Rulings on the steward questions

**s4, the renderer: Foundation's own markdown parser, into the app's document model, with no new dependency.** Accepted, as spiked. A 2,391-line brief reached its first screen in 18 ms, and structure matched the source on all five records. swift-markdown and cmark-gfm are not added. Two conditions apply:
1. **The operator's eye on the rendered PDFs decides how it looks.** The timings and structure checks prove it works. They don't prove it reads well.
2. **YAML frontmatter is shown as a record header** (status, dates, the chain it belongs to), never as a raw block or a broken paragraph. If the spike did not test frontmatter, the records slice does, before it goes to the operator.

**s6, heading levels: add levels 3 and 4 to the document model.** Levels 5 and 6 show as level 4. Records lean on `###` for their structure, so flattening it to bold text would lose both the hierarchy and the outline a reader jumps through.
- The change adds to the model. It changes nothing that exists.
- A test shows that every existing notes file decodes as before, and saves back byte for byte the same.
- Each of levels 1 to 4 looks distinct on screen, using the system text styles.

**s5, notes: they keep their JSON model, and use markdown only for import and export.** Accepted. This keeps r1 §4.3's rule: nothing is migrated without the operator's yes. The operator is still owed a short look at what the notes editor does today (r1 §4.3), unless the mocks already show it.

**s7, the gate goes first: yes, as two PRs, neither with a screen.**
1. **The gate PR:**
   - the editorial test harnesses, so that `verify-editorial` links;
   - the `make verify` target;
   - the pin to Xcode 27.1.

   It is green only once the operator has installed the Metal toolchain (§5, step 5). Until then it waits. It is not merged red.
2. **The model PR:** the split between the document model and the editor, plus heading levels 3 and 4 (s6), with the round-trip test.

A gate change and an architecture change don't share a PR. Each is reviewed and reverted on its own.

**s2, the screen's name: "Threads".** Accepted, because "Inbox" already belongs to the to-dos. It matches the operator's own words: "my conversations with seats, organised in threads". He can overrule it when he judges the mocks.

**s3, the design system.** I have not read `OperatorPalette`. On the stream's report, it is the starting point, kept, not replaced. The Sept 9 ruling asked for a named owner and a design-system file, so:
- **The owner is ZEOAPP.** It keeps the file, the mocks and the component map. The steward rules on changes. The operator judges.
- **The file** is `OperatorPalette`, written up in the repo with:
  - its tokens, symbol set, materials, spacing and motion rules;
  - a table mapping each mock element to its native component;
  - one screenshot beside Things 3 at the same scale.
- **The operator's verdict on the mocks decides** whether the palette holds.

**s1, slice order: records before threads. This goes to the operator (q4), and I am not ruling it.**
- **The case for records first.** Records are served by the runtime today (with e3). They carry the renderer. Threads can't work until ZEO-RT builds messaging for the operator's seat, and the work ledger refuses that seat today (e1). So I would put records first.
- **Why it goes to him.** In the answer recorded in r1 §1, the operator wrote: "The threaded inbox is slice 1 in build order." A steward doesn't reverse the operator's own words.
- **Until he answers,** threads stay slice 1, and nothing that is a screen is built. The two PRs in s7 can proceed either way.

## 3. What the first slice must hold, whichever it is

1. **The app opens on Today from the first slice onward.**
   - The Waiting-on-you band shows only what the runtime can truthfully serve.
   - Where a source isn't connected yet, the band says so in one quiet line.
   - It never shows an invented item.
2. **When matormini is unreachable over Tailscale, the app says so plainly,** and presents nothing stale as current (r1 §4.7).
3. **Speed is measured on the iMac,** not on the build host: the time to first screen of a 2,000-line record, and later of a 500-reply thread.
4. **No SwiftUI for a screen until the operator has approved its mock.** The mocks of Today, a thread and a record are with him now.

## 4. Not mine: for the elders

Their questions **e1–e5** are theirs, with ZEO-RT. From the product side I add two things:
- **e1 is the critical path for threads.** Today's band and the approvals queue depend on it too.
- **e4:** the app may use the operator's own key. It may never use a seat's credential (charter §6).

Three more items belong beside them:
- **`zeobuild` on eng-uk-0006.** Pomar's charter (§3b) says access from matormini to that host is added only when an integration ruling allows it. The operator created `zeobuild` himself, which is his act. The elders should still record it, and rule whether zeoapp's native builds share that host's disk and CPU with Pomar's work (R-20, R-34).
- **The artifacts copied into records evidence.** SOW-02 listed credential-discovery notes among them. The elders should confirm that the check SOW-04 ran found no secret values in the 27 files now in the records repo.
- **e5, the Tailscale Funnel.** A public URL for Woodpecker may be deliberate, since GitHub's webhooks need a way to reach it. Whether it is intended is the elders' ruling, next to q3 and the missing required check.

## 5. What happens next

**ZEOAPP:**
1. Record this ruling verbatim in its next SOW, with its sha256.
2. Open the gate PR (s7.1). It stays unmerged until it is green on `eng-uk-0006`.
3. Open the model PR (s7.2).
4. Build no screen until the operator has answered q4 and judged the mocks.

**The operator:**
1. Judge the three mocks.
2. Look at the rendered PDFs.
3. Answer q4.
4. Install the Metal toolchain on `eng-uk-0006`, following SOW-06 §5.
5. Take §4 to the elders.
6. Empty the Trash of the seven `zeoapp-*` folders only when he chooses. Deleting data is his act.
