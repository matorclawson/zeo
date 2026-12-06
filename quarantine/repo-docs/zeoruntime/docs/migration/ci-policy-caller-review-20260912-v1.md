**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Independent permanent CI policy caller source review

Review scope: caller commits `ca96508`, `2eccfe0`, `60feb58` and the review-driven
adapter correction `660df9a5324dd8cbf0b99b59c5d0c9f0dea94716`, read in
`go-only-ci-policy-callers-20260912`. This supplements the separate engine reviews
`ci-policy-engine-review-20260912-v1.md` and `-v2.md`; it grants no host, forge,
credential, installed-workflow or activation authority. No candidate execution,
build, test, signing or authenticated provider operation occurred in this review.

Verdict: the permanent caller is wired in source, with one corrected ancestry
defect and one remaining hosted-evidence blocker. The reusable coordinator
implementation and its installed custody are still required before operational
acceptance. Source-written tests are described below as tests read, not receipts.

## R1 — real ancestry calls were rejected; corrected in source

At `60feb58`, `ReadOnlyRunner.Run` rejected any REST path containing `..`.
`CIPolicyEngine` legitimately issues `compare/<before>...<after>` when proving
an introduction is an ancestor of a later source. Thus ordinary descendant
acceptance failed through the production adapter, despite fake-policy tests.

`660df9a` replaces that condition with decoded path-component validation in
`internal/cipolicygate/provider.go:60`; the retained HTTP reader uses the same
validator (`http.go:24`). Exact `.`/`..`, encoded separators containing traversal,
other repositories and unsafe control characters refuse; three-dot comparison
components remain valid. `ancestry_adapter_test.go` constructs signed policy and
approval data, supplies source/introduction/base commits, trees, blob and provider
refs to the actual engine through this adapter, asserts an actual comparison was
requested, and refuses a divergent comparison. This closes the identified source
defect. Its behavioral result remains subject to Principal's isolated receipt.

## R2 — hosted run definition origin is not established

`ProviderProofs.HostedChecks` follows the check suite to a workflow run, verifies
repository node identity and source, then strips the suffix from `run.Path` and
loads `contents/<workflow>?ref=<source>` (`provider.go`, run decoding through
workflow-content lookup). It does not constrain the run event or retain evidence
of which workflow-definition revision actually executed. The admitted blob can
therefore describe the file present at source without establishing the executed
definition. The valid provider fixture even uses `inner.yml@main`.

GitHub selects workflow definitions using the event's associated commit or ref;
event semantics differ. This distinction is documented in GitHub's
[workflow execution description](https://docs.github.com/en/actions/concepts/workflows-and-actions/workflows)
and [event reference](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows).
The code must establish that association rather than infer it from a successful
check and another contents request. This finding concerns ordinary provider
metadata, not an unrestricted hostile publisher UID.

The owner agreed with the gap and proposed a narrow qualified inner contract:
only push-event runs at the exact source, plus a mandatory immutable reusable
workflow reference. The Principal must settle that event compatibility boundary;
the correction and adjacent event/definition substitution controls must then be
reviewed and isolated-tested. The outer coordinator's `workflow_run` trigger is
a different role and need not become an inner proof. Merely requiring some
reusable reference without establishing the enclosing run's definition and
tested source is insufficient.

## Data flow and established source properties

| Boundary | Actual caller and data path | Limits |
| --- | --- | --- |
| CLI dispatch | `cmd/zeo/ci.go:15` calls `ciPolicyGateCommand`; resolve, verify, registration, receipt publication and coordination invoke real APIs. | CLI tests currently exercise refusal of authority-selection flags, not a complete installed live CLI invocation. |
| Independent authority | `LoadInstalled` loads the fixed root-owned engine registry, pinned caller configuration and existing Operator key, then compares caller trust/key with that registry. The read-only engine adapter uses its admitted provider transport. | No installed pins, credentials or real provider result are created by this review. |
| Local discovery | `local_ci.go:269` and `fleet_discovery.go:482` select the actual source policy before preparation/freeze. | Separate native/unrelated historical plans retain their existing route by explicit design. |
| Existing publication | `local_ci.go:76,110` and `fleet_publish.go:97,127` load enrollment and call the policy gate; admitted inner receipts call `PublishPolicyReceipt`. | Missing enrollment preserves historical bytes. An enrolled missing/mismatched admission refuses before legacy fallback. Bootstrap must enroll the actual intended publishers. |
| Exact-C preparation | `RegisterPending` reads the original pinned canonical signed approval, validates trust and real preparation requirements, then writes an immutable repository/source record. | A missing record selects acceptance only. Candidate-selected missing tags cannot create preparation authority. |
| Every subsequent poll | `PendingApproval` rechecks canonical bytes/digest/source/trust. Either independently accepted exact recorded policy wins, or real preparation validation rechecks signature, expiry, current base, predecessor, target/tree and absent tag. | The retained record does not authorize arbitrary descendants or a new policy. |
| Live local proof | `ProviderProofs.LocalReceipts` selects the newest matching request before reading a receipt; ties refuse. `LiveInventory` uses `ReceiptWithPublicKey`. | Unfinished/failed newer work cannot fall back to an older success. The trusted complete inventory must actually be supplied. |
| Receipt custody | `ReceiptWithPublicKey` calls existing original/recovered receipt and log verification with an admitted external public key. | It does not initialize or read/create a signing key; original recovery/log checks remain on the same path. |
| Remote local proof | Remote consumption validates publisher, context, exact source, stable external ID, attestation digest and linked receipt, then verifies the receipt signature and admitted plan. | It relies on the admitted live publisher for inventory completeness. Runtime's outer result cannot use itself as its remote inner proof. |
| Hosted proof | Check/source/App → suite → one run → repository/workflow ID/path/blob and optional reusable reference → gate contract. Incomplete inventories and duplicate evidence refuse. | R2 remains open at the reviewed source. |
| Policy outcome | `PublishPolicyGate` reopens fixed admission; pending and verifier failures publish refusal. Success only follows complete accepted/prepared proof binding. | Admission failure or provider outage cannot guarantee a remote write. |
| Readback | `publishPolicyOutcome` writes or updates a stable exact-source/context result, then checks write response and independent inventory for source/App/conclusion/external ID/full summary. | It refuses conflicting old publisher ownership rather than overwriting arbitrary check runs. Bootstrap must retire legacy aliases. |

The stale-green replacement claim is bounded: the source test publishes a policy
success, makes acceptance fail, and observes the same owned result patched to
failure before testing substituted readback. It does not prove that provider
unavailability, missing credentials, invalid installed authority or a conflicting
legacy result can be converted into failure. Those conditions cannot honestly be
described as an already-converged remote refusal. The trusted serialized caller
and legacy-publisher retirement remain necessary to avoid competing writers.

## Pending custody crash edge

`pending.go:233` publishes a create-only hard link, then removes the temporary
name at line 242 and syncs the directory. Reads require `Nlink == 1` at line 196.
A process interruption between link and unlink can leave two names for the same
published record. An identical registration retry then reaches `EEXIST`, fails
the link-count read check and reports conflict. This is a fail-closed availability
edge, not signature forgery or an overwrite. The statement that interrupted
temporary files are always inert is too broad for this point in publication.
Either implement and prove a narrow recovery for the owned matching orphan link,
or document separately authorized custody recovery; do not silently delete other
records or weaken link-count refusal. This review found no existing crash control
for that window.

## Reusable bootstrap implementation dependencies

`RenderCoordinator` emits a proposed caller using a commit-pinned reusable
workflow, explicit admission digest and secrets, serialized completion/poll/manual
triggers, and data-only approval inputs. It neither supplies that reusable
implementation nor establishes its installation. Operational closure requires:

1. A qualified immutable reusable implementation that invokes the exact installed
   verifier, asserts repository and caller-admission digest, and consumes approval
   base64/digest as bounded data through a private file, never shell interpolation.
2. The fixed root-owned registry, original key, qualified executable/configuration
   pins and persistent private coordinator directory must exist before invocation.
   An ephemeral hosted runner directory does not preserve pending authority.
3. Local mode needs the complete live receipt inventory at a fixed admitted
   deployment path. CLI `--runtime-root` currently accepts a caller-supplied path;
   the reusable wrapper must not obtain that path from candidate/event data or an
   uploaded subset. A directory of valid old signed receipts is not proof of
   latest live execution. Separate remote consumption requires a live admitted
   receipt publisher and a non-self-referential inner context.
4. The exact prepared C needs actual old/new union proofs before activation.
   `pendingSources` discovers an unreachable prepared object, but `coordinate`
   publishes results rather than scheduling candidate execution. Ordinary PR
   discovery alone does not guarantee inner work runs for that C. The bootstrap
   must specify the authorized source-ref or other qualified exact-C execution
   path, including its credential and cleanup scope.
5. Actual App4796237 runtime publication, Actions15368 org publication and the
   independent native floor must be retained. Retire conflicting old outer
   publishers before relying on the stable new result. Observe prepared-C
   publication, atomic activation, periodic revalidation and forward rollback
   with real receipts; a rendered workflow or test fixture is not this evidence.

## Tests read and remaining evidence

Read all new gate evaluation, provider, remote-receipt, pending, source discovery,
workflow-rendering and CLI tests, the delivery publisher tests and both external
receipt-key tests. They cover source/App/workflow substitutions, non-success and
missing/duplicate proofs, missing-policy no-fallback, complete preparation union,
independent receipt signatures, newest-request refusal, recovered-log tampering,
pending expiry/stale-base/forgery/symlink/directory replacement, exact pending C
discovery, authority selector refusal, enrolled legacy refusal, actual HTTP
publication/readback and owned stale-success replacement. The comparison
correction adds a real-engine adapter witness. Expectations are fixture-authored;
no claim here derives a passed test from file presence or a test count.

Principal runs isolated qualification and records the exact source, plan, request
and full log. R2 and the bootstrap implementation remain open at this review's
source. Nothing in this artifact admits live provider changes, marks H1 closed,
claims elders acceptance or retires the remaining installed legacy runtime.
