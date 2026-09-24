#!/bin/bash
set -Eeuo pipefail
umask 077
stage=identity
trap 'rc=$?; echo "STOPPED at $stage exit=$rc" >&2' ERR
unset GH_TOKEN GITHUB_TOKEN GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
GH=/opt/homebrew/bin/gh
WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-woodpecker-gate-v1
PACKET=/Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919
RUN=$(mktemp -d "$PACKET/merged-main.XXXXXX")
echo "[1/4] Checking scoped identity. Records: $RUN"
test "$("$GH" api user --jq .login)" = matorclawson
stage=merge-readback
echo '[2/4] Recording PR134 merge and current main...'
"$GH" pr view 134 --repo rodriveracom/zero-employee --json state,mergeCommit,mergedAt,url > "$RUN/pr134.json"
jq -e '.state=="MERGED" and (.mergeCommit.oid|length)==40' "$RUN/pr134.json"
"$GH" api repos/rodriveracom/zero-employee/git/ref/heads/main > "$RUN/main.json"
"$GH" api 'repos/rodriveracom/org-zeroemployeeorg/issues/717/comments?per_page=100' > "$RUN/issue717-comments.json"
stage=fetch
echo '[3/4] Fetching main without checkout, reset or push...'
git -C "$WORK" -c credential.helper= -c 'credential.helper=!/opt/homebrew/bin/gh auth git-credential' fetch --no-tags origin refs/heads/main:refs/remotes/origin/main
MAIN=$(jq -r .object.sha "$RUN/main.json")
MERGE=$(jq -r .mergeCommit.oid "$RUN/pr134.json")
test "$(git -C "$WORK" rev-parse refs/remotes/origin/main)" = "$MAIN"
git -C "$WORK" merge-base --is-ancestor "$MERGE" "$MAIN"
echo "Verified main: $MAIN; PR134 merge: $MERGE"
stage=report
echo '[4/4] Reporting merge and worker review finding to issue717...'
cat > "$RUN/report.md" <<EOF
Operator reports PR134 merged and publication branch deleted. Scoped readback confirms MERGED, merge commit $MERGE, current main $MAIN. Main fetched into the shared object database without checking out or altering an active worktree. Evidence: $RUN.

R-7 review continues. The first finding is concrete: at df83defb, internal/localci/worker_transition.go calls Fence before ownership certainty; worker_admission_host.go:319-345 shows Fence PATCHes no_schedule and can stop the systemd agent. Foreign/uncertain ownership tests must assert no such mutation. The second finding remains open: policy/owner replacement does not implement guest environment/label migration. No live worker transition procedure issued, no worker or controller activated. Bootstrap publisher retirement obligation remains when controller becomes live.

Codex session GitHub calls still return401 after the Operator authentication refresh; this Operator script supplies read-only merge evidence and relays the review finding without copying credentials.
EOF
"$GH" issue comment 717 --repo rodriveracom/org-zeroemployeeorg --body-file "$RUN/report.md"
echo "COMPLETE. Retain $RUN. No push, merge or worker mutation."
