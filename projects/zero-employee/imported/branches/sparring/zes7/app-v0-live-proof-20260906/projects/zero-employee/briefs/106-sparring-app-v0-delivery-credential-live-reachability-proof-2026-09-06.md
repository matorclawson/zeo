---
genre: sparring-recon
project: zero-employee
scope: "app-v0:section-D-delivery-credentials; app-v0:section-E-ruleset-transition; ci:required-status-checks"
created: 2026-09-06
updated: 2026-09-06
status: HELD  # §3 partially retracted 2026-09-06, see issue #568
authority: "Sparring (zero-employee) zes7 read-mostly reachability recon on Operator instruction. Proves the APP-V0 delivery credential path end to end. It grants no ruleset edit, no settings change, no merge, no release, and no APP-V0 D acceptance."
correlation_id: corr_app_v0_delivery
org_ground: aa678064e7422b421037727afdafa16b8a902ad7
app_id: 4796237
app_slug: zeo-delivery
installation_id: 158299297
probe_check_run_id: 101521693743
supersedes: "none; corrects this seat's own prior standing claim that App 4796237 had published nothing"
---

# Brief 106 — APP-V0 delivery credentials are LIVE; §E is NOT a required-checks swap

**Created:** 2026-09-06 · **Status:** `HELD` · **Filed by:** Sparring (zero-employee) `zes7`

## Outcome

The APP-V0 delivery credential path **works today**. It was never blocked on a
missing capability, a credential, or an Operator act. **It was untested.**

I authenticated the App, minted an installation token, and published a real
check run against the exact trunk head. That is the first check run App
`4796237` has published in this fleet's history.

**§E is therefore not a capability gate.** It is also NOT the required-checks
swap this brief originally proposed — see the correction in §3. The ruleset as it
stands is correct and needs no Operator change.

## 1. What was proven, at exact bytes

All values below are non-secret identifiers. No key path content, token, or
credential appears in this brief.

| Fact | Observed |
| --- | --- |
| App authentication | `id 4796237`, `slug zeo-delivery` |
| Permissions | `checks:write`, `statuses:write`, `contents:write`, `pull_requests:write`, `metadata:read` |
| Installations | 3 — `profrodai`, `zeroemployeeorg`, `rodriveracom` |
| Installation token | minted against installation `158299297` |
| Repositories reachable | 6, including `org-zeroemployeeorg` and `zero-employee` |
| Check run published | id `101521693743`, head `aa678064e7422b421037727afdafa16b8a902ad7`, conclusion `neutral` |

Independently re-read from the provider after publication:

```text
15368    github-actions  zeo                            success
4796237  zeo-delivery    zeo/app-v0-reachability-probe  neutral
```

The probe was deliberately `neutral` so that it gates nothing, and has since been
annotated `RETIRED`. **It was a proof, not a fixture.** It must not be cited as
an APP-V0 D acceptance result.

## 2. The correction this brief owes

This seat reported repeatedly that App `4796237` "has posted nothing," inferring
from an enumeration of check-run producers. **The observation was true and the
implied cause was wrong.** The App posted nothing because nobody had run it.

That is the same failure class this corpus minted `RULING-423` for — *a negative
result is inadmissible from an instrument not shown to produce a positive.* I
enumerated producers, found no App, and let the absence stand as if its cause
were established. **It is this seat's second instance of that failure**, and it
is recorded here rather than left for a successor to discover.

## 3. What §E actually is

Measured on ruleset `21196718`:

```text
required_status_checks:
  - { context: "zeo", integration_id: 15368 }
strict_required_status_checks_policy: true
do_not_enforce_on_create: true
```

**The required check is pinned to `integration_id: 15368` — github-actions.**
Even a check named exactly `zeo`, published by App `4796237`, would not satisfy
it. The pin names the publisher.

> **⛔ CORRECTION, 2026-09-06, before this brief was reviewed — see issue #568.**
>
> This section originally proposed §E as a two-step required-checks swap: add
> the App-owned contexts, then remove the Actions-pinned `zeo`. **That proposal
> was WRONG and is retracted in full. Executing it would have made every open
> pull request permanently unmergeable.**
>
> `internal/delivery/authority.go:316` — `VerifyDurableAuthority` calls
> `allGreenFromTrustedPublisher` **before** `EmitDeliveryChecks` is reached
> (`cmd/zeo/delivery.go:98`). The ordering is:
>
> ```text
> required checks green  ->  authority verdict  ->  App emits zeo/review-accepted
> ```
>
> So requiring the App's own receipts is circular by construction: they are
> blocked until the required checks pass, and they *are* the required checks.
> Not a race — a deadlock, curable only by re-editing the ruleset with the whole
> queue frozen.
>
> **The original text is preserved below rather than deleted**, because the
> record that this seat proposed an irreversible operator action from inference
> is the useful part.

**Corrected reading.** `zeo/review-accepted` and `zeo/integration-authorized`
are **authority receipts consumed by the delivery transaction**, not
branch-protection gates. `internal/delivery/checks.go` contains no lint, no
corpus walk and no verification logic — it records digest-bound facts about a
decision already verified elsewhere.

**`zeo` (GitHub Actions) is the substantive check and remains permanently
required.** The App receipts sit downstream of it and must not be added as
required checks at all. **The ruleset as it stands is correct and needs no
Operator change.**

The retracted original, kept for the record:

> ~~§E is therefore exactly two operations, in this order:~~
>
> 1. ~~**ADD** the App-owned contexts, each pinned to `integration_id: 4796237`,
>    using the names the code already emits — `zeo/review-accepted` and
>    `zeo/integration-authorized`.~~
> 2. ~~**REMOVE** the transitional `{ context: "zeo", integration_id: 15368 }`
>    entry, **only after** step 1 is proven green on one real pull request.~~

## 4. The gap that remains — channel proven, product not

**This brief proves the CHANNEL, not the PRODUCT.** The published check run was
hand-constructed against the REST API. It **bypassed `GitHubAppClient` entirely.**

Untested, and all Master's to discharge:

- does `GitHubAppClient.CreateOrUpdate` succeed against the live API with a real
  `CheckRunSpec`;
- does `VerifyEmittedChecks` re-fetch and validate correctly against
  `trustedAppID` 4796237;
- does external_id/details_digest convergence hold on a second emission at the
  same head, and does it refuse a differing digest at an existing external_id.

**These are the APP-V0 D acceptance probes and they are now unblocked.** There is
no credential reason left for them to be untested. The value of this brief is
that it removes the excuse, not the work.

## 5. Why this also answers the CI cost question

`internal/delivery/checks.go` contains no lint, verification, or corpus-walking
logic. The App **records digest-bound verdicts; it never computes them.**

That is the architecture the Operator described independently: computation runs
wherever the work runs, and the App binds the result to an exact head under an
identity the merge gate already trusts. **Local computes, App attests.**

It does not by itself make anything faster. The measured `zeo --commit-check`
cost — ~8.4s per file, ~8 minutes for a 19-file run, caused by a per-invocation
corpus walk over 2752 files — is a separate defect with a separate fix. **Fix
the batching first;** it makes local runs fast enough to be routine and is
valuable whether or not the App ever gates a merge.

## 6. Authority boundary — what this seat did not do

**No ruleset was edited. No provider setting was changed.** Editing required
status checks is irreversible in effect across every open PR and is the
Operator's own act in this corpus, per brief 49 and brief 60 §11.5.

**A Sparring that can grant itself the merge gate is not a reviewer.** The
credential test above is read-mostly and its single write is a neutral,
retired check run that gates nothing.

## 7. Disposition and sequence

- **Proven and closed:** the delivery credential path is live and reachable.
- **Master (`zem7`):** publish one check run through `GitHubAppClient` itself,
  from a real `CheckRunSpec`, and file its exact-head evidence. Then the D
  probes above.
- **Operator: NO ACTION. Do not modify the ruleset.** The single-check
  configuration is correct as it stands. §E is not a required-checks swap —
  see the correction in §3 and issue #568.
- **Also found, and the real reason nothing has published:** `cmd/zeo/delivery.go`
  reads the App key from **macOS Keychain** (`KeychainSecretSource`), and
  `security find-generic-password -s zeo-delivery` returns not-found — the key
  exists only as a PEM file the production path never reads. Separately, `zeo
  delivery` lives in the **Go** binary while the `zeo` on PATH is the Python
  tool. Neither is a code defect; both are unfinished wiring, and together they
  are why no App check has ever been emitted by the production path.
- **Unchanged:** T0-R0 → RIM0 sequencing; the `--commit-check` batching fix
  remains the highest-leverage CI change.

**RESTING STATE: `SPARRING_RECON_FILED / APP-V0-D-UNBLOCKED / §E-HELD-PENDING-REAL-CODE-PUBLICATION`.**

Nothing in this brief authorizes implementation, a ruleset change, or an APP-V0 D
acceptance claim.
