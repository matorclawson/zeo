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
last_head_sow_repo: "b3f6c1f2be7caeded7c91261051b3355d2ac7f86"
last_host: "matormini"
n: 281
lifecycle: "SELF-CORRECTION"
work_repo: "rodriveracom/profrod-site"
work_worktree: "/Volumes/AIPEMedia1/code/profrod-site-recovery-20261003/continuation/opportunity-ecosystem"
branch: "profrod/platform-checker-hardening-20261012"
last_head_work_repo: "0c44d8f7afbd5d7db9e5d56f68a01c0907c857f5"
supersedes: "PROFROD-SOW-280-static-delivery-policy-and-consumer-binding-correction.md"
requested_by: "Council ans_1ab82cd854f46786 REQUEST_CHANGES for records181 at b3f6c1f2; 2 MEDIUM and 2 LOW design findings."
abweichung: "DISCOVERED-WORK"
restaufwand: 4
next_three_acts: ["Council delta-reviews this amendment with SOW279/280; reconcile zeroemployee's owner cutover/ACME successor.", "After design approval implement and qualify existing-tool static support, with unchanged default ProfRod regression fixtures and separate static trust.", "Return actual supported names/hash/tool package and adoption predicates; retain October14 source PR target conditional on design review and qualification."]
ledger: []
---

# Amend the static design before implementation

Council's interim static review of PR181 at b3f6c1f2 requested changes: two MEDIUM, two LOW and three INFO. The review is preserved byte-identical in material/profrod/static-profile-council-corrections-20261012-v1/2026-10-12-org-profrodai-181-b3f6c1f2.md: 3978 bytes, SHA256 e8719d524d4b42293924da081dbb6af568fa13bb265d4edf6fa6a7a51c202a96. This is not an elder ruling, implementation test or deployment approval. This successor amends the substantive design in SOW279/280, which remain unchanged; supersedes is the SOW chain pointer, not a claim that all earlier design requirements have been discarded. Only the conflicting public-first-install and shared-key alternatives are replaced.

## MEDIUM1: separate origin acceptance from public acceptance

The original first-install design would treat the old public Vercel402 as a new-origin failure and undo staging before DNS could be moved. That ordering was wrong. Independently fetched owner DNS-CUTOVER.md at d79e43c591aa2da8e0d3083ed64e1cae63ace803 stages/checks the origin at step3, requires an explicitly settled TLS ordering at step4, and moves DNS/starts the reviewed Caddy service at step5. Primary content/blob and byte hashes for the actual owner Caddyfile, DNS-CUTOVER.md, README and VPS proposal are preserved in owner-source-readback.json. No owner's DNS or provisioning script was executed.

The static state machine must distinguish these facts:

1. staged: original signed exact-main package, policy and complete inventory verified; immutable target bytes written and candidate proved. No serving or public acceptance yet.
2. origin-accepted/public-pending: under the per-profile lock and expected-current none, select the first candidate after complete controlled-origin byte/route/header proof. Journal source SHA, repository, profile/policy digest, signer key id, package/manifest digests, five-file inventory digest, previous=none and exact proof observations. Retain current for separately authorized TLS/DNS cutover. This state is never described as publicly live or a successful deployment. It authorizes no DNS write, ACME start or provider configuration.
3. public-accepted: a later fixed, profile-scoped acceptance/readback operation is bound to that same source, package, manifest, policy and current selection. It requires actual canonical public HTTPS with normal certificate verification, the complete public bytes/status/media/security headers, explicit canonical redirects, and the owner's bound DNS/TLS cutover receipts. A different current, policy, package or certificate/canonical mismatch refuses. The owner also supplies the prescribed two-network observations and low-TTL observation window. Only then may the consumer declare the first deployment accepted and retain it as an accepted predecessor.

The public acceptance operation cannot accept an uploaded boolean, arbitrary URL or caller-selected expected body. The existing actuator/controller family owns a fixed profile-derived public readback against the retained inventory: the target's fixed acceptance verb independently checks current and full canonical served bytes before recording public acceptance; the consumer separately retains actual DNS/TLS/network observations and references that target receipt. Public endpoint, redirect allowlist, time/body budgets and certificate policy are adopted independently, not learned from the artifact. No curl -k, changed hosts file, self-signed trust injection or staging certificate may stand in for normal public proof. The exact new verb/schema names await source qualification.

Before cutover, old public402 or unavailable production TLS leaves public-pending intact and returns a distinct not-ready status, not automatic rollback of a correct origin. Wrong signature/inventory/profile/current, candidate/origin byte failure or invalid serving configuration remains a failure. If an attempted first switch fails its required origin proof, remove only that unaccepted current selection under CAS, preserve failed release/intent and report actual empty/failed state. A public failure after DNS/TLS cutover is an incident held for observation and owner containment; it never reports success or silently retries activation. No new build can replace a pending first activation until the original operation has been explicitly reconciled.

Subsequent releases require an independently public-accepted predecessor, not merely an origin-pending release. Origin switch plus public acceptance may then be one observed consumer operation, but its separate facts/journals remain. A failed public proof is not an accepted successor. Rollback binds the exact failed current and accepted immediate predecessor, its original signature, manifest/package and complete bytes; it proves origin and public state again. First installation still has no release predecessor. DNS containment restoring the owner's prior records returns to the known disabled402 baseline, not a functioning release rollback, and remains outside this actuator's authority.

Qualification adds a first-origin fixture while public DNS still returns402: origin accepted, current retained, public state pending and no deployment-success result. Later exact public acceptance passes only after bound TLS/DNS conditions; no artifact re-upload/rebuild occurs. Negative controls cover accepting public-pending as a predecessor, arbitrary acceptance booleans/URLs, changed current/policy/package, wrong TLS or stale public bytes, DNS receipt for another host, and blind second activation after uncertainty.

## MEDIUM2: physically distinct site signer keys

Each site requires a physically distinct producer signing key and distinct key id. A shared manager's one key with scoped policy is not sufficient. Zero Employee admission must pin its own original signing public key/key id independently; it cannot inherit ProfRod's. ProfRod's profile must refuse Zero Employee's signer and Zero Employee's static profile must refuse ProfRod's signer, even where every other field, source SHA or payload byte agrees. Reject missing/duplicated/changed key ids and re-signed/re-encoded result bytes. Signature verification still uses original signed result bytes and the pinned owner verifier, followed by exact repository/main/class/command/tool/input/output bindings.

This is a design adoption predicate, not a claim Pomar currently supports multiple distinct site signers. Pomar owns the capability and separate mirror/class/caller admission. If distinct-key production is not available, static release readiness stays held; no borrowed key, scoped-policy substitution or disabling signature checks is allowed. Existing ProfRod signing/runtime behavior remains unchanged. New signer admission and consumer SSH authorization are distinct identities and grants.

## LOW1: bind Caddy serving and ACME preparation

The independently adopted static serving policy binds exact config bytes/SHA256, fixed Caddy executable/version/module identity, service user/unit and certificate storage. It verifies the effective config after adaptation, rather than searching for directive strings. It cannot contain reverse_proxy, file_server browse, arbitrary roots/routes, a callable admin API, dynamic upstreams or an artifact-provided config. Caddy serves only /, /index.html, /styles.css, /icon.svg, /robots.txt and /sitemap.xml from current/output/static. The root maps index.html explicitly. Other web paths return real404, including directory listings, source paths, hidden files, .git, release.json, operation journals and runtime/config data. ACME challenge handling is separately owned by the issuer on its prescribed public challenge endpoint; it never exposes a hidden artifact file.

For Zero Employee the canonical name is https://zeroemployee.org. HTTP apex, HTTP www and HTTPS www return301 to that apex preserving path/query. The website response header contract, including normal301 and404 responses, is:

- Server absent.
- X-Content-Type-Options: nosniff.
- Referrer-Policy: strict-origin-when-cross-origin.
- Content-Security-Policy: default-src 'none'; style-src 'self'; img-src 'self'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'.
- Permissions-Policy: camera=(), microphone=(), geolocation=().
- Strict-Transport-Security: max-age=3600, with neither preload nor includeSubDomains.
- Canonical published files: Cache-Control: public, max-age=0, must-revalidate.

The response's media type must agree with the pinned per-file contract; request Accept-Encoding:identity and refuse unexpected content encoding. The adopted config may compress ordinary client requests but cannot bypass identity-byte readback. Header comparison covers this exact security/caching contract, not nondeterministic Date/connection headers. Profile tests include unauthorized paths/hostnames, wrong redirects/CSP/HSTS, directory listing and dotfile/source exposure. Future header changes require a new explicitly reviewed serving-policy digest; no ProfRod header/config is substituted.

Let's Encrypt staging validation must precede production issuance. Separate issuer accounts/storage prevent a staging certificate from satisfying production TLS acceptance. The checked owner template currently names the production ACME directory; the required staging-first/budget/custody change belongs in its reviewed provisioning successor before readiness. The release actuator never triggers ACME by starting/reloading production Caddy or accepts untrusted certificates as a workaround.

The owner must adopt a numeric issuance budget and its enforcing supervision before first cutover: proposed first-install ceilings are two staging order attempts per hostname and one production issuance window of at most15 minutes, with no automatic second production window in24 hours. These are our operational ceilings, not claims about Let's Encrypt's provider quotas. Count issuer order/retry events, record actual starts/results and stop/hold at the bound; a start-count limit alone does not bound Caddy's internal retries. No bound/enforcing mechanism or no observable retry counts means TLS readiness is held. A changed/repeated production window requires owner review of retained failure and a new explicit authorization, not a new release invocation. Routine renewals need their own reviewed retry/window monitoring and must not be re-triggered by a site release.

For HTTP01 keep public80 reachable for challenges and redirects; TLS-ALPN01 requires public443. Both remain open in the owner's direct-site model, unlike ProfRod's Cloudflare-Origin-CA model. DNS01 is an alternative only with an already adopted issuer/provider and separately authorized DNS challenge; no DigiCert credentials or plugin are invented. Normal ACME network reachability, name/CAA readiness and owner-selected timing are required. Staging certificates are expected to be publicly untrusted and can only prove the staging issuance step, never public acceptance.

Certificate/account storage is persistent, site-specific, owned by caddy:caddy; private storage directories0700, certificate private-key/account-secret files0600. Public certificate files may be0644. Root owns serving/adoption policy and service definitions; zeroemployee-deploy cannot read private issuer material, modify the policy/storage or start a production service. No private certificates/keys leave the host. Native readback of actual service storage path, ownership/modes, pinned binary/effective config and issuer budget enforcement is required; this design does not attest any installed state.

Primary technical references consulted: https://caddyserver.com/docs/automatic-https and https://letsencrypt.org/docs/staging-environment/ . Caddy documents staging for testing and separate80/443 challenge reachability; this note adds stricter owner-controlled operational budgets rather than relying on provider rate-limit ceilings.

## LOW2: explicit static-only target model

Zero Employee's proposed VPS is a separate static-only host. It has no ProfRod deploy user, ProfRod sudoers rule or ProfRod authorized SSH key and no Hetzner API token. Its fixed installed actuator is admitted only for the Zero Employee static profile. Legacy default ProfRod dispatch and any foreign profile are refused on that target, including for its consumer. No ProfRod runtime/provider secrets, Node server, database or cron are installed. The independent operator-admin key and zeroemployee-deploy consumer key remain separate; the latter gets only its reviewed fixed restricted actuator capability.

The adopted target capability model is separate from preserving the tool family's default ProfRod behavior on existing ProfRod targets. A ProfRod-only target stays ProfRod-only; a static-only target stays static-only. Artifact arguments cannot enable a mode or a second site's policy, and no shared source namespace grants shared host authority. Include reciprocal cross-profile/consumer rejection tests before any target grant. Source development has no authority to create this VPS, attach keys, change firewall/DNS or replace a service.

## Pending owner and Council checks

The mandatory state/signature/serving/target requirements above close the design alternatives raised by Council; their implementation is not claimed. zeroemployee has been asked through msg-profrod-profrod-static-council181-cutover-acme-owner-contract-20261012-v1 to cross-check cutover boundaries and carry staging-first, actual issuer-budget enforcement and storage custody into its own provisioning successor. Missing owner return/adoption remains explicit. Pomar's distinct-signer support is separately owner-owned and unverified. Source PR target remains October14 conditional on design review and qualification, not a deployment date.

Council should delta-review this amendment together with unchanged SOW279/280 and the exact preserved review. Approved source280 remains unchanged; no new code, installation, production acceptance or paid/provider action occurred. All decisions and requests from this filing are recorded in this chain: yes.
