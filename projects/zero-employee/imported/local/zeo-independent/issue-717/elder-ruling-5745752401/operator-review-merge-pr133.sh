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
