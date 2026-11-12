---
sow_id: ZEOCONNECT-INTEGRATIONS-SOW-1
seat: zeoconnect-integrations
updated: 2026-11-12
record_kind: supplemental-worktree-map
source_authority: existing Architect charter v1 plus operator folder-layout directive12Nov
worktrees:
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect/worktrees/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1
    branch: zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1
    purpose: Current seat mission and cleanup actor worktree; operator/Runtime converts legacy standalone checkout and reseats actor
    status: active
---

# Supplemental worktree map for existing ZEOCONNECT-INTEGRATIONS-SOW-1

Operator-requested metadata only. This is not a new SOW ordinal, source allocation or replacement of the charter. Paths/branch are intended post-move values; nothing moved/renamed yet. Operator/Runtime must idle and reseat the current actor, preserve the verified Connect bundle, and attach the worktree to the existing canonical main store. Open PR325 is separately covered by zeoconnect-seat-SOW-19 and its owner must update that SOW. Current source preimages and scope do not change.

## Original charter text (unchanged)

# zeoconnect-integrations: charter v1

**Created:** 2026-10-16 · **Status:** ACTIVE · **Assigned by:** the Architect, on the operator's "seats: go" (2026-10-16, 23:10 UTC)
**Stream:** `zeoconnect-integrations` · **Active SOW:** `ZEOCONNECT-INTEGRATIONS-SOW-1` · **Work repo:** rodriveracom/zeoconnect
**Workspace:** /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect (origin = matorclawson/zeoconnect, upstream = rodriveracom/zeoconnect, push to upstream DISABLED) · **Mail:** ZMAIL_INSTANCE=zeoconnect-integrations

## Why
The operator: "we need another one that works on finishing the integrations that we have there, which are incomplete". ZEOconnect is the org's one gateway to outside services (HubSpot, Kit, Gmail and the rest); half-finished connectors block the newsletter, the scheduled sends and the data work.

## ZEOCONNECT-INTEGRATIONS-SOW-1: every existing integration finished
Definition of done: each connector already in the code works end to end through the Broker's operations: connect by button (OAuth or the provider's own flow), its operations admitted, idempotent, approval-gated for writes, tested against the provider's documented contract with recorded fixtures, and listed with its exact status.
Order: (1) within your first hours, an INVENTORY to the Architect: one row per connector (provider, auth flow, operations, what works, what's missing, what blocks it, tests), from the source, cited file:line; (2) a design SOW to the council with the order (the newsletter path first: HubSpot, Kit, Gmail label); (3) finish them one at a time, one PR at a time.
MUST NOT: add a new provider without the Architect's yes (finish first); deploy or touch the production host, database or real provider accounts (zeoconnect-ops deploys; tests use fixtures, never real remotes); hold, print or log a token; weaken per-write approval.

## How you work
- Fetch first (`git fetch upstream`), branch from upstream/main. The existing zeoconnect seat is the maintainer (it keeps the HubSpot newsletter and the rasahq organisation move); one open PR per repo, so coordinate your order with it and with zeoconnect-ui.
- PR body line 1 exactly `sow: ZEOCONNECT-INTEGRATIONS-SOW-1`; every commit carries it. The council reviews, the Architect signs, the merging app merges.
- Mail as zeoconnect-integrations (zmsg). Ask the Architect, never the operator.
