---
sow: llmals-shared-episode-world-bubble-contract
n: 52
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: RECON
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Principal DECISION msg_2e291107 as ratified; Sparring items 4/5 ruling msg_cf65c8eb-37e6-4a42-8ef5-f9f823e5ca46"
branch: master/ducktyper-render-taxonomy-20260831
last_head_sow_repo: 1239842e45ffdddcd584c75b5564d4e1707588ed
last_head_work_repo: 3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
last_host: matormini-01.local
issue_first: true
resume_cost: 1
standdown_cause: GATE-CLOSED
standdown_ground: "D5-P2 packet built and Master-reproduced. Awaiting independent Sparring reproduction against RULING-400 s4. No self-acceptance, no P3."
next_three_acts: ["Sparring independently reproduces the P2 receipt", "rule the one structural-literals gap below", "no P3 absent a fresh Principal decision"]
supersedes: 51
ledger:
  - claim: p2-suite-reproduces-under-master-rerun
    state: FINDING
    commit: ducktyper@3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
    gate: "RULING-400 s4; Sparring items 4/5 instrument-space ruling"
    check: "Master ran node_modules/.bin/vitest run --config /tmp/ducktyper-d5p2-20260831-receipts/instruments/vitest.config.mts from the P2 worktree -> exit 0, 7 files passed, 53/53 tests. Ground unchanged after."
  - claim: ground-and-contract-unchanged
    state: FINDING
    commit: ducktyper@3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
    gate: "SOW-50 re-pinned ground"
    check: "HEAD 3234da3e..., git status empty before and after; package.json a83f9ef1..., package-lock 45df37ec...; blind contract re-hashed cfb1e004c7ea28944d8bcf44df3556bd1cd52fb4e4aa127502e3ec0edbd4fc9a, byte-identical."
  - claim: one-inline-domain-value-survives-in-a-graded-assertion
    state: FINDING
    commit: ducktyper@3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
    gate: "SPARRING-RULING-STRUCTURAL-LITERALS-CONTRACT-SOURCED-2026-08-31"
    check: "grep -F of all 40 live PropKind names against the instruments: 12 occurrences are fixture inputs (kind: \"X\"), and census.test.mts:211-212 places \"RollingHill\" and \"OrbitalSculpture\" inside assertions. The packet's own truth-table control scans for NUMERIC literals only, so it cannot catch a string domain value."
---

# SOW-52 — D5-P2 packet receipt

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** FINDING

The bounded D5-P2 packet, built by a spawned seat and **reproduced by this Master
seat** rather than accepted on report. **No self-acceptance.** Sparring
independently reproduces against RULING-400 §4.

## Master's reproduction

I ran the suite myself from the P2 worktree: **exit 0, 7 files, 53/53 tests**.
Ground unchanged before and after — HEAD `3234da3e…`, status empty, `package.json`
`a83f9ef1…`, `package-lock.json` `45df37ec…`. Blind contract re-hashed
`cfb1e004…`, byte-identical, never edited.

## What the packet did, and how it proved it

All six §4.1 cases, transform ordering and the census were proven by **calling
the real exported production functions** through `react-dom/server`, using an
alias mechanism already live in production at
`packages/hud-sm-shorts/vitest.config.ts` rather than an invented resolution
path. Items 4 and 5 are de-novo instrument-space prototypes per the ruling —
which is why the blind author's zero-hit search was the expected result, not a
blocker.

Highlights worth keeping:

- **Case A reaches the real contact-shadow branch**; B–F do not — matching the
  contract. The seat caught its own **false-positive `<ellipse>` detector** (tree
  and cloud artwork carry unrelated ellipses) and **kept the broken detector as a
  permanent regression control** rather than deleting it.
- **RNG non-consumption proven by monkey-patching `Math.random` to throw** for
  the whole suite — an assertion that cannot be satisfied by accident.
- **A real floating-point collinearity bug** found and fixed in the hull: an
  exact-zero cross-product test broke affine-invariance under irrational
  rotation.
- **An `as const`-unwrapping bug** that had silently emptied every `PROP_CLASS`
  extraction — the kind of defect that makes a census pass by measuring nothing.
- The census **reproduces both disposed facts without repairing them**, and
  demonstrates explicitly that a **count check passes while the set check fails**.

## FINDING — one inline domain value survives, and the packet's own control cannot see it

The seat reported that the literal truth-table instruction ("grep every
`PropKind`, expect zero") is unsatisfiable alongside behavioural tests that must
construct real `{kind: "AtomicTree"}` fixtures to invoke production functions.
**That reasoning is correct** and matches the ruling's own boundary: probe inputs
are permitted; graded expectations are not. It substituted an actionable check —
no bare numeric literal equal to a live-derived count in an assertion position —
with injection and control, and **that check caught its own first draft**
hardcoding `.toBe(40)`.

**But it does not catch everything the rule covers.** My own audit: of the 40
live `PropKind` names, 12 occurrences in the instruments are fixture inputs, and
**`census.test.mts:211-212` places `"RollingHill"` and `"OrbitalSculpture"`
inside assertions** — graded positions, not inputs.

Those two are *discovered production facts*, and the blind contract **already
documents them**, so they could have been read by field name. The defensible
counter-reading is that Sparring **disposed** both as GIVENS the packet must
reproduce and must not repair, and the test is explicitly labelled a CONTROL for
exactly that. So this is narrow and arguable, not a manufactured pass.

**The sharper point is the control's scope:** it scans for **numeric** literals
only, so a **string** domain value in an assertion is invisible to it. The
instrument enforcing the no-inline-domain-values rule is narrower than the rule.
That is worth fixing regardless of how the two names are ruled — an under-scoped
guard reports green over exactly the case it does not look at, which is this
program's oldest failure shape.

## Honest limits the seat named, carried forward unchanged

- Proof is `react-dom/server` static markup over the real production functions —
  **same code path and JSX tree, not a byte-identical rendered video frame.**
  Named explicitly rather than implied.
- Items 4 and 5 are validated only against their own stated pure-math properties;
  there is no production system to compare them to, confirmed absent.
- The literal truth-table grep was substituted, disclosed in
  `session-status-v2-FINAL.json` rather than silently forced or dropped.

## Holds

**No P3.** Placement, full baseline, checkpoint B, D6, Fixture 994, Episode 004,
product advancement and perceptual acceptance remain prohibited. RULING-383
first. `PROP_CLASS` non-partition stays routed to the product lane; renderer
fail-open stays documented and held. **Zero production bytes were written.**

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
