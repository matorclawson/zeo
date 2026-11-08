---
design: runtime-publisher-bootstrap-disposition-v2
project: zero-employee
genre: design
created: 2026-10-15
updated: 2026-10-15
status: OPEN
supersedes_design: runtime-publisher-bootstrap-disposition-v1
---

# Publisher bootstrap disposition proposal

Created: 2026-10-15 · Last-updated: 2026-10-15 · Status: OPEN for Council review.
Runtime SOW634, successor to SOW632 under Council ans_9d55e2c0322d2ee6 and Architect ans_10c6926d968cf022. Low priority
behind merger go-live. This proposal changes no authority or running service.

QUESTION:
Recommend the current registration/signing owner and successor ruling for
an actual registered full gate on ENG, and decide whether a separately
receipted one-commit fork bootstrap is necessary. Publication stays HELD
until the Architect obtains the required disposition and every receiving
condition is concrete. No current executor, signing principal or bootstrap
invoker is inferred from source qualification. Council found v1 SOUND as a
proposal; v2 incorporates its five recommendations without making a grant.

APPROACHES:
- name: Establish the normal signed route through admitted artifact adoption first
  evidence: Source929c3303 retains registered Store APIs and exact receipt verification; Architect ans_10c6926d968cf022 confirms no current executor is admitted. No successful current artifact-adoption route is claimed.
  tradeoff: Preferred if it avoids the source-delivery circle, but requires explicit executor, artifact and custody admission before any publication.
- name: Seek a distinct operator-ratified one-time fork source bootstrap
  evidence: Source929c3303 passed original628 full verification and matches Council tree23d0fe8f; the current direct route still refuses and no bootstrap invoker is admitted.
  tradeoff: Resolves a genuine source-delivery circle only if separately ruled, implemented and receipted for the one object below; it cannot substitute for later normal-route proof or become an automatic fallback.

NOT DECIDING HERE:
No current principal, artifact, key, executor, account or operational invocation
is admitted. Merger go-live, gold publication, arbitrary helper execution,
production installation and normal CI model implementation remain separate.
Council recommends a disposition; the Architect carries any required ruling
to the operator. This document executes neither approach.

## Present facts and authority

Original628 qualified publisher source
929c33039cfb4bf8c356023605f96af730b6a9a3, parent
fe0f1e3a92332c1250688cee8a4a4ee5a6abaa4e, tree
23d0fe8fe63e9a911973afa8110723c0e61c1107. All actual native package,
verify-publish and full make verify results are0; normal23m release and
3064 unchanged source hashes are retained in SOW631. Its real commit
bundle SHA256 is e1507902ae3072a597d7fdcb2d2ea52c524aa009649063138b48bd6ad93585f9
and requires the stated base. It matches Council's archive reconstruction;
independent actual-object readback was requested.

Today no identified owner may register/sign the plain ENG helper as an
admitted localci original under a current ruling. Architect explicitly
confirmed this gap and ordered HOLD. Runtime's source ownership, a passing
helper, an old installed path, a Council source verdict and a seat label
confer none of that authority. The existing helper original had no registered
localci request or intent. Never sign those old logs retrospectively.

The actual circle is the missing current executor/signing authority, not the
new destination lane. The pre-existing legacy publisher predicate is
repository-agnostic: a trusted caller selecting the fork repository and an
allowed fork URL can use a legacy master/sparring/principal session ref.
That source fact does not authorize an invocation today: a current admitted
receipt is still missing. The successor executor contract itself needs new
source, which encounters that same missing receipt to be delivered.
A future tightening of legacy repository/ref policy is a separate source
change and not silently included in this proposal or633's test-only change.

At this exact source:
- localci.Store.Install, Prepare and Run are existing APIs, not a new journal.
  Run owns the execution/observation and the terminal signature.
- internal/localci/model.go:63-72 pins bridge-R-41, its executor identity,
  command make verify-publish RELEASE_BASE=origin/main, and expiry
  2026-10-11T22:59:59Z.
- model.go:147-151 permits exactly that host-native command shape.
  It is not the complete make verify gate.
- internal/localci/runner.go:65-72 refuses an expired host-native run.
- internal/publish/publish.go:312-318 separately refuses a receipt completed
  or published after that same compiled expiry.

A policy renewal alone cannot change those compiled checks, and relabelling
the helper as a Woodpecker executor would misstate what ran. An artifact-only
native receipt is not a source full-gate receipt. No existing detached
log-import or retrospective signing capability has been identified.

## Recommended decision

The normal-route operator ruling is required FIRST under either approach.
A one-time bootstrap saves none of the work to establish that route.
Adopt a reviewed successor to the registered remote-native full-gate contract,
with an explicit operator ruling naming its protected execution/signing
principal, artifact/model versions, complete gate and bounded lifetime.
Preserve the existing localci store, intent, receipt and exact-source
verification; do not add a competing CI ledger or a generic shell signer.

Prefer establishing the normal route through a separately admitted artifact
adoption first, if that can be done without a source-ref exception. If
successor executor source is blocked by the missing-receipt circle, a one-time
source bootstrap may be
considered only as the distinct operation below. It is not an automatic
fallback when normal verification refuses. Until Council recommends and
the operator rules, neither alternative may execute.

This ruling must resolve both the real execution venue and the receipt/model
compatibility. Renewing R41's date while leaving its narrower command and
old binaries unchanged is insufficient. A source change to implement the
successor is a new exact head requiring its own qualification and review;
it does not silently inherit929c3303's full result.

## Registration and signing ownership

| Responsibility | Proposed owner and boundary |
| --- | --- |
| Admit the plan, executor and lifetime | Architect carries Council recommendation to the operator; the resulting ruling names exact immutable inputs. |
| Install/register plan and prepare intent | The protected localci execution principal named by that ruling, using existing Store APIs. Its OS identity, controller artifact SHA and custody root are currently UNBOUND and therefore blocking. |
| Execute candidate commands | Fresh isolated ENG worker, exact host identity/UID/toolchain/helper/source pins and declared resource/host-lock bounds; no signing or forge key is copied into the worker. |
| Observe and sign terminal receipt | The named protected controller that actually owns that registered original, retaining exact request, intent, logs, source bundle, outcome and signature. It cannot sign a report merely because a candidate supplied it. |
| Publish qualified source | Independently selected protected publisher, distinct trusted checkout/configuration, current signer public-key binding and exact allowed destination/ref. |
| Review source and verify readback | Council and an independent receiving observer. Source review does not appoint a signer. |

The successor must bind plan ID/digest, repository, head/base, executor and
helper digests, complete argv, timeout/log bounds and host/custody identity
before execution. Complete gate means make verify plus the required exact-base
make verify-publish, both successful on that same clean frozen source.
Failure/unknown/storage errors must retain the original outcome; an intent
without a terminal receipt is reconciled, never silently rerun. A new
occurrence gets a new request after the owner positively reconciles the old.

No new account, key, role daemon or controller is provisioned by this note.
The actual principal and artifact inventory must be provided and checked;
shared-user seat names are not isolation. The new receipt/executor schema
must be explicitly compatible with the adopted verifier, preserving old
receipt verification without treating old proofs as current qualification.

## Optional one-time bootstrap scope

If Council finds the source-delivery circle cannot be resolved by admitted
artifact adoption, the operator may approve one separate, named, receipted
operation with this maximum scope:

- One source object only:929c33039cfb4bf8c356023605f96af730b6a9a3,
  exact parentfe0f1e3a and full tree23d0fe8f stated above.
- One destination only:matorclawson/zero-employee, independently resolved
  canonical fork URL; one ref only:
  refs/heads/zeo-rt/publisher-bootstrap-20261015.
- Expected old ref is ABSENT and must be enforced atomically by the server
  during the update, not by a read followed by a fast-forward push. The
  separately reviewed operation may only create a missing ref; any existing,
  changed or divergent state holds. No overwrite, unconditional force, tags,
  mirror, extra refspec, gold ref or gold repository. An empty expected-value
  lease is a proposed create-only mechanism, not authority to invoke it.
- No PR Ready/merge, accepted CI status, global publisher installation,
  signing-key transfer, service activation, rollout, other source head,
  capture namespace or subsequent ref is included.
- The ruling fixes one grant ID, operation ID, controller/publisher artifact,
  protected owner, source/evidence hashes, independent readback owner and an
  absolute expiry no later than24h after that grant. These identities/pins
  remain UNBOUND until separately reviewed and ruled; there is no executable
  bootstrap route admitted today.
- Prefer Council's proposed attended human act over new one-use bootstrap
  code, but only if the operator ruling explicitly admits that act, its
  reviewed paste, exact tuple, atomic create-only condition and independent
  readback. This is a proposed authority disposition, not permission for an
  agent to route around its rejected push. The seat keeps the direct-push
  hook intact and does not execute that act.
- No operational paste is issued by this design. The control owner must
  first settle the principal, route and current ruling. A new automatic
  bootstrap mechanism is not the recommended default.

Its receipt must use a distinct bootstrap-operation schema/type that normal
localci Receipt.Verify and publish.Verify reject by construction, even with
an otherwise valid signature. A regression must prove this before receiving
admission. Proposed633 includes that synthetic valid-signature wrong-schema
case, currently NOT_RUN; it does not implement a bootstrap receipt or grant.
Never forge or relabel a normal localci receipt. It records the actual authority/ruling,
grant/operation, source object/tree/bundle, independently observed complete
qualification evidence, prior ref/destination configuration, durable intent,
actual effect result and independent exact remote-ref readback.
The old plain helper proof remains honestly identified as such.

The grant is single-use. A lost effect acknowledgment becomes UNKNOWN;
reconcile the same exact ref/object through the named observer. Do not mint
another operation, repush blindly, extend expiry, publish a descendant or
relax source/receipt checks. Any changed commit, artifact, actor or target
requires a new explicit disposition. This paragraph is a proposed limit,
not a current publication exception.

Council's P3-1/2 source test notes remain owed before the real source PR.
This bootstrap branch is only a bounded source-delivery input if admitted;
it does not remove those notes or qualify a future corrective descendant.

## Proof that the normal route actually works afterwards

Before any later source publication, independently qualify one fresh original:
the admitted controller installs the exact complete plan, prepares its real
request/intent, runs/observes both gates on the frozen source, and signs the
actual terminal receipt. Verify its request/plan/log/source/executor/public-key
bindings, PASSED/zero state, clean exact head/base and complete original log.
No bootstrap receipt or old unsigned helper output satisfies this step.

Exercise refusal for unsigned/bad-key/bad-plan/wrong-head/FAILED/UNKNOWN,
expired executor/grant, dirty source, wrong repository, another ref,
extra/pushInsteadOf URL, mirror and expanded refspec. Prove the normal signed
route with one separately approved harmless fork ref and independent exact
remote readback; the bootstrap grant does not authorize that second act.
Verify replay reconciles the same occurrence/ref and that a changed tuple
refuses. Record the trusted publisher artifact and normal receipt, then
retire/consume the bootstrap grant and demonstrate it cannot authorize
another act. No main/gold publication is part of this proving operation.

## Requested ruling and current stop condition

Yes: a successor operator ruling is required on the evidence available.
Council can recommend the route and review code/proof; it cannot supply the
missing execution/signing authority itself. Architect selects sequencing and
carries the concrete disposition to the operator, with merger go-live first.

Until the ruling names the missing principals/artifacts/model and the normal
or one-time receiving route is qualified, source publication remains HELD.
Continue source, tests and review independently; no self-issued grant,
expiry change, retroactive signature or alternate hook configuration is a
substitute. No operational command or live effect has been executed here.


