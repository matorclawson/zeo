---
sow: composition-canvas
project: ducktyper
n: 3
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-22
updated: 2026-08-22
supersedes: 2
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: d2dac06b
requested_by: "operator, live in successor session 2026-08-22: 'do number 3
  and compose the coverage sow' -- number 3 in the accepted handover is the
  missing Compose Phase 4/6/7/9 coverage SOW plus the disk-persistence
  question from composition-canvas-SOW-1, answer-or-retire"
resolved_by: null
done_when: "N/A -- terminal retroactive record. Its job is to map already-
  shipped Phase 4/6/7/9 bytes to the composition-canvas chain and dispose the
  old persistence question from the shipped contracts, without claiming new
  implementation work."
restaufwand: 0
next_three_acts:
  - "None owed by this filing. Future Compose work starts from the current
     contract: moments YAML is authoritative; Save is the conflict-checked
     atomic episode-source boundary; tldraw remains a transient projection."
ledger:
  - claim: compose-phase-4-scene-creation-and-source-persistence-now-recorded
    state: SHIPPED
    commit: "ducktyper@e02985e5 + ducktyper@c930de46 (merged in
      ducktyper@3cbfdfbf)"
    check: "Direct commit descent: e02985e5 adds episode/moment creation,
      compiler preview, hash-checked source writes, save-state UI, and the
      server-side source boundary; c930de46 adds byte-stable CST edit tests,
      real-compiler save round trips, stale-write/conflict recovery, and
      browser-visible save states. Both commits are ancestors of current
      ducktyper main. docs/COMPOSITION_CANVAS.md now specifies Preview Save as
      read-only and Save as the sole existing-episode disk boundary, using
      expectedHash, a same-directory unique temporary file, atomic replace,
      fresh compile, and rollback/removal on post-write failure."
    gate: "git show --stat e02985e5 c930de46; git merge-base --is-ancestor
      3cbfdfbf main; compose-phase9-merge-review-SOW-1's independently watched
      full dt verify and source-persistence review"
  - claim: compose-phase-6-workspace-and-still-compare-now-recorded
    state: SHIPPED
    commit: "ducktyper@c23ed2c8 + ducktyper@952c92e7 (merged in
      ducktyper@3cbfdfbf)"
    check: "Direct commit descent: c23ed2c8 replaces fixed chrome with nested
      split panes, a dedicated Remotion Still Compare dock, command undo/redo,
      and browser checks at 1280x720, 1440x900, and narrow widths; 952c92e7
      closes loading, compact-navigation, persisted-pane, Still retry, and
      accessibility acceptance gaps before host extraction. The persisted
      pane visibility and split ratios are browser UI preferences only; they
      are not episode or canvas document state."
    gate: "git show --stat c23ed2c8 952c92e7; Phase 9 Playwright matrix and
      focused composition-verify inherited these workflows"
  - claim: compose-phase-7-host-neutral-interaction-contract-now-recorded
    state: SHIPPED
    commit: "ducktyper@f33304ae (merged in ducktyper@3cbfdfbf)"
    check: "Direct commit descent: handle projection, drag-to-command, snap
      overlays, and viewport math move into React-free
      @sa/composition-canvas interaction adapters; render and schematic hosts
      reduce equivalent gestures to byte-equivalent AuthoredMomentDraft
      changes; constraint errors survive into Problems and block Save. This
      is the parity seam Phase 8's transparent tldraw host consumes rather
      than bypasses."
    gate: "git show --stat f33304ae; interaction-parity and constraint tests
      are included by dt composition-roundtrip / composition-verify"
  - claim: compose-phase-9-hardening-and-tolerance-now-recorded
    state: SHIPPED
    commit: "ducktyper@c3c11ec2, merge ducktyper@3cbfdfbf, tolerance merge
      ducktyper@42d9fd3f"
    check: "Direct commit and filed-evidence descent: c3c11ec2 adds named dt
      composition-verify, composition-roundtrip, and composition-compose-
      smoke gates; canonical compiler fixtures 900/901/910/912 plus an
      ephemeral shell; 1x1, 4x5, and 9x16 projection/A/A coverage; desktop,
      1440-wide, and compact browser workflows; and deterministic Schematic/
      chrome baselines. compose-phase9-merge-review-SOW-2 records the
      follow-up perceptual comparison at 42d9fd3f, including independently
      measured noise, pass/fail discrimination proofs, unmodified baselines,
      focused composition-verify green, and full dt verify green."
    gate: "compose-phase9-merge-review-SOW-1 and SOW-2 read to EOF; Sparring's
      sampled-descent reception SPARRING-NOTE-COMPOSE-PHASE9-TOLERANCE-
      2026-08-21 grades the tolerance well-grounded and the production gate
      discriminating both ways"
  - claim: disk-persistence-question-answered-by-shipped-contract
    state: SHIPPED
    commit: "ducktyper@3cbfdfbf"
    check: "The question in composition-canvas-SOW-1 was binary only because
      Phase 3 stopped at an in-memory source buffer. Shipped Phase 4/9 bytes
      resolve it into three deliberately separate state classes: (1) moments
      YAML is authoritative and Save persists accepted commands to that
      source through conflict-checked atomic replacement; (2) pane visibility
      and split ratios may persist as browser UI preferences; (3) tldraw
      shape/document state never persists -- no persistenceKey, getSnapshot,
      .tldr data, shape records in episode source, or episode/moment/shape
      data in the SDK preference record. Therefore source persistence is
      ACCEPTED AND SHIPPED; canvas-native persistence is REJECTED by design."
    gate: "docs/COMPOSITION_CANVAS.md sections 'Apply layout and persistence'
      and the Phase 8/9 amendments in docs/decisions/composition-canvas-
      spike-01.md; compose-phase9-merge-review-SOW-1's direct grep/test
      verification of the no-canvas-persistence invariant"
---

# SOW — composition-canvas, Rev 3 (retroactive Phase 4/6/7/9 coverage and persistence disposition)

## Why this filing exists

The work is already shipped, merged, and independently gated, but the corpus
trail skipped four named phases. `composition-canvas-SOW-1` records Phase 3;
`composition-canvas-SOW-2` retroactively records Phases 1/2; the separate
`compose-phase9-merge-review` chain records the Phase 9 merge review and its
screenshot-tolerance repair. None of those gives Phases 4, 6, 7, and 9 their
place in the initiative's own `composition-canvas` chain. Both the Phase 9
review and Sparring's reception name that as a real coverage gap.

This is the same append-only repair shape as SOW-2: a later filing records
earlier shipped work without pretending it chartered or caused those bytes.
It changes no work-repo source and claims no fresh implementation gate.

## The missing phase map

### Phase 4 — scene creation and authoritative source persistence

`e02985e5` builds catalog-backed episode and moment creation, compiler preview,
save-state UX, and the hash-checked server write boundary. `c930de46` proves
byte-stable CST edits, real-compiler save round trips, stale-write conflicts,
rollback, and browser-visible states.

This is the answer to Phase 3's open question: accepted Compose commands may
persist to `content/episodes/<slug>.md`. The moments YAML remains the document;
compiled IR, Remotion, and tldraw remain projections.

### Phase 6 — operator workspace and render-look verdict surface

`c23ed2c8` adds responsive nested panes, Still Compare, draft undo/redo, and
layout smoke across desktop and narrow widths. `952c92e7` closes the concrete
loading, navigation, restored-pane, retry, and accessibility gaps.

Browser persistence here means chrome preferences such as pane visibility and
split ratios. It does not create a second authoring document.

### Phase 7 — one interaction contract for every host

`f33304ae` extracts host-neutral handle, gesture, overlay, and viewport logic
into `@sa/composition-canvas`. Render and Schematic hosts share the same
command path; equivalent gestures must yield byte-equivalent authored drafts;
constraint errors block Save rather than being lost at a UI boundary.

That seam is what made Phase 8's later tldraw return safe: tldraw became another
transient input host over the real Remotion art, not an alternate document or
resolver.

### Phase 9 — hardening becomes a named gate

`c3c11ec2` turns the Compose acceptance surface into discoverable operator
commands and the repository gate: canonical source fixtures, every supported
aspect ratio, zero-edit A/A, host parity, source save/reload/conflict flows,
desktop/compact layouts, and deterministic Schematic/chrome screenshots.
`3cbfdfbf` merges the phase. `42d9fd3f` merges the measured screenshot-
tolerance follow-up, already proven to accept the observed environment noise
and reject independently authored visual violations.

## Persistence disposition

The old question is closed by the shipped contract, not by choosing one broad
meaning of “persistence”:

1. **Episode source persists.** Save alone crosses the disk boundary, with a
   preview compile, expected-hash conflict check, atomic replacement, fresh
   compile, and rollback on failure.
2. **Workspace preferences may persist.** Pane visibility and split ratios are
   browser chrome state, never story state.
3. **Canvas documents do not persist.** No tldraw snapshot, persistence key,
   `.tldr` file, or shape record becomes source of truth. Completed gestures
   become declarative source commands and are reprojected.

So the disposition is: **source persistence shipped; canvas-native persistence
rejected.** No further operator confirmation is owed on the question
`composition-canvas-SOW-1` carried.

## Scope boundary and channel audit

This filing does not reopen Phase 9, regenerate screenshots, modify Compose,
or infer coverage for an unnamed Phase 5. It records only the four gaps named
by the governing handover and the already-filed Phase 9 review. Phase 8 remains
documented by the dated amendment and by the Phase 9 merge record that reviewed
its tldraw adoption directly.

The operator asked for this coverage SOW in the successor session. Every
substantive claim above descends to work-repo commits, the live Compose docs,
the two Phase 9 SOWs, or Sparring's independent reception; the filing does not
promote a prior narrative into evidence by repetition.

— DUCKTYPER Master, 2026-08-22
