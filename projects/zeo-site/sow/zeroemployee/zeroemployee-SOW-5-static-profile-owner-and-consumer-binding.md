---
sow: zeroemployee
project: zeo-site
rev: e
n: 5
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: d
requested_by: "operator directive 2026-10-12"
status: HELD
lifecycle: DECISION-RECORD
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployee
work_repo: rodriveracom/zeo-site
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeo-site-zeroemployee-review-fixes
branch: zeroemployee/records-hetzner-bindings-20261012
last_host: Mac-mini.local
last_head_sow_repo: 85fe8d17d42f7e8b234a038ac90824d94d6d0c65
last_head_work_repo: 9f48c40f7092c5ec0f09cddb226aed2f4c6cefe4
issue_first: true
restaufwand: 6
next_three_acts:
  - "Read ProfRod reviewed shared static profile/tool interface and Pomar site admission; keep consumer descriptor disabled until exact owners bind it."
  - "Read council preparation/consumer-binding review and Ledger D2; obtain actual admin key/cloud name/egress/contact/type confirmation through Architect."
  - "When profile and readiness holds are resolved, send Architect one READY-TO-CREATE packet, then wait for the operator-created VPS and fresh host-key identity before any target operation."
ledger:
  - claim: consumer-public-identity-generated-under-specific-architect-direction-not-adopted
    state: FINDING
    commit: 85fe8d17d42f7e8b234a038ac90824d94d6d0c65
    gate: native-public-identity-readback
    check: "ssh-keygen -lf /Users/rodbot/.ssh/zeroemployee/id_ed25519_hetzner_consumer.pub matches SHA256:fGqzKMiOeh8UjyVSpGMvgTuCQxVlXaXW2q5XCHxJ3bc; private custody metadata0600 checked without reading private bytes; target grant remains false."
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** HELD

# Static profile owner assigned; independent consumer identity prepared

SOW4's requested ownership decision is now resolved by Architect p2 ans_c3aed342b2bc4d07: RuledA, ProfRod as source owner generalises existing reviewed package/controller/actuator into a zeroemployee static profile beside ProfRod SSR; Pomar owns site mirror/class/caller/signer policy; this seat supplies the separate consumer and public key. The Architect is asking ProfRod now, says the f42d3a17 preparation packet is the right shape, and sends one VPS creation step once the profile exists. The p2 was read and acted on without replying.

The source owner therefore receives a target-specific profile request and actual public binding in zeroemployee-static-profile-binding-20261012-v1. Inventory is the five reviewed static files, no fabricated SSR/runtime/migration/cron provider context; proposed root /srv/zeroemployee and user zeroemployee-deploy; existing locked/CAS/accepted-predecessor rollback invariants remain. ProfRod supplies the actual released reusable consumer/actuator interface, not a newly invented implementation in this repository. Pomar independently admits CI/source/signing policy. No such profile or policy is claimed installed yet.

Under the explicit direction to supply this separate consumer/public key, a new Ed25519 SSH identity was generated noninteractively in this seat's mode0700 native SSH directory. Public file /Users/rodbot/.ssh/zeroemployee/id_ed25519_hetzner_consumer.pub, comment zeroemployee-consumer-matormini, fingerprint SHA256:fGqzKMiOeh8UjyVSpGMvgTuCQxVlXaXW2q5XCHxJ3bc. Native private half mode0600, outside repositories/guests/evidence. Private bytes were not read, copied, sent or forwarded, no agent changed and no remote key installed. This narrow credential creation follows the new specific instruction; it does not revoke the ban on accessing other credentials or any production action. A seat-specific directory under the common local OS user is not falsely presented as a new OS-user security boundary.

No target exists and the key grants nothing. It must be adopted only for the restricted consumer, never attached as cloud root/admin creation identity. Signing trust is separate from this SSH key. Operator/admin attachment remains an explicit choice through Architect; the historical matormini public management fingerprint supplied by ProfRod is only a proposed identity, not an issued Zero Employee or cloud-key-name grant. No other seat's SSH configuration/key or server host fingerprint was used.

projects/zeo-site/design/hetzner-consumer-binding-v1/ contains a descriptive disabled consumer proposal with public metadata. Actual consumer binary/version/entrypoint, signer policy, SSH target and independently console-pinned host fingerprint are null. It is release-only, with no source checkout requirement; it is not a fabricated tool configuration or an installed service. Evidence hetzner-binding-20261012-v1 contains the owner ruling, public fingerprint output and private-mode metadata only, with SHA256SUMS. No key blob is committed.

Preparation packet projects/zeo-site/design/hetzner-migration-v1 at f42d3a17 and manifest9818fe88c19459d02915baf402759b2a3d70f89ef9e992a12b9234791362a983 remains unchanged. SOW4/evidence at07d444e1 remains unchanged; this successor adds bindings and ruling. Source PR1/PR2 heads remain frozen and unmerged, no repeat source gates needed. The combined additive head is submitted to council for provisioning/DNS/consumer binding review and to Ledger D2. No producer org PR.

The six remaining migration units persist, with the ownership subdecision and consumer public identity resolved: shared static profile/Pomar admission; remaining real admin/egress/contact/stock bindings; preparation review/accepted qualification; exact-main signed release; operator server creation/provisioning; controlled URL/TLS/DNS/activation/readback/rollback. No ready-to-create or live claim yet. Vercel/DNS/service/account/payment state is unchanged. All decisions/ruling-requests this session are filed in the SOW chain: yes. Resume from the three exact actions above.
