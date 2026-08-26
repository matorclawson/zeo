---
sow: episode-zeppelin-infoprop
project: ducktyper
n: 6
rev: f
schema_rev: 17
incarnation: 055218e9
resume_cost: 2
created: 2026-08-24
updated: 2026-08-24
supersedes: e
requested_by: "operator directive 2026-08-24"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-episode-zeppelin-infoprop-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-episode-zeppelin-phase2-codex-20260824
branch: stream/episode-zeppelin-phase2-codex-20260824
last_host: matormini-01
last_head_sow_repo: 26c5c59a
last_head_work_repo: 52596118
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: "R375 requires operator eyes on the real-SVG motion/readability packet before a production Episode 004 rerender; release integration also waits for the separate music and Quackster-mouth stream signals."
next_three_acts:
  - "obtain operator eyes on the tmp contact sheet and normal/slow motion packet"
  - "if accepted, deliver DuckTyper commits d2e3e540 and 52596118 to the Episode 004 release integration stream"
  - "only then make the final MP4 from the integrated release branch"
ledger:
  - claim: "approved-genuine-zeppelin-is-hash-bound-and-composited"
    state: SHIPPED
    commit: "ducktyper@d2e3e540"
    check: "sha256sum packages/assets/src/assets/props/zeppelin-information-display.svg -> 360d95d48441bfec72fa42e7c38c00c214c9653f19fb24afc64908b1a064481c; rg '<image|data:image|foreignObject' asset -> empty; @sa/assets tests 29/29; @sa/comic-primitives tests 425/425"
    gate: "genuine-SVG, registry, and primitive gates"
  - claim: "renderer-real-fixed-safe-band-proof-recorded"
    state: SHIPPED
    commit: "ducktyper@52596118"
    check: "@sa/comic-episodes typecheck + lint -> pass; tmp state contact sheet shows blank settle, readable display, blank clear at explain-10 frames 2894/3020/3165"
    gate: "R375 motion and readability evidence"
---

# SOW — Episode 004 zeppelin information prop · R375 Phase 2 proof packet held

## What is now real

The clean implementation contains only the approved genuine SVG, copied byte
for byte and hash-bound to
`360d95d48441bfec72fa42e7c38c00c214c9653f19fb24afc64908b1a064481c`. Its
registry entry freezes the measured screen region. The real compositor renders
six concise beat-owned takeaways, each below the 42-grapheme limit and checked
to fit a one-line screen at the actual output width. It is mounted inside the
stage stack beneath `BubbleDispatcher` and captions, not as an overlay layer.

The fixed-anchor solver initially omitted the zeppelin, correctly, because the
old lower slots crossed the full dialogue envelope. A renderer probe proved
the art/compositor itself was sound. The successor geometry uses the actual
empty teaching field below the location label and above dialogue; the normal
solver now renders the real object without fallback. This is a correction from
renderer truth, not a relaxation of collision checks.

## Evidence for operator eyes

`/Users/rodbot/Documents/SA_Media/tmp/episode-004-zeppelin-phase2-20260824/zeppelin-explain-10-state-contact.png`
contains three real Episode 004 frames: frame 2894 settle blank, frame 3020
display (`MEMORY TRAVELS`), and frame 3165 clear blank. The screen is blank
before text and after clear; the object remains in one anchor and the dialogue
lane is unobscured. Individual full-resolution frames live beside it under
`stills/`.

The task did not make a production MP4. R375 requires the release stream to
wait for its independent music-fade and Quackster-mouth fixes, then combine
these two DuckTyper commits. It must render the full duration to the production
path only after that integration and operator eyes. Do not copy the rejected
temporary renderer probe into a production branch.

## Exact release integration contract

Cherry-pick, in order, `d2e3e540` then `52596118` from
`stream/episode-zeppelin-phase2-codex-20260824`. Keep the asset hash unchanged;
a re-export invalidates the data region. Run `dt boot`/worktree provisioning,
then asset, comic-primitives, and comic-episodes gates. Render with the
materialized Episode 004 IR under `SA_ACTIVE_BRAND=profrod`; do not use an
authored-effects-only flag. Verify the final video contains chiptune and
Quackster mouth motion from their owning streams, no dead URL, correct outro,
and this zeppelin packet's blank/display/clear behavior. All intermediate
motion evidence remains under `SA_Media/tmp`.
