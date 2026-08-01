---
sow: spoken-bubble
project: ducktyper
rev: j
n: 10
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: i
status: FINDING
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble
branch: feat/spoken-bubble
last_host: ENG-UK-0006
last_head_sow_repo: 5df8b97
last_head_work_repo: d9bcd22b
issue_first: true
ledger:
  - claim: sow-08-ledger-claim-4-does-not-reproduce-from-the-committed-record
    state: FINDING
    commit: ducktyper@d9bcd22b
    check: >
      git -C <work_worktree> show d9bcd22b:.episode-cache/925-fixture-spoken-form-notation.ir.json
      piped to grep -c '"spoken"' returns 0 with rc=1. The same pipe into
      jq -r '[..|objects|select(.momentId? == "inline-sum-02")]|.[0]|keys' returns a 14-key node
      whose keys are audioFile debug durationMs endMs kind momentId register sourceLine speaker
      startMs text type voiceVersion wordTimings - no spoken key. The identical grep against the
      WORKING-TREE copy of the same path returns 4 with rc=0. SOW-08 claim 4 asserts that jq over
      the 925 IR shows every notation-bearing bubble carrying a non-empty spoken; run against the
      commit that claim binds to, it does not. Blocks SB-TRACE-07 sections 3 and 4, SB-TRACE-08
      sections 2, 3 and 6.
  - claim: the-committed-925-ir-predates-the-spoken-work-so-the-evidence-artifact-never-landed
    state: FINDING
    commit: ducktyper@902a4380
    check: >
      git -C <work_worktree> log --oneline -3 on
      .episode-cache/925-fixture-spoken-form-notation.ir.json returns exactly one commit, 902a4380,
      the RULING-082 episode-cache tracking commit - not 166902b2 and not d9bcd22b. The IR carried
      in the record is therefore the pre-spoken compile. The retimed IR carrying spoken and the new
      ASR word timings exists only as uncommitted working-tree bytes, the 212 insertion 208 deletion
      diff recorded at SOW-09 ledger entry 3. Block SB-TRACE-08 section 7.
  - claim: the-empty-jq-result-is-absence-not-instrument-failure-A-A-diagnosed
    state: FINDING
    commit: ducktyper@d9bcd22b
    check: >
      The first spoken query returned empty and was NOT recorded as absence until the instrument
      was diagnosed against a known-positive case. The same filter shape
      ..|objects|select(.momentId? == "inline-sum-02") returns a populated 14-key node from the same
      bytes, so the traversal reaches bubble nodes and the empty spoken result is a true negative.
      A sibling query in the same block DID fail this way and was discarded: wordTimings keyed off
      the audio-report returned four zeros, and jq -r keys on that file shows its top level is
      alreadyOnDisk cacheDir cacheHits clips episode failures finishedAt irPath saMediaRoot
      startedAt totalEvents totalWallMs ttsCalls - no wordTimings at all. The zeros were a guessed
      schema, not data. Blocks SB-TRACE-07 sections 5 and 6, SB-TRACE-08 section 6.
  - claim: computeTokenEnds-pads-every-surplus-timing-to-the-full-string-length
    state: FINDING
    commit: ducktyper@d9bcd22b
    check: >
      git -C <work_worktree> show
      d9bcd22b:packages/comic-episodes/src/dispatchers/BubbleDispatcher.tsx piped to sed -n 156,172p
      shows computeTokenEnds splitting text on whitespace, pushing the running character offset for
      each non-blank token, and then, while tokenEnds.length is below expectedCount, pushing
      text.length for every remaining entry. wordDrivenReveal calls it with
      expectedCount = wordTimings.length and divides by total = text.length, i.e. reveal is measured
      in CHARACTERS. This is a source reading and is claimed only as what the bytes at this commit
      say. The runtime consequence for the summation beat is INFERRED in section C below and is NOT
      claimed here - no test was run and none of the retimed data is in the record to run it against.
      Blocks SB-TRACE-06 sections 7 and 8, SB-TRACE-08 section 1.
---

# SOW — Phase SPOKEN-BUBBLE · Rev J — the chain's own check does not reproduce, and the DoD is gated on the same missing bytes

> **Created:** 2026-08-01 · **Last-updated:** 2026-08-01 · **Status:** `FINDING`
> (`lifecycle: SELF-CORRECTION`)

## A. The correction, stated plainly

SOW-08 rev H filed `status: SHIPPED`, `lifecycle: CLOSEOUT-RECORD`, with six ledger entries.
**Its fourth check cannot be reproduced by anyone but its author.** The check reads a `jq` query
over the 925 IR proving every notation-bearing bubble carries a non-empty `spoken`. Run
content-addressed against `d9bcd22b` — the commit the claim binds to — the query returns nothing,
because the committed IR is the pre-spoken compile last written by `902a4380`. The four `spoken`
occurrences live in uncommitted working-tree bytes.

The author was not careless and the query was not wrong *when run*. It was run inside a dirty
tree, against bytes that were real on that screen and that never entered the record. That is
precisely the failure class the SOW keystone exists to prevent, arriving one layer in from where
it is usually caught: not a claim with no check, but a **check whose evidence is not durable**.
The keystone forces a check to exist; nothing yet forces the check's *inputs* to be committed.

This is a structural gap, not a lapse to apologise for. Naming it is the expected move.

## B. What this rev does NOT overturn

Scope discipline matters more than drama here. Three of SOW-08's claims are untouched by this:

- **Claim 1** (the bubble speaks) rests on an operator eye-verdict of a rendered artifact — the
  only verdict that counts for a perceptual claim, and honestly filed as `none — <reason>`.
- **Claim 2** (schema + routing stage + guard as one gated unit) rests on workspace `npm run`
  gates and a full `make verify`, against TypeScript that is committed at `166902b2`.
- **Claim 3** (the dispatcher prefers `spoken`) I re-verified myself this session:
  `bubbleDisplayText` at `BubbleDispatcher.tsx:301` returns `event.spoken` first, and
  `computeReveal`/`bubbleSizingText`/`pagesForBubble` all resolve through it.

**The code shipped.** What did not land is the *evidence artifact* — which, per `902a4380`'s own
commit message, is tracked precisely because it holds paid, non-reproducible API results and is
the only record of what a render consumed. An uncommitted one is one checkout from gone, and the
paid Rime and Speechmatics calls in it are exactly the cost SOW-08's own FOREIGN finding flagged.

## C. The DoD is gated on the same missing bytes [INFERRED — read as hypothesis]

My charter asks a verdict: is the summation-beat pacing drift EDITORIAL (verbalization too wordy,
a taste fork for the operator, charter §F) or TIMING/GEOMETRY (SB's, RULING-079)?

What the source says at `d9bcd22b`, as read (ledger entry 4): reveal maps word-timing *i* to the
character offset ending display-word *i*, over `total = text.length`. When display words and word
timings are equinumerous that is clean per-word reveal. When the display string has **fewer**
words than there are timings, every surplus entry is padded to `text.length` — the reveal
saturates at 1 and holds while the voice keeps speaking.

**[INFERRED], not claimed:** that describes the *pre-*SOW-08 summation beat, where ~4 glyph-tokens
of raw notation met 24 ASR timings. If so, SOW-08 substantially *improved* this beat, and what the
operator noticed is a residual ASR-token versus display-word mismatch — a much smaller, and
plausibly EDITORIAL, effect — surfaced into visibility because the bubble finally shows enough
words for any drift to be seen at all. The `+1053.2%` estimate drift on `inline-sum-02` is
consistent with this: it measures compile-time estimate against retimed reality, which is the
signature of a wordy verbalization, not of reveal math.

**I cannot settle it from the record, and I will not guess at a stream boundary.** Testing it
needs display-word counts against per-moment `wordTimings` lengths from the retimed IR — the file
that did not land. The evidence required to answer the DoD *is* the evidence named in section A.

## D. What is asked (none of it self-authorizable)

1. **Disposition the working-tree IR.** SOW-09 §B.1 offered three readings; this rev resolves it
   to **(c)**: these are spoken-bubble's own unlanded outputs, not a foreign seat's work. The
   remaining unknown is the untracked `…9x16.midpoints.props.json` written at 17:44, whose
   provenance is still not established. I have read no diff content — only a token count — and I
   will not commit bytes I have not inspected under this stream's name.
2. **The trunk.** `org/main` diverged mid-session: base `fef5fde` fast-forwarded to `13adb1e`
   (GOV-MASTER SOW-11, banking rulings 093–097), while SOW-09's commit `5df8b97` sits only on this
   laptop. `git -C org pull --rebase` then push. Rebasing a shared base is not a stream's to take.
3. **A candidate gate, offered not asserted.** If a check's evidence lives in a tracked artifact,
   that artifact should be committed *before* the check is cited — or the check names the commit
   its inputs are in. Whether that is worth a gate, a lint rule, or nothing at all is Master's;
   the recurrence evidence is one incident in one stream so far.

## E. Carry-forward

- SOW-09's ledger entry 3 recorded the dirty tree with `check: none` because uncommitted state is
  unreproducible. **That entry is now partly redeemed:** entries 1 and 2 here prove the same
  situation content-addressed, which is what a durable finding looks like.
- RULING-079 remains unread. I deliberately did not read 087/088/093 §4/094 either: having read
  SOW-08's body, none bears on ownership of the pacing question. That narrowing is a decision, not
  an omission.
- Two diary entries owed: (1) a `jq` filter returning empty is not absence until A/A-diagnosed
  against a known-positive — the audio-report `wordTimings` zeros in the same block were a guessed
  schema and were discarded; (2) a check run inside a dirty tree passes for its author and fails
  for the record.

## F. Resume pointer

The DoD is unchanged and now has a sharp shape: compare per-moment display-word count against
`wordTimings.length` for `inline-sum-02`. Equinumerous → per-word reveal → EDITORIAL. Materially
fewer display words → padding saturation → TIMING/GEOMETRY, SB's under RULING-079. That query is
one read-only block **once §D.1 is dispositioned and the retimed IR is in the record.** Until
then the honest state of the verdict is UNKNOWN, and UNKNOWN is a verdict, not a gap to fill with
a lean. Read every IR via `git show <commit>:<path>`, never the working tree.

**Channel audit:** all decisions, findings and ruling-requests this session are filed in the SOW
chain: **yes** — SOW-09 and this rev carry every observation made since boot. No exceptions.
