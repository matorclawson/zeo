# Operator commands only

The local branch remains ci/woodpecker-gate-v1. A remote ci/ prefix is refused by
internal/publish/publish.go:92,239. The following proposes the existing supported
remote route principal/woodpecker-gate-v1. That is a publication namespace, not an
authorship or organizational-seat claim. Operator selection of that remote route
is required before executing this sequence. Do not bypass the tracked pre-push hook.
The publisher refuses unless the exact full-gate receipt is PASSED with exit 0.

## 1. Publish the exact validated source through the trusted publisher

```sh
WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-woodpecker-gate-v1
PACKET=/Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919
SHA=47ea82f84ceaf921e9756b91f290c00b57cf02b0
REF=refs/heads/principal/woodpecker-gate-v1

test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
test -z "$(git -C "$WORK" status --porcelain)"
test ! -e "$PACKET/operator-publisher.git"
git init --bare "$PACKET/operator-publisher.git"
git -C "$PACKET/operator-publisher.git" fetch --no-tags "$WORK" "$SHA:refs/heads/verified-source"
git -C "$PACKET/operator-publisher.git" remote add origin https://github.com/rodriveracom/zero-employee.git

env -u GH_TOKEN -u GITHUB_TOKEN -u GH_ENTERPRISE_TOKEN -u GITHUB_ENTERPRISE_TOKEN \
  /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/publisher-binary-b9dc578-v1/zeo publish \
  --runtime-root /Users/rodbot/.local/share/zeo/go-only-migration-20260911 \
  --required-plan ci-woodpecker-gate-v1-53ddff2e \
  --required-plan-digest 4ce8dd91084f273e42e4321072ab0513ed3251e2a0a921ce09ca237c83a54b50 \
  --id 5a6985f8eecf0e68016f5c63cbb184cd71f675f196f21aa126d65d53272a5682 \
  --sha "$SHA" --ref "$REF" \
  --repository-path "$WORK" --publisher-checkout-path "$PACKET/operator-publisher.git" \
  --remote origin --allowed-repository rodriveracom/zero-employee \
  --allowed-push-url https://github.com/rodriveracom/zero-employee.git \
  --home /Users/rodbot --gh-config-dir /Users/rodbot/.config/gh-matorclawson \
  --ssh-auth-sock '' --credential-helper '!/opt/homebrew/bin/gh auth git-credential'
```

Verify the publisher returned PUBLISHED for the exact SHA/ref before proceeding.
If the separate checkout already exists, reconcile it rather than rerunning its setup.

## 2. Open the review PR using scoped matorclawson

```sh
env -u GH_TOKEN -u GITHUB_TOKEN -u GH_ENTERPRISE_TOKEN -u GITHUB_ENTERPRISE_TOKEN \
  GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1 \
  gh pr create --repo rodriveracom/zero-employee --base main \
  --head principal/woodpecker-gate-v1 \
  --title 'Retire automatic Actions and retain the App owned Woodpecker gate' \
  --body-file /Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919/draft-pr.md
```

## 3. After reviewed merge, administrator updates the existing ruleset

Use the administrator's existing authenticated gh session, not the scoped author
identity. Compare a fresh GET to the preserved ruleset input before applying; stop
if another administrator changed it. This is a governance write, not a source edit.

```sh
cd /Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919
gh api repos/rodriveracom/zero-employee/rulesets/21196807
gh api -X PUT repos/rodriveracom/zero-employee/rulesets/21196807 --input ruleset.json
gh api repos/rodriveracom/zero-employee/rules/branches/main
```

## 4. Author refreshes PR133 and operator reconciles Woodpecker publication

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
