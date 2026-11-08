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
last_head_sow_repo: "1fa37c5fea5f77383df508f182c82a1091d89dba"
last_host: "matormini"
n: 279
lifecycle: "DESIGN-MEMO"
work_repo: "rodriveracom/profrod-site"
work_worktree: "/Volumes/AIPEMedia1/code/profrod-site-recovery-20261003/continuation/opportunity-ecosystem"
branch: "profrod/platform-checker-hardening-20261012"
last_head_work_repo: "0c44d8f7afbd5d7db9e5d56f68a01c0907c857f5"
supersedes: "PROFROD-SOW-278-premerge-newsroom-receipt-and-consumer-gap.md"
requested_by: "Architect msg-architect-20261012T214511Z-229fc3: generalise existing package/controller/activate-v2 with a static-site profile; send design to Council, then PR."
abweichung: "SCOPE-CHANGED"
restaufwand: 4
next_three_acts: ["Council reviews this explicit-selection and cross-profile authority design; retain actual findings before implementation.", "Extend the existing package/proof/controller/actuator and qualify legacy equivalence plus static negative controls; target source PR October14.", "Deliver the released consumer interface and target preparation matrix to zeroemployee, which supplies its own consumer/key; no target/DNS/credential action before separate adoption."]
ledger: []
---

# Static-site profile in the existing deployment path

This is a design, not implemented tooling or target readiness. Architect's commission requires existing package/controller/activate-v2 tools to gain a Caddy static-site profile, with ProfRod behavior preserved. No parallel actuator, copied deployment credential, server creation, DNS/Vercel write or activation is authorized. Design review is requested tonight October12; the target qualified source PR date sent to Architect is October14, conditional on the review outcome. Source280's approved head remains unchanged.

## Explicit profile and authority separation

The default path remains the existing ProfRod static/SSR profile, including legacy schema, package frames, gate/public-input/migration bindings, loopback runtime, candidate/service behavior and rollback. Static selection must be explicit in independently adopted host configuration; absence of a compiled handler never selects it automatically. The same package/proof/controller/actuator command family dispatches the selected profile. No artifact-supplied profile, root path, executable, username, unit name, trust key, target hostname or shell command can override that configuration.

A separately adopted static profile binds a stable profile id, exact repository and refs/heads/main, admitted build command/class/mirror and tool pins, signing public key/id, consumer identity, target identity and an administrator-owned serving/activation policy. Proposed schema name is hetzner.static-site-profile/v1; it is not available yet. A shared Pomar manager is eligible only through a deliberate owner admission with independently scoped signer policy; no ProfRod signer binding is inherited by inference. Council should flag if the commission requires physically distinct signing keys rather than separate independently adopted trust bindings. zeroemployee supplies its own consumer/key. Its new class/mirror/caller admission remains Pomar-owned.

Root resolves a profile id only from a regular administrator-owned policy in a fixed directory, refusing symlinks, writable policy/ancestors, unknown fields and arbitrary paths. Static ids cannot name profrod or overlap the legacy root/locks. Every non-root sudo caller is matched to the policy's deployment identity; this check is necessary because the existing ProfRod sudoers grants the actuator broadly. A ProfRod deploy caller must not gain another site's scope by passing a new profile argument. Target provisioning installs a separately reviewed static consumer sudoers rule. It never lets an upload supply command text or run code as root.

## Artifact and producer/consumer interface

Existing package-v1 and pomar-proof-v1 acquire an explicit static branch; the default ProfRod branch remains intact. The proposed static package schema is separate from profrod.hetzner-package/v1 and binds profile/repository/source, original signed CI result, independently retained input and output hashes, and the complete sorted inventory of static paths/lengths/SHA256. Exact schema spelling and wire fields are review decisions, not yet adopted. CI signature is verified from original signed bytes using the admitted policy, then repository/main/SHA/class/command/tools/inputs/output are checked; a changed or refused result never becomes an accepted package.

Static packaging takes a qualified output directory from zeroemployee's own build; it does not assemble ProfRod SSR placeholders or include our runtime/providers/database/cron. Only inventoried static files are transferable. Refuse links/devices, absolute/parent/backslash/control paths, duplicate/file-parent collisions, extras, missing/corrupt bytes, forbidden secret/source metadata paths, unknown schemas and excessive file/count/expansion budgets. No path may escape the explicit output root. Reuse existing hard transport/expansion ceilings; policy can tighten them, never increase them. The actual five-file release must be measured/fully inventoried rather than inferred from a ZIP or code checkout. Neither remote build nor a partial output is a fallback.

The host reconstructs a single complete target archive from verified output and exact tracked source assets where applicable; it independently verifies every byte and the transport digest. A static target needs no Node application runtime. Package/controller keep intent records scoped by profile plus source/artifact identity, recheck that repository's current main and target predecessor before writes, and resume the same operation after ambiguity. Independent profiles must not share release/current/previous locks or durable intents.

A consumer command must ship inside or beside the accepted signed release as a self-contained verified tool with a literal help/doctor/status/deploy/readback/rollback interface, stable exits and declared prerequisites. It cannot require source Make targets or npm installation. Implement that by packaging the existing controller/consumer logic and dependencies, not a second deployment implementation. Doctor is noninteractive/read-only and separates missing tool, signature/policy, target/config, identity and readiness facts. Private SSH/Cloudflare configuration stays on the consumer host, never guest/artifact/source. No installed tool or new broker/feed adapter is claimed by this note; packaging/adoption must be proven.

## Caddy activation and served-byte proof

Static releases live in a distinct immutable administrator-owned release tree with a current symlink and protected operation journal. Caddy's adopted config points at current's static root. Candidate validation uses its own temporary loopback-only Caddy process/unit, fixed pinned executable and profile-derived paths, unprivileged runtime user, bounded resource limits and no shell. It must not reload or stop ProfRod's service or change a shared Caddy config. Provisioning the site's TLS/config is a separate administrator operation after readiness.

Under the profile's expected-state lock, verify the observed current/predecessor, archive identity/inventory and explicit readiness before staging. Before switch, GET every inventoried served file from the candidate with bounded bodies and identity encoding; compare actual bytes and agreed media/status/route behavior to the inventory. Deterministic index.html-to-root routes are explicit; redirects may stay only within the adopted candidate/site origin. A mere200 or file-present check is insufficient. Static file content is never executed by the actuator.

Switch current atomically only after complete candidate proof. Verify served bytes again through the origin, retaining predecessor. Public consumer readback uses the canonical site's HTTPS through Cloudflare, validates the same expected bytes/routes/headers and performs the independently admitted cache purge; cached predecessor bytes are failure, not success. Identical artifact bytes may not independently reveal a Git revision, so combine target's locked exact manifest/current readback with public byte proof rather than inventing a public version.

Rollback requires the exact failed current, independently accepted predecessor manifest/package and complete retained bytes, under the same per-profile CAS lock. Refuse a foreign/stale predecessor or uncertainty. Return to the prior immutable release, prove its origin bytes and then its public/edge state; retain failed release and intent. Never rebuild or infer acceptance while rolling back. A static current and predecessor cannot overwrite another site's state even if source SHAs happen to coincide.

## ProfRod equivalence and the review question

Replay fixed legacy fixtures through unchanged/default profile selection and compare package bytes/schema, validator decisions, controller source/input/intent semantics, actuator argument/status schema, filesystem/CAS/candidate/rollback results, and runtime/redirect/cache/health responses byte-for-byte where inputs are fixed. Run all existing source/runtime/actuator tests plus normal full source gates. No disabled quality/publication/credential gate, raised budget, substituted artifact or new default is allowed.

The actuator's truthful self SHA necessarily changes if its code gains dispatch; it must not report an old binary fingerprint. Its reviewed hash/policy adoption is a version change, not permission to change ProfRod behavior. Council should explicitly assess this fingerprint-only adoption boundary against the operator's byte-identical-behavior requirement; otherwise preserve every default behavioral contract. No installed actuator replacement is performed during source development.

## Qualification matrix and handoff

Require both positive complete static staging/readback/activation/accepted-predecessor rollback and negative controls for wrong repo/main/profile/signer/class/consumer, unauthorized cross-profile dispatch, substituted inputs/output, malformed/extra/oversized/traversing/linked files, writable policy, staged-destination collision, stale CAS, failed candidate byte/route readback, post-switch origin/public mismatch, wrong predecessor and uncertain write. Prove rejection before mutation for all preflight failures. Verify candidate cleanup involves only its own unit/group, and failure leaves the prior serving release unchanged. Replay old gzip/new framed Brotli and all legacy ProfRod behavior fixtures separately.

Source target is October14 after design findings are resolved. The readiness handoff to zeroemployee includes the actual consumer release/tool/signature, build and target profile/schema/hash, fixture and native qualification, pending owner admission/tool pins, independently adopted public SSH key and console host fingerprint, Caddy/TLS/firewall/cache plan and first deployment/rollback/readback predicates. Server creation remains not-ready until those concrete owner facts are available. Actual target adoption, keys, signer/class and new VPS are separate roles; source completion does not grant them.

All decisions and requests from this design are filed here: yes. The live/default ProfRod profile and approved source280 are untouched by this filing.
