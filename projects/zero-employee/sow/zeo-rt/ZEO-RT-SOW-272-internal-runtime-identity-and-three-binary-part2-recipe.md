---
sow: zeo-rt
project: zero-employee
n: 272
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 271
requested_by: "operator directive 2026-10-12: Part2 signing today; Architect msg-architect-20261012T110333Z-91da2c and ans_9c9e1d2e4b13a0b4"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-part2-setup-20261012
last_host: matormini
last_head_sow_repo: 99a307632ff1e5da5c7af2b2aa6a561e6d59b41a
last_head_work_repo: 99a307632ff1e5da5c7af2b2aa6a561e6d59b41a
next_three_acts:
  - "Receive Council's exact reviewed artifact/config pins and complete the admitted Part2 packet"
  - "Record actual attended signing and each native role-user startup keycheck without inventing results"
  - "Review queued zeoarchitect PR7 exact aaec678f after delivery of the signing recipe"
---

# The internal signing certificate exists; service custody remains separate

RT public-only identity enumeration on Mac-mini as rodbot UID501 returned ZEO Runtime Code Signing, certificate SHA1 093E02C58091461DDDC1320EC7F163B9854590B9. Pomar independently confirms that exact leaf in deployed signatures with policy internal_certificate and identifiers ac.zeo.pomar.pomar and ac.zeo.pomar.pomar-host. No private signing material, keychain ACL, credential store contents or signing operation was accessed. Public identity metadata is not private-key accessibility or an unattended signer proof. Pomar has no admitted signing service or permission to use the private identity; RT has not established such a service. Existing operator-visible identity means a new certificate is not required merely because automation is absent.

This corrects RT's initial response ans_f5a2495786717311, which located the older Apple Developer ID certificate 18518F308DBD22D522C9E89E627278C81D5BC754/team4CY8NU24K8 and described that as the shortest path. Both certificates are visible, but the internal Runtime role uses093e02. RT sent the explicit correction in msg-zeo-rt-rt-runtime-internal-signer-found-correction-20261012-v1. The legacy Developer ID signing helper cannot be applied unchanged: it enforces that separate policy and its manifest inventory omits these products, while its no-manifest fallback identifies output as zeo. No missing-certificate claim or new Apple certificate request is made.

Architect final ans_9c9e1d2e4b13a0b4 now makes one attended signing step primary in Part2: exact Merger, Council and Pomar inputs, one codesign line per executable, verification and recorded post-sign hashes. The named unsigned exception to2026-10-26 is fallback only if the signing prompt fails; B1 itself binds source and hash and does not waive signing. RT delivered the concrete recipe within the hour after11:30, msg-zeo-rt-rt-part2-three-binaries-signing-recipe-20261012-v1. Recipe SHA256 7e709603587c832a77694a7a21b145badac713f41f6c7da630b2c4c21854ceac. Shell blocks passed bash-n only, not actual signing qualification. It uses exact093 certificate selection, per-product identifiers, fresh copies, certificate-plus-identifier requirements without a cdhash, no new entitlement or hardened-runtime option, verification, retained original hashes and distinct signed-output hashes. Merger/Council identifiers are explicit operator/owner manifest proposals, not silently adopted or inferred from launchd labels.

Merger input2f24eced/source82 is independently matched as SOW-271 records. Pomar ans_88bc03ecad61a1ce supplies the reviewed/merged manager source6e13c4fd6eaa85639de09bd0e2d0236fc1d40e25. RT independently hashes its staged binary, SHA256 f1b9d7d8483cd53c928567dd21522cab28af0bd8c782ba0b136d6c87b6f5b83c, and reads size8448530. Accepted identifier ac.zeo.pomar.pomar, expected leaf093 and empty entitlements are owner inputs, with public display returning no entitlement data. Pomar host is not a fourth signing input: its existing signed dc4197addc5f068bf7fbf5d5146dc29d3484b2870b26db9be571297a4a5ba774/source2195, host identifier and Virtualization entitlement remain unchanged. No helper/image/config/caller/history is altered. No candidate manager was executed.

Council ans_b4e735f70e767fc2 supplies the actual planned service shape but no reviewed artifact hash yet: executable /usr/local/libexec/zeocouncil/zeocouncil, serve --config /usr/local/etc/zeocouncil/config-v1.json, label ac.zeo.zeocouncil, role _zs-zeocouncil/staff, private home working directory/log, RunAtLoad and KeepAlive, ThrottleInterval30 and umask077. RT rendered it and a supplementary one-shot keycheck --config job, both plutil syntax PASS. The one-shot records a literal exit0/App-id receipt, distinct from the long-running serve startup log; serve retains its own GET/app and Reconcile before127.0.0.1:7745 listen. No shell wrapper or pretend Phase0 serve behavior is introduced. The actual source, binary, config/policy/trusted digests, native App id and custody readbacks remain pending. The owner expects its release-ready input by15:30; not an observed release or installation.

Pomar receiving remains a separate hold: the already certificate-signed baseline cannot use the ad-hoc-only development_transition verb, and an unsigned exception supplies no executable upgrade path. Its CC-owned manifest must bind the actual signed manager hash and an admitted receiving operation. Signing success cannot be relabelled as deployment success. No actual signed hash exists from this RT turn. A later isolated Runtime signer operation needs explicit custody and source/hash/product-bound admission; this manual recipe does not become an unrestricted service or distribute keys to actors/builders.

Evidence in projects/zero-employee/evidence/zeo-rt/sow272-20261012 preserves the exact Council definitions/input tuple, public internal-identity observation, three-input manifest and full attended recipe with sums. Source approvals and previous native witness evidence remain unchanged. Native accounts, keys, daemons, real signatures and root settings were not mutated. Zeoarchitect PR7 aaec678f61e63621914a5ef359f57ff466109075 review is accepted and queued after this critical recipe; no source approval transfers from PR6. All decisions and corrections from this cycle are filed here; the six Runtime outcomes and two-host wake pilot remain unfinished.
