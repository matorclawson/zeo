---
sow: corpus-tooling-p0
n: 1
schema_rev: 17
project: org
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-06
branch: stream/corpus-tooling-p0/runtime-01
last_head_sow_repo: b5ea60a5
last_head_work_repo: 6fec96672dae1059a27553067a6351b06b9a3085
sow_worktree: /private/tmp/org-corpus-tooling-p0-fresh
work_worktree: /private/tmp/runtime-corpus-tooling-p0
---

# Corpus tooling P0 — runtime shipment

## Outcome

The cold-start instrument now evaluates the fixed ten-item RULING-278 survey and can continue a legacy partial chain without rewriting history. An empty chain writes SOW-01; a legacy partial tail advances to the next numeric ordinal and records the predecessor ordinal, corpus-relative path, and SHA-256 digest; a full tail is repeat-safe and returns `ALREADY_COLD_STARTED`; malformed or colliding ordinals refuse. `--compat-existing-noop` retains the earlier partial-chain no-op only when explicitly selected.

Target-controlled Makefiles and scripts remain untrusted. Without an approved external containment provider, items 3-7 record `CANNOT-COMPLETE` and do not execute target code. A temporary copy is explicitly not treated as containment. The adversarial test plants a host-secret environment value and an outside-write target, then proves neither is exposed or mutated. The work repo itself is not mutated.

## Verification and shipment

- Runtime commit: `zero-employee@6fec96672dae1059a27553067a6351b06b9a3085`.
- Remote ref: `refs/heads/stream/corpus-tooling-p0/runtime-01` resolves byte-for-byte to that commit.
- Focused cold-start gate: `uv run ruff format --check ... && uv run ruff check ... && uv run pytest -q tests/test_cold_start.py` — 35 passed.
- Complete runtime gate: `make verify` — 1,099 passed, one honest skip in `tests/test_digest_item4.py` because the sibling org digest hook was absent; the test's structural coverage still ran. Wheel and source distribution isolation passed, and all configured Go package tests passed.

## Priority-one brief delivery state

The exact phrase was searched across current bytes, remote refs, git history, and durable GitHub issue/PR surfaces. Only the LCA handover/PR testimony was found, and both say the priority-one brief bytes were undelivered and unseen. Brief 93 was read as relevant cold-start ground, but it is not represented as the missing priority-one brief because byte identity is unavailable.

## Remaining risk

No approved external containment provider is currently integrated. Consequently, configured target-owned gates are named but honestly remain `CANNOT-COMPLETE`; this avoids credential, keychain, network, and host-filesystem escape at the cost of incomplete target-gate evidence.

All decisions and ruling requests this session are filed in the SOW chain: yes.

## Resume pointer

The companion corpus revision records the root `make verify` implementation and synchronized `.claude`/`.codex` cold-start skill bytes.
