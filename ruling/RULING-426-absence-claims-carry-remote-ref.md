---
ruling: 426
title: "Absence claims carry remote-ref freshness evidence"
authority: sparring
scope: org
status: ACTIVE
landing_commit: self
binds: [all-streams]
binds-class: role
genre: ruling
created: 2026-09-03
updated: 2026-09-03
requested_by: "operator directive 2026-09-03 (direct org-scope promotion instruction, no SOW)"
conformance: "a filing that reports an artifact absent names the searched trunk by remote ref and states either its merge-base or behind-count against that ref; a behind-count is accompanying evidence, never an automatic disqualifier"
---

# RULING-426 — Absence claims carry remote-ref freshness evidence

## Origin and promotion boundary

This ruling promotes only Holding 3 of sovereign-agent RULING-419 to org
scope. It does not change that ruling's project scope, technical disposition,
or other holdings, and it does not retro-edit its `scope:` field.

RULING-419 paid the first failure. A stream searched a checkout 51 commits
behind `origin/main`, reported RULING-418 absent, and escalated a ghost that was
already on trunk inside the unseen gap. Its Holding 3 required an absence
claim to state either the merge-base or behind-count of the searched tree
against a trunk named by remote ref.

The original ruling deliberately stayed project-scoped until a second door
opened. That door is now open. The outgoing zero-employee Sparring's filed
SeatHandover at org issue #388 records a host census in which 28 of 31
worktrees were at least 51 commits behind remote trunk, with median 128 and
maximum 470. The operator handoff records that the affected set spans
principal, master, stream, and sparring worktrees. This is no longer one
project's anomaly; stale search ground is the fleet's standing condition.

## Holding 1 — qualify every absence claim

Before reporting any artifact as absent, the filing seat MUST state:

1. the trunk searched, named by remote ref such as `origin/main`, never by the
   bare word `main`; and
2. either the searched tree's merge-base with that remote ref or its
   behind-count against that remote ref.

An absence claim without both the remote-ref identity and one freshness
measurement is an unqualified negative, not a finding.

The two allowed measurements remain alternatives. This ruling does not make a
behind-count mandatory when a merge-base is supplied, or vice versa.

## Holding 2 — the number accompanies the claim; it never decides it

A behind-count is evidence accompanying an absence claim. It is NEVER an
automatic disqualifier. A tree one commit behind may miss the artifact under
question; a tree hundreds behind may still support a bounded historical claim
when the artifact predates the merge-base or the remote tree is queried
directly. The number exposes the searched ground so a reader can decide whether
to fetch, inspect the gap, or accept the bounded claim. It does not replace
that judgment.

This distinction is load-bearing. The rule exists to publish uncertainty, not
to turn one integer into a new ornamental gate.

## Holding 3 — a read names its moment

A moving ref makes every read evidence about a moment, not automatically about
the next act. The filing therefore binds its absence claim to the remote ref
and freshness measurement observed for that claim. A later trunk move does not
make the earlier filing dishonest, but it does prevent a successor from
silently treating that observation as current.

If the claim is re-used for a later consequential act, freshness is re-derived
then. Memory, a board row, a prior review field, and a local branch name are
navigation, never substitutes for the new measurement.

## What this ruling does not decide

This ruling does not require automatic rejection at any nonzero behind-count.
It does not authorize cleanup of stale worktrees, weaken any review gate, or
declare an artifact absent merely because a grep returned no lines. It does not
replace positive controls required by narrower instrument doctrine. It binds
the publication shape of absence claims across the org and nothing broader.

## Conformance

On its next filing that reports an artifact absent, a bound seat names the
searched trunk by remote ref and states either the merge-base or behind-count
against that ref. When it reports a behind-count, it treats that count as
accompanying evidence and not as an automatic pass/fail threshold.

## Attestation scope

Sparring `zes6` attests consistency with org doctrine, RULING-419 read to EOF,
and the filed SeatHandover census at issue #388. This ruling does not attest
that any stream's implementation bytes are what its summary claims. Half-doors
honestly labeled.
