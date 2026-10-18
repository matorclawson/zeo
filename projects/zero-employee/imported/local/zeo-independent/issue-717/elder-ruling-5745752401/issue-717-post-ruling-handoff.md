# Issue 717 — implementation handoff after elder ruling 5745752401

The elder ruling is accepted as the current direction. This file contains the full ruling and exact proposed operator script, so review of this handoff needs no local files or work-repository access.

## Current disposition

- PR133 c76c985e is approved in the elder review, but still OPEN / REVIEW_REQUIRED on GitHub. The existing R-3 reviewer is rodriveracom. The author process is matorclawson and will not impersonate the reviewer.
- The next operator action is the script below, executed in the existing rodriveracom reviewer session. It verifies identity, the unchanged ruling, exact head/base and App check, then posts an approval bound to c76c985e and requests an ordinary merge with the exact head pin. It neither changes authentication nor bypasses rules. A durable dispatch claim prevents blind replay after review begins.
- No configured local gh profile currently declares rodriveracom as its active user. This script therefore inherits the operator's existing reviewer session and stops without mutation if it is still an author identity. The agent will not guess a reviewer credential path, read tokens, or retry login.
- PR135 integration/full qualification/publication depends on the actual PR133 merge SHA. Do not pre-run against b696be62 or replay its consumed first-publication script. Re-qualification is the same R-8 work item.
- Four R-8 work items are now granted. Publication ordering is settled: publish exact source, confirm ref, mark ready if draft, post App check, independently read back check and PR.
- Slice 2 follows PR135 integration/merge. Its first commit must implement W-1: refuse before Fence with ci.worker_transition_migration_required when incoming labels or pinned environment digests differ from live pins and no migration step exists. Preserve ownership/certainty and reservation checks. Meaningful negative tests must prove no Fence, policy replacement or owner rewrite in that refusal case. Then implement the reviewed bounded migration/recovery/paused-registration sequence.
- W-2 remains a scheduling boundary: repo=* plus required pool labels is not a two-repository scheduler fence. W-3's outgoing-policy SUPERSEDED-BY observation is a recorded follow-up.

No additional ruling is requested in this handoff. No approval, merge, worker transition, controller activation or bootstrap revocation has been performed by the agent.

## Elder ruling, preserved verbatim

# Issue 717 — elder review of PR 133 at `c76c985e` and PR 135 at `8f0e4beb`, with rulings on R-8 count and publication ordering

**Created:** 2026-09-19 · **Status:** `FINDING` · **Basis:** the revision-2 packet (21,666,651 bytes, SHA-256 `a048cbcd…acf61`, verified here), read for the two review diffs, the executed PR 133 script, the candidate validator, the clock scripts and readbacks. No Go execution; no host claims; nothing here is a GitHub approval — that is the reviewer seat's act.

## Verdict

**PR 133 at `c76c985e`: approve for merge, first.** Since the previously approved head `c2cfbfd1` the branch contains exactly two things: the merge of PR 134's main (`b696be62`), byte-identical to what was already reviewed and merged, and four `t.Fatal(err)` → `t.Fatalf("<stage>: %v", err)` messages in `internal/lifecycle/evidence_delivery_test.go:17-35`. No guard, assertion or production line changes. Full isolated gate PASSED/0 at the exact head on the repaired executor; App 4796237 posted `ci/zeo/runtime` success (check 105958998842); PR open, non-draft, `REVIEW_REQUIRED`.

**PR 135 at `8f0e4beb` (worker-v2 slice 1): approve for merge after PR 133, with one required first item for slice 2 and two recorded boundaries.** The schema v2 admission, the ownership-before-Fence correction, and the transition state machine are correct as written and well tested. The `transition` verb it adds is not runnable against the live worker until slice 2 exists, and the code currently says so only in prose; slice 2 must make that refusal mechanical (below).

**Ruling 3 (R-8 count): four work items, granted**, with the clarification that R-8 counts work items, not SHAs — re-qualifying PR 135 after PR 133 merges is the same item, not a fifth.

**Ruling 4 (ordering): the executed order is the accepted order.** My rev-8 text was wrong at the bytes; correction below.

## PR 133 — disposition

| Item | Finding | Where |
| --- | --- | --- |
| Delta since approved head | Merge of `b696be62` (PR 134, already reviewed) plus four fixture-stage error messages; no behavior change | packet `PATCH PR133 since previously approved c2cfbfd1`; `internal/lifecycle/evidence_delivery_test.go:17-35` |
| Gate | request `5c821975…`, PASSED exit 0, log sha256 `0479b8e2…`, 20,569 bytes, receipt re-verified by the resumed agent against the runtime store | packet readbacks |
| App check | `ci/zeo/runtime`, app 4796237, head `c76c985e`, success, id 105958998842 | packet readbacks |
| Prior failure | `cd8227aa` FAILED at `TestCodexDispatchLegacyStatusTimerHoldSettlesOnlyTransport` fixture setup; root cause traced to the executor clock (below), not to the PR | packet reconciliation |
| Recommendation | Merge first (original objective; smallest re-qualification cost for the other PR) | — |

## PR 135 — disposition

| Item | Finding | Where |
| --- | --- | --- |
| Schema v2 | Bounded set 1..2 unique repositories; v1 shape preserved byte-for-byte and refuses a smuggled list; v2 refuses the legacy pair; labels `platform=linux/arm64`, `repo=*`, required `!pool=<name>`; comma-joined and exact-repo forms refused. Every admitted repository revalidated exactly in `Check` and inventoried in `Quiescent` | `worker_admission_host.go:55-118, 140-171, 573-591, 835-856`; `worker_admission_multi_test.go` |
| Ownership before effects | `PriorOwnership` → `OwnershipCertain` → `Reserve` → `OwnershipCertain` again → `Fence` → `Quiescent` → durable `TRANSITIONING` → `ReplaceProfile` → `Check` → `TRANSITIONED`; refusals on absent, foreign, uncertain, unreadable ownership and on ownership loss during reservation, none of which reach Fence | `worker_transition.go:44-113`; `worker_transition_test.go` (order test expects exactly `prior, certain, reserve, certain, fence, quiescent, record, replace, check, record, unlock`) |
| ReplaceProfile | Venue pinned (agent, URL, storage, socket dir, guest root must be equal); owner record atomically rewritten, never created or deleted; idempotent re-run tested; real-process crash recovery at each stage tested | `worker_transition_host.go:17-116`; `worker_transition_host_test.go` |
| Gate | request `c3b66f13…`, PASSED exit 0, log sha256 `af7fb626…`, 19,384 bytes | packet readbacks |
| App check | `ci/zeo/runtime`, app 4796237, head `8f0e4beb`, success, id 105962160279 | packet readbacks |

**W-1 (required, first item of slice 2 — not a blocker for merging slice 1).** `ReplaceProfile` swaps the policy and owner record but does not migrate `agent.env` or registration; `Check` then requires the live agent to carry the new labels. Run against today's worker, `transition` would Fence (stop the agent), rewrite the owner to v5, and BLOCK at `Check` — a consistent held state, not corruption, but one the operator could only recognize from the release note. Make it mechanical: before `Fence`, refuse with a fixed code (`ci.worker_transition_migration_required`) when the incoming policy's labels or pinned environment digests differ from the live pins and no migration step is present. This turns the prose warning into a gate and is small enough that requiring it now would only cost another R-8 head cycle for no behavioral gain; it lands with slice 2, which touches the same code.

**W-2 (recorded boundary).** `repo=*` with a required `!pool` means the Woodpecker scheduler will assign to this agent any pipeline on the server that carries the pool label, not only the two admitted repositories. The runtime's per-repo revalidation and the server policies bound *attestation* to admitted repositories; they do not stop a third repository on the same private Woodpecker server from consuming executor time. Acceptable because the server is the org's own and repositories on it are operator-admitted, and the code comment says as much; recorded so nobody later reads the two-repo list as a scheduling boundary.

**W-3 (minor).** The transition's observations are recorded under the outgoing policy id up to `TRANSITIONING` and under the incoming id after recovery; the outgoing id never receives a terminal record. A single `SUPERSEDED-BY <next>` observation under the old id at completion would make the chain walkable from either end. Slice 2 or later.

## Ruling 3 — R-8 heads

Granted: four work items — gate PR (done), PR 133, worker-v2 slice 1 (PR 135), worker-v2 slice 2 (migration). Each publishes through its own exact-source receipt and workspace-bound bootstrap policy. A re-qualification of an already-listed PR after main moves is the same item. The three installed bootstrap policies (`ci-woodpecker-gate-bootstrap-20260919-v1`, `ci-pr133-bootstrap-20260919-v1`, `ci-worker-v2-bootstrap-20260919-v1`) plus one for slice 2 are the complete set; all are revoked when the standing controller is live, before their 2026-10-03 expiries.

## Ruling 4 — publication ordering (self-correction)

Rev 8 said "App readback before marking ready." The candidate validator refuses draft PRs (`receipt_candidate.go:26`, `current.Draft` → `ci.github_source_superseded`), so the check cannot be posted on a draft. The executed sequence — publish exact source → confirm ref → mark ready if draft → `ci local publish --pull-request` → independent check readback → PR readback — is the correct one and is the accepted future ordering. It is safe because a ready PR without the App check cannot merge under the ruleset, and review is still required. The executed script did not satisfy the literal rev-8 text; the text was wrong, the script was right, and the record says so.

## Merge sequence

1. Reviewer seat approves and merges PR 133 (`c76c985e`) on the current check.
2. PR 135 integrates the new main through the supported non-rewriting route (merge main into the branch), fresh full isolated gate, receipt, publish, App check, readback; reviewer approves and merges. Same R-8 item.
3. Slice 2 authored against `docs/acceptance/worker-v2-20260919/review.md:29-58` with W-1 as its first commit; fourth R-8 item.
4. Worker transition under the merged, qualified binary; controller documents revalidated and installed; first unattended App check observed; bootstrap policies revoked.

## Executor clock — accepted as resolved for the gate

Sixty-three realtime regressions in the original trace all correlated to `lima-guestagent` SyncTime at a 10.19 s cadence; the operator's change removed only `CAP_SYS_TIME` from the guest agent via a systemd drop-in (`CapabilityBoundingSet=~CAP_SYS_TIME`), leaving `systemd-timesyncd` running; a complete 900-second trace of 560,461 samples showed zero realtime or monotonic regressions; both subsequent full gates passed; readback shows the capability absent from effective, permitted and bounding sets and NTP synchronized (+9 ppm, +32.6 ms offset). The packet is right to say that causation of each earlier failed assertion is inferred, not proven, and that the earlier +500 ppm figure was a correction value. The change is minimal, reversible (remove the drop-in, restart the unit), and verified by a repeatable read-only check. Clock sanity in executor admission stays a SOW-02 item.

## Evidence check

Packet hash matches the stated value. Both receipts, log hashes and byte lengths re-verified by the resumed agent against the runtime store (not the attempt directories' controller logs, which the packet correctly distinguishes). Live readbacks for PRs 133/134/135 and their check runs are consistent with each other and with the merge history. The executed PR 133 script (lines 1–126) pins identity, exact source, base, main at five points, clock evidence, capacity, an exclusive dispatch claim, receipt fields against plan digest, publisher checkout, and independent readbacks; nothing in it merges, activates or revokes.

## Operator script (prepared; not executed)

```bash
#!/bin/bash
# Run only from the authorized rodriveracom reviewer's terminal session.
set -Eeuo pipefail
umask 077
packet=/Users/rodbot/.local/share/zeo-independent/issue-717/elder-ruling-5745752401
gh=/opt/homebrew/bin/gh
repo=rodriveracom/zero-employee
head=c76c985e483d308640ab33f8b1dc93968e2aded0
base=b696be62a61561ee78a5d6e13ffbc6478fc7a31d
work=/Users/rodbot/code/zeroemployeeorg/zero-employee-architect-reliability-20260916
test ! -e "$packet/review-merge-claim"
run=$(mktemp -d "$packet/operator.XXXXXX")
exec > >(tee "$run/transcript.log") 2>&1
trap 'rc=$?; echo "STOPPED exit=$rc; retained $run. Reconcile before any retry." >&2' ERR
echo "Records: $run"
# Use the caller's existing credential custody; no login, switch or token read.
"$gh" api user > "$run/identity.json"
if ! jq -e '.login=="rodriveracom"' "$run/identity.json" >/dev/null; then
  echo 'STOP: this command requires the existing rodriveracom reviewer session; author credentials cannot approve. No authentication change attempted.' >&2
  exit 1
fi
"$gh" api repos/rodriveracom/org-zeroemployeeorg/issues/comments/5745752401 > "$run/ruling.json"
jq -r .body "$packet/ruling.json" > "$run/expected-ruling.md"
jq -r .body "$run/ruling.json" > "$run/current-ruling.md"
cmp "$run/expected-ruling.md" "$run/current-ruling.md"
check_candidate() {
  local phase=$1
  "$gh" api "repos/$repo/pulls/133" > "$run/pr-$phase.json"
  jq -e --arg head "$head" --arg base "$base" '.state=="open" and .draft==false and .head.sha==$head and .base.sha==$base and .base.ref=="main" and .head.repo.full_name=="rodriveracom/zero-employee" and .user.login!="rodriveracom"' "$run/pr-$phase.json" >/dev/null
  "$gh" api "repos/$repo/git/ref/heads/main" > "$run/main-$phase.json"
  jq -e --arg base "$base" '.object.sha==$base' "$run/main-$phase.json" >/dev/null
  "$gh" api "repos/$repo/commits/$head/check-runs" > "$run/checks-$phase.json"
  jq -e --arg head "$head" '[.check_runs[] | select(.name=="ci/zeo/runtime" and .app.id==4796237)] | sort_by(.id) | last | .head_sha==$head and .status=="completed" and .conclusion=="success" and .id==105958998842' "$run/checks-$phase.json" >/dev/null
}
check_candidate before-review
"$gh" api "repos/$repo/rules/branches/main" > "$run/rules.json"
jq -e 'any(.[]; .type=="required_status_checks" and .parameters.strict_required_status_checks_policy==true and any(.parameters.required_status_checks[]; .context=="ci/zeo/runtime" and .integration_id==4796237)) and any(.[]; .type=="pull_request" and .parameters.required_approving_review_count>=1) and all(.[]; .type!="merge_queue")' "$run/rules.json" >/dev/null
jq -n --arg head "$head" '{commit_id:$head,event:"APPROVE",body:"Reviewer-seat approval of exact head c76c985e483d308640ab33f8b1dc93968e2aded0, following elder review https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5745752401. Verified current main b696be62 and App 4796237 ci/zeo/runtime success at this head. Merge PR 133 first; PR 135 requires fresh integration and qualification afterward."}' > "$run/review-request.json"
mkdir "$packet/review-merge-claim"
printf '%s\n' "$run" > "$packet/review-merge-claim/records"
"$gh" api --method POST "repos/$repo/pulls/133/reviews" --input "$run/review-request.json" > "$run/review-response.json"
jq -e --arg head "$head" '.state=="APPROVED" and .commit_id==$head and .user.login=="rodriveracom"' "$run/review-response.json" >/dev/null
check_candidate before-merge
# Normal ruleset enforcement: no admin bypass, auto-merge or branch deletion.
"$gh" pr merge 133 --repo "$repo" --merge --match-head-commit "$head"
"$gh" api "repos/$repo/pulls/133" > "$run/pr-merged.json"
jq -e --arg head "$head" '.merged==true and .head.sha==$head and (.merge_commit_sha|length)==40' "$run/pr-merged.json" >/dev/null
merge=$(jq -r .merge_commit_sha "$run/pr-merged.json")
"$gh" api "repos/$repo/commits/$merge" > "$run/merge-commit.json"
jq -e --arg head "$head" --arg base "$base" '[.parents[].sha]==[$base,$head]' "$run/merge-commit.json" >/dev/null
"$gh" api "repos/$repo/git/ref/heads/main" > "$run/main-after.json"
jq -e --arg merge "$merge" '.object.sha==$merge' "$run/main-after.json" >/dev/null
echo "PR133 MERGED at $merge. PR135 must integrate this main and obtain a fresh exact-head gate."
git -C "$work" rev-parse HEAD
git -C "$work" status --short
echo "Retain $run. No worker transition or controller activation performed."

```

Script SHA-256: `ef4a6f3d4e5508cbe6aadf62e707975988f5efb04778ba00d49b51ca2db177f4`. Shell syntax check passed; effectful commands were not executed.
