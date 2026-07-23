---
sow: editorial-recon
rev: w
n: 1
schema_rev: 16
project: ducktyper
created: 2026-07-23
updated: 2026-07-23
supersedes: v
status: HELD                   # RESTING (Rev 16 s5). The stream owes nothing; it waits on Master's gate-CLI re-pricing, which this rev supplies the data for.
lifecycle: RECON               # genre: the cold lint is a verified observation. FINDING states are at home here.
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: sovereignagents/ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design
branch: feat/editorial-design-density-matrix
last_head_sow_repo: be83310    # rev-v on the org trunk, ED-FILE-V-12 [6] rc=0
last_head_work_repo: 49cb56e7  # my branch tip after the artifact-tracking commits, pushed, ED-COMMIT-TRACK-20 [5] rc=0
freshen_base: b64cbac0         # A3 step 4: the trunk hash reached
freshen_gate: GREEN            # A3 step 3 verdict: make verify-full, full depth, rc=0
last_host: riverar
issue_first: true
ledger:
  - claim: "THE EP-01 COLD LINT RAN — READING 3, THE RULE DID NOT FIRE [FINDING — RULING-033 s1 step 6 DISCHARGED, the stream's terminal verification] — the merged density rule was invoked (never rebuilt) against EP-01's shipped compiled IR: 27 moments checked, ZERO findings, gate exit code 0. Mapped to the readings pre-registered at rev-q and frozen at rev-r, this is READING 3: does not fire under ambitious authoring. No fourth reading is offered and none was constructed after the fact. Target provenance, since the IR is an untracked build artifact and not a git blob at any commit: sha256 01df607e7268517994522d63968a1e0f07b12b817327c2963a25068eaa60c110, 196254 bytes, schemaVersion 8, meta.id 003, slug why-meetings, verified CURRENT against its source by mtime before the run (IR 04:03:08 postdates source 03:37:36, the render-4 rewrite marked by the untracked prev-render3 file)"
    state: FINDING
    commit: 49cb56e7
    check: "ED-COLDLINT-22: npx tsx ed-coldlint-harness-v2.mts <merged densityReport.ts> <why-meetings.ir.json> <expected-sha> -> sha256 MATCHES, momentsChecked 27, findingCount 0, gate exit code 0, sentinel COLD-LINT-COMPLETE printed, harness rc=0. Re-runnable: harness fingerprint 56d91e5dd81e679b95ecd142fea74e119c7711ec3c2c3c69426aa3d2096066b6, work_repo at 49cb56e7. ED-IR-CURRENCY-16 [4]: test -nt rc=0 (IR newer than source)"
  - claim: "THE DOMINANT FACT IS SURFACE, NOT BUDGET — THE RULE INSPECTS 1 OF 27 MOMENTS [FINDING — this is the datum Master's re-pricing needs, and it does NOT say 'tighten the budgets'] — reading 3's stated consequence is 'budgets unreachable by design, tighten toward what good content uses'. The lint's own surface census says that consequence is nearly inapplicable: of EP-01's 27 moments, exactly ONE is inspectable by the rule (one diagram:matrix). The only other shape present is one key-value-grid, which is NOT bullet-reveal, so checkBullets - the rule's first and primary check - inspected ZERO moments in the entire golden episode. ~96% of the org's most ambitious authored content is INVISIBLE to the density rule. The budgets were not reached because the shapes they govern were barely authored, not merely because the numbers are high. Tightening a budget for a shape that appears once in 27 moments buys almost nothing; the honest question the re-pricing faces is whether the rule's SHAPE COVERAGE, not its thresholds, is what is mispriced"
    state: FINDING
    commit: 49cb56e7
    check: "ED-COLDLINT-22 surface census, printed by the harness before the verdict: moments total 27, with textLayout 1, with diagram 1, moments the rule inspects 1; shape kinds present = diagram:matrix 1, key-value-grid 1. Budgets read off the merged rule at run time: bullets 7, matrixRows 8, matrixCols 6, matrixCells 40, glossaryEntries 6, citationLines 8"
  - claim: "THE CENSUS PREDICTION IS NOW MEASURED: COVERAGE MOVED FROM 0/10 TO 1/27, AND THE PALETTE FROM 0 OF 18 KINDS TO 2 [FINDING — rev-q's operator-reframe tested against real data] — rev-q recorded 0.0% live surface on 001-memory-architecture (0 of 10 moments, 0 of the 18 authored shape kinds) and the operator's reframe that authoring was YOUNG, not that dense content would never exist. EP-01 is the test: authored budget-blind for teaching quality by a dedicated stream under a ratified directive, the most ambitious content the org has produced. It uses 2 of 18 palette kinds (matrix, key-value-grid) across 27 moments. The reframe is CONFIRMED in direction - coverage did rise from zero - and the magnitude is now a fact rather than a hope: one lintable moment. The density lint remains PREVENTIVE infrastructure exactly as rev-q ruled it must be described, and this rev does not upgrade that description"
    state: FINDING
    commit: 49cb56e7
    check: "ED-COLDLINT-22 surface census (2 kinds across 27 moments) against rev-q's ER2-CORPUS-03 as filed at 6614627 (001: 10 moments, 0 shape kinds, textLayout/diagram/notation/container all absent). Both figures machine-produced, neither estimated"
  - claim: "FRESHEN DIRECTIVE DISCHARGED, ALL FOUR STEPS [SHIPPED] — RULING-058 A3 binds HELD streams to execute at wake before any queue work. (1) fetched. (2) branch brought current: fast-forward 30cddcff -> b64cbac0, 10 files, 2110 insertions, zero conflict - the merge-vs-rebase default was moot because this branch was zero-unique, confirmed by content not by accepting the board row. (3) RE-PROVED: make verify-full at FULL DEPTH on the freshened base -> rc=0, 'System is healthy'. No integration finding: nothing reds only after freshening. (4) RECORDED: freshen_base and freshen_gate are frontmatter fields above"
    state: SHIPPED
    commit: 49cb56e7
    check: "ED-FRESHEN-EXEC-13 [8]: git merge origin/main -> 'Updating 30cddcff..b64cbac0 / Fast-forward', [9] HEAD b64cbac0 clean. ED-GATE-14: make verify-full -> rc=0, 'verify-full complete: System is healthy'. ED-FRESHEN-MERGE-10 [2]: git log origin/main..HEAD EMPTY (zero-unique confirmed independently)"
  - claim: "THE COMPILED EPISODE ARTIFACTS ARE NOW TRACKED, PER OPERATOR DIRECTIVE [SHIPPED] — two ignore rules retired with dated valid_to COMMENTS rather than deletions (s5 append-don't-revert, so a future reader sees why the old shape existed and when it stopped applying), and 89 artifacts tracked: 29 packages/assets/public/episodes/*.ir.json plus 60 .episode-cache/*.json. Measured, never estimated: 1.1MB cache + 952KB IRs, 100% JSON, so raw git tracking is correct and git-lfs would be ceremony for nothing. Gate verified GREEN at full depth BEFORE commit (APPLY != COMMIT), and the new files are inert to it - grep of the gate log for the new paths returns 0. The material gain: IR provenance becomes a blob hash instead of the mtime heuristic this very rev had to use, and compile drift becomes a visible diff, which is precisely the byte-identity-for-free the R7 gate amendment prices"
    state: SHIPPED
    commit: 49cb56e7
    check: "ED-COMMIT-TRACK-20: two commits f05ab832 (.gitignore only) + 49cb56e7 (89 files, 71001 insertions), tree reconciles 1+89=90 staged at ED-TRACK-EXEC-18 [8]. [6]: git ls-files --error-unmatch packages/assets/public/episodes/001-memory-architecture.ir.json -> returns the path, i.e. TRACKED. [5]: branch pushed, --is-ancestor rc=0. ED-GATE-TRACK-19: make verify-full rc=0 pre-commit, grep -c of new paths in the gate log = 0"
  - claim: "ESCALATION TO MASTER — MY BRANCH IS NO LONGER ZERO-UNIQUE, SO RULING-058 A2's DISPOSAL IS STALE [FINDING] — A2 disposed 'the editorial-design pair (17/0, 14/0)' as having nothing to merge, which was CORRECT when made. The operator's tracking directive has since put two commits and 90 files on this branch. The disposal is now stale and the branch needs re-queueing or an explicit ruling that these artifacts stay branch-local. Not mine to assume either way: queue membership is Master's. Flagged at the first committed pause after the change, per s9's crash test"
    state: FINDING
    commit: 49cb56e7
    check: "ED-COMMIT-TRACK-20 [4]: git log @{u}..HEAD -> f05ab832 + 49cb56e7 ahead of the old upstream; branch pushed to origin/feat/editorial-design-density-matrix at 49cb56e7. RULING-058 A2 read at bytes, ED-FRESHEN-READ-09 [1]"
  - claim: "ESCALATION TO MASTER — RULING-010 AMENDMENT A3 LANDED AS A GHOST FILE, DETACHED FROM THE RULING IT AMENDS [FINDING — the RULING-012 unfindable class in a new costume, four days after A3's own warning about stale instruments] — DT-ORG-20 appended A3 with printf >> to ducktyper/ruling/RULING-010-editorial-recon-charter.md. That filename does not exist; the real RULING-010 is RULING-010-rev-q-calls.md. printf CREATES on absence, so the block reported success and the ls-fallback the operator had flagged never fired. Result: a 4-line file with NO frontmatter (no ruling:, no genre:, no status:) at a filename nobody cites, while the real RULING-010 still ends at Amendment 2. A reader obeying RULING-014 s3 - read the cited ruling to EOF - will NOT find A3 there. Three consequences: the flat namespace now holds two RULING-010* files; the ghost is frontmatter-less so sow-lint SKIPs it as ungradeable; and the amendment authorizing my own disposal is not attached to the ruling it amends. NOT MINE TO REPAIR - ruling files are Master's namespace and RULING-014 forbids a stream editing a landed ruling. My authorization was unaffected: it came from RULING-058 A5, which landed correctly in the right file, so A3's content is durable and only its LOCATION is wrong"
    state: FINDING
    commit: 49cb56e7
    check: "ED-FRESHEN-EXEC-13 [1]: find ducktyper/ruling -iname 'RULING-010*' -> TWO files. [2]: the ghost is 4 lines, opening with a bare '---' straight into the A3 header, no frontmatter. [3]: the real RULING-010-rev-q-calls.md is 136 lines and grep of amendment headers returns only AMENDMENT 1 (:54) and AMENDMENT 2 (:102) - A3 is absent from it. DT-ORG-20's own output: 'create mode 100644 ducktyper/ruling/RULING-010-editorial-recon-charter.md'"
  - claim: "SELF-CORRECTION — MY OWN INSTRUMENT ENCODED A VERDICT IN THE CHANNEL THE RUNTIME USES FOR CRASHES [FINDING — paid at ED-COLDLINT-21, fixed in v2, and the lesson is written into the instrument's own header so the next reader inherits it instead of re-paying] — harness v1 used top-level await; esbuild refuses that under the cjs output format when the script lives outside a type:module package, so it crashed with exit code 1 - the SAME code v1's legend used to mean 'the rule fired'. A transform failure and a genuine lint finding were INDISTINGUISHABLE in my own output. Had I read the exit code and not the absent output, I would have reported reading 1-or-2 on a crash. v2 fixes both halves: no top-level await (.mts + an async main wrapper, two defenses), and a COLD-LINT-COMPLETE sentinel that only a finished run emits, with a crash path that exits 9 and says explicitly it is NOT a verdict. s6's rule applied to my own tooling: when instrument and ground disagree, suspect the instrument and ask WHY it lied"
    state: FINDING
    commit: 49cb56e7
    check: "ED-COLDLINT-21: 'Transform failed with 1 error: Top-level await is currently not supported with the cjs output format', harness rc=1 against a legend reading '1 = rule fired'. ED-COLDLINT-22: v2 runs to COLD-LINT-COMPLETE with rc=0. The paid failure is recorded as clause (c) of v2's own PAID-FAILURE header line"
  - claim: "THE TRACKING DIRECTIVE'S STATED CAUSE DOES NOT SURVIVE THE BYTES, THOUGH THE DIRECTIVE ITSELF STANDS [FINDING — s3 charter-cause-is-an-instrument, applied to an operator directive] — the directive's stated ground was that these artifacts 'represent monetary value and effort'. All 60 .episode-cache files are .ir.json, and rev-q established that make episode-compile is FREE: estimated timings, no materialize, no API spend. So this cache is RECOMPUTABLE, not paid. The genuinely expensive artifacts - voice synthesis and model output - live under SA_MEDIA_ROOT in the media vault, OUTSIDE the repo entirely, and this change does not reach them. The directive is still correct on other grounds, which is why it was executed: content-addressed provenance and diffable drift are real gains, demonstrated in this very rev. But if the INTENT was to capture the expensive assets, the intent is unmet and the vault is where to look"
    state: FINDING
    commit: 49cb56e7
    check: "ED-TRACK-MEASURE-17 [3]: extension histogram over .episode-cache -> 60 json, zero of any other type. rev-q's ER2-CORPUS-01 as filed at 6614627: 'compiled the whole corpus FREE (make episode-compile: estimated timings, no materialize, no API spend)'. CLAUDE.md s10: SA_MEDIA_ROOT is per-machine and artifacts live in the media vault, never the repo"
---

# EDITORIAL-DESIGN — Rev W: the EP-01 cold lint ran — reading 3, and the dominant fact is SURFACE, not budget (RECON)

> RULING-033 §1 step 6 — the stream's terminal verification — is discharged. The rule did not
> fire on the golden episode. But it inspected **one moment out of twenty-seven**, and that is
> the number Master's re-pricing actually needs.

## A. The lint, and its provenance

The merged `densityReport` was **invoked, never rebuilt** (Rev 15), against EP-01's shipped
compiled IR, with the verdict bound to the artifact's sha256 so a stale substitute could not
pass silently:

| | |
|---|---|
| target | `why-meetings.ir.json`, sha256 `01df607e…`, 196254 bytes |
| shape | `schemaVersion: 8` · `meta.id: 003` · slug `why-meetings` · **27 moments** |
| currency | IR compiled 04:03:08, source last written 03:37:36 → postdates the render-4 rewrite |
| verdict | `momentsChecked: 27` · `findingCount: 0` · **gate exit code 0** |
| reading | **3 — does not fire under ambitious authoring** |

No fourth reading was constructed after the result, and the harness itself is written so that it
*cannot* pick between readings 1 and 2 had it fired — that distinction depends on whether flagged
moments read as cluttered in the render, which is an operator eye-judgment (§8), not a script's.

**A provenance note that matters for the future:** at run time the IR was an untracked, gitignored
build artifact — so "the IR at `0f2a571b`" was not nameable as a blob, and I had to establish its
currency by **mtime comparison**, a filesystem heuristic. The operator's tracking directive
(§C) removes that weakness for every future lint.

## B. Reading 3 is correct — and its stated consequence nearly doesn't apply

Reading 3 as frozen says: *budgets unreachable by design; tighten toward what good content uses.*
The lint's own surface census argues that prescription is close to inapplicable here.

| | |
|---|---|
| moments total | 27 |
| moments with `textLayout` | **1** (a `key-value-grid`) |
| moments with `diagram` | **1** (a `matrix`) |
| **moments the rule can inspect** | **1** |
| `bullet-reveal` moments — the rule's *primary* check | **0** |

So `checkBullets`, the rule's first and main check, inspected **nothing at all** in the golden
episode. **~96% of the org's most ambitious authored content is invisible to the density rule.**

The budgets weren't reached because **the shapes they govern were barely authored** — not merely
because the thresholds are high. Tightening `matrixRows` from 8 toward 3 would calibrate a
constant against a single sample. The honest question the re-pricing faces is not *are the
thresholds too loose* but **is the rule's shape coverage what's mispriced** — and that is Master's
call, which this rev supplies data for rather than pre-empting.

## C. The census prediction, now measured

rev-q recorded 0.0% live surface on `001-memory-architecture` and the operator's reframe: authoring
is **young**, not evidence that dense content will never exist. EP-01 is that reframe's test — the
most ambitious authoring the org has done, budget-blind, under a ratified directive.

| | 001 (rev-q) | EP-01 (this rev) |
|---|---|---|
| lintable moments | 0 of 10 | **1 of 27** |
| palette kinds used | 0 of 18 | **2 of 18** |

**The reframe is confirmed in direction and now quantified in magnitude.** Coverage rose from zero.
It rose to one. The density lint stays **preventive infrastructure**, described exactly as rev-q
ruled it must be — this rev does not upgrade that description, and no one should read a
zero-findings pass as "the operator can trust EP-01 is legible."

## D. FRESHEN discharged, artifacts tracked

RULING-058 A3's four steps are complete: fetched · fast-forwarded `30cddcff → b64cbac0` (zero-unique
confirmed by content, so the merge-vs-rebase default was moot) · **re-proved `make verify-full` at
full depth, `rc=0`, "System is healthy"** — no integration finding · recorded in the frontmatter as
`freshen_base` / `freshen_gate`.

The operator's tracking directive is executed: two ignore rules **retired with dated `valid_to`
comments, not deleted**, and 89 artifacts tracked (29 IRs + 60 cache files, ~2 MB of pure JSON —
measured, so no git-lfs ceremony). Gate green *before* commit, and the new files are inert to it.

Two things that follow, both flagged rather than assumed:

- **My branch is no longer zero-unique.** RULING-058 A2's disposal was right when made and is now
  stale. Re-queue or rule the artifacts branch-local — Master's call.
- **The directive's stated cause doesn't survive the bytes.** All 60 cache files are `.ir.json`, and
  `make episode-compile` is free, so this cache is *recomputable*, not paid. The genuinely expensive
  artifacts live under `SA_MEDIA_ROOT`, outside the repo. The change is still right — provenance and
  diffable drift are real gains, demonstrated in §A — but if the intent was to capture paid assets,
  the vault is where to look. §3: a stated cause is a hypothesis, including an operator's.

## E. The ghost RULING-010, and my own instrument that lied

**`DT-ORG-20` created a file instead of appending to one.** RULING-010 Amendment A3 went to
`RULING-010-editorial-recon-charter.md` — a filename that did not exist. `printf >>` creates on
absence, so the block reported success and the `ls`-fallback never fired. The result is a 4-line
frontmatter-less file at a name nobody cites, while the real `RULING-010-rev-q-calls.md` still ends
at Amendment 2. **A reader obeying RULING-014 §3 will not find A3 in the ruling it amends.** Master's
namespace to repair; my authorization was unaffected, since it came from RULING-058 A5 which landed
correctly.

**And my own harness did the same class of thing to me.** v1 used top-level await, crashed under
esbuild's cjs format with **exit code 1** — the exact code my legend used for *"the rule fired."* A
crash and a finding were indistinguishable in my own instrument. v2 removes the await two ways over
and prints a `COLD-LINT-COMPLETE` sentinel that only a finished run emits, with a crash path exiting
`9` and saying so out loud. The lesson is written into v2's own `PAID-FAILURE:` header, so the next
reader inherits it rather than re-paying it.

That is four instruments lying in one session — the boot output I misread, the ghost file's silent
success, my `has provenance header: False` checker, and harness v1. Every one was caught by looking
at ground rather than the readout. **Instruments gate; the ground is the verdict.**

## F. Channel audit (§13 / DOCS-SORT SOW-58 §3a)

All decisions, ruling-requests, and findings this session are filed in the SOW chain: **yes** — no
exceptions. The two escalations in §D and §E are ledger entries, not chat.

## RESUME POINTER

**State: HELD — the stream owes nothing.** RULING-033 §1 step 6 is discharged, FRESHEN is complete
and green, the tracking directive is executed and pushed. **What it waits on is Master's gate-CLI
re-pricing**, which this rev supplies the data for (RULING-010 A1 §2, re-affirmed by A2).

**The data, in one line, for whoever prices it:** the rule did not fire on the golden episode, but
it inspected 1 of 27 moments and its primary check inspected 0 — so the live question is shape
coverage, not thresholds.

**Owed to Master, neither withdrawn nor answered:** the branch is no longer zero-unique (re-queue
call) · RULING-010 A3 is a ghost file detached from its ruling · and from rev-u, still open: ep01's
chain tail reads BLOCKED while the fleet says shipped.

**Two things I intend to do next unless redirected:** file harness v2 at
`org/tools/stream-instruments/` with its provenance header, per Rev 15's AUTHOR move — it backed a
SOW claim and survived contact with a real failure, which is exactly the bar. And file the diary
entry Master suggested: three instances of one class (concluding from an adjacent reading rather
than the settling one), ground intact, as a `doctrine-candidate`.

**Do not:** read zero findings as "EP-01 is legible" — the rule saw one moment · tighten a budget
against a single sample · re-run the lint without binding it to the target's sha256 · add a fourth
reading.
