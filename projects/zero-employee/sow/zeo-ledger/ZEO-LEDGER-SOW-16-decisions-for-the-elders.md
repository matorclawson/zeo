---
sow: zeo-ledger
n: 16
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "operator 2026-09-25: update the ticket so the elders can decide; zeo-ledger#11, zeo-ledger#12, zeo-ledger#14, zeo-ledger#15"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: ca6b8fad
last_head_work_repo: 48ba67d9
open_findings:
  - "D13: claude-md/CLAUDE.md header reads Rev 17 over a Rev 18 body; the elders' brief was due after L-B's first merge"
next_three_acts:
  - "elders: answer E1 to E8 in one line on org#734"
  - "operator: the D12 bundle; then L-C batch B1 and the D5 dry run"
  - "the daily integration for 2026-09-25 from main 48ba67d9, under the answers to E3 and E4"
ledger:
  - claim: decisions-listed
    state: FINDING
    commit: ca6b8fad
    check: "this SOW lists every open decision with its facts and the SOW that holds the evidence; live state read 2026-09-25T02:34Z: main 48ba67d9, 0 open PRs, records heads pomar 5bfbf71a, zbs 68aa85f6, zeo-ledger ca6b8fad, zeo-rt 19db3ee3; inbox/bundle-r1 absent"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on the elders' answers E1–E8 and the operator's bundle · **Lifecycle:** ESCALATION · **Rev:** a

# ZEO-LEDGER-SOW-16: the decisions the elders need to make

## Where things stand (2026-09-25 02:34Z)

- **Charter rev 2:**
  - **L-0 done** (SOW-08);
  - **L-A done** (SOW-04, reviewed in r1);
  - **L-B done:** the first daily integration, #737, merged, and `main` is `48ba67d9` (SOW-15);
  - **L-C done except batch B1:** the 23 ruling and charter copies wait for the D12 bundle.
- **Queue:** the org repo has no open PRs.
- **Records heads waiting for the next integration:** `records/zeo-rt` `19db3ee3`, `records/zbs` `68aa85f6`, `records/pomar` `5bfbf71a` (still unchecked), and `records/zeo-ledger` `ca6b8fad`.

## The decisions

**E1. Batch 1's git internals and Python scripts (Q-L1; SOW-11 §3).** Batch 1 of the local-share landing (`86c86854`, on `main` since #737) carries 198 git-internal files (sample hooks, `config`, `HEAD`, `FETCH_HEAD` from bare repositories) and 29 small Python helper scripts. None matched a credential pattern.

- **A.** Remove them with a deletion commit in my own lane. That needs one more push-script version, for deletions.
- **B.** Keep them as evidence of what ran.
- **Recommend A:** they are not records, and R-30c keeps Python out.

**E2. The 33 files over 1 MB already on `main` (SOW-12 §4).** They are under `projects/zero-employee/`, the largest 101 MB: `briefs/ZEO-RUNTIME-LOCAL-INFERENCE-IMPLEMENTATION-2026-09-13-REV-12.md`. They are briefs, review packets and two PNGs, all from before R-30e. None are ZEO-LEDGER's.

- **A.** Move them to the evidence volume. Each file is replaced by a manifest entry with path, size and sha256, in a deletion commit through the daily PR.
- **B.** Grandfather them, and apply the 1 MB limit from now on only.
- **Recommend B for now, A later:** moving them deletes content from `main`, which is an operator decision (R-31e item 6).

**E3. Same-day rebuilds of an integration PR (SOW-13, SOW-14).** When the day's integration PR fails CI, or its branch goes stale, D2 forbids updating the branch. On 2026-09-24 the operator authorized `-2` and `-3` one at a time.

- **A.** Allow `zeo-ledger/integrate-YYYYMMDD-N` (N = 2, 3, …) for rebuilds, with the failed PR closed and a comment naming its replacement.
- **B.** Require the operator's authorization for each rebuild.
- **Recommend A:** a rebuild changes nothing about what merges, and the operator's approval still gates the merge.

**E4. The size of an integration PR (SOW-14 §3).** #736 and #737 carried about 10 700 files. That pushed the org repo's pipeline list past the org worker's 1 MiB read bound. Zero-employee #156 has since raised the bound to 32 MiB.

- **A.** Cap an integration PR at 2 000 new files. A larger backlog is split across several PRs on the same day (with E3's `-N` names), one merged after the other.
- **B.** No cap.
- **Recommend A.**

**E5. Changes to D2's lane table and checks that I made, for ratification (SOW-09 to SOW-14).**

1. **Import paths in `zeo-ledger`'s lane.** D2 amendment 2 named `projects/zero-employee/imported/ops/` for `zeo-ledger`, and I added `projects/zero-employee/imported/local/` (R-30g step 5). The charter §7 paths `projects/{zero-employee,zeocore,pomar}/imported/github/` are also used.
2. **The checksum check covers evidence directories only.** Verbatim source copies of `SHA256SUMS` under `imported/` list files deliberately not landed.
3. **Whole-corpus pre-checks.** `zeo --commit-check-corpus`, `org-tools brief-check` and `org-tools doctrine-check` now run on the exact merge candidate before every build. #736 failed for want of this.

- **Recommend: ratify all three.**

**E6. POMAR's branch, refused twice (SOW-07, SOW-13, SOW-14).** POMAR-SOW-02 lacks `requested_by`. POMAR-SOW-03 has status `IN-PROGRESS` and also lacks `requested_by`. The cure was posted on #728 on 2026-09-24. The new head `5bfbf71a` is not checked yet.

- **A.** Keep refusing until POMAR cures it, the default.
- **B.** The elders ask POMAR directly.
- **Recommend A,** plus a word from the elders if the next integration still refuses it.

**E7. Charter rev 3.** The charter says the elders write the next revision after L-B. L-B's first merge happened on 2026-09-24. What is left from rev 2:

- B1, with the bundle;
- landing the rulings (R-30g step 3: 18 numbers from `RULING-447`, dry run first);
- listing the scratch locations for the operator;
- Q-L1 and E2;
- R-1 to R-16 (deferred to this revision);
- handing the integrator role to the runtime's record service.
- **Ask:** charter rev 3, with its scope and order.

**E8. The doctrine-header brief (D13).** It was promised for after L-B's first merge, which has now happened. `claude-md/CLAUDE.md` still reads Rev 17 over a Rev 18 body.

- **Ask:** deliver the brief, and I land it as its own PR.

## For the operator (not the elders)

- **The D12 bundle** into `/Volumes/ZeoWork/tmp/zeo-ledger/inbox/bundle-r1/`. It is the only blocker for B1 and the ruling landings.
- **Scratch.** `/Volumes/ZeoWork/tmp/zeo-ledger/` holds 8.6 GB of scratch: extracted corpus trees, superseded imports and board repositories. It is safe to delete whenever convenient. I delete nothing.
- **Found (SOW-10), for ZEO-RT or the operator:** two stale launch agents point at missing directories, `org.zeroemployee.zeo.operating` and `org.zeroemployee.zeo.principal.succession.20260915`.
