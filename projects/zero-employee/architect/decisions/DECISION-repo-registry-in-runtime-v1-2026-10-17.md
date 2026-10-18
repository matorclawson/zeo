**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `SUPERSEDED-BY DECISION-repo-registry-in-runtime-v2-2026-10-17.md`

# Decision: the list of repos under zeo lives in the runtime; zeomerger and the council read it (v1)

**Decided by:** the operator, 2026-10-17 about 17:25 UTC: "this list should be part of what the runtime offers and then zeomerger can read from that storage or can request the list and then see which repos are under the purview of the zeo".
**Why:** today eight council-gated repos (org-ducktyper-ai, ducktyper, ducktyper-visuals, zeorecorder, zeomerger, dt-publication-platform, zeointegrations, profrodai-resources) were missing from zeomerger's hand-kept config, and the ten new seats were missing from its branch-prefix list. So approved PRs never merged and nobody noticed for a day. The same facts are typed by hand in three places: zeomerger's config, the council's served list, and the repo rulesets.

## What is decided
1. **One registry of repos in the runtime's store** (zeo-rt-ledger's store, served by runtime.zeo.ac later). Per repo: owner/name, GitHub id, visibility, its seats (which seats may open PRs there, so the branch prefixes are derived), its merge policy (base_policy, protected paths), and its state (active, dormant, archived).
2. **`zeo repos list --json`** is the read verb (kit vocabulary). zeomerger and the council's serve read the registry, either from the store or through the verb, and keep a pinned, signed snapshot locally, so a runtime outage never stops merging. They never keep their own hand-typed list again.
3. **Writes are governed:** adding a repo or a seat is a recorded, council-reviewed change in the store (who, when, why). `zeo repo create` (zeo-rt-seats) adds the repo to the registry as part of creating it, with its ruleset.
4. **A drift check runs every tick:** registry vs GitHub (the ruleset requires council/approve@5289508 with 0 reviews, and the merger App is installed) vs zeomerger's snapshot vs the council's served list. Any difference is reported outside-in to the Architect.
5. **Seats in the registry, too:** the seat list (from the session registry) feeds the branch prefixes, so a new seat started by the runtime is mergeable the moment it is registered.

## Interim, until it ships
The same eight repos and ten seat prefixes go into zeomerger's current config now, as one reviewed root paste for the operator (packet: threads/zeomerger-repos-v1/). The interim block expires 2026-10-26; the registry read must be live before then, or the council proposes a reviewed extension.

## Owners
- **zeo-rt-ledger:** the registry in the store, plus `zeo repos list`.
- **zeo-rt-seats:** `zeo repo create` writes to it.
- **zeocouncil:** its serve reads it; it reviews every write and the zeomerger change.
- **zeomerger's maintainer, zeo-ledger** (it authored zeomerger's PRs): zeomerger reads the snapshot.
- **zeo-rt-sched** runs the drift check with its host readings.
