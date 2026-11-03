**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** ACTIVE

# Operator decision: the first test job may run before the root keys move

Asked in chat at about 20:07Z: "May the first test job start before the root keys are moved?" with the Architect recommending yes, for this one job only, labelled not protected yet. His answer, about 20:08Z, verbatim:

> ok, yes, let's do as you say

## What it covers

Only the Agenda b739 pilot in CONTRACT-first-phase-shared-records-v1-2026-10-30.md: isolated Linux VM, no credentials, no network in the guest, no model use, hard maximum 3600 s. Its receipt and calendar entry must say it ran before the root keys moved and is not protected yet.

## What it does not cover

Any other job, any job with credentials, or the later approval model (the second question, still open). Worker installation, the council's reads and the fixture proof stay required. Isolation, review and deployment controls are unchanged.
