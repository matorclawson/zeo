---
sow: comic-slides-bubbles
project: ducktyper
n: 13
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 12
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: bf8bd8a1
requested_by: "comic-slides-bubbles-SOW-12's own next_three_acts: Master
  independently re-verifies (fresh render, direct-viewed, not the stream's
  own PNGs) and runs the merge ritual"
resolved_by: "ruling: 313"
done_when: "N/A -- terminal state, this filing IS the done record"
next_three_acts:
  - "RULING-310 §4's own remaining steps (4: effect-text/thought-bubble
     folding into the same solver, 5: the preference-GP session) are the
     next real chartered work for this stream -- neither started nor
     owed by this filing"
  - "File a separate FINDING for the pre-existing, unrelated sfx-enum-check
     drift discovered on trunk during this merge's gate run (see ledger) --
     not this stream's scope, needs its own dispatch"
  - "Proceed to covers-defect-pass-3 (session-handover-2026-08-19-SOW-1's
     own item 2), queued behind this item per the handover's priority order"
restaufwand: 0   # RULING-313's own conformance clause is fully met; the
  # stream's own remaining RULING-310 steps 4/5 are separately-chartered
  # future work, not restaufwand of THIS fix
ledger:
  - claim: xslot-independently-reverified-by-master-not-trusting-stream-PNGs
    state: SHIPPED
    commit: ducktyper@bf8bd8a1
    check: "BEHAVIORAL, not presence: Master personally re-ran
      `npx dt comic-slides-render --protocol=974-fixture-profrod-one-register-slides
      --format=linkedin-carousel` on stream/comic-slides-xslot in a FRESH
      render (not reused from comic-slides-bubbles-SOW-12's own render),
      then Read all 4 output PNGs directly, byte-for-byte fresh pixels.
      S1: Rod clearly on the right third of frame, bubble upper-left
      ('Your board looks busy...'), visible tail descending to his mouth.
      S4: identical pattern, Rod right, bubble left ('One register. One
      lesson...'), tail to mouth, plus S4's own distinct black
      'Join the classroom' CTA band. Both match Sparring's own worked
      example wording by direct eye comparison -- RULING-313's own
      conformance clause, met as written, a second time, independently."
    gate: "RULING-313's own conformance clause: direct visual comparison
      against Sparring's own worked example, not a metrics checklist"
  - claim: s2-s3-no-regression-confirmed-by-master
    state: SHIPPED
    commit: ducktyper@bf8bd8a1
    check: "BEHAVIORAL: same fresh render's S2/S3 PNGs Read directly.
      S2 (two-shot): Mator (wizard robes) left, Rod right, both bubbles
      correctly paired above their own speaker, reading order preserved.
      S3 (establishing, RULING-312-accepted near lane): bubble upper-left,
      zero head overlap, 'CHALK!' effect text legible, tail to mouth.
      Neither shows any visible change from the pre-merge composition."
    gate: "RULING-313's own conformance clause's own S2/S3 non-regression
      corollary (SOW-12's own scope note: 'don't let a global solver
      change regress it')"
  - claim: branch-gated-independently-by-master-before-merge
    state: SHIPPED
    commit: ducktyper@de439eb3
    check: "dt hygiene-check (clean) + npm run typecheck (clean, every
      workspace) + dt lint-ci (clean) + vitest run
      packages/comic-primitives/src/layout/ (114/114 green) run directly
      by Master on stream/comic-slides-xslot BEFORE merge, independent of
      comic-slides-bubbles-SOW-12's own prior gate run (not reused)."
    gate: "WORK-REPO.md's lighter pre-push-shaped subset"
  - claim: merged-no-ff-gated-again-on-main-pushed
    state: SHIPPED
    commit: ducktyper@bf8bd8a1
    check: "git merge --no-ff stream/comic-slides-xslot into main (exactly
      the 5 files the branch diff named, nothing extra swept in); same
      hygiene/typecheck/lint-ci/layout-vitest gate re-run on merged main,
      all green; git push origin main succeeded
      (79291091..bf8bd8a1), pre-push hook's own full lint:ci/typecheck/test
      re-run across every workspace also green (screenwriter/sfx/studio/
      voice test suites all shown passing in the push's own output)."
    gate: "the merge ritual: rebase, gate on branch, merge --no-ff, gate
      again on main, push"
  - claim: pre-existing-unrelated-sfx-enum-check-drift-found-and-set-aside
    state: FINDING
    commit: "N/A -- observation, not a landed change"
    check: "BEHAVIORAL: ran `dt verify` (the full gate, not the lighter
      subset) on main BEFORE this merge, at 79291091 -- the same commit
      session-handover-2026-08-19-SOW-1 certified 'gate-green'. It failed
      identically: sfx-enum-check red, 'committed sfx block differs from
      the manifest's curated set, committed 5183 bytes, generated 5119
      bytes.' Confirmed this predates and is unrelated to the xSlotPattern
      diff (hygiene/typecheck/lint-ci/test all independently green on
      both pre- and post-merge main; the RULING-008 F3 drift check depends
      on the machine-local, gitignored SFX vault manifest, not on
      anything this diff touches). Most likely cause, not confirmed:
      chiptune work (90f44bd9, landed via Cursor outside this relay per
      the handover's own note) touched vault SFX content without
      regenerating this derived enum. Did NOT fix it inside this merge --
      out of scope, would need its own investigation and review. Not a
      block on this merge: the pre-push hook that gates the actual push
      does not run this specific full-verify-only check, confirmed by the
      push succeeding cleanly."
    gate: "none -- this is a FINDING, not a fix; filed as its own item in
      next_three_acts for a dedicated dispatch"
---

# SOW — comic-slides-bubbles, Rev 13 (Master independently re-verifies and merges RULING-313's fix)

## What this filing does

Closes the loop `RULING-313` opened: the operator's report of "no real
visual change," Master's own self-correction naming its prior
verification as insufficiently rigorous, the re-chartered fix
(`comic-slides-bubbles-SOW-12`), and now Master's own independent
re-verification and merge — the exact discipline `RULING-313` itself
exists to enforce, applied a second time, by a different act than the
one that failed it the first time.

## Why "independently" is not decorative here

`comic-slides-bubbles-SOW-11` trusted booleans over the actual render and
was wrong. `SOW-12` did the right thing and does not repeat that mistake
— but `SOW-12`'s own text says plainly: *"do not trust this SOW's own
PNGs without re-rendering."* Taking that at its word: this filing's own
render is a fresh `dt comic-slides-render` invocation, not a reuse of
`SOW-12`'s output directory, and its own gate run is a fresh command
execution, not a re-citation of `SOW-12`'s own gate log. Both are
described concretely in the ledger above — what was actually seen, not
"matches."

## The one open finding this merge surfaced, not caused

`dt verify`'s `sfx-enum-check` (RULING-008 F3) is red on trunk, and was
already red at `79291091` — the exact commit the prior session's own
handover certified gate-green. This is real drift, but confirmed
unrelated to this diff (isolated by running the full lighter-subset gate
on both sides of the merge; only this one check, which depends on
machine-local SFX vault state, is red) and predates this session
entirely. Not fixed here — regenerating and committing a derived-code
block is its own reviewable act, out of this stream's scope, and bundling
it into this merge would repeat exactly the kind of silent scope-creep
this corpus's own discipline warns against. Named honestly, filed as a
`next_three_acts` item for a dedicated dispatch, not swept under this
closeout.

## What remains

`RULING-310` §4's own steps 4 (effect-text/thought-bubble folding) and 5
(the preference-GP session) are real, chartered, future work — untouched
by this filing. `covers-defect-pass-3` (session-handover-2026-08-19-SOW-1's
own item 2) is next in priority order.

## Channel audit

All decisions this session are filed in the SOW/ruling chain: yes.
`RULING-313` is the sole trigger; this filing is its own closeout, citing
the ruling directly rather than re-deriving conformance criteria. The
`sfx-enum-check` drift finding is named here rather than silently
worked around or left undiscovered.

— DUCKTYPER Master, 2026-08-19
