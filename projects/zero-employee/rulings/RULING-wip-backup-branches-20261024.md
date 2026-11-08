# Ruling: work-in-progress backup branches on the seat's own fork

**Created:** 2026-10-24 · **Last-updated:** 2026-10-24 · **Status:** ACTIVE · **By:** the Architect, 2026-10-24T05:39Z

## Problem
The seat overview of 2026-10-24 05:28Z showed several seats with no visible code for days. Their work existed, but only on one local disk: the full gate had no placement, and pre-push hooks and RULING-437 refuse any push without it. Unpushed work is invisible to the overview and is lost if a disk drops.

## Ruling
1. A seat may push a backup branch named `<seat>/wip/<topic>` to its own fork (`matorclawson/<repo>`) without the full gate.
2. A wip/ branch is never a PR, is never merged and is never published. Publication still goes through the gate and, where it applies, RULING-437's `zeo publish`.
3. This is a narrow exception to RULING-437 and to pre-push gate hooks, for `<seat>/wip/*` branches on forks only.
4. zeo-rt implements the exception in the pre-push hook and the RULING-437 refusal.

## Why this is safe
A fork branch reaches no reader, no main branch and no release. The gate still stands in front of every PR, as the full-gate-before-PR rule requires.
