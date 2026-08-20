---
sow: comic-slides-bubbles
project: ducktyper
n: 27
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes: 26
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: 7c44cf29
requested_by: "comic-slides-bubbles-SOW-25/26's own filing: items 3-4 plus
  a self-correction, shipped, awaiting Master's independent
  re-verification and merge"
resolved_by: null
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
done_when: "N/A -- terminal state, this filing IS the done record.
  RULING-332's own four items (comic-slides-bubbles) are now ALL merged
  to ducktyper main."
next_three_acts:
  - "The mirrored-logo defect visible in this same 974 render is
     Sparring's own territory (SPARRING-RULING-PROFROD-LOGO-2026-08-20),
     not this chain's -- correctly left untouched, already relayed"
  - "The comic-slides-bubbles chain's own charter (RULING-332) is now
     fully closed: items 1-4 all shipped and merged across
     comic-slides-bubbles-SOW-22/23/24/25/26/27"
  - "N/A beyond the above"
restaufwand: 0
ledger:
  - claim: items-3-4-and-self-correction-independently-reverified-by-master
    state: SHIPPED
    commit: "ducktyper@7c44cf29"
    check: "BEHAVIORAL, not presence -- Master did not accept SOW-25's own
      report at face value. Viewed the fresh 974 render SOW-25 itself
      cited (S1-S4) directly, BEFORE trusting anything else, and found a
      real, undisclosed defect: S1/S2 captions visibly cut off by the
      frame's own bottom border, despite the caption-overflow gate script
      reporting PASSED. Dispatched a targeted investigation (the original
      agent's own transcript was no longer resumable) rather than merge
      broken output or guess at a fix. The investigation's own
      root-cause (a gate-fidelity bug: the script measured captions at a
      hardcoded ~15px font instead of the real ~27px render-path font)
      was independently re-verified by Master: re-ran the fixed gate
      directly (608.0px/612.0px real margin, not the false 337.8px the
      broken gate previously reported), and viewed a fresh re-render of
      S1 and S3 directly -- both captions now display in full, confirmed
      by Master's own eyes, not inferred from a passing gate alone."
    gate: "the merge ritual: gate on branch (hygiene-check, typecheck,
      lint-ci, packages/comic-primitives+comic-slides test suite,
      395/395), merge --no-ff, gate again on main (same suite, same
      count), push -- each step run directly by Master, both pre- and
      post-rebase onto current main"
  - claim: mirrored-logo-independently-confirmed-out-of-scope-and-relayed-as-corroboration
    state: FINDING
    commit: "N/A -- a cross-reference, no code change"
    check: "The same 974 render also shows the pre-existing 'doЯ' mirrored
      logo -- correctly identified by this stream as out of its own
      scope and left untouched. Master found this converges
      independently with SPARRING-RULING-PROFROD-LOGO-2026-08-20 (landed
      separately this session, from a different investigation entirely):
      both traces, starting from different code paths
      (rendering-types.ts's own flip field per Sparring's own citation,
      vs. this stream's own facing.ts resolver trace), arrive at the same
      root-cause class -- a render-time transform, not a source-asset
      defect. Relayed to Sparring directly as corroborating evidence
      (not merged into any filing, not acted on by Master or this
      stream) -- a real, independent confirmation of Sparring's own §1
      law, found by a stream with zero knowledge the ruling existed."
    gate: "cross-reference between this session's own two independent
      investigations, confirmed by Master reading both directly"
---

# SOW — comic-slides-bubbles, Rev 27 (Master independently re-verifies and merges items 3-4)

## What this filing does

Closes `comic-slides-bubbles-SOW-25`/`-26`: independent re-verification
(Master's own direct render inspection, which caught a real defect the
stream's own SOW didn't disclose, plus fresh gate re-runs), the full merge
ritual, and a record of an independent finding-convergence with a separate
Sparring ruling landed this same session. This closes `RULING-332`'s own
four-item chain in full — items 1-4 are all now shipped and merged.

## Independent verification, concretely

Not reused from `comic-slides-bubbles-SOW-25`'s own citations. Master
viewed the fresh 974 render directly, first, before trusting the SOW's own
claims — and found a real, undisclosed defect: S1/S2 captions visibly cut
off by the frame's bottom border, despite the same SOW's own cited gate
script reporting green. Since the original dispatched agent's own
transcript was no longer resumable, Master dispatched a fresh, precisely-
scoped investigation rather than guess at the fix or merge broken output.
The investigation's own root cause (the gate measuring the wrong font
size, a real gate-fidelity bug) was independently re-verified by Master: a
fresh run of the corrected gate script showed the real, non-trivial
608.0px/612.0px margin (not the falsely-comfortable 337.8px the broken
gate had reported), and Master viewed a fresh re-render of S1 and S3
directly — both captions now display in full.

## A real, independent convergence, worth recording

The same 974 render also shows the pre-existing mirrored-logo defect this
stream correctly identified as out of its own scope. Master traced this
against `SPARRING-RULING-PROFROD-LOGO-2026-08-20` — a ruling that landed
on org main during this same session, from a completely separate
investigation (a charter Master itself filed, based on the operator's own
live observation). Both traces independently arrive at the same
root-cause class through different code paths, with zero cross-
contamination — real, independent corroboration of the ruling's own §1
law. Relayed to Sparring directly; not acted on by either this stream or
Master.

## What this stream got right, worth naming

Correctly declined to fix the mirrored-logo defect it found along the way,
naming it plainly as out of scope rather than either ignoring it or
attempting an unauthorized fix. Correctly disclosed a separate, real,
pre-existing overflow (the 973 fixture's own S3 caption, still overflowing
even the widened 70% box) as a known, out-of-scope gap rather than hiding
it to present a cleaner picture.

## Channel audit

All decisions this session are filed in the SOW/ruling chain: yes.
`RULING-332` is the origin charter (Sparring's own dispatch, relayed by
the operator, filed by Master); `comic-slides-bubbles-SOW-25`/`-26` are
the stream's own closeouts, the second an honest self-correction after
Master's own direct render inspection surfaced a real gap; this filing is
Master's own independent re-verification and merge, plus the
cross-session finding-convergence record.

— DUCKTYPER Master, 2026-08-20
