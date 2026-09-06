---
sow: app-live0a-runtime-qa
n: 1
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
requested_by: "operator directive 2026-09-06"
done_when: "independent exact-head QA enumerates Brief 47 probes 25-36 and Brief 50 amendments 1-6, proves local/race/hosted gates and no-effect boundaries, and files an exact PASS or falsifiable finding without merging"
restaufwand: 1
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-app-live0a-runtime-qa
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-app-live0a-qa-0fa7f88
branch: stream/app-live0a-runtime-qa/sow-01
last_host: matormini-01.local
last_head_sow_repo: 1ff055d5204d9d55ae86dc463d95b6aa85078c7d
last_head_work_repo: 0fa7f8817681220aa7e4f1026802dc419a8808ec
ledger:
  - claim: app-live0a-exact-head-gates-and-most-probes-pass
    state: FINDING
    commit: zero-employee@0fa7f8817681220aa7e4f1026802dc419a8808ec
    check: "fresh detached make verify -> 1123 passed, 1 documented unrelated skip, distribution green and every Go package green; separate go test -race ./... -> all tested packages green; hosted python, zeo, macos-unit1 and go all SUCCESS at exact head"
    gate: "independent exact-head local, race and hosted verification"
  - claim: changed-sanctioned-ruleset-identity-is-admitted
    state: FINDING
    commit: zero-employee@0fa7f8817681220aa7e4f1026802dc419a8808ec
    check: "temporary package-level QA test changed only observed ProviderPolicy ruleset 91 endpoint/ID to same-repo sanctioned ruleset 92 while expected remained 91; go test failed with status=FRESH transaction=true; test artifact then deleted and detached tree restored clean"
    gate: "Brief 50 H4 sanctioned ruleset observation identity and governed expected-policy equality"
---

# APP-LIVE0A runtime QA — ruleset identity finding

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `FINDING`

## Verdict

**FINDING — not PASS.** Runtime PR
[zero-employee#80](https://github.com/rodriveracom/zero-employee/pull/80) is cleanly refreshed and
most of APP-LIVE0A is behaviorally grounded, but exact head
`0fa7f8817681220aa7e4f1026802dc419a8808ec` admits a provider policy observation from a different
sanctioned ruleset than the governed expected ruleset. It emits a `FRESH` candidate and a live v2
transaction instead of `candidate.policy_changed` or `candidate.policy_unreadable`.

No merge is authorized by this review.

## Exact review boundary

Fresh detached worktree `/private/tmp/runtime-app-live0a-qa-0fa7f88` resolved:

```text
PR:               rodriveracom/zero-employee#80
head:             0fa7f8817681220aa7e4f1026802dc419a8808ec
protected base:   dbfddcf4f8ff7bb69cf738fbb269f75211f68439
exact merge-base: dbfddcf4f8ff7bb69cf738fbb269f75211f68439
```

Both two-dot and merge-base comparisons contain exactly the five owned paths: the release
fragment, `cmd/zeo/delivery.go`, its test, and the new candidate implementation and test. The
detached tree began clean and was restored clean after the temporary QA test.

All exact-head hosted checks are terminal: `python` SUCCESS, `zeo` SUCCESS, `macos-unit1`
SUCCESS, and `go` SUCCESS; the event-routed deep-governance job is SKIPPED rather than a manually
bypassed product gate.

## Self-correction: the first diff instrument was wrong

On the predecessor head I initially interpreted `git diff current-main..stale-head` as the PR
patch and reported newer cold-start files as reverted. That was false. A two-dot comparison of
divergent tips reports base-only changes as tree differences; it does not describe the three-way
PR patch. The provider file list and correct merge-base comparison showed exactly five owned
paths, and a merge would preserve the base-only cold-start work. I withdrew that finding before
this filing. The stale-base freshness blocker itself was valid and the implementation correctly
rebased without carrying any prior review.

## Falsifiable remaining defect

`digestPolicy` and `validRulesetEndpointForRepository` now correctly require a canonical endpoint
whose embedded repository and ID agree with each individual observation. However,
`candidatePolicyMatches` compares only `policyValuesDigest`: the seven value/readability fields.
It does not compare the expected and observed endpoint or ruleset ID.

The independent QA test began with the valid aligned fixture, left expected policy at ruleset 91,
and changed only the provider observation to the equally well-formed same-repository endpoint and
ID `/repos/zeroemployeeorg/zero-employee/rulesets/92`. All seven values remained identical. The
test required `REFRESH_REQUIRED` and no transaction. Actual result:

```text
--- FAIL: TestQADifferentSanctionedRulesetIdentityRefuses
different observed ruleset identity admitted: status=FRESH transaction=true
```

This is not an endpoint-shape failure: both endpoints are on the sanctioned rulesets surface. It
is an identity-binding failure between the governed expected observation and the provider
observation. Brief 50 H4 requires the endpoint and ruleset identifier used for each observation to
be recorded, and Brief 47 requires observed provider policy to equal governed expected policy.
The implementation SOW-03 statement that a mismatched ID refuses is therefore only true when an
endpoint disagrees with its own adjacent ID, not when expected and observed identities change
together.

Minimum repair acceptance: changing either observed ruleset endpoint or ID away from the expected
pair must produce a specific refusal and no transaction; the aligned same-ID control must remain
FRESH; record/transaction replay must remain deterministic; the test must exercise the compiler,
not only the helper.

## Brief 47 probes 25 through 36

| Probe | Independent disposition at `0fa7f88…` |
|---:|---|
| 25 | PASS — exact PR #9 head/base/target/merge-base sequence remains `REFRESH_REQUIRED`; no transaction. |
| 26 | PASS — aligned control is FRESH and byte-stable, with one candidate-bound v2 transaction. |
| 27 | PASS — target movement conflicts with prepare and refuses transaction emission. |
| 28 | PASS — trusted remote/head movement invalidates candidate digest/generation binding. |
| 29 | PASS — approval, durable dismissal and attempted reapproval retain dismissal at one generation and emit no transaction. |
| 30 | PASS for the stated one-to-zero value drift; **broader H4 identity finding remains** as described above. |
| 31 | PASS — unattributed-change approval has its specific diagnostic. |
| 32 | PASS — last-push approval refusal is distinct from ordinary approval. |
| 33 | PASS — ordered A, B, B observation admits both on one base then refuses B after A advances target, before transaction. |
| 34 | DOWNSTREAM — correctly absent here under Principal disposition; remains APP-L1 `INCIDENT` acceptance and is not claimed. |
| 35 | PASS — provider aggregate approval cannot replace filed exact-head review; current policy facts still gate. |
| 36 | PASS for this compiler boundary — injected interface reads durable observation only and source/import inspection finds no provider, credential, check, queue, workflow, ruleset-write, merge or effect client reachable from compilation. |

## Brief 50 amendments 1 through 6

| Amendment | Independent disposition |
|---:|---|
| 1 | PASS — filed A/provider-reanchored B refuses at compiler level. |
| 2 | PASS — provider `APPROVED` at B does not override filed A. |
| 3 | PASS — byte-identity data without a reviewer receipt refuses. |
| 4 | PASS — otherwise-admissible complete transfer reaches FRESH without claiming the reviewer read B. |
| 5 | PASS — changed reviewed bytes refuse. |
| 6 | PASS — unreadable empty bypass refuses; explicitly READABLE empty control succeeds. |

The twelve predicate removal/inversion harness covers trusted and authority head, target,
merge-base, semantic policy values, endpoint shape/repository, three approval classes, contexts,
leased paths and re-anchoring. The compiler-level aligned/refused tests also exercise their wiring.
The remaining ruleset-identity comparison is absent from both production and that harness.

## Other required boundaries

- Exactly one complete authority is accepted; missing, empty, duplicate and conflicting bundles
  have distinct refusals.
- Repository, PR, target, head, prepared base, actual merge-base, trusted remote ref, Check Run
  heads and lease-covered paths are cross-bound before transaction output.
- All seven policy fields carry explicit readability and participate in the semantic value digest.
- Filed review identity remains structurally separate from mutable provider review observation;
  dismissal and transfer facts are exercised at the compiler boundary.
- Candidate digest and generation are embedded in v2 and mutation-tested; v1 is rejected in
  command dispatch before `executeAppDelivery`, while invalid v2 refuses before Keychain source
  construction, token exchange, Check Run emission or merge invocation.
- `effect.go` is unchanged. Probe 34 remains downstream APP-L1 and is not smuggled into this PASS
  surface.

## Gates and effect audit

Independent `make verify` at the exact head passed 1,123 Python tests with the one documented
unrelated sibling-org digest-hook skip, isolated wheel/sdist installation, and every Go package.
Independent `go test -race ./...` passed every tested package; `internal/providers` declares no
tests. Focused candidate/command race tests had already passed on the predecessor and are included
in the exact-head full run.

No live App credential, Keychain read, token exchange, provider call, settings or ruleset change,
service, registry, Check Run, queue, workflow, review submission, branch refresh, merge, or other
external effect occurred during QA. The temporary QA file was never committed or pushed and was
deleted immediately after its expected red result.

## Resume pointer

Repair expected-versus-observed ruleset identity matching, add the compiler-level regression, run
the focused and full/race gates, publish a new exact head, and append an implementation SOW. A new
independent QA revision must start from that new detached head; this finding does not transfer.

All findings, corrections and dispositions from this review are filed here: yes.
