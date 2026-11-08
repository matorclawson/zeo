# zeomessenger record codec and history page: compatibility policy (major 1)

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** see ../README.md, Status (proposed on a branch, published once merged into main)

This package is version 1.0.0, the first of major 1. Major 1 is the behaviour of `rodriveracom/zeomessenger@34d8b2a87285c6c36394f68baccf3582a4c5fe9f:messagelog`, as stated in behaviour.md and exercised by fixtures/ (fixtures/README.md defines them). The wire schema `zeo.operator-message-history/v1` belongs to major 1. The contract version and Messenger's release version are separate numbers.

## Breaking: needs major 2, a transition period, and evidence that consumers moved

**The codec:**
- Accepting anything MLR-1 to MLR-5, or MLV-2 and MLV-3, refuses: for example duplicate keys, trailing data, deeper nesting, or a non-object record root.
- Refusing anything accepted today, including lowering the depth limit.
- Changing number handling (MLR-6 and MLV-6), for example normalising `3.0` to `3`.

**The history page:**
- A different ordering, cursor meaning or scope rule (MLH-3 to MLH-6).
- A lower page limit, byte budget or scan limit, or a different way of counting bytes (MLH-7 and MLH-8).
- Returning partial pages instead of refusing (MLH-9 to MLH-11).
- Removing or renaming any member of the page, or changing the `schema` string.
- Changing any fixed error string in behaviour.md.
- Accepting or refusing any `created_at` differently from behaviour.md §3.1, including by building Messenger with a Go toolchain whose `time.Parse` behaves differently.
- Adding a member to the page envelope or to a row: history-page.schema.json has `additionalProperties: false`, so a consumer that validates the page against it refuses the new page.
- Adding a required input.

## Not breaking: allowed within major 1, with a fixture added

- A higher scan limit (MLH-8).
- Fixing MLR-8 to refuse lone surrogates, **only if** no consumer depends on acceptance. Each consumer confirms that first.
- New optional inputs whose absence keeps today's behaviour.
- A change to the behaviour an `observed-` fixture records (fixtures/README.md), with that fixture updated in the same change.

## Not covered by the promise

- Wording from Go's `encoding/json`.
- A `sha256` that is not a string, as behaviour.md §3.2 and §4 describe.

## Pinning

A consumer records the package version and the sha256 of each file it was built against, in its lockfile. It never follows "latest". The package's own spec dialect is pinned: JSON Schema 2020-12.
