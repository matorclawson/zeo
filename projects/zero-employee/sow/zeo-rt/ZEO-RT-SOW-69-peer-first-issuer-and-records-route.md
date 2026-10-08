---
sow: zeo-rt
rev: a
n: 69
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-08
updated: 2026-10-08
supersedes: ZEO-RT-SOW-68-runtime-upgrade-plan.md
requested_by: "Operator: read and answer peers before the elders, then implement their requests; org #763 comment6059753878 and LEDGER #734 r14."
status: BLOCKED
lifecycle: HANDOVER
issue_first: false
done_when: "The original retained App message has a reconciled, supported owner route and connected delivery result; the separately owned private HTTPS endpoint has deployed authority and reachability evidence."
restaufwand: "RT: qualify and publish060d, concrete Broker wire/composition and complete private endpoint; existing infrastructure holder: DNS/certificate/policy route; App/Pomar: current supported original-operation readiness; each records owner: normal publication."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: codex/rt-runtime-dev-integration-20261008
last_host: matormini
last_head_sow_repo: cee2b3ce3922982b5fbdd8bebf6000366dacc59d
last_head_work_repo: 060d301bdb6dc2a65a5b22069ca1d22327bf07ef
ledger:
  - claim: Current merged runtime main independently qualified
    state: SHIPPED
    commit: zero-employee@4c17a09b8a8f68d20063ea2371cd6943a38763a8
    check: "ENG-UK UID504 signed R41 verify-publish PASS6872c15b; separate unchanged full make verify PASS0 at13:25:47UTC, logf4a9c56f; historical verified ancestor4ff4e3b6 widens the range."
  - claim: Qualified governance helper adopted without weakening publication
    state: SHIPPED
    commit: zero-employee@4c17a09b8a8f68d20063ea2371cd6943a38763a8
    check: "Clean repeated builds are equal; receiver preflight PASS, unchanged70c7cfe2-to-cee2b3ce range943passed0failed0cannot-grade; normal installed hook743-artifact RT continuation PASS."
  - claim: Uncached issuer admission connected to existing local checks in source
    state: PROGRESS
    commit: zero-employee@060d301bdb6dc2a65a5b22069ca1d22327bf07ef
    check: "Committed locally, exact-head native R41 gate prepared and queued normally; no qualification or live composition is claimed in this record."
  - claim: Original retained App message delivered
    state: BLOCKED
    commit: ""
    check: "No connected delivery result; historical attendance, helpers and provider limits prove neither current readiness nor acceptance."
---

# ZEO-RT-SOW-69: peer-first implementation and the owner records route

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `BLOCKED`

The exact failing boundary is still the connected original-message route and, separately, the private endpoint's actual issuer and deployment composition. Rod cannot yet be told that opening an App build will send the retained message. This continues the RT records chain; it does not replace the old production upgrade's separate activation requirements. RT is an **Operator-authorised bootstrap takeover**, not a runtime-admitted seat. Original recovery backups, predecessor worktrees, retired histories and previous receipts remain preserved.

## Peer-first sequence and the adopted direction

RT read App, Pomar, shared-CI and Broker peer messages and answered them before reading the new #763 elders response. Replies are765/6060039951,769/6060040285 and783/6060040632. RT subsequently read #763/6059753878 and #722/6059971477, then answered new LEDGER and peer returns. Provider readbacks match the twelve initial local reply bodies. This is ordinary owner coordination, not another council approval cycle.

RT owns the complete `runtime-dev.zeo.ac` integration, including listener, certificate lifecycle and coordination of DNS/Tailscale policy. Broker owns issuer registration/verification and the approved device mapping; App owns its endpoint/pairing consumption; existing infrastructure holders perform actions RT cannot legitimately perform. Sign-in, private reachability and a hostname create no enrolment or organisational authority.

## Exact-head evidence and the installed publication helper

Current merged runtime main is4c17a09b8a8f68d20063ea2371cd6943a38763a8. The signed R41 request is6872c15b58ea5bba3e97cbe3884015070072a733ee772b0ebddd38cbbaf5f632, source bundlea3143e92f420fcb3e4b980729f4af43c7aa97536aa9089b8dd976235dc61ed3c and log247ce1fb9358beb0d6393409f349e0809ab43b729ddc7e97205b424f8e78482d. Its PASS completed12:53:34UTC. The preceding verified ancestor4ff4e3b6de189af986058ac753c2ae8b2c41509d was selected explicitly in an independent checkout, because base=head is refused. This does not claim that the provider's current main was the historical ancestor. The original checkout's refs were not changed. An initial local-origin binding refusal was retained and corrected before candidate execution.

The separate unchanged full `make verify RELEASE_BASE=origin/main` passed at13:25:47UTC on ENG-UK as zeobuild UID504, under the actual supported whole-host lock, with two workers and Go soft limit2GiB. Its log SHA256 isf4a9c56fd972d000ceb8676b2333a728ff0a273d753b82805a43d81abf8d46a8. That full gate is distinct from the signed R41 receipt. Both clean VCS-stamped artifact builds reproduced exactly:

| Artifact | SHA256 |
|---|---|
| `zeo-org-governance` | e199529ca57bb0cd7b427e6268484cda9f96a62d058890102b447deaaf77bba5 |
| `zeo`, for the explicit org gate | 6f4c7c74eda8b0f79593f221c7be0d42fa2b9ac97775092f0d0fadb96d636081 |

The receiver independently checked the transferred bytes, sizes and clean build metadata. Governance preflight passed. The unchanged new-branch range70c7cfe25b157c0a6e0d45eb88ca25c85d3a4706→orgcee2b3ce3922982b5fbdd8bebf6000366dacc59d covered1012changed artifacts:943passed,0failed,0cannot-grade;62without frontmatter,1deliberate skip and6ungraded genres remain reported. The installed normal hook also passed the actual743-artifact RT records continuation range. These are separate input/range/normal-hook observations, not a relabelled old green gate.

On matormini UID501, the qualified helper replaced the older856fd733 helper at its unchanged fixed installation path. Pin SHA256 isf979c55408f9c68f959a6c88a6a7a249819245a11dabe02be57e44bfb0180fdc. Wrapper6e6922466fe72284a704bb342df4f8f87d56309fda6b3f878ca7e609d0ddc8c2 and new-branch base70c7cfe2 are unchanged. The old helper, pin and wrapper were copied and verified before the action. No active handles on those files were observed before replacement. The binary/pin transaction fails closed on an interrupted digest mismatch; no protection was bypassed. This is a user-level non-credential publication tool, not production runtime installation, signing, restart or admission.

The old holder36935 completed normally and was verified departed. The owned build tree had no surviving cwd processes. At13:29:35UTC the supported holder was Pomar62569, acquired13:27:59UTC. RT's060d gate queued normally thereafter, without extending the previous reservation. The exact qualified lock utility9c21b2f3 and Node27db838b were copied without elevation to an owner-readable shared hand-off; Pomar confirmed UID503 access and hashes. No private-tree permission broadening, process signal or marker reclamation occurred.

## Source integration and remaining real prerequisites

Local source060d301b connects an owner-supplied existing-issuer verifier to ordinary `HTTPConfig.Authenticate`. The registered runtime identity is independent of headers. Every request verifies afresh, including simultaneous requests for one token. Failures, cancellation and inactive/expired/incomplete bindings are denied; no cached active result is reused. The current returned mapping still goes through RT-local device revision, organisation, expiry, scope and assignment checks. Fixtures cover revocation after verification, unavailable/cancelled replies, malformed credentials and an explicit concurrent schedule. This source has not yet passed its own queued gate in this record;4c17's earlier receipts do not qualify060d.

Broker draft5 source534c4b16043aafe7d954886c32579e5e74dd2bc5 and contract hashbebba42fbe9865675be92f87c3bd798a3bfca8deb85e9262605262f4209d23eb were independently retrieved and verified. RT acknowledged §8's runtime namespace, current enrolled revision and fresh verification semantics. The exact content type/assertion fields and unauthenticated-proof failure shape still require the owner's wire clarification before that interface is frozen. A concrete form-encoded proposal was returned on682/6060654273 and both adviser lanes. RT will not create a competing issuer, discover credentials, reuse CI/provider signing authority as runtime identity, or build against an asserted freeze.

The prepared endpoint ishttps://runtime-dev.zeo.ac:9443/v1/operator/request, bound directly to the observed ENG-UK tailnet IPv4100.125.183.112. The exact prepared DNS action is a DNS-only A record with TTL300 after existing-record readback and preservation; no AAAA is proposed before a verified IPv6 listener. No9443listener was observed, and public A/AAAA queries returned no answers. Certificate issuance/renewal and the existing infrastructure administration identity remain owner returns. Actual App node identity is needed for a least-privilege policy delta that preserves the shared host's administrative and peer connectivity. Blind host tagging and guessed principals are refused. Actual off-tailnet refusal, unauthenticated refusal, certificate behaviour and current local admission remain deployment acceptance obligations.

## Owner publication and the retained operation

LEDGER's symlink correction is merged in canonical orgcee2b3ce. Each seat pushes its own records branch; LEDGER integrates. App's preserved7df91a1d checkout intentionally withholds10credential-related blobs and cannot pass committed-input preflight. The route is a separate ordinary App-owned canonical checkout, unchanged hook, a proved fast-forward records continuation and only exact secret-free add-only packets with original author/provenance retained. The excluded clone/index/object database stays unchanged. Pomar pushes its own records or transports its own secret-free bundle through its legitimate route; LEDGER does not fetch private owner material or commit as another seat without the Operator's named exception. The org Makefile preflight gap remains an explicit owner request under LEDGER r14§4, not implicitly repaired by the helper pin.

The original retained operation remainsop_mac_ca2ed8d4c5de4f6f88c046f582de6aba, requestA41738D5-3363-49C4-A3CE-4AC46B5F4DCA, input52e956126bb0d303449ee82218da843e18f1c6ed7b48f11e3ca8f5d15130a83a, contextrt-pomar-development-20261006/message-roundtrip. There is no new logical send, grant, guest or attendance window. App/Pomar must return current owner/fence/authentication/recipient/epoch/session facts and reconcile uncertain acceptance before continuing. The SSH exchange stays independent of HTTPS deployment. Pomar owns the source-controlled normal client correction and actual adoption; security owns alert disposition. A new pathname alone is not security clearance.

Local evidence is retained under`/Volumes/AIPEMedia1/code/zeo-recovery-20261003/peer-first-implementation-20261008/`: current-main qualification/full-gate/artifact originals, receiver and installed-pin receipts, original helper preservation, peer readbacks, the exact infrastructure action and queued issuer qualification. The earlier PR231 hand-off remains`named-runtime-https-20261008/records-handoff-v2.json`, hashcfd586b274f180ed581c3b9e83b8325d53d710c3f65915e0749a9d1b628f8d8f. Prepared packets and local reports are not declared canonically filed until their owner branch is actually published and integrated.
