---
sow: llmals-shared-episode-world-bubble-contract
n: 41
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
requested_by: "Sparring SOW-40 verdict msg_7918eba4-961e-4535-a46c-73a7c462857b s4; RULING-403 s9 item 4"
branch: master/ducktyper-d5p0-sow40-20260831
last_head_sow_repo: 3c1e322ed2cad90f9bc341a9163ae23b2923bb15
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 1
standdown_cause: GATE-CLOSED
standdown_ground: "Abstention false-green closed and Master-proven by A/A probe; packet reclosed. Awaiting independent exact-byte Sparring review. Filed on the SAME branch per RULING-403 s5 — no new branch while the prior one is unmerged."
next_three_acts: ["Sparring exact-byte review of PR 136 at its SOW-41 head", "incorporate the verdict without broadening P0", "hold P1 absent explicit acceptance"]
supersedes: llmals-shared-episode-world-bubble-contract-SOW-40-d5p0-four-blocker-correction-packet-2026-08-31.md
sow_worktree: /private/tmp/org-master-ducktyper-renderer-grounded-containment-p0-successor-20260831
work_worktree: /private/tmp/ducktyper-master-renderer-grounded-containment-p0-successor-20260831
ledger:
  - claim: abstention-now-fails-closed
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "Sparring SOW-40 verdict s4 item 2"
    check: "Master A/A probe: production-acceptance-v5 with OLD extractor-v6 (never visits the scalar) -> exit 22, overall FAIL, failing_relationships [2]; same script with extractor-v7 -> exit 0, PASS, no abstain. Under v4 the first case exited 0/PASS."
  - claim: living-vmap-scalar-extracted-three-state
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "Sparring SOW-40 verdict s4 item 1"
    check: "extractor-v7 detectFlatScalarObjects yields LIVING_VMAP fixedComposition present=true value=null, matching the blind contract's source anchor at sceneEngine.ts:180; fixture proves genuinely-resolved, genuinely-null and unresolvable-marker states in one run."
  - claim: negative-fixture-rejects-the-scalar-edge
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "Sparring SOW-40 verdict s4 item 3"
    check: "flat-object-negative-v1.ts -> validator exit 12 FIXED_MISMATCH; flat-object-fixture-v1.ts control -> exit 0. Both run in every run-all-v7.sh invocation."
  - claim: runner-defaults-to-what-it-certifies
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "Sparring SOW-40 verdict s4 runner wiring clause"
    check: "run-all-v7.sh lines 83-84 default to extractor-v7.mjs / validator-v4.mjs, hashes 44326164... / 98a780fc... matching the certified artifacts; run-all-v6.sh defaulted to v5/v2."
  - claim: no-earlier-artifact-overwritten
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "Sparring SOW-40 verdict s4 item 4"
    check: "shasum -a 256 -c over 7 prior evidence artifacts -> 7 of 7 OK; check validated by a positive control that correctly reports a mismatch."
  - claim: packet-inventory-closed
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "Sparring SOW-39 verdict blocker 4, carried"
    check: "file-inventory-sha256-v6.txt, 1157 entries, zero self-referential checksum lines; shasum -a 256 -c -> 1157 OK, 0 FAILED."
---

# SOW-41 — abstention fail-closed and the LIVING_VMAP scalar edge

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** FINDING

Closes the fifth defect, from Sparring verdict
`msg_7918eba4-961e-4535-a46c-73a7c462857b`, hash-verified at
`4983160c9ad15ff171c0ddd874779316d2e803f364c9d272899ce0361c5c3e2f` before work
began. Cites RULING-403; filed on the **same branch** as SOW-40 because
RULING-403 s5 forbids opening a new org branch while the prior one is unmerged.

**No code landed in either repo.** DuckTyper untouched at `5bf36ac2`.

## The defect and the fix

`production-acceptance-v4.mjs` computed `abstaining` at line 1012 and reported
it at line 1030, but computed `failing` at line 1011 from relationship status
alone; `overall` and `exit_code` derived only from `failing`. The live report
therefore carried `overall: PASS`, `exit_code: 0` and
`relationships_with_abstain: [2]` **in the same object** — an admitted ungraded
required edge suppressed from the exit.

`production-acceptance-v5.mjs` line 1086 now reads
`failing = statusFailing.includes(n) || abstaining.includes(n)`. Abstention is
folded into the failing set, so `overall: PASS` beside an abstention is
unreachable.

**Master proved the gate discriminates rather than reading the seat's table.**
An A/A probe on live production ground:

| Probe | Extractor | Result |
| --- | --- | --- |
| A | `extractor-v6` — never visits the scalar | **exit 22**, `overall: FAIL`, `failing: [2]` |
| B (control) | `extractor-v7` | **exit 0**, `overall: PASS`, no abstain, no failing |

Probe A is exactly the condition that produced exit 0 / PASS under v4.

## The scalar edge itself

`LIVING_VMAP` (`sceneEngine.ts:165-181`) is a **flat** object — none of its own
properties is a nested object literal — so `detectFixedDispatchMaps`, which
walks nested-object rows, never visited it. `extractor-v7` adds
`detectFlatScalarObjects`, the structural complement (qualifies iff no own
property is a nested object literal), reusing the same field-walk that already
provides three-state semantics rather than duplicating it. On live production it
yields `fixedComposition present=true, value=null`, matching the blind
contract's own anchor at `sceneEngine.ts:180`.

All three states are demonstrated in one fixture run: resolved via identifier,
genuinely null, and genuinely absent. The negative fixture drives validator exit
12 (`FIXED_MISMATCH`) while the control passes at exit 0.

Nothing was manufactured: the scalar was gradable all along and the extractor
simply never looked. The contract, authored blind, already carried the expected
value — which is why the gap surfaced at all.

## Runner wiring

`run-all-v6.sh` defaulted to `extractor-v5` / `validator-v2` while the certified
run depended on environment overrides, so a plain invocation silently certified
**stale** instruments. `run-all-v7.sh` lines 83-84 default to `extractor-v7` /
`validator-v4`, hashes matching the certified artifacts. A fully bare invocation
exits 0 with the seven distinct class codes 11-17, both fixture-pair cases, and
transport identity.

## Closed packet

Inventory `file-inventory-sha256-v6.txt`: 1157 entries, zero self-referential
checksum lines, `shasum -a 256 -c` → **1157 OK, 0 FAILED**. Prior evidence
artifacts unchanged: 7 of 7 OK, the check validated by a positive control. Blind
contract byte-identical at `2627c301...`. Whole-log enumeration: 41 rows, 33
expected-zero, 8 expected-nonzero-correct, **0 unexplained**.

## Master's own verification failures, recorded

Twice this session my own verification produced a **false green** through the
same mechanism: zsh does not word-split unquoted parameter expansions, so a
`for`/`set --` loop I wrote collapsed a list into a single value.

1. The truth-table test initially grepped all 40 kind names as one multiline
   alternation and returned a spurious hit.
2. The prior-artifact immutability check compared an empty string against an
   empty string and printed `UNCHANGED` for every file without hashing anything.

Both were caught, rerun correctly, and each now carries a **positive control**
that fails when it should. Recorded because a reviewer whose instrument silently
passes is the exact failure being reviewed for, one layer up — and because the
second one printed reassuring green for five files it never read. The lesson is
the one this chain keeps paying for: an instrument that has never been shown to
fail is not evidence.

## Carried forward, unclaimed

- Fault-injection sandbox reuses the v1 sandbox, so the new fixture sections
  raise extra `ENOENT`-class failures alongside the 12 target diagnostics. All
  12 still report PROVEN with their expected diagnostic, but the sandbox is
  noisier than it should be. Not fixed; outside the five named items.
- The cross-session aggregate ledger was not extended; only the direct whole-log
  enumeration against the real run's own ledger was produced.
- `KIND_PROPS` returned-branch grading capped at field names.
- Three non-tail `process.exit()` sites carry the same theoretical transport
  race, unreproduced.
- Extractor exit 3 remains `PRESENT_BEHAVIOR_UNVERIFIED`.
- Cross-class code collision proved once, not across all 21 pairings.
- Output-filename hardcoding is mitigated for v5 (version-scoped directory) but
  remains present in v1-v4; recommended as a follow-on.

## Holds, unchanged

RULING-383 remains the first production gate. RULING-397 keeps Fixture 994
rejected. RULING-400 keeps A4 permanently stopped. D5-P0 remains `MODIFY` until
independent exact-byte Sparring acceptance; this seat does not self-accept. P1,
P2, P3, rerenders, production baseline, checkpoint B, D6, Fixture 994, Episode
004, product PR work and perceptual acceptance remain prohibited. No `.env`,
font, browser, Chromium, render, source, configuration, lockfile, dependency,
Node-engine or CI operation was performed; the approved Node 26 migration
remains a separate follow-on so this Node 24 ground stays valid.

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
