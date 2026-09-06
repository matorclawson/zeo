---
brief: zeocore-090-sovereign-agent-resources-notion-supabase
n: 01
slug: migrate-the-catalog-and-ship-two-offline-integration-resources
project: zeocore
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: ACTIVE
prepared_by: 'Principal (zeocore), zcp2'
provenance: >-
  Operator-directed in the zcp2 session after explicit authorization to execute
  while the Zeocore Master and Sparring seats are offline. Grounded against
  profrodai/zeocore v0.9.0 at
  5d84344cbba3ff4752365bbc6e68eada1eac32f8 and
  profrodai/sovereign-agent-resources main at
  79ad97f1282e0d072a574c0e9b1b31c072ecf852. Independent acceptance is absent;
  every resulting receipt must say so rather than laundering self-verification.
---

# Zeocore 0.9.0 in Sovereign Agent Resources — Principal Brief

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `ACTIVE`

## Outcome

Sovereign Agent Resources will consume the current public Zeocore release,
`v0.9.0`, and add two runnable, credential-free resources showcasing the new
Notion and Supabase integrations.

The work ships as three ordered delivery units because the catalog requires
one resource per pull request and forbids hand-editing governed version pins:

1. migrate every maintained catalog project from Zeocore `0.6.0` to `0.9.0`
   through `make migrate`;
2. add one Notion resource on the migrated base; and
3. add one Supabase resource on the migrated base.

Combining both integrations in one directory would hide two independently
useful concepts and violate the repository's one-resource-per-PR review unit.
Adding resources before the catalog migration lands would either duplicate the
version change or produce stacked branches whose root pin disagrees with their
dependencies. The migration therefore goes first.

## 1. Verified ground

- GitHub and PyPI expose Zeocore `v0.9.0` as the latest stable release,
  published from `5d84344cbba3ff4752365bbc6e68eada1eac32f8`.
- The Resources root pin is `ZEOCORE_VERSION=0.6.0` at
  `79ad97f1282e0d072a574c0e9b1b31c072ecf852`.
- `make outdated` reports `0.9.0` as newest; `make migrate-dry
  PACKAGE=zeocore VERSION=0.9.0` enumerates five maintained project pins, one
  README metadata line, the root pin, and their lockfiles.
- Resources defines three catalog projects at the first directory level and
  three nested Zeocore example applications; discovery is recursive by
  `pyproject.toml`.
- Zeocore `v0.9.0` exports the `notion` and `supabase` extras and registers both
  integrations as package entry points.
- The released Notion API exposes the strict, cited,
  `notion.page.upsert` request and connector revision.
- The released Supabase API exposes bounded database methods through
  `SupabaseClient` and `SupabaseIntegration`, with injectable SDK and client
  boundaries suitable for honest offline execution.

## 2. Unit M — catalog migration

Run only the repository-owned writer:

```text
make migrate PACKAGE=zeocore VERSION=0.9.0
```

The unit includes every file that writer changes and nothing else. It must
prove:

- the root pin is exactly `0.9.0`;
- every maintained Zeocore dependency is exactly `0.9.0`, preserving extras;
- every affected `uv.lock` resolves the published package rather than a local
  checkout;
- `make validate` exits zero; and
- `make check-all KEEP_GOING=1` installs every catalog project and runs every
  declared smoke command.

No migration script, Makefile, workflow, or resource behavior changes belong
in this unit.

## 3. Unit N — governed Notion upsert resource

Create one maintained example resource whose core path uses no key, account,
file-system credential, or network connection. It constructs a real
`NotionPageUpsertRequest`, derives its idempotency marker from the source bytes
and destination, obtains the released connector revision, and renders only
safe contract facts.

The smoke proof must establish both the positive contract and edges:

- admitted operation is exactly `notion.page.upsert`;
- revision is exactly `notion.page-upsert@1`;
- the marker matches the source digest and destination;
- summary and decision text retain source citations;
- changing the destination changes the marker;
- an unexpected request field is rejected; and
- provider dispatch count remains exactly zero.

This is a contract-composition example, not a claim that a page was created.
It must say that a live mutation additionally requires operator-authorized
credential custody, dispatch, idempotency, and reconciliation.

## 4. Unit S — bounded Supabase data resource

Create one maintained example resource using the public `zeocore[supabase]`
package. Its core path injects a deterministic SDK-shaped fake into the real
`SupabaseClient`, then injects that client into `SupabaseIntegration`. This
exercises Zeocore's validation, query construction, response normalization,
and `IntegrationResult` boundary without pretending a hosted project exists.

The smoke proof must establish:

- one bounded select produces a typed `SupabaseRowPage`;
- one insert and one idempotent upsert traverse the real integration surface;
- an allow-listed typed filter is applied;
- an invalid table identifier is refused before any SDK execution;
- a request above the configured row limit is refused;
- a credential-shaped canary supplied only to the client boundary appears in
  no result, exception, or printed output; and
- network-call count remains exactly zero.

The resource must not demonstrate Auth, Storage, Functions, Realtime, Vault,
raw SQL, privileged keys, or ZEOconnect's private Supabase project. Those are
separate contracts and would turn a focused database example into an
unreviewable surface survey.

## 5. Must-NOTs

- Never place a real Notion or Supabase credential in the repository, output,
  exception, receipt, or test fixture.
- Never use `service_role`, a privileged secret key, raw SQL, Vault, or a
  neighboring editable Zeocore checkout.
- Never make network access part of either resource's core or smoke path.
- Never claim that an offline fake proves provider behavior, tenancy, RLS,
  deployment, or a live mutation.
- Never hand-edit `ZEOCORE_VERSION`; use the migration tool.
- Never combine both resources into one PR or mix tooling changes into a
  resource PR.
- Never weaken catalog gates because an older unrelated resource fails.

## 6. Verification and delivery

Each unit runs the cheapest focused proof first, then the whole repository
gate. Resource README output is copied only from a command actually run in a
clean, public-package environment.

The expected delivery topology is:

```text
Unit M migration PR
  -> Unit N Notion resource PR based on migrated protected main
  -> Unit S Supabase resource PR based on migrated protected main
```

If branch protection prevents independent progression while Master and
Sparring remain offline, the work stops at remotely preserved, green PRs and
records the missing independent review. The Operator directive authorizes this
Principal to implement and self-verify; it does not manufacture a second
reviewer or make self-acceptance independent.

## 7. Definition of done

The objective is done only when the catalog installs Zeocore `0.9.0` from
PyPI, both resources run from clean lockfiles with no credentials or network,
their failure edges are behaviorally demonstrated, every catalog gate is
green at each delivered head, and the org brief/receipts name the absence or
presence of independent review exactly.
