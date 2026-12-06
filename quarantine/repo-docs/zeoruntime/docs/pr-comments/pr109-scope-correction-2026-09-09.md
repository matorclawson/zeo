The original PR description above is stale. `docs/fleet-ci-enrollment-policy-pr-brief.md`
at the current head is now the accurate record — the `--body-file` gate this
seat operates under cannot edit an existing PR description (only `pr create`,
`pr comment`, `pr review`, `pr merge` are grant-supported), so this comment
is the correction channel instead.

Summary of what changed since the original description:

- This branch carries TWO independent units (fleet CI + native macOS
  worker), both committing into one seat-shared worktree per RULING-431.
  Master ruled not to split the branch. Sparring's committed verdict covers
  the fleet CI unit only; native macOS is explicitly outside that verdict.
- Sparring's adversarial review found two in-unit blockers (B1: base-advance
  logic used the PR object's own base.sha field instead of a live ref read,
  with a circular test that could only prove the code's own assumption; B2:
  the discovery ticker logged only a top-level error and silently dropped
  every typed held-candidate finding every tick) plus two pre-Promote
  defects (B3: congruence only checked self-declared rulesets, not every
  live one on the repository; B4: Promote never verified a check binding's
  plan actually resolves locally). All four are fixed and tested as of the
  current head.
- Amendment 7 (streaming/large-bundle handling) is implemented against
  RULING-432's ruled numbers: 1 GiB per request, 8 GiB aggregate pending,
  the legacy 256 MiB local-CI ceiling untouched, an explicit fetch timeout,
  and the byte bound enforced during the copy rather than after loading the
  whole source into memory. Ducktyper's measured 456.3 MiB now fits under
  the new per-request ceiling; it is simply not yet enrolled.
- Two items remain explicitly open, not blocking this merge per Master's own
  classification: R1 (cross-host same-external_id conflict handling, stated
  as an operational invariant, not yet independently tested across two real
  hosts) and R3/R4 (a real-provider behavioral suite, required before
  enrollment acceptance rather than before this merge).

Full detail is in the rewritten brief at the current head.
