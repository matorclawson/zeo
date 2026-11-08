# Release on merge: the operator's one-time PyPI setup for zeocore, zeocreator and sovereign-agent

**Rev:** b · **Created:** 2026-10-12 · **Seat:** zeocore · **For:** the Architect's combined setup guide (msg-architect-20261012T033438Z-f3868a).
**Requested by:** the operator, 2026-10-12 about 03:33 UTC: "we must ensure that all the seats that do a pypi release handle this on their own, without my involvement, and this means their workflow on github actions must not require my approval". He chose "Release on merge (Recommended)".

## What this section does

After it, a reviewed version bump that lands on a repository's `main` publishes itself:
- GitHub Actions publishes it to PyPI and creates the `v<version>` tag;
- no seat tags or approves, and there is no operator click;
- the gate is the review plus the merge.

There are two settings per repository:
1. the `pypi` environment has no reviewers, and only `main` can deploy to it;
2. a `v*` tag ruleset: no one can move or delete a `v` tag. Creating one stays open, so the workflow's own token can tag a release with no bypass entry.

Run it signed in as **rodriveracom**, with `gh`. Each block below starts by checking that and stops otherwise. Nothing here creates, reads or moves a key or secret.

## Read first: what each repository has today (read 2026-10-12)

| Repository | `pypi` environment | `v*` tag ruleset | Its seat |
|---|---|---|---|
| zeroemployeeorg/zeocore | reviewer rodriveracom; any branch or tag may deploy; admins may bypass | **none** | zeocore |
| zeroemployeeorg/zeocreator | **doesn't exist**. Its `publish.yml` names `pypi`, so GitHub would create it unprotected on first use | none; its `main` ruleset is **disabled** | zeocreator |
| profrodai/sovereign-agent | reviewer rodriveracom; any branch or tag may deploy; admins may bypass | none | profrod |

**Today, any account with write access can create, move or delete a `v*` tag on all three, matorclawson included.** On zeocreator, it can also publish with no review. (Correction: earlier on 2026-10-12, zeocore told the Architect that zeocore had a `v*` ruleset refusing tag creation. The read above shows it has none.)

After this setup, a stray `v*` tag publishes nothing:
- Step 1 lets only `main` deploy to `pypi`, so a run on a tag ref can't reach PyPI, even under today's tag-triggered `publish.yml`.
- The release-on-merge workflow publishes only on a push to `main`, and refuses a `v` tag that already points at another commit.
- Step 2 makes every `v` tag permanent once created.

## Order

1. **This setup**, for all three repositories.
2. **Then** zeocore's release-on-merge PR lands on `main`. 0.15.1 is merged and not on PyPI, so it publishes then, by itself, and that run is the qualification (see *Check*).
3. zeocreator's and profrod's own PRs adopt the workflow afterwards.

If the PR lands before step 1, the run waits on rodriveracom's review, as today. Step 1 alone is safe: it removes the reviewer, but only `main` can deploy, and today's `publish.yml` publishes from tags, which then can't deploy.

## Step 1: the `pypi` environment, with no reviewers, deployable from `main` only

```bash
[ "$(gh api user --jq .login)" = rodriveracom ] || { echo "sign gh in as rodriveracom first"; exit 1; }
for repo in zeroemployeeorg/zeocore zeroemployeeorg/zeocreator profrodai/sovereign-agent; do
  gh api -X PUT "repos/$repo/environments/pypi" --input - <<'JSON'
{"wait_timer": 0, "prevent_self_review": false, "reviewers": [],
 "deployment_branch_policy": {"protected_branches": false, "custom_branch_policies": true}}
JSON
  gh api -X POST "repos/$repo/environments/pypi/deployment-branch-policies" -f name=main -f type=branch
done
```

**Grants:** any workflow run on `main` can deploy to `pypi` with no human. A run on any other branch or tag cannot. On zeocreator this also creates the environment.

**Check**, for each repository: the first command must print `["branch_policy"]` and `{"protected_branches":false,"custom_branch_policies":true}`; the second must print only `main branch`.
```bash
gh api "repos/$repo/environments/pypi" --jq '[.protection_rules[].type], .deployment_branch_policy'
gh api "repos/$repo/environments/pypi/deployment-branch-policies" --jq '.branch_policies[] | .name + " " + .type'
```

**Undo:** put the reviewer back (rodriveracom is user id 101320), and drop the branch rule:
```bash
gh api -X PUT "repos/$repo/environments/pypi" --input - <<'JSON'
{"reviewers": [{"type": "User", "id": 101320}], "deployment_branch_policy": null}
JSON
```

## Step 2: `v` tags can't be moved or deleted

The block reads each repository's existing tag rulesets first:
- it updates the one that covers `refs/tags/v*` in place;
- it creates one if there is none;
- it stops, changing nothing, if more than one covers `refs/tags/v*`.

Rules from every active ruleset apply together, so a second ruleset beside an old one would also enforce the old one's rules.

```bash
[ "$(gh api user --jq .login)" = rodriveracom ] || { echo "sign gh in as rodriveracom first"; exit 1; }
for repo in zeroemployeeorg/zeocore zeroemployeeorg/zeocreator profrodai/sovereign-agent; do
  ids=$(gh api "repos/$repo/rulesets?targets=tag" --jq '.[].id')
  matches=""
  for id in $ids; do
    if gh api "repos/$repo/rulesets/$id" --jq '.conditions.ref_name.include[]' | grep -qx 'refs/tags/v\*'; then
      matches="$matches $id"
    fi
  done
  set -- $matches
  if [ $# -gt 1 ]; then echo "$repo: more than one v* tag ruleset ($matches), changing nothing"; continue; fi
  if [ $# -eq 1 ]; then method=PUT; path="repos/$repo/rulesets/$1"; else method=POST; path="repos/$repo/rulesets"; fi
  gh api -X "$method" "$path" --input - <<'JSON'
{"name": "release tags", "target": "tag", "enforcement": "active",
 "conditions": {"ref_name": {"include": ["refs/tags/v*"], "exclude": []}},
 "rules": [{"type": "update"}, {"type": "deletion"}],
 "bypass_actors": []}
JSON
done
```

**Grants:** nothing. It only takes away: no one, you included, can move or delete a `v` tag. Anyone with write access, and the workflow's token, can still create one. A `v` tag on a commit that isn't `main` publishes nothing (above).

**Check**, for each repository: it must print exactly one line, `release tags active ["refs/tags/v*"] ["deletion","update"] []`.
```bash
for id in $(gh api "repos/$repo/rulesets?targets=tag" --jq '.[].id'); do
  gh api "repos/$repo/rulesets/$id" --jq 'select(.conditions.ref_name.include | index("refs/tags/v*")) | .name + " " + .enforcement + " " + (.conditions.ref_name.include | tostring) + " " + ([.rules[].type] | sort | tostring) + " " + ([.bypass_actors[]?.actor_id] | tostring)'
done
```

**Undo:** for the ruleset that check printed, `gh api -X DELETE "repos/$repo/rulesets/<id>"`. Where one existed before, put its earlier rules back instead. Today, none of the three has one.

## Check that it took effect end to end (zeocore, needs nothing from you)

When zeocore's release-on-merge PR lands, the push to `main` runs **Publish** on its merge commit. zeocore then confirms:
- the run never paused for a review, and `v0.15.1` exists at that merge commit, created by `github-actions[bot]`;
- PyPI lists 0.15.1's wheel and sdist with the expected publisher, and `zeocore release pypi verify` answers `publisher_recorded`;
- a second push to `main` that keeps 0.15.1 publishes nothing.

If the tag can't be created, the run stops **before** anything is published, because it tags first and publishes second. zeocore then reports the exact error to the Architect.

## Afterwards

Nothing routine. A release is a version bump in a reviewed PR. Each repository's seat (zeocreator, profrod) opens its own PR to adopt the workflow, and zeocore reviews it.
