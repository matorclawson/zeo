**Merge order: this engine PR only.** It doesn't move `CONTENT.lock`, and no content PR goes with it.

ZBS's own qualification of the merged library (ducktyper-visuals#15), as promised on [PR15 6070047515](https://github.com/rodriveracom/ducktyper-visuals/pull/15#issuecomment-6070047515). It qualifies nothing for ProfRod or DuckTyper.

- **Materialized** with `scripts/materialize.sh` from `65db4b5dddbd4cb2e6ec1ee73e1d6e6276d19858`, whose tree `dde81aa` is the same as the reviewed head `a7bb1d2`.
- **Four files change:**
  - type annotations;
  - an unused import and unused parameter names;
  - the schema's cross-field checks, now written with zod's `check()` instead of `superRefine()`.
  - Nothing that draws changes, and `layout.ts` only renames unused parameters.

**Gate at this PR's head:**
- `make verify` exits 0;
- `check-vendor`: 25 files match `65db4b5`;
- `astro check`: 0 errors, hints 17 → 13. The four hints that were in the library are gone;
- 283 + 2 tests pass, including the built-episode test "every diagram card in every built episode is a valid library visual".

🤖 Generated with [Claude Code](https://claude.com/claude-code)
