**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** ACTIVE

# Operator direction: one list of open SOWs per seat, in zeocontrolling

Given by the operator in chat to the Architect, 30 Oct 2026 about 20:55Z, verbatim:

> where do we have the list of SOWs that are open for a seat to take care of? this is something that we had built in sow-lint and that we must have in zeocontrolling and listed. For example, I've already requested many things from zeoconnect and zeocore. i already forgot some of them, and in general, i don't know which ones are in development, which ones are up and coming, which ones are finished

## What exists today, read 20:56Z

- `zeo --board` writes STATE.md. On gold it says "Generated 2026-10-12". It has 473 rows, is 18 days old, and warns it is navigation, not evidence.
- zeoconnect shows 2 rows there, though the seat is at SOW-19 on a records branch. zeocore's newest rows are from September. So it does not answer his question.
- COMMITMENTS-CALENDAR.json holds 72 promises with owners and dates, last written 16:04Z. It covers promises, not all SOWs.

## Order

zeocontrolling owns the list. Reuse `zeo --board` and sow-lint; no second parser of SOWs and no new store.

For each seat, in plain words: **In development**, **Up next**, **Waiting** (on whom), **Finished**, each with the SOW, its one-line outcome, last updated, and a link. Include every operator direction and requirement in threads/ with the SOW carrying it, or "no owner" in plain sight. A list stale by more than a day says so at the top.
