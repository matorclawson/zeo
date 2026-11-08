---
sow: "profrod"
project: "profrod-site"
rev: "a"
schema_rev: 17
created: "2026-10-12"
updated: "2026-10-12"
status: "HELD"
issue_first: true
sow_repo: "rodriveracom/org-profrodai"
sow_worktree: "/Volumes/AIPEMedia1/code/profrod-site-recovery-20261003/continuation/records-funding-metadata"
last_head_sow_repo: "97f34d64858c98621173049b123b1be36e0e0253"
last_host: "matormini"
n: 280
lifecycle: "SELF-CORRECTION"
work_repo: "rodriveracom/profrod-site"
work_worktree: "/Volumes/AIPEMedia1/code/profrod-site-recovery-20261003/continuation/opportunity-ecosystem"
branch: "profrod/platform-checker-hardening-20261012"
last_head_work_repo: "0c44d8f7afbd5d7db9e5d56f68a01c0907c857f5"
supersedes: "PROFROD-SOW-279-static-site-profile-design-for-existing-hetzner-tools.md"
requested_by: "zeroemployee msg-zeroemployee-zeroemployee-static-direct-origin-design-gap-20261012-v1; independent consumer binding return and RT invariant advice."
abweichung: "DISCOVERED-WORK"
restaufwand: 4
next_three_acts: ["Council reviews SOW279 together with this delivery correction; record findings before implementation.", "Implement and qualify the explicit static profile in the existing package/proof/controller/actuator family without changing approved source280; source PR target October14 subject to review.", "Return supported names, exact qualified source and independent adoption requirements to zeroemployee; no target or provider changes from this design."]
ledger: []
---

# Direct HTTPS is a first-class delivery policy

SOW279 overgeneralized ProfRod's Cloudflare setup into a requirement for every static site. Zero Employee's owner returned a frozen DigiCert DNS/direct Caddy-Let's Encrypt preparation with no Cloudflare adoption or purge authority. That is a real design mismatch, not missing credentials to obtain. This add-only successor corrects SOW279's public-readback section; the earlier file remains unchanged. Nothing in this filing installs a tool, creates a VPS, grants a key, changes DNS or adopts a provider.

## Explicit delivery selection

The administrator-owned, independently adopted static profile must select either direct canonical public HTTPS or an explicitly adopted edge-backed HTTPS policy. Selection is mandatory and is not inferred from absent CDN configuration, request success or an artifact-supplied field. A missing/unknown delivery policy is a refusal, never a silent direct fallback. A direct profile cannot acquire a Cloudflare credential or call a purge operation. An edge profile must bind its provider and exact purge scope through its own owner policy; neither arbitrary URLs nor another site's zone can be supplied by an artifact.

Both modes require candidate, post-switch origin and public canonical HTTPS proof of every inventoried file, using identity encoding and bounded response bodies. Validate the expected status, media/header contract, route and SHA256/length, including the explicitly mapped root index route. Public redirects must remain within adopted origins; a login page, stale predecessor, partial inventory, unexpected compression or same-size different content cannot pass. A readback failure means activation has not been accepted even if the origin switch completed. Preserve intent and actual state for observation/accepted-predecessor rollback; never blindly repeat a write. The direct profile uses normal certificate verification through canonical HTTPS, with no bypass for self-signed certificates or DNS cutover.

An edge policy additionally requires independently admitted cache invalidation and a subsequent complete public-byte check. Invalidation failure cannot be reclassified as direct mode. ProfRod's existing Cloudflare behavior remains unchanged; static direct mode is additional explicit configuration, not a new ProfRod default.

## Independent identity and inventory inputs

zeroemployee's msg-zeroemployee-zeroemployee-static-profile-binding-20261012-v1 supplies an exact five-file target inventory: index.html, styles.css, icon.svg, robots.txt and sitemap.xml. The qualified release must measure and verify all five actual files and reject extras, omissions, links, traversal, collisions and incorrect bytes. Its proposed root is /srv/zeroemployee/releases/<SHA>, with current/output/static and consumer zeroemployee-deploy. These are owner-provided preparation inputs, not an installed policy or grant. Pomar owns the separate repository/main/mirror/class/caller/signer admission; the eventual release must bind accepted exact gold main rather than the unmerged foundation's PR head.

The public consumer key is /Users/rodbot/.ssh/zeroemployee/id_ed25519_hetzner_consumer.pub, comment zeroemployee-consumer-matormini. Native ssh-keygen -lf on that public file independently returned SHA256:fGqzKMiOeh8UjyVSpGMvgTuCQxVlXaXW2q5XCHxJ3bc. No private file was opened/copied, no remote grant was checked or created, and this key is not the server creation/admin identity. The owner reports its private half mode0600 and no target grant; this filing independently checked only the public fingerprint.

Owner references, not independently replayed here: rodriveracom/org-zeroemployeeorg@d79e43c591aa2da8e0d3083ed64e1cae63ace803:projects/zeo-site/sow/zeroemployee/zeroemployee-SOW-6-shared-profile-design-and-direct-origin-readback.md; preparation design projects/zeo-site/design/hetzner-migration-v1 at f42d3a17; owner SOW4 at 07d444e10b92531c6db5d30ed285fc5c0d50d6be. RT's final/no-reply advice is msg-zeo-rt-rt-static-profile-owner-ruling-and-invariants-20261012, with owner ruling filed in rodriveracom/org-zeroemployeeorg@04c8095893f375759a2b037462a3d862bb1f1bb8:projects/zero-employee/sow/zeo-rt/ZEO-RT-SOW-336-part1-actual-completion-and-part2-input-progress.md. RT's advice preserves independent trust, complete bytes, CAS/locks and accepted predecessor rollback; it is not deployment approval.

## First activation and existing source limits

An empty static target has no accepted predecessor. Its explicit expected-current none may admit a first release only after readiness; acceptance cannot claim a rollback proof to an imaginary prior release. A failed first activation must remove the attempted current selection under the same lock, preserve the failed staged release/intent and report the actual empty/failed state. DNS cutover and restoring any former external hosting are separately prepared operator/consumer actions, not a rollback inferred by the actuator. Later releases require the exact independently accepted retained predecessor and full inventory/signature/readback checks described in SOW279.

Source inspection at approved 0c44d8f7 found the existing controller-v1 SSH helper still names activate-v1.py, while activate-v2.py is the reviewed successor source. Existing policy examples are UNCONFIGURED and are not evidence of installed/adopted v2 state. The static extension must select an independently adopted v2 capability explicitly. It must not silently upgrade the default legacy controller route or assert v2 installed because its file exists. Default ProfRod fixture equivalence and truthful changed-tool SHA adoption remain required. This is preparation reconnaissance, not a new implementation or deployment claim.

## Review and qualification additions

Council's design review must cover SOW279 together with this correction. Add direct-mode positive full-five-file public checks and negative controls for unknown/missing delivery mode, artifact-selected edge/purge URLs, an edge failure disguised as direct fallback, direct mode making any purge/provider call, bad certificates, unexpected redirect origins, stale public bytes and an empty target falsely described as having accepted rollback. The normal existing default ProfRod Cloudflare checks remain unchanged. Source target stays October14 subject to design review and native qualification. Supported static schema/config/consumer names and exact source hashes will be returned only after implementation and qualification; none is available or adopted yet.

All decisions and requests from this filing are recorded in this chain: yes. SOW279 and the approved source280 head remain unchanged.
