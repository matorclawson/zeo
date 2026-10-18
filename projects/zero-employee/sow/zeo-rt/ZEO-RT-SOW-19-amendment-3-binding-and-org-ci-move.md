---
sow: zeo-rt
rev: s
n: 19
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: r
requested_by: "R-31 amendment 3 (#729, 2026-09-23T20:28:11Z; copy sha256 a76faae8…); operator: confirm #148's binding against R-31b's definition or open the follow-up PR; do the org-repo CI move, checking agent 4's labels first; file each step as a SOW"
status: HELD
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-r31-binding-20260923
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: eaa93bd2
last_head_work_repo: 48ca68e9
issue_first: true
next_three_acts:
  - "operator approves zero-employee PR 149 on 48ca68e9; ZEO-RT merges it on green ci/zeo/runtime; re-pin 2 builds from that merge"
  - "operator approves org-zeroemployeeorg PR 733 (green on the org venue); ZEO-LEDGER or the operator merges it; then ZEO-RT files the open-PR list for the operator"
  - "re-pin 2 prepared and held until the operator is at matormini's screen (SOW-20)"
ledger:
  - claim: binding-did-not-match-r31b-definition
    state: FINDING
    commit: zero-employee@a53c7767
    check: "#148 at a53c7767 against R-31b's binding items 1-5: (1) a reused build was not re-checked against the log; (2) met; (3) parsed, but the CPU type was not checked (a thin x86_64 build would pass); (4) the deploy record carried only the signed digest; (5) only two synthetic one-byte cases, no committed genuine re-signature test"
  - claim: pr149-binding-follow-up-qualified-and-open
    state: SHIPPED
    commit: zero-employee@48ca68e9
    check: "zeoci request ae86230c… PASSED 20:33:44Z-20:41:26Z, plan ci-review-48ca68e9-v1 (ac4ebb08…), base a53c7767, log bb167cc0…, 0 FAIL, make verify GREEN; host: TestGenuineResignatureIsAccepted PASS (0.13 s), TestSameExceptSignatureRefusesEveryOtherByte PASS; retired receipt sha256:54d21102…; https://github.com/rodriveracom/zero-employee/pull/149"
    gate: "make verify"
  - claim: agent-4-accepts-the-org-repo-pipeline
    state: FINDING
    commit: eaa93bd2
    check: "agent 4 labels 'platform=linux/arm64,!pool=zeo-org-20260920,repo=*' and repositories [rodriveracom/org-zeroemployeeorg (id 3), rodriveracom/zero-employee (id 2)]; both pinned images present on colima-wp-linux-org (sha256:195bad14… 770484828 bytes; plugin-git@sha256:0f06b03e…); no policy widening needed"
  - claim: org-repo-ci-move-proven-on-agent-4
    state: SHIPPED
    commit: org@798cddb9
    check: "org-zeroemployeeorg PR 733 (branch zeo-rt/org-ci-venue-20260923, one line: pool zeo-canary-20260914 -> zeo-org-20260920): ci/woodpecker/pr/owned-corpus-governance-v7 running at 20:35:00Z, success at 20:37:26Z (pipeline 42 on repo 3); awaits operator approval and the integrator's merge"
---

# ZEO-RT-SOW-19: R-31 amendment 3, steps 1 and 2: the binding follow-up (#149) and the org repo's CI move (#733)

Amendment 3 was saved from #729 (sha256 `a76faae8…`, matching the elders' value; in the
evidence).

## Step 1: #148's binding against R-31b's definition → a follow-up PR

| R-31b binding item | #148 (`a53c7767`) | #149 (`48ca68e9`) |
|---|---|---|
| 1. The log-proven build's digest matches the signed build log | At extraction only. A reused build (after a deferred signing) was checked against its own record. | A reused build is **re-bound to its request's signed log**. A mismatch refuses (`log_binding_lost`). |
| 2. Stripped signed = stripped log-proven, except `__LINKEDIT` `vmsize` | Met | Unchanged |
| 3. Parsed from load commands; any other difference, or length, refuses; only thin arm64 | Parsed, and length refused, but **the CPU type was not checked** | Only a **thin arm64** Mach-O with **no `LC_CODE_SIGNATURE`** is accepted; fat files fail to parse; shape is checked before bytes |
| 4. The deploy record carries both digests | **Only the signed one** | `log_proven_sha256` in `deploy.started`, `deploy.completed` and `result.json`; `zeo ci deploy --log-sha256` |
| 5. Tests both ways | Two synthetic one-byte cases | **Every** byte flipped (only the 8 `vmsize` bytes are accepted); x86_64, fat, still-signed and size cases; a **genuine re-signature** of a real Go build is accepted (ad-hoc `codesign --sign -`, macOS; passed on matormini); both digests are recorded; a lost log binding is refused |

A mutation that removes the arm64 check fails the shapes test.
#149 passed zeoci, and is published and open. **It awaits the operator's approval.**
**Re-pin 2 builds from its merge.**

## Step 2: the org repo's CI move (option A) → #733, green on the org venue

**Checked first (amendment 3, item 1), read-only:**
- **Labels.** Agent 4 (plan `org-runtime-worker-20260920-v3`) has the filter
  `platform=linux/arm64,!pool=zeo-org-20260920,repo=*`, and the changed pipeline declares
  `platform` and `pool: zeo-org-20260920`. They match.
- **Repository scope.** Agent 4's policy **already lists `rodriveracom/org-zeroemployeeorg`
  (id 3)**, so no policy widening is needed (R-31e.4 not triggered).
- **Images.** Both pinned images are on its VM, including the `pull: false` gate image.

**The PR:** org-zeroemployeeorg **#733**, from ZEO-RT's own branch
`zeo-rt/org-ci-venue-20260923`. It changes exactly one line, `pool: zeo-canary-20260914` to
`pool: zeo-org-20260920`, in `.woodpecker/owned-corpus-governance-v7.yml`.

**The proof:** its own pipeline ran on the org venue at 20:35:00Z and **succeeded at 20:37:26Z**.
It is the first green `owned-corpus-governance-v7` run in this repo since 09-14.

**What follows:**
1. The operator approves.
2. ZEO-LEDGER merges as integrator, or the operator does.
3. #726, #727 and #731 bring `main` in. ZEO-RT then files the open-PR list the operator asked for
   (SOW-21), and pushes to no PR branch until he answers.

**Org-venue load:** one 2.5-minute pipeline so far. It will be measured once #726, #727 and #731
run, and recorded (amendment 3, item 5).

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-19/`:
- the amendment 3 copy;
- `pr149-48ca68e9/`: plan, gate plan, request, run result, retirement, publication, PR body, and the
  host binding-test output;
- `org-ci-move.txt`: agent 4's labels and repositories, the image checks, #733's diff and its green
  status.
