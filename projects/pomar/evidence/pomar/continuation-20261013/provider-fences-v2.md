# Provider fences: response to Runtime design2/Council C1–C5

2026-10-13. POMAR owner proposal, not adopted provider operations.
Read exact design2 org-zeroemployeeorg@d3179f23a1a2d815b47d2cb5135245147feeb362.
The actual API/code/deployment matrix in provider-interface.md remains unchanged.

The integrated reserve-and-start suggestion was an optimization for a future provider;
it cannot omit design2's unstarted lease and abandonment fences. Mapping for review:

1. Provider persists RESERVED under its short claim mutex, binding authenticated
   principal/SOW, job/attempt/request digest, source/argv/environment/toolchain,
   envelope, provider incarnation, claim generation, opaque token and finite
   provider-clock expiry. Capacity counts this unstarted claim until invalidated.
   Matching retries return the same claim; a different digest is refused.
2. Start checks token/generation/expiry/policy and atomically persists STARTING before
   launch. An integrated operation still creates this durable intermediate claim
   and fence. Only one transition can win. Running or ambiguous launched custody
   has no automatic capacity release from the old unstarted lease's expiry.
3. Abandon wins only from provably unstarted RESERVED and atomically writes durable
   ABANDONED/NEVER-START plus invalidates its token before capacity reuse. Tombstone
   is retained across controller/provider restart and every delayed start is refused.
   NOT_FOUND is insufficient: record a never-start tombstone for that original bound
   identity under the same mutex that first start requires, including for a previously
   unseen request. A STARTING/UNKNOWN/RUNNING identity cannot become NEVER-START.
4. Lost responses to start or abandon reconcile the same original host/incarnation,
   identity and request digest. A replaced provider with missing durable custody cannot
   authorize failover. Keep unresolved capacity occupied until owned quiescence/reaping
   or a positively acknowledged atomic never-start fence is established.
5. Started attempts return bounded sequenced frames and original signed terminal bytes,
   digest-bound artifacts, real wall/process-tree CPU and containment result. Clock policy
   generation, lease/claim generation and identity/source/toolchain bind the signed result.

C1/C2 operations are MISSING from installed2195 and prepared6e13: neither has finite
claim tokens, acknowledged abandonment tombstones, payload-bound replay-safe start,
durable intent before helper launch or host-incarnation fencing. Existing409 and GET
reconcile do not establish these. This note commits no new endpoint/code pin or adoption.

C3 isolation: no usable adopted `_zs-zeojob` native binding can be named on either host.
Do not substitute rodbot503, zeobuild504 or current SSH for it. Existing VM source jobs
use guest UID1000/HOME /pomar/job and approved pinned classes/proxy policy, but their
configured proxy egress and class scope do not establish design2's network-disabled
native verify/build/test sandbox. Runtime must mark RUNNER-ISOLATION-UNADOPTED.
POMAR owns native runner/sandbox/source-tool snapshot design and receiving denial tests;
Architect coordinates the actual privileged provisioning owner; Runtime owns enrolled
principal/provider registry. No account/group/service or credential change made.

C4 protected policy: no installed provider enforces fresh owner-authenticated generation,
clock-skew quality or tightened-window descendant termination for arbitrary native work.
Proposed first policy owner Architect and maximum5s skew remain review targets, not
measured guarantees. Mat remains ineligible for effectful fallback without that proof.
Deadline is min(class timeout, next expanded protected-window boundary), revised when a
new generation tightens it. Termination/reaping must precede capacity reuse; missing or
escaped-descendant custody is unresolved. Never stop a foreign running job to implement it.

C5 effect-free gate scope is enforced by installed sandbox and immutable source/toolchain,
not command-name strings. Acquisition is a separate read-only owner boundary; no credential
enters the job. Network denial and filesystem/service/credential exclusions must pass real
receiving tests before enrollment. Pure planner/source/mock tests may proceed, but cannot
turn either host into an eligible native runner. Existing exclusive wrappers are not
fallbacks. Runtime owns placement/journal/fairness; Pomar owns host execution and atomic claims.
