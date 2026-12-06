**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# CI conditional-mutation requirement — revision 1

Source reviewed: `github.com/zeroemployeeorg/zero-employee` commit
`c180e0868fe8bc23263c321b32e444a1313ab9e8`. Its `ci.go` and
`ci_authority.go` are byte-identical to the corresponding files at `85d6bc0`,
whose isolated validation was reported by Principal as receipt `1463f0d5...`.
The reviewer did not execute candidate code on the host or independently inspect
that receipt; the abbreviated receipt is context, not this finding's proof.

`CI.Execute` read the ruleset and provider variable, fetched check results, then
issued unconditional policy updates. Its signed approval correctly bound plan
bytes and actions, but a concurrent administrator could change policy between
the GET and PUT/PATCH/DELETE. The write could overwrite that administrator's
change. Rereading closer to the write reduces the interval without eliminating it.

On 2026-09-11, the official GitHub REST guidance stated that conditional requests
for unsafe methods are unsupported unless an endpoint explicitly documents them.
The repository-ruleset update and repository-variable update/delete endpoints
document no such precondition. No endpoint behavior was inferred from an ETag
returned by GET, and no live GitHub mutation was used as an experiment.

- [GitHub REST conditional-request guidance](https://docs.github.com/en/rest/using-the-rest-api/best-practices-for-using-the-rest-api#use-conditional-requests)
- [Update a repository ruleset](https://docs.github.com/en/rest/repos/rules#update-a-repository-ruleset)
- [Update a repository variable](https://docs.github.com/en/rest/actions/variables#update-a-repository-variable)
- [Delete a repository variable](https://docs.github.com/en/rest/actions/variables#delete-a-repository-variable)

Principal ruled approach A in this commissioned review: the strict signed-preimage
no-overwrite contract remains. Automated GitHub policy mutation must refuse when
the provider lacks a qualified atomic conditional or fencing guarantee. This is
an unresolved CI-cutover acceptance requirement, not scope cancellation and not
permission to weaken the approval or conceal a race.

The implementation therefore returns `ErrCIConditionalMutationUnsupported`
before production `ExecRunner` can issue any CI policy mutation. No CLI flag,
environment variable or plan field overrides the refusal. Preparation, offline
approval, signature validation and read-only reconciliation remain available.
Prepared desired state, approvals and transition intents are retained; a refused
transition creates no completion record.

The historical state machine remains available to isolated tests through an
unexported conditional-provider seam. The fake provider compares the complete
expected ruleset and provider-variable pair at the effect boundary. The tests
also refresh exact expected policy and successful apply checks before each
effect, and revalidate signed authority after those reads. These tests prove the
required conditional-provider contract; they do not qualify GitHub as providing it.
Rollback retains its existing variable-first recovery ordering and action scope.

Tests cover refusal for all production mutating methods, zero forge writes and
readable retained evidence, preparation without a conditional provider, detected
drift during check refresh, races after the final GET at both apply/rollback
effect boundaries, and newly failed proof before hosted publication is disabled.
Candidate execution remains assigned to the approved isolated venue.

Acceptance remains open until a provider-side conditional/fenced mechanism is
qualified or Principal makes a separately recorded architectural decision. A
green injected test or a second GET does not close that requirement.
