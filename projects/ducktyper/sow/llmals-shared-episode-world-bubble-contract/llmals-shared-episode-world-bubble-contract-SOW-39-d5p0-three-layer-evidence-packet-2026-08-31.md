---
sow: llmals-shared-episode-world-bubble-contract
n: 39
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: RECON
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 2
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Sparring three-layer directive msg_c1ee7566-6dce-43e3-9543-38c24f908df9; toolchain clearance msg_f7a0d8b5-5f72-480f-aa1c-be987c0dda1a"
branch: master/ducktyper-renderer-grounded-containment-p0-successor-20260831
last_head_sow_repo: 58f3585b2499fc52338c707ee8112d030fc07a93
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 2
standdown_cause: GATE-CLOSED
standdown_ground: "Bounded D5-P0 three-layer evidence complete and Master-verified; awaiting independent exact-byte Sparring review. No P1 work begun."
next_three_acts: ["Sparring exact-byte review of this packet", "incorporate the verdict without broadening P0", "hold P1 absent explicit acceptance"]
supersedes: llmals-shared-episode-world-bubble-contract-SOW-38-d5p0-toolchain-hydration-receipt-and-active-window-2026-08-31.md
sow_worktree: /private/tmp/org-master-ducktyper-renderer-grounded-containment-p0-successor-20260831
work_worktree: /private/tmp/ducktyper-master-renderer-grounded-containment-p0-successor-20260831
ledger:
  - claim: seven-class-mutation-suite-fails-closed
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    check: "bash /tmp/ducktyper-d5p0-threelayer-20260831/scripts/run-all-v5.sh -> exit 0; runs/mutation/seven-class-results-v5.json shows 7 rows, every extractor_exit 0, validator_exit in {11..17} all distinct, each equal to its validator_expected_exit, anchor_match_count_in_scope 1, before_sha256 != after_sha256"
    gate: "three-layer directive msg_c1ee7566 Layer 3 aggregate mutation runner"
  - claim: extractor-holds-no-source-independent-truth-table
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    check: "sed -n '/export type PropKind/,/;/p' packages/core/src/sceneEngine.ts | grep -oE '\"[A-Za-z0-9_]+\"' | tr -d '\"' | sort -u > /tmp/kinds.txt; grep -vE '^\\s*(//|\\*|/\\*)' extractor-v4.mjs | grep -F -f /tmp/kinds.txt | wc -l -> expect 0; positive control on a file containing a kind list -> expect >0"
    gate: "three-layer directive msg_c1ee7566 Layer 1 no-truth-table clause"
  - claim: validator-never-generates-its-own-expectation
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    check: "grep -nE 'writeFileSync|createWriteStream|appendFileSync' validator/validator-v2.mjs -> expect no matches; ls expected/ -> 8 separately authored contract files"
    gate: "three-layer directive msg_c1ee7566 Layer 2 independence clause"
  - claim: ducktyper-worktree-unmodified-throughout
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    check: "git rev-parse HEAD -> 5bf36ac2...; git status --porcelain | shasum -a 256 -> e3b0c442...b855 (empty); shasum -a 256 package-lock.json -> 45df37ec..."
    gate: "Sparring toolchain clearance msg_f7a0d8b5 fail-closed conditions"
  - claim: production-census-numbers-recomputed-from-bytes
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    check: "node production/aggregate-v2.mjs -> production/aggregate-report-v2.json reports 40 typed kinds, 40 renderer cases, 39 reachable, 29 KIND_PROPS, pin fields x/y/scale, BoomerangBanner sole unreachable. NOT validator-graded; see the limitation section."
    gate: "none - instrument output only, NOT a graded gate; see limitations"
---

# SOW-39 — D5-P0 three-layer evidence packet

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** FINDING

Bounded D5-P0 evidence under the three-layer directive. Instruments were built
by a spawned stream seat; this Master seat reviewed them **adversarially against
bytes**, not by reading the stream's summary. Receipt root:
`/tmp/ducktyper-d5p0-threelayer-20260831/` (172 files inventoried).

**No code landed in either repo.** DuckTyper is untouched; the org repo carries
only this record.

## Canonical artifacts

| Layer | Path (under receipt root) | SHA-256 |
| --- | --- | --- |
| 1 extractor | `extractor/extractor-v4.mjs` | `809eb631d5377b6b4645280763a356e01edffb774e197e81a34495beeb4a122f` |
| 2 validator | `validator/validator-v2.mjs` | `d0630eb9515efb90504f35cd82f84c677334bb8c402d1d2dec69a1f428b085dc` |
| 3 mutator | `mutations/mutate-v2.mjs` | `8e58c3cd53cb2d7783152e3482dee03f3c7e5f3dab6a0682a0b7f79fc260091f` |
| orchestrator | `scripts/run-all-v5.sh` | `ddf0857f44c3c8d8b40f3f562b8c03792cca1007865cdc5f33b76578776cd0fe` |
| production aggregator | `production/aggregate-v2.mjs` | `e4127f8529a9eeb5bbf822616fb0c7ab6ee7f85a3c68ff3ee343bc6225cc4e12` |

All five re-hashed by this seat and matching. Superseded `v1..v3` versions are
retained as failure history per append-only naming; none is cited as evidence.

## Seven-class result, verified from the receipt JSON

| Class | Anchors in scope | Mutation landed | Extractor exit | Validator exit | Expected | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| recipe | 1 | yes | 0 | 11 | 11 | PASS |
| fixed | 1 | yes | 0 | 12 | 12 | PASS |
| procedural | 1 | yes | 0 | 13 | 13 | PASS |
| `KIND_PROPS` | 1 | yes | 0 | 14 | 14 | PASS |
| builder | 1 | yes | 0 | 15 | 15 | PASS |
| pin | 1 | yes | 0 | 16 | 16 | PASS |
| renderer | 1 | yes | 0 | 17 | 17 | PASS |

Seven **distinct** validator exits; every mutation landed (`before_sha256 !=
after_sha256`); every anchor matched exactly once in scope. Extractor exit 0
throughout is the **corrected** behavior, not a false green: under the
three-layer contract the extractor must not reject a supported semantic
omission — the validator must, and does.

The `builder` anchor occurs **twice** in the whole file (once per builder
function) — the exact v6 duplicate-anchor trap. It was resolved by scoping to
the enclosing function, itself count-checked unique, with both the whole-file
count (2) and scoped count (1) recorded in `runs/mutation/builder.mutate.json`.

The mutator's fail-closed path was proved to **fire**, not merely to exist: fed
0-match and 2-match anchors it exited 9 both times with no output written
(`runs/selftest-failclosed/`). Baseline control run: 14/14 unmutated steps
exit 0.

## Master's adversarial verification

Starting hypothesis was that the goal was missed. Each check ran against bytes:

- **Truth-table test (the v4 killer).** All 40 `PropKind` names were extracted
  from live source and fixed-string matched against the instruments. Executable
  code contains **zero** production kind names: extractor 0, validator 0,
  aggregator 0. The four textual occurrences are all explanatory comments.
  **The test was itself validated by a positive control** — a file containing a
  kind list — which the test correctly flagged. An earlier run of this check
  was invalid (zsh does not word-split unquoted expansions, so the loop grepped
  one multiline alternation); the instrument was suspected, diagnosed and
  rerun rather than believed.
- **Was the extractor fitted to the expected answer?** This was the most
  serious risk: v1-v3 reported 36 produced kinds against the prior claim of 39,
  and v4 closed the gap. Verified **not** fitting: the shape v4 added is real
  and present in production source at `sceneEngine.ts:315`, `:333`, `:374` —
  `fixed: [{ kind: "CeilingGrid", y: 0, opacity: 1 }]` — structurally distinct
  from the string-array recipe shape. The detector matches *any* property whose
  value is an array of object literals each carrying its own `kind` string
  literal; it compares no name. Reading the code confirms no name comparison.
- **Self-blessing test.** `validator-v2.mjs` contains no write call of any kind,
  and the eight expected contracts are separate authored files under
  `expected/`. The validator cannot generate the expectation it grades.
- **Ground integrity.** DuckTyper HEAD `5bf36ac2`, `git status --porcelain`
  digest `e3b0c442...b855` (empty), lockfile `45df37ec...` — all identical to
  the pre-hydration values.
- **Ledger.** `ledger/whole-session-ledger-v1.tsv` accounts for 150 steps,
  range-compressing the four repeated suite runs rather than omitting them.
  Every nonzero is classified `BUG (real)` or `EXPECTED (intentional)`.

## Real bugs the suite caught in its own instruments

Recorded because they are the evidence the harness works:

1. `extractor-v1` hardcoded `ScriptKind.TSX` for every input. Silently correct
   on all seven `.ts` fixtures, it misparsed production `sceneEngine.ts` generic
   syntax as JSX — 433 spurious diagnostics, exit 2. Fixed in v2 by deriving
   `ScriptKind` from the file's own extension.
2. The row-array producer gap above, found by cross-checking derived output
   against grepped ground truth rather than trusting the derived number.

Both are instances of the doctrine that a summary's number is an instrument and
the bytes are the ground.

## Limitations — abstained, not claimed

- **Production extraction is NOT Layer-2 graded.** No independently authored
  expected contract exists for the two real production files; only the seven
  synthetic fixtures have them. The `40 / 40 / 39 / 29 / x,y,scale /
  BoomerangBanner` result is therefore **instrument output that now agrees with
  the prior claim**, recomputed from parsed bytes this session — it is **not** a
  passing gate. Treating it as acceptance would be exactly the presence-for-
  behavior substitution this chain exists to stop.
- Extractor exit 3 (`internal-extraction-contradiction`) is present but no input
  exercised it: `PRESENT_BEHAVIOR_UNVERIFIED`.
- The builder detector resolves direct-identifier calls only, not
  property-access or function-reference calls. Sufficient for both real builder
  call graphs; a named boundary, not silently generalized.
- The recipe detector, being shape-driven, also matches a `BUDGETS` map that is
  not semantically a recipe. Correct behavior for a no-truth-table detector, and
  the reason Layer 2 anchors by name.
- Row-array enclosing-name resolution walks bounded parent levels; verified at
  production's actual 2-level nesting, unproven deeper.

## Master's own findings on the delivered work

- **Doctrine nit, recommend fixing in a later rev:** production kind names
  appear in comments of `extractor-v4.mjs` (lines 44, 355) and
  `aggregate-v2.mjs` (lines 5, 19). CLAUDE.md §4 warns never to echo a
  forbidden literal into a comment, because it trips the very negative-grep
  gate that bans it — as my own first check nearly demonstrated. Executable
  code is clean, so this is hygiene, not correctness.
- The stream cited `seven-class-results-v5.json` by basename; its real path is
  `runs/mutation/seven-class-results-v5.json`. Verified present, not a ghost.

## Holds, unchanged

RULING-383 remains the first production gate. RULING-397 keeps Fixture 994
rejected. RULING-400 keeps A4 permanently stopped. D5-P0 remains `MODIFY` until
fresh Sparring exact-byte acceptance. P1, P2, P3, rerenders, production
baseline, checkpoint B, D6, Fixture 994, Episode 004, product PR work and
perceptual acceptance remain prohibited. No `.env`, font, browser, Chromium,
render, source, configuration or lockfile operation was performed.

The blank-verdict incident remains in its separate governance scope, untouched
here per Sparring's ruling.

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
