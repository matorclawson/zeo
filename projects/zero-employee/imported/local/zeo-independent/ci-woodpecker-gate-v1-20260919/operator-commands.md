# Issue717 corrected handoff — publication and activation pending

The old handoff is retained in pre-issue717-handoff and is superseded.
Local branch ci/woodpecker-gate-v1; supported remote route
principal/woodpecker-gate-v1. This is a publication namespace, not a seat claim.
No push, PR creation, ruleset write or live controller activation was executed.
The new exact-source gate must finish PASSED before the publisher is invoked.

## 1. Operator localhost ruleset change BEFORE the gate PR merges

Run localhost-717.sh on the Operator localhost. It fetches the exact committed
helper from matormini, verifies its digest, prepares a fresh minimal payload,
shows the diff and asks before the single administrator PUT. It refuses an SSH
session on matormini, stale rules or a different GitHub identity. Retain its
APPLIED_AND_READ_BACK output. The packet ruleset.json is an illustrative trimmed
payload; the script uses a fresh GET, never this stale historical snapshot.

## 2. Publish the exact validated source through the trusted publisher

```sh
WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-woodpecker-gate-v1
PACKET=/Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919
SHA=5929a466139177408d1718cd0175ff8320290699
REF=refs/heads/principal/woodpecker-gate-v1

test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
test -z "$(git -C "$WORK" status --porcelain)"
test ! -e "$PACKET/issue717-publisher.git"
git init --bare "$PACKET/issue717-publisher.git"
git -C "$PACKET/issue717-publisher.git" fetch --no-tags "$WORK" "$SHA:refs/heads/verified-source"
git -C "$PACKET/issue717-publisher.git" remote add origin https://github.com/rodriveracom/zero-employee.git

env -u GH_TOKEN -u GITHUB_TOKEN -u GH_ENTERPRISE_TOKEN -u GITHUB_ENTERPRISE_TOKEN \
  /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/publisher-binary-b9dc578-v1/zeo publish \
  --runtime-root /Users/rodbot/.local/share/zeo/go-only-migration-20260911 \
  --required-plan ci-woodpecker-gate-v1-53ddff2e \
  --required-plan-digest 4ce8dd91084f273e42e4321072ab0513ed3251e2a0a921ce09ca237c83a54b50 \
  --id 6fa4e88617e473b457bdd1031b5050ea7dc6e37ab3f4c270f35009de99dc5eca \
  --sha "$SHA" --ref "$REF" \
  --repository-path "$WORK" --publisher-checkout-path "$PACKET/issue717-publisher.git" \
  --remote origin --allowed-repository rodriveracom/zero-employee \
  --allowed-push-url https://github.com/rodriveracom/zero-employee.git \
  --home /Users/rodbot --gh-config-dir /Users/rodbot/.config/gh-matorclawson \
  --ssh-auth-sock '' --credential-helper '!/opt/homebrew/bin/gh auth git-credential'
```

Verify the publisher returned PUBLISHED for the exact SHA/ref before proceeding.
If the separate checkout already exists, reconcile it rather than rerunning its setup.

## 3. Open the review PR using scoped matorclawson

```sh
env -u GH_TOKEN -u GITHUB_TOKEN -u GH_ENTERPRISE_TOKEN -u GITHUB_ENTERPRISE_TOKEN \
  GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1 \
  gh pr create --repo rodriveracom/zero-employee --base main \
  --head principal/woodpecker-gate-v1 \
  --title 'Retire automatic Actions and retain the App owned Woodpecker gate' \
  --body-file /Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919/draft-pr.md
```

## 4. Obtain the App gate, then normal review and merge

The gate PR needs App4796237 ci/zeo/runtime on its exact head. The signed local
receipt alone does not mean a GitHub check has been posted. Use an admitted
existing runtime publisher/controller; do not borrow another repository's policy.
Current inspection found DuckTyper ci server serve PID18728, but no running
zero-employee server. Org service has no PID. Live runtime admission remains a
concrete prerequisite. Existing code supports it; no new watcher is required.

## 5. Author refreshes PR133 and operator reconciles Woodpecker publication

PR133's author updates its source to merged main and publishes through its own
supported route. The resulting synchronize event triggers the pipeline with the
updated configuration. An old pipeline-28 retry does not pick up this change.
The author/operator must also mark PR133 ready: the current App publisher refuses
drafts. This packet does not authorize edits to PR133 by the CI-gate executor.

Use the existing admitted mac-mini lifecycle service after successful Woodpecker
execution. The source supports `zeo ci server tick --runtime-root ROOT --policy ID`,
but this inspection did not establish the active runtime ROOT/policy/binary; those
values are UNKNOWN and must not be guessed or borrowed from an unrelated service.
Its pinned config contract may need existing authorized admission of the changed
pipeline. Do not add App credentials to the worker or manufacture a receipt.

```sh
gh pr checks 133 --repo rodriveracom/zero-employee --watch
PR133_SHA=$(gh pr view 133 --repo rodriveracom/zero-employee --json headRefOid --jq .headRefOid)
gh api "repos/rodriveracom/zero-employee/commits/$PR133_SHA/check-runs" \
  --jq '.check_runs[] | select(.name == "ci/zeo/runtime") | [.head_sha,.name,.app.id,.conclusion]'
```

Required result: the current PR head, ci/zeo/runtime, App4796237, success.
Watching checks does not itself retrigger or publish them.
