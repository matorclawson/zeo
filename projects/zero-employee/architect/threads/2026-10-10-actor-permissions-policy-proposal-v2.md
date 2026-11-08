# Actor permissions policy: proposal v2

**Created:** 2026-10-10 · **Status:** DRAFT, for the operator's ruling · **Supersedes:** `…-proposal-v1.md`, sha256 `648ff58d…c075` · **Author:** the Architect
**Inputs:**
- answers from zeo-ledger, zeo-rt (SOW-153), zeoconnect, zeocore, zeocreator, zeonewsroom, zbs, rasa, profrod, zeoapp and zeomessenger, collected in `2026-10-10-actor-policy-v1-answers.md`;
- not yet answered: ducktyper, pomar and pomar-cc.

## 1. What changed from v1, and why

| # | From | Change |
|---|---|---|
| 1 | zeo-ledger | **Ruling 467 says** every automated write lands in a matorclawson fork, and only the Architect's batches enter the golden repositories. Your direction today ("every seat opens its own PR") and amendment 3 r12 both point to **seats pushing to their fork and opening fork-to-gold PRs themselves**. The policy says so, and amends that one sentence of RULING-467. Today's practice, seats pushing branches straight to gold as matorclawson, is named as a transition until the forks exist, not blessed. |
| 2 | zeo-ledger | **Merging is the operator's** until r12 is signed and the merger is cut over, and the merger's afterwards. |
| 3 | zeo-ledger | **Tags:** R-36l makes the release tag on a fork an automated act. "Only the operator tags" therefore applies to golden repositories only. |
| 4 | zeonewsroom, zbs, zeocreator, zeoapp | **Every stream seat has a records lane:** `records/<seat>` in the org repository, push plus its own PR. That is baseline, not an exception, because each seat now files its own SOWs. |
| 5 | zeocore | **Kept in every seat's generated settings:** the `git stash` block (the stash is shared across worktrees), the trunk guard (no push to main), no remote branch deletion, and no `.env` reads. |
| 6 | zeo-rt | **Codex seats run unrestricted today.** zeo-rt runs with sandbox `danger-full-access` and approval `never`: every command runs, held back only by its instructions. profrod and rasa also run Codex and were not measured. The policy must also be projected into Codex config, and a runtime it can't be projected into fails or holds. It never quietly gets a looser equivalent. |
| 7 | zeo-rt | **Identity fields:** immutable actor ids, kept separate from roles. Each record has explicit repository ids, canonical branch namespaces and exceptions with an expiry. A digest of the policy is carried into every projection. Rendering is separated from applying. Retirement is append-only and never reuses an id. The drift check reads the **effective** policy after overrides, not file bytes. |
| 8 | zeomessenger | **Node-level fencing exists now:** zmsgd's tailnet principal tells seats on different machines apart, but not seats on the same one. **Sequencing:** a gateway that lands before per-seat principals gathers authority in one place rather than fencing it. |
| 9 | profrod, zbs, rasa, zeoapp | **Named delegated exceptions** (§4), each scoped and with its reason. |

## 2. One source, projected everywhere

- **The source:** `actors.yaml`, a reviewed file in the tools repository.
  - Changes come by PR; the Architect reviews and the operator rules.
  - It carries immutable actor ids, roles, repository ids, branch namespaces and named, expiring exceptions.
- **Each enforcement layer is projected from it** and carries the policy digest:
  1. **GitHub rulesets:** require a PR on default branches; no direct push, force-push or deletion; the merger is the only bypass of restrict-updates (r12). This is the real wall today.
  2. **ZEOconnect's role topology** (contract 1.4): the owner imports a reviewed commit in WEB, with a drift check.
  3. **Claude Code settings** per seat.
  4. **Codex config** per seat: the sandbox, approval policy and command rules.
- **Projections are rendered as a dry run first,** and the operator authorises applying them. A drift check compares the effective result with the policy. Owners: zeo-rt and the Architect for the schema and projections, ZEOconnect for its own projection, and zeo-ledger for the ruling.

## 3. Roles and capabilities

| Capability | Stream seat | zeo-ledger | zeo-rt | Architect | Merger | Operator |
|---|---|---|---|---|---|---|
| read the repos it works with, GitHub reads, fetch and test peers' review bundles in its own clones | yes | yes | yes | yes | yes | yes |
| edit and commit in its own worktree | yes | yes | yes | its own repos | no | — |
| push its own branch namespace, **on its fork** (transition: on gold until the forks exist) | yes | yes | yes | its own repos | no | — |
| open and update PRs from its own branches | yes | yes | yes | its own repos | no | — |
| its records lane `records/<seat>`: push plus its own PR | yes | yes, plus the integration lanes | yes | yes | no | — |
| comment on its own PRs and threads | yes | yes | yes | on every seat's | no | — |
| review, and set `architect/approve` | no | no | no | **only it** | no | — |
| merge | no | no | no | no | **only it, after r12 and cutover** | **until then, and as break-glass** |
| tag on a fork, per R-36l | automated | automated | — | — | — | — |
| tag, release or publish on gold; deploy | no, except named delegations (§4) | no | no | no | no | **yes** |
| repository settings, rulesets, secrets | no | no | no | no | no | **only it** |
| read or print credentials (`.env`, `*.pem`, `security`, `gh auth`, `gh secret`) | no, except named transitions (§4) | no | no | no | no | — |
| destructive commands (`rm -rf`, `git clean`, `reset --hard`, force-push, `git stash`, remote branch deletion) | no | no | no | no | no | — |

## 4. Named exceptions, each scoped and expiring

| Actor | Exception | Scope | Why |
|---|---|---|---|
| profrod | the ProfRod release chain: submit the adopted ci-profrod-site job, verify signed evidence, activate the reviewed package through the fixed Hetzner actuator, and purge the zone cache | ProfRod repositories, server and zone; exact reviewed main only | the operator's delegation through Pomar |
| zbs | studio deploy (`scripts/deploy/studio.sh`, restart on port 4397) | under r14 and r17 only | classes; the operator authorised it (ZBS-SOW-121) |
| rasa | budgeted billed OpenAI and Speechmatics calls | the operator's ceiling of USD 25 | benchmarks |
| rasa | a credential **transition**: frozen coordinators read two keys from `.env` in memory, never printed | until ZEOconnect adapters qualify | do not break the admitted studies |
| zeoapp | ENG-UK build venue over SSH through the ordinary wrapper; retire its own build caches | its own artifacts only | delivery and disk |
| zeocreator | branch namespaces `principal/*` and `zeocreator/*` | `principal/*` until the fork move, then `zeocreator/*` only | existing PRs 16 to 19 |
| zbs | colima and launchctl | dropped, because zbs no longer needs them | — |

## 5. Limits, written into the ruling

- **Settings are guard rails, not a boundary.** Every seat is `rodbot` and signs in to GitHub as `matorclawson`; Codex seats are unrestricted. The boundaries are GitHub rulesets now, and per-seat principals later: za-architect, Pomar guests, and ZEOconnect tokens by role (council item 11).
- **The operator is not an actor of these roles.** He talks to the seats through the Architect.

## 6. For the operator to rule

1. **Forks:** seats push to their fork and open fork-to-gold PRs themselves, which amends RULING-467's "only the Architect's batches".
2. **Delegations:** keep profrod's Hetzner release chain and zbs's studio deploy as named exceptions, or make all deploys operator-only.
3. **Codex seats:** project the same policy into Codex config, so no seat runs with `danger-full-access` and approval `never`.

After the ruling: zeo-ledger drafts the ruling text; zeo-rt and the Architect build the schema and the projections, as a dry run first; the operator authorises applying them.
