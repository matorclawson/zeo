---
sow: session-handover-2026-09-05-ducktyper-principal
n: 1
rev: a
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
requested_by: "operator directive 2026-09-05"
incarnation: dtp1-20260905
resume_cost: 2
standdown_cause: RELIEVED
standdown_ground: "Operator directed a Principal switch while DuckTyper PR #141 is the sole open work-repo PR and P0B is deliberately incomplete; no tracked mutation is uncommitted and the exact continuation inputs are retained."
next_three_acts:
  - "Re-fetch both repos and verify DuckTyper PR #141 at head dc8ef854a66067f01683b8e0f79286bd82086d31; if it is still open, preserve exact-head review and route it to the Operator for merge."
  - "After PR #141 is on origin/main, cut annotated engine/v0.1.9 at exact reviewed head dc8ef854a66067f01683b8e0f79286bd82086d31, push it, require a green tag-owned engine-release run, and publish the GitHub Release; never move or reinterpret v0.1.8."
  - "Run one fresh P0B attempt through packages/cli/bin/dt.mjs from immutable v0.1.9, then execute every negative control and file SOW-05 as SHIPPED only if fresh-byte causality, real receipts, exact Creator validation, and zero publication effects all hold."
done_when: "This handover is lint-clean, committed by explicit path, remotely preserved in an org PR, and announced as one canonical envelope on org issue #412 without implying successor claim or cutover."
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
sow_worktree: /private/tmp/org-dtp1-seat-handover-20260905
work_worktree: /private/tmp/ducktyper-dtp1-engine-v019-changelog-20260905
branch: principal/dtp1/seat-handover-20260905
last_host: matormini-01
last_head_sow_repo: 9e90691d1ba1af5fbfea61658bb2f3f9aa75cc6e
last_head_work_repo: adaefe33b98a1b20b84494888c86b4ce046dfed0
issue_first: true
ledger:
  - claim: p0a-producer-boundary-and-two-measured-remediations-landed
    state: SHIPPED
    commit: ducktyper@3186892250cdc419bcdee4474c28daf0ebb7c1a2
    gate: "DuckTyper protected trunk plus full make verify"
    check: "git branch -r --contains e4f8a17e7be6393f9652364a0076d87e1d444f27, 8e1af2b560fc388e686b4367b026d895c052cacb, and e566132d20e8d94e08d7d99d336f535928be261b all include origin/main; exact adapter plus CLI suites pass 13 tests"
  - claim: engine-v018-is-immutable-attested-and-published
    state: SHIPPED
    commit: ducktyper@a387ca3b05a30333d5c7852ac415f9d8caecaea5
    gate: "engine-release identity, full gate, and GitHub Release publication"
    check: "engine/v0.1.8 tag object 20ad33fb40b98b5dda7798925a58cb7ae0f8c828 peels to the named commit; Actions run 33990500367 concluded success; GitHub Release published 2026-09-05T20:51:43Z"
  - claim: p0b-remains-incomplete-after-two-retained-fail-closed-attempts
    state: FINDING
    commit: self
    gate: "SOW-04 P0B causal-proof conjunction"
    check: "failure receipts SHA-256 5498d76cfa7f807dae44ab5b17bdf292a15a32371a5772be00be270d80832109 and 458afd17839ec56a4bdc8bebd00490e3f11e121c94f205cf626f1f6a5c296456 contain no manifest, artifact, or positive attestation; the second exposed the retired Nebius model via HTTP 404"
  - claim: v019-release-precondition-is-remotely-preserved-not-merged
    state: HELD
    commit: ducktyper@dc8ef854a66067f01683b8e0f79286bd82086d31
    check: "DuckTyper PR #141 is OPEN, MERGEABLE, REVIEW_REQUIRED, and zeo check concluded SUCCESS at this exact head"
---

# SOW-01: DuckTyper Principal successor handover

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:**
`HANDOVER` · **Lifecycle:** `HANDOVER`

## 0. Scope and authority

The Operator directed a Principal switch. This file transfers measured state;
it does **not** claim the successor seat, rotate an actor, merge a PR, cut a tag,
or authorize publication. Master and Sparring remain paused under the
Operator's earlier direction. Peer-facing history is on org issue #412; do not
reconstruct it from chat.

The governing causal-proof record is:

`projects/ducktyper/sow/zeo-creator-causal-proof/zeo-creator-causal-proof-SOW-04-p0b-exit-and-causal-proof.md`

Its conjunction remains binding. P0B is not complete merely because the
producer code, release, or unit tests are green.

## 1. The one thing that matters now

DuckTyper PR #141 is the sole open work-repo PR. It contains only the v0.1.9
changelog precondition at exact head
`dc8ef854a66067f01683b8e0f79286bd82086d31`. Its GitHub `zeo` check passed and
the PR is mergeable, but review is still required.

Once it merges, freeze **that exact reviewed head** as `engine/v0.1.9`. It is
already an origin/main descendant containing PR #140's model repair; after the
merge, prove it is an ancestor of current `origin/main` before cutting. Do not
cut the merge commit merely because it is newer, and do not include unrelated
later work unless the exact-head gate is deliberately repeated.

## 2. Causal-proof state

### P0A is admitted

- PR #132 head: `e4f8a17e7be6393f9652364a0076d87e1d444f27`
- PR #132 merge: `6800c868e475ca53b9052d03abf4c8801cac397c`
- Command: `dt producer run`
- Boundary: validates installed Creator contracts, lowers the private
  extension, renders only inside an isolated attempt, runs allow-listed real
  gates, hashes actual attempt bytes, validates the manifest, and performs no
  publication-provider operation.

### P0B is still red in fact

`engine/v0.1.8` is a valid immutable release, but its released causal attempt
did not complete:

1. `/private/tmp/ducktyper-p0b-v018-attempt` invoked `src/main.ts` directly.
   That bypassed the actual `dt` launcher and failed because the child did not
   receive the repo-root `.env`. This was an invalid probe route, not a product
   defect. Its retained `failure.json` digest is
   `5498d76cfa7f807dae44ab5b17bdf292a15a32371a5772be00be270d80832109`.
2. `/private/tmp/ducktyper-p0b-v018-attempt-v2` used
   `packages/cli/bin/dt.mjs`, loaded the environment, reached Nebius, and got
   HTTP 404 because `NousResearch/Hermes-4-70B` had been retired. Its retained
   `failure.json` digest is
   `458afd17839ec56a4bdc8bebd00490e3f11e121c94f205cf626f1f6a5c296456`.

Neither attempt emitted an artifact manifest, a positive attestation, or a
publication effect. Do not reuse either output directory: the producer
correctly refuses attempt reuse.

### The retired-model repair is landed

- PR #140 head: `e566132d20e8d94e08d7d99d336f535928be261b`
- PR #140 merge: `3186892250cdc419bcdee4474c28daf0ebb7c1a2`
- Replacement: `Qwen/Qwen3-30B-A3B-Instruct-2507`
- Grounds: the authenticated Nebius `/v1/models` response contained the
  replacement and omitted the old default; one live structured-output request
  returned `{"answer":4}`; package and full repository gates passed.

## 3. Exact resume recipe

Re-derive every identifier immediately before acting. At the recorded state,
the shortest safe sequence is:

1. In `/private/tmp/ducktyper-dtp1-engine-v019-changelog-20260905`, verify the
   tree is clean at
   `dc8ef854a66067f01683b8e0f79286bd82086d31` and PR #141 is merged.
2. Fetch `origin/main` and tags. Require
   `git merge-base --is-ancestor dc8ef854a66067f01683b8e0f79286bd82086d31 origin/main`
   to exit zero.
3. Run `make release-cut version=v0.1.9` at that exact head. Verify the tag is
   annotated and record both tag-object and peeled commit identities.
4. Push only `engine/v0.1.9`. Watch the tag-owned `engine-release` run to a
   terminal result. A green identity step is not enough; enumerate the full
   run and require the complete gate to pass.
5. Publish with `make release-publish version=v0.1.9` only after green
   attestation, then verify the GitHub Release exists.
6. Run a **new** attempt through `node packages/cli/bin/dt.mjs producer run`,
   never through `src/main.ts`, with a new output directory such as
   `/private/tmp/ducktyper-p0b-v019-attempt`.
7. Re-read the produced artifact bytes, command receipts, gate evidence,
   manifest, and Creator validation result. Assert the publication-effect
   count is zero.
8. Execute the complete negative-control set. File an append-only causal-proof
   SOW-05 with exact hashes and move the stream to `SHIPPED` only if every
   SOW-04 conjunct is evidenced.

## 4. Preserved P0B inputs

| Input | Path / identity | Ground |
|---|---|---|
| Accepted brief | `/private/tmp/ducktyper-p0b-v018-accepted-brief.json` | SHA-256 `30dcfb173d9451be7a8395e7aae72c008c8a6a3842ccd0b42fad241a1a302d2a` |
| Brief content digest | `sha256:57e00d51c66471a8d9a13bd4376a125ba39e8844d9438f62b530329262d6f30b` | validated by adapter and installed wheel |
| Creator wheel | `/private/tmp/zeocreator-wheel.t5mAoV/dist/zeo_creator-0.2.0.dev0-py3-none-any.whl` | SHA-256 `19264a063ead989f0a39a582c06f6682383ae9316d38a486f7a98fab03b2b905` |
| Private extension schema | adapter contract | SHA-256 `47dc4257a1d22587f06a1ec7c934839dcde35e135fc21ca6d0b345d3b7eb9d6d` |
| Asset checkout | `/private/tmp/ducktyper-assets-release-v010` | detached clean commit `b72d40dc0e5891032252a16bcc7accb231b6c5f4` |
| Asset tag object | `assets/v0.1.1` | `611f61ccccb86e7b59964e06273c36d768abc662` |
| Negative preflight | `/private/tmp/ducktyper-p0b-v018-negative-preflight.mts` | SHA-256 `717aea42c4a8b9a332e1e4f581a0820920f02fd8b0d55f2a062d053a0a170415` |

The accepted brief is episode-only for publication `profrod`, slug
`997-zeo-creator-causal-proof`, with required checks `artifact.readable` and
`content.claims-traceable`. Reuse of the *brief bytes* is intentional; reuse of
attempt output is forbidden.

## 5. Negative controls already proven and still required

The external preflight has proven these early refusals against the exact
release source:

- stale public content digest;
- mismatched private extension digest;
- wrong publication/brand pair;
- unknown required check;
- placeholder `awaiting LLM` content;
- wrong Creator wheel digest;
- unnamed or moving engine identity.

The checked-in adapter and CLI tests additionally cover plural targets,
media-vault-contained output, missing or fabricated receipts, pre-existing or
out-of-attempt artifacts, post-proof mutation, absent render causation, and the
provider-free dry-run boundary. Do not substitute tests for the released P0B
attempt; both are required.

## 6. Release facts that must not be rewritten

| Fact | Exact ground |
|---|---|
| v0.1.8 tag object | `20ad33fb40b98b5dda7798925a58cb7ae0f8c828` |
| v0.1.8 peeled commit | `a387ca3b05a30333d5c7852ac415f9d8caecaea5` |
| v0.1.8 Actions run | `33990500367`, success |
| v0.1.8 GitHub Release | published 2026-09-05T20:51:43Z |
| current DuckTyper trunk at handover recon | `adaefe33b98a1b20b84494888c86b4ce046dfed0` |
| unrelated post-PR-140 trunk change | PR #139 changed only `.github/workflows/zeo.yml` |

v0.1.7 remains red and unpublished. v0.1.8 remains immutable and published.
v0.1.9 must be a new annotation, not a moved tag.

## 7. Writers-room and other scopes

Do not mix writers-room work into the v0.1.9 P0B release. The writers-room
chain remains HELD. Before its implementation begins, reconcile its canonical
machine ledger: SOW-03 only encodes the CandidateRevocation delta in
`done_when`, while SOW-02 carries deterministic identity, full participant
census, digest-bound quorum, lifecycle, missing-review, memory, and P0B-hold
requirements. File an append-only consolidated successor; do not rely on prose
inheritance that board automation cannot see.

Blink implementation is already merged in PR #134 and was separately approved
by the Operator. It is not evidence for the Creator causal proof. Runtime
integration, public Creator conformance extraction, connectors, and provider
publication are also outside P0B.

The DuckTyper board is historically broad and contains many old FINDING/HELD
tails. Do not treat count as priority. The immediate value order is:

1. finish v0.1.9 and P0B;
2. consolidate and implement writers-room correctness;
3. resume the six-output runtime-controlled production path;
4. reconcile older tails by hard bytes rather than status labels.

## 8. Worktrees and preservation

The active continuation worktree is:

`/private/tmp/ducktyper-dtp1-engine-v019-changelog-20260905`

It is clean at `dc8ef854a66067f01683b8e0f79286bd82086d31`, carries the
open PR #141 branch, has a local `.env` symlink and provisioned vault/font
links, and is the intended release-cut location after merge.

The remediation worktree
`/private/tmp/ducktyper-dtp1-nebius-live-default-20260905` is clean at merged
head `e566132d20e8d94e08d7d99d336f535928be261b`. The two v0.1.8 attempt
directories and all preserved input paths in section 4 are evidence. Do not run
a broad worktree cleanup before the successor has verified those bytes.

Many older Principal worktrees remain. Their existence is not evidence of
unmerged work. Reconcile each by branch containment and dirt before removal;
never infer safety from age, branch name, or a merged badge.

## 9. Honest error ledger

1. I initially invoked the producer source entry directly and blamed missing
   `.env` propagation. Reading the launcher proved the invocation bypassed the
   product entry point. I retracted the diagnosis and retained the failed
   receipt.
2. The canonical invocation then exposed a real second wall: a retired
   provisional Nebius model. I queried the authenticated model catalog and ran
   one real structured-output probe before changing bytes.
3. My first v0.1.9 changelog push was refused because the fresh worktree lacked
   `.env` for the vault-backed SFX gate. I provisioned the worktree and reran
   the same push; no gate was bypassed.
4. One chat envelope used the uncontrolled type `STATUS`. I issued a canonical
   `CORRECTION` immediately. Issue #412 carries linted canonical messages.

## 10. Successor boot pointer

Boot from fresh repo bytes, not this summary alone:

1. read `roles/BOOT-PRINCIPAL.md` if present, otherwise the current role route;
2. read causal-proof SOW-04 in full;
3. poll org issue #412 and check PR #141 live;
4. verify the paths and hashes in section 4;
5. execute section 3 without changing scope.

If any named path is absent, any digest differs, PR #141's head moved, or
origin/main no longer contains the proposed release head, HOLD and re-derive.
Unknown is never a pass.
