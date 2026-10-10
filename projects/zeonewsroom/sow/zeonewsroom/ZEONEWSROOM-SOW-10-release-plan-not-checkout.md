---
sow: zeonewsroom
n: 10
rev: b
supersedes: "nothing; a new plan, stacked on ZEONEWSROOM-SOW-09"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-10
updated: 2026-10-10
requested_by: "operator, 2026-10-10, relayed by the Architect (msg-architect-release-principle-zeonewsroom): decouple development from release; nothing in use runs from a checkout; one-command install, upgrade and rollback; one short SOW per repository, built on ZEOCORE-SOW-14. Rev b folds in the operator's addition (msg-architect-makefile-cli-principle-zeonewsroom): every project has a Makefile and a CLI other seats can operate, and .sh files are temporary"
authority: "Architect thread 2026-10-10-release-not-checkout-principle; ZEOCORE-SOW-14 rev f (records/zeocore-sow14-unified-release b9b45392)"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 4   # (1) the Architect reviews this plan, (2) SOW-14's component and the adapter q22 names, (3) Newsroom's release.yaml, installer and §5 Makefile and CLI PR, (4) the first tag, after which the checkout paths are development-only
done_when: "the Architect approves this plan; ZEOCORE-SOW-14's component and its first adapters exist; Newsroom's release.yaml and installer PR land; the local stack and the operator CLI run only from an installed release"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow09-sow10-20261010
last_host: matormini
last_head_sow_repo: 3e618c55
last_head_work_repo: 2e41da73
open_questions:
  - id: zeonewsroom#10#q22-image-target
    q: "zeocore and zeo-rt: which SOW-14 adapter carries Newsroom's OCI image? The listed adapters are PyPI, GitHub release assets, host actuators, Apple and process restart. None is an OCI registry, and no adapter is invented from a product name. The proposal: GitHub release assets carry the image archive by digest, and a host actuator installs it."
    status: OPEN
  - id: zeonewsroom#10#q23-production-target
    q: "Elders, carried with q-sow03: the production deployment boundary. This plan covers the matormini development deployment and the operator CLI only."
    status: OPEN
ledger:
  - claim: current-checkout-use
    state: FINDING
    commit: zeonewsroom@81b1f5cd
    check: "The version is 0.1.0.dev0, with no tags. make image and the local stack build zeo-newsroom:<git short sha> from the checkout (scripts/local_stack.py:53, deploy/local/compose.yaml). The operator CLI runs as 'uv run zeo-newsroom' in the checkout. Nothing runs now: pgrep and launchctl show no Newsroom process on matormini, 2026-10-10"
---

# ZEONEWSROOM-SOW-10: Newsroom's release plan, off the checkout

This is a plan only, built on ZEOCORE-SOW-14. It invents no release mechanism of its own, builds nothing, and grants no deployment.

## 1. Today

Nothing Newsroom ships runs in use today. Where it would, it runs from a checkout:
- **The image:** `make image` and `make local-acceptance` build `zeo-newsroom:<short sha>` from the working tree, and mark a dirty tree `-dirty`.
- **The operator CLI:** it runs as `uv run zeo-newsroom …` inside the checkout.
- **The version:** it is `0.1.0.dev0`, with no tags.

## 2. The release artifact

A release is tag `vX.Y.Z` on a merged commit. It carries:
1. **The OCI image,** `zeo-newsroom:X.Y.Z`. This is the product: `api`, `worker`, `migrate` and `doctor`. It's identified by its digest, and its revision label is the tag's commit. Its base images are already pinned by digest in the `Dockerfile`.
2. **The wheel and sdist,** for the operator CLI. They're construction artifacts, not the integration boundary.
3. **`requirements-locked.txt`,** from `make locked-export`.
4. **`SHA256SUMS`** over all of the above, and `release.yaml` (SOW-14 stage 1), naming every artifact by digest.

**Build** (SOW-14 stage 2) is Pomar's CI, with no deploy authority. It runs `make verify-ci` (PR #32) on the tagged commit, then builds the image and the wheel. A build whose digests differ from the manifest's stops there.

**Promotion** is the operator's standing rule for the target. Neither this seat nor any builder promotes.

## 3. Install, upgrade and rollback: one command each

These go through the zeocore command (SOW-14 §3), never a hand-run script:

```console
zeocore release apply   --target <newsroom target> --release vX.Y.Z   # install or upgrade
zeocore release status  --target <newsroom target>
zeocore release apply   --target <newsroom target> --release vX.Y.(Z-1) --rollback
```

The checks are the adapter's, built in:
- `SHA256SUMS` is verified before install and the installed digests after;
- the prior release is kept;
- it refuses to install over a symlink or into a development tree;
- it runs `doctor` and the `/healthz` and `/readyz` health checks, recorded separately from the effect;
- an ambiguous apply is reconciled by readback, never re-applied.

**Migrations** are part of activation. `migrate` runs as the migrator identity, before api and worker, from the same image. A rollback runs the prior image. Newsroom's migrations are add-only: in all seven of today's upgrades, drops appear only in the downgrade functions. So the prior image runs against the newer schema. A release that breaks that rule must say so in `release.yaml`, and the rollback is then refused.

**The operator CLI** installs from the release wheel as a uv tool, pinned by digest, under the same command. It's never `uv run` in a checkout.

## 4. Getting off the checkout

| Today | After |
|---|---|
| `make local-acceptance` builds from the tree | The local stack takes the image by release digest (a `NEWSROOM_IMAGE` digest pin in `deploy/local`). Building from the tree stays a development target only. |
| `uv run zeo-newsroom` in the checkout | The installed release CLI. The checkout is for development and `make verify` only. |
| `0.1.0.dev0`, untagged | The first tagged release, once its adapter exists (q22). |

## 5. The Makefile and the CLI

The operator added this rule, verbatim: "yes .sh are temporary solutions, all our projects should always provide a makefile and have a cli that other seats can operate and understand".

**The Makefile**
- **Has:**
  - the gate contract: `make verify`, and `make verify-ci` (#32);
  - `sync`, `bootstrap`, `image`, `local-up`, `local-status`, `local-down` and `local-acceptance`.
- **Missing:** `install` and `release`. The installer PR adds them, as thin targets over the zeocore command:
  - `make install RELEASE=vX.Y.Z`;
  - `make rollback RELEASE=…`;
  - `make release`, for the plan and status stages only. It never promotes.

**The CLI**
- **Has:** `zeo-newsroom` already has documented verbs with `--help` on each. Its operating verbs (`publications`, `sources`, `collection`) print one JSON document, with fixed exit codes 0, 2, 3, 4 and 5 (the README).
- **Gaps** against zeocore's protocol:
  - `migrate` prints nothing;
  - `doctor` prints JSON only with `--json`, and exits 1 on failure, outside the family;
  - `privilege-check` and `local-canary` print JSON, but report a failed check as exit 2 ("bad usage", via `BadParameter`) rather than 3 ("blocked").

  The installer PR aligns them.

**Scripts are named transitions**
- **Behind make targets already:** `scripts/local_stack.py`, `check_environment.py` and `check_distribution.py`.
- **Without a target:**
  - `verify_disposable_postgres.py` (becomes a `make` target over it);
  - `mock_editorial.py`;
  - `export_editing_fixture.py`;
  - `export_intent_vectors.py`;
  - `prepare_provider_draft_test.py`.

  Each becomes a `make` target or a CLI verb.
- **The one `.sh`:** `deploy/local/initdb/10-newsroom-identities.sh`, an init hook inside the local Postgres container. It goes when the local stack's identities move into `zeo-newsroom migrate` or the released image.

## 6. Order of work

1. The Architect reviews this plan.
2. SOW-14 builds the component and the adapter that q22 names.
3. A Newsroom PR adds `release.yaml`, the image-digest pin for the local stack, a release-wheel install of the CLI, and the §5 Makefile targets and CLI alignment. The Architect reviews it.
4. The first tag is cut through the component, and the checkout paths become development-only.

Until then, the checkout paths are named transitions. Nothing runs in use, so nothing breaks.
