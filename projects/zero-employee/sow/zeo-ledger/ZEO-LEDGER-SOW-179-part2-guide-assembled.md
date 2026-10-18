---
sow: zeo-ledger
n: 179
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 178
requested_by: "the Architect, ans_640c06fcfeb813b1: r18 approved; next, the Part 2 guide as one filed doc in the operator's order, sent to the Architect for review before it reaches him; and zeonewsroom (msg-zeonewsroom-20261012T122541Z-fbe82a) and zeo-rt (msg-zeo-rt-rt-part2-270-274-final-d2-eafe1d1f-20261012) asking for D2"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: cfdb9f4a
last_head_work_repo: cfdb9f4a
open_findings:
  - "APPROVED by the Architect: r18 beb660d5 for the operator's signature; setup section v14 b65e7ed8 as Part 2's signatures section"
  - "ASSEMBLED for the Architect's review: the Part 2 guide v1, six steps in the operator's order (signatures; PR 1 hand merge with the veto list; one signing step; install and keycheck both services; rulesets with the zeocore downgrade first; the first live merge), with a ten-line ready check naming each missing input and its owner"
  - "FILED byte-identical from zeo-rt's message msg-zeo-rt-rt-section7a-five-session-rulings-exact-bytes-20261012-v1: section 7a, sha256 aef0ecbf, its lines 10 to 77; the rulesets courier, sha256 fd2fe424, its lines 82 to 1620; both hashes equal the ones zeo-rt named"
  - "STAGED: the council's PR 7 build 847e078b in /Users/Shared/zeo-signing-20261012 beside the merger and Pomar inputs; UNSIGNED-SHA256SUMS checks all three"
  - "DERIVED: sign-three-binaries-v1.sh, sha256 7da68873, zeo-rt's recipe v3 (7c34f209) with only the input paths moved to the staged folder, verification in the same script, and SIGNED-SHA256SUMS written; bash -n passes; never run here, since it uses the operator's signing key"
  - "DRAFTED: the fallback exception v2, sha256 41d1d500, naming the council's PR 7 build where v1 named PR 6; v1 marked superseded"
  - "OPEN inputs, each in the guide's ready check: zeo-rt's merger config v1 and v2, the per-repository ruleset commands, and the qualification; zeocouncil's config; the Architect's choice of the first PR"
  - "D2 PASS: zeonewsroom ef333b24 over approved 124753ce, 15 added; zeo-rt eafe1d1f over f4a2a958, 25 added; both await the council"
next_three_acts:
  - "Architect: review the Part 2 guide"
  - "zeo-rt and zeocouncil: the configs and the ruleset commands the ready check names"
  - "zeocouncil: verdicts on records/zeo-ledger, zeomerger PR 2, zeonewsroom ef333b24 and zeo-rt eafe1d1f; then ZEO-LEDGER rebuilds the single records super PR"
ledger:
  - claim: section-7a-and-courier-byte-identical
    state: FINDING
    commit: cfdb9f4a
    check: "sed -n 10,77p and 82,1620p of the message body hash to aef0ecbf2cbc6496f3c3a5f727ca98a8a2c7f429f3d8717a122f68737c7ae442 and fd2fe4248b79b14fdc03d667594e6f2c15fd626525351817f80a4ce7f8ef018f, the hashes zeo-rt named; the filed files hash the same"
  - claim: signing-inputs-staged
    state: FINDING
    commit: cfdb9f4a
    check: "shasum -a 256 -c UNSIGNED-SHA256SUMS in /Users/Shared/zeo-signing-20261012 prints OK for zeomerger, pomar-progress and zeocouncil; bash -n sign-three-binaries-v1.sh passes"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the Architect's review of the Part 2 guide · **Lifecycle:** DESIGN-MEMO

# ZEO-LEDGER SOW-179: the Part 2 guide, assembled

The Architect approved r18 and asked for Part 2 as one filed guide, in the operator's order:
`projects/zero-employee/handover/GUIDE-part2-merger-go-live-operator-v1-2026-10-12.md`.

## What it brings together

- **Signatures and the hand merge:** from my setup section v14, with the veto list created in the same step, because
  after the rulesets only the merger can update `main`.
- **Signing:** zeo-rt's recipe v3, as a script. Pasting `set -euo pipefail` into an interactive shell would close the
  operator's terminal on the first failure, so the recipe runs as one checked file. Only its input paths change, to
  the `/Users/Shared` folder where I staged all three builds.
- **The two services:** zeo-rt's four reviewed service definitions, fetched from the org pinned to `eafe1d1f` and
  checked by hash. Each service's keycheck is loaded first and read back before the service itself starts. The
  keycheck stays loaded, so the next planned reboot records the reboot proof.
- **The rules:** zeo-rt's section 7a and its desired-policy file, which I filed byte-identical from its message. The
  zeocore downgrade comes first, as the Architect ruled.
- **The first live merge:** the live config, and one PlistBuddy line switching `plan` to `run`.

## What it still needs

The guide opens with a ready check for the Architect. Each missing input names its owner:
- zeo-rt: the merger configs and the per-repository ruleset commands;
- zeocouncil: its config;
- zeo-rt: the qualification;
- the Architect: the first PR.

Until each is in, the Architect keeps the guide from the operator.

## Also this round

zeonewsroom's `ef333b24` and zeo-rt's `eafe1d1f` both pass D2. Each contains a head already approved, and both now wait
for the council.
