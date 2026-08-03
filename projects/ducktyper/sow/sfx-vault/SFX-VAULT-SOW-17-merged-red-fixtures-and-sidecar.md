---
sow: sfx-vault
project: ducktyper
rev: 17
n: 17
schema_rev: 17
created: 2026-08-03
updated: 2026-08-03
supersedes: 16
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault-2
branch: feat/sfx-vault-2
last_host: ENG-UK-0006
last_head_sow_repo: 0cc02f6f
last_head_work_repo: 02993e28
issue_first: true
cites: [RULING-007, RULING-008, RULING-024, RULING-043, RULING-052, RULING-067, RULING-074, RULING-082, RULING-086, RULING-092, RULING-093, RULING-095, RULING-096, RULING-097]
ledger:
  - claim: RULING-096-s1-DISCHARGED-main-is-merged-and-933-is-re-rendered-at-the-merged-head
    state: SHIPPED
    commit: eaabe7bd
    check: "THE CONFORMANCE PREDICATE, both halves. MERGE: `git merge --no-edit origin/main` from 19 commits behind — 'Auto-merging Makefile / Auto-merging packages/episode-ir/src/constants.ts', `git diff --name-only --diff-filter=U` EMPTY (zero conflicts), `git merge-base --is-ancestor origin/main HEAD` rc=0. Merge, never rebase (RULING-092 §2.1). MY SEAM SURVIVED IT, checked not hoped: sfx-enum-check OK at 34 curated ids, content:gen rc=0, typecheck rc=0, and `grep -c '>>> sfx-library|<<< sfx-library' constants.ts` = 2 (the generated block intact inside a file main also edited). Main's change reached me: CHARACTER_IDS is now [mator, profrod, quackster, humanrod] — RULING-086's partition, and 933's cast is valid on both sides. RE-RENDER at the merged head: rc=0, 531.9s, preflight 'Required (voice): 15/15 present. Optional (sfx/ambient/music): 43/43 present', and 0 Rime + 0 Speechmatics calls (all cached) — so the re-test cost nothing but wall time, exactly as SOW-16's act 1 predicted."
  - claim: THE-SPEECH-BUBBLE-DRIFT-PERSISTS-ON-A-TREE-THAT-CONTAINS-THE-SPOKEN-BUBBLE-MERGE
    state: FINDING
    commit: eaabe7bd
    check: "none — OPERATOR EYE VERDICT on the re-render, verbatim: 'yes, it still drifts'. THIS IS THE WHOLE VALUE OF THE RE-TEST and it is a one-line fact for another seat. SOW-16 ledger 6 could not distinguish a live bug from an old tree, because my branch predated main's `671c5741 Merge remote-tracking branch 'origin/feat/spoken-bubble'`. It no longer does: eaabe7bd contains that merge, and main's 19 commits included packages/comic-episodes/src/dispatchers/BubbleDispatcher.tsx and the whole packages/episode-materializer/src/emit-spoken-bubble/{guard,index,stage}.ts stage. So the old-tree hypothesis is FALSIFIED and the spoken-bubble seat starts from 'confirmed after the fix landed' rather than from scratch. NOT DIAGNOSED HERE, deliberately — RULING-097 §1 aside, the bubble layer is not this stream's scope and the operator said so directly. Routed to Master."
  - claim: RED-FIXTURE-A-the-resolver-fail-closed-contract-is-PROVEN-not-merely-promised
    state: SHIPPED
    commit: aece3301
    check: "8 vitest cases at packages/episode-compiler/tests/unit/sfx-resolver-failclosed.test.ts — 6 red-path, 2 green-path. Green run: 'Tests 1 failed | 116 passed (117)' — 108 + my 8, with only the pre-existing compile-002 snapshot failing. AND THE RED CAPABILITY ITSELF IS PROVEN: I sabotaged resolveSfxFile to `return \"sfx/library/FALLBACK.ogg\"` instead of throwing — the EXACT failure mode RULING-043 §2 was chartered on, a template producing paths to files that do not exist — and 6 of 8 went red by name, with the 2 green-path cases correctly unaffected. Restored byte-exact (`grep -c SABOTAGE` = 0, `git diff --stat` showed only the one-line export). resolveSfxFile was module-private; exported following the house precedent one seam over (emphasisToSize:57, covered by emphasis-seam.test.ts, same file, same package). A TEST THAT HAS NEVER FAILED IS AN UNTESTED TEST."
  - claim: RED-FIXTURE-B-RULING-043-s2s-silent-render-rider-fires-and-my-first-two-probes-were-INVALID
    state: FINDING
    commit: 02993e28
    check: "PROVEN, at the third attempt, and the first two failures are the finding. PROBE 1 invalid: I ran preflight-audio.mjs with plain `node`, so .env never loaded and BOTH the baseline and the test errored identically on 'SA_MEDIA_ROOT not set' — rc=2 measured my invocation, not the condition. The Makefile uses `node --env-file=.env`; I had banked that lesson earlier the same session and did not apply it. PROBE 2 conflated two conditions: removing the symlink means 'this machine is unprovisioned' AND 'these sounds are missing', and preflight rc=1 came from a SEPARATE and CORRECT guard ('✗ Missing symlinks under packages/assets/public') rather than from the rider. PROBE 3, the actual condition — symlink PRESENT, ONE curated file moved aside — gives rc=0 with 'Optional (sfx/ambient/music): 40/43 present', '⚠ Missing optional audio assets (3)', 'These are nice-to-have. Render will proceed with silent track.', '✓ Proceeding to render'. THE RIDER WORKS. Vault restored and verified by hash (ccfb7fa0...), zero HIDDEN files left, sfx-enum-check green after the round-trip."
  - claim: THE-SIDECAR-IS-BUILT-WIRED-AND-COMMITTED-590-entries-every-field-measured
    state: SHIPPED
    commit: 244476df
    check: "`make sfx-sidecar-check` → 'sfx-sidecar-check OK — 590 entries, committed == generated', rc=0, and idempotent across regenerate→check. Artifact: packages/episode-ir/src/sfx-sidecar.generated.json, fields = id, file, pack, curated, durationSec, peakDb, meanDb, siblingKey, siblingCount, loud_enough, too_short_to_perceive, over_dispatcher_cap, license, credit. peakDb/meanDb come from ffmpeg volumedetect, which I verified DETERMINISTIC (same file twice → byte-identical -33.6/-11.5 dB) — that property is what makes it drift-gateable at all. BOTH GUARDS PROVEN TO FIRE (and my first attempt to test them was invalid because the operator's shell already exports SA_MEDIA_ROOT; re-tested in a subshell with it unset): no-env → 'ERROR: SA_MEDIA_ROOT not set' and writes NOTHING; --check with no committed file → rc=1 'DRIFT: ... does not exist'. Wired as `make sfx-sidecar` / `make sfx-sidecar-check` beside the enum targets and DELIBERATELY NOT in `make verify` — regeneration is a ~35s ffmpeg pass over 590 files and the check would red on a machine with no vault, which is the fresh-clone property act 1 preserved by committing the generated artifact. The reason is written into the Makefile, not left as a decision only I remember."
  - claim: THE-FLAG-DESIGN-WAS-PAID-FOR-TWICE-and-the-second-payment-is-the-one-that-matters
    state: FINDING
    commit: 02993e28
    check: "v1 CARRIED ONE `audible_in_isolation` FLAG KEYED ON PEAK, AND IT PASSED `typewriter` — peak -0.8 dB, flag TRUE, and the operator could not hear it. The sidecar built to catch that defect did not catch it. Level and duration are INDEPENDENT failure modes: `typewriter` is loud and 0.02s; `bookopen` is 0.15s and -11.5 dB. v2 splits them into `loud_enough` (peak only, and the name now says what it measures) and `too_short_to_perceive`. THE 0.05s THRESHOLD IS NOT INVENTED: the library's duration distribution has a real cliff — p10 0.14s, median 0.50s, and counts under each threshold of 10 (<0.03), 17 (<0.05), 30 (<0.08), 76 (<0.15). The 17 below 0.05s are ALL interface-sounds and include `typewriter` and the `tick_001` it resolves to. The cliff and the ear agree. FINAL COUNTS: too_short_to_perceive 17/590, not loud_enough 17/590 (different sets), over_dispatcher_cap 2/590."
  - claim: A-FOURTH-FLAG-WAS-BUILT-MEASURED-AT-88-PERCENT-SPILL-AND-DROPPED
    state: FINDING
    commit: 02993e28
    check: "`single_shot_needs_sequence` tried to say 'this is one footfall, compose several'. v1 keyed on short+has-siblings and fired on `click_002`. v2 narrowed it to ≥4 siblings within 0.08–0.35s and it STILL fired on 128 of 590, of which 113 were NON-FOOTSTEP — casino-audio/chips_collide_*, chips_stack_*, card_handle_*: numbered VARIATION sets, not walk cycles. 88% spill is not a tuning problem; the flag measured 'numbered sibling group of similar duration' and NAMED it a compositional conclusion. RULING-096 §3b decides it — a field belongs only if a script can recompute it FROM THE BYTES — so the flag is GONE and `siblingCount` stays as the honest fact (footstep_carpet_000 = 5, card_shuffle = 1). The measurement and the reason are kept in the generator's header so nobody rebuilds it. AN HONEST NUMBER BEATS A CONFIDENT LABEL."
next_three_acts:
  - "OFFER THE BRANCH FOR MASTER'S MERGE WORD. feat/sfx-vault-2 @ 02993e28 contains main (eaabe7bd), all gates green on its own state: sfx-enum-check OK 34 ids, sfx-sidecar-check OK 590 entries, content:gen rc=0, typecheck rc=0, compiler tests 116 passed with ONLY the pre-existing compile-002 snapshot red. Ten commits since the fork. NOTE FOR THE MERGE REVIEW: the 902 variant-coverage red is FOREIGN (RULING-093 §4) and the compile-002 snapshot red is PRE-EXISTING and A/A-proven (SOW-12), still wanting its own explicit decision because regenerating a byte-stability snapshot is the §6 circular-test hazard."
  - "THE SIDECAR'S CONSUMER, when a seat exists for it. RULING-096 §3d withheld the LLMaLS contract because that stream has no live seat, and directed the sidecar be USEFUL WITHOUT ONE. It is queryable today by any author at the command line — the natural next act is a thin read path (a `make sfx-find` or an exported helper) so an author can ask 'give me curated sounds in this pack that are loud enough, not too short, and under the cap' without writing a jq expression. Build it only when someone needs it; a feature nobody has asked for is the trap §3d was avoiding."
  - "THE OPEN WARTS, none blocking, all recorded across SOW-14/16: `Makefile`'s `sfx-generate` target invokes `scripts/generate-sfx-library.mjs` which does not exist [INFERRED pre-existing]; `packages/episode-compiler/src/stages/02-validate.ts.presplit-bak` is a 2400-line stray; `SfxDispatcher.tsx:34`'s 2000ms cap is hardcoded with no constant and no test (the sidecar now FLAGS which sounds it truncates — 2 of 590 — so a test has its fixture ready)."
---

# SOW-17 — SFX-VAULT — merged, re-rendered, both red fixtures proven, the sidecar built

> **Created:** 2026-08-03 · **Last-updated:** 2026-08-03 · **Status:** SHIPPED (RESTING per RULING-052 §1)
> Supersedes 16. **Satisfies `ducktyper/RULING-096`'s conformance predicate** — the merge and the
> 933 re-render verdict are both recorded in ledger 1 and 2, and the ruling is cited throughout.

## A. What RULING-096 asked for, in its own order

§5 set the sequence: **merge → re-render → the two owed red fixtures → the sidecar's red fixture →
the sidecar.** All five are done, in that order, and each one is in the ledger with its measurement.

The two that matter most are not the build:

**The re-render answered a question that could not be answered before.** The drift persists on a
tree that contains the spoken-bubble merge. SOW-16 could only say "this might be an old tree";
now it says "it isn't." That is one line for another seat and it cost no API calls — which is
precisely why §1 ranked it above the sidecar.

**And red fixture A proved itself by failing.** Sabotaging the resolver to return a fallback —
the exact shape RULING-043 §2 was chartered on — turned 6 of 8 cases red. Before that sabotage
the test was an assertion about a test; after it, it is a gate.

## B. The lesson the sidecar taught about the sidecar

**v1 did not catch `typewriter`.** The artifact built specifically to prevent name-led selection
errors carried one `audible_in_isolation` flag keyed on peak, and `typewriter` peaks at −0.8 dB.
Flag TRUE. Operator: *"I am not sure that I hear beat 03."*

Two failure modes wearing one word. `bookopen` is quiet; `typewriter` is short; a single "audible"
flag answers neither question honestly. **The v1 sidecar would have passed the very defect that
motivated it** — and it would have looked measured while doing so, which is worse than an absent
field (RULING-096 §3b's own reasoning, arrived at from the other direction).

The fourth flag went the same way and got the same treatment: built, measured at 88% spill, and
dropped rather than tuned. `siblingCount` says what is true; `needs_sequence` said what I wanted
to conclude.

**The pattern across both:** a field is honest when it names the measurement. It becomes dishonest
the moment its name asserts the conclusion the measurement only suggests.

## C. The discipline ledger

1. **A guard fired and the block continued anyway.** My `.PHONY` de-duplication asserted a count
   of 3, the assertion correctly refused the edit — and sections [2]–[4] of the same block ran on,
   committing the duplicate at `244476df`. A guard that fires must **stop the block**, not skip its
   own step. Fixed by append at `02993e28`, not by amend: the record should show that I committed a
   duplicate and then fixed it.
2. **I asserted counts I had not counted, twice in two blocks** — "expect 3" then "expect 3" again,
   both wrong, because `grep -c` counts LINES and I had not checked what the comment actually said.
   Same shape as SOW-16 §C.2 and as RULING-096 §4's four instances in the Master seat: *a check
   whose label asserts the conclusion the check was supposed to test.*
3. **My first two red-fixture-B probes were invalid** (ledger 4) — one for an env-loading mistake I
   had already banked, one for conflating two conditions. The baseline is what caught both: when
   the control and the test fail identically, the test measured nothing.
4. **The browser de-duplicated a delivered filename for the third time**, and this time I copied v1
   over v1 while the fingerprint gate printed the mismatch — because I had hardcoded the source
   path. MECHANIZED, not re-resolved: the install now **selects the source BY HASH** and refuses
   when nothing matches. After the first occurrence I wrote the lesson down and did not build the
   gate; that is the difference between a diary entry and a fix.

## D. State

- `feat/sfx-vault-2` @ **`02993e28`**, pushed, contains main (`eaabe7bd`). Tree clean except
  `?? packages/assets/public/sfx` (per-machine symlink, deliberately unstaged).
- Gates on the branch: `sfx-enum-check` OK 34 curated ids · `sfx-sidecar-check` OK 590 entries ·
  `content:gen` rc=0 · `typecheck` rc=0 · compiler tests **116 passed**, 1 failed (pre-existing).
- Vault: 590 manifest entries over 586 files (four entries alias shared files via `curatedFrom` —
  a count difference I first mis-called a gap and then measured: zero missing bytes, zero orphans).
- Org @ `0cc02f6f`.
- **RULING-097 (scene diversity) landed and does NOT bind this stream** — `binds: [scene-diversity]`,
  and §5 states it runs independently of the sfx sidecar. My 933 render is its evidence artifact,
  not my work item. Triaged at bytes, not assumed.

**Channel audit:** all decisions, findings, the operator's two verdicts (the render, the persisting
drift) and the sidecar directive are filed in this SOW chain. Exceptions: none.

*You can't walk a list.*
