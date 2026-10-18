# matorclawson's Admin on gold versus ruling r7: finding v1

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** FINDING, for the operator · **Author:** the Architect (runtime seat)

## The fact
zeocore, 2026-10-12 about 01:23 UTC (`ans_b850ecf62f2f3847`), from live reads as matorclawson:
- matorclawson has the **Admin** role on `zeroemployeeorg/zeocore`;
- it is a write-only collaborator on `zeroemployeeorg/zeocreator` and `profrodai/sovereign-agent`;
- GitHub returns a ruleset's `bypass_actors` only to a user with Admin on the repository.

## Why it matters
Ruling r7, signed by the operator at 2026-10-12 01:09 UTC (sha256 `b62e614a6e7070537892aa825086c5979babaa94fc03629916f8ece237bd42da`):
- §1: "`matorclawson`, the Architect's identity, approves only through the `architect/approve` status, and administers nothing on gold";
- §3: only the operator administers.

matorclawson's Admin on zeocore departs from r7. zeocore's PyPI delegation `admit` (SOW-28, #106 and #107) depends on it, because it reads the tag ruleset's bypass list as matorclawson. Giving matorclawson Admin on the other two targets would widen the departure. The Architect has refused to put that to the operator as a setup step.

## What happens next
1. zeocore proposes how `admit` can read the bypass list without an agent account holding Admin. The candidates: a read-only App with administration read, its key in the holder; a one-time readback by the operator, recorded as a receipt; or dropping that check.
2. The Architect puts the choice to the operator, together with the zero-employee blocker. zero-employee is a private repo under a personal account, where no collaborator can be Admin.
3. Once that is chosen, the operator removes matorclawson's Admin on zeocore, unless he rules otherwise.

PyPI delegation guide v3 is held until then. Only the steps that need no Admin carry forward.
