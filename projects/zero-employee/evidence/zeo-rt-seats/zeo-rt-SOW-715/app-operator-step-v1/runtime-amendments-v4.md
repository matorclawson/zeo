#715 v4: loaded-config proof and remaining P3 corrections

Created: 2026-10-17 · Last-updated: 2026-10-17 · Status: DESIGN
sow: zeo-rt-SOW-716 /715. Add-only over v3 atcb72f850. Council
zc-rt715-v3-cb72-shape-v1 agrees shape, no P1/P2 left; these P3 amendments govern
where different. This is not credential/provisioning or installed source approval.

1. Complete selected-repository pagination MUST reconcile total_count with actual
unique numeric ids and expected journal set. Short pages or count mismatch HOLD.
After transfer, DROP the transferred numeric id from the original org App's expected
eligible selected set. Preserve creation provenance separately; the destination's
own installation scope is independently checked if one is admitted. No auto-adoption,
All-repos fallback, name-based replacement, or disappearance treated as success.

2. Classic PAT exactly repo scope blast radius includes READ of EVERY private repo
matorclawson can access, as well as WRITE to every repo it can push, including fork
heads and unprotected personal canonical branches. No workflow/extra scopes. This
is an explicit proposed concentration of authority requiring Architect/operator
approval; no token is created/read/exported here. Technical shape agreement grants
none. Scope/type/actor/rights checks remain mandatory before every operation.

3. Installed config content SHA256, merge commit and doctor PASS are necessary but
not sufficient: doctor reads the FILE; it does not prove restarted serve loaded it.
Perform an actual request through installed zeocouncil precheck -> /v1/precheck,
for zeroemployeeorg/rasa-mantle-tools with the admitted rasa-mantle/... prefix and
actual repo_id pin. The response must not be unlisted_repo or prefix; actual rules
must apply to that numeric id. Retain the whole response, installed command/version,
operation/identity binding and any other refusal. This is only loaded-config proof,
not successful source approval, merge, token authority or provisioning READY.
health/v1 supplies VERSION, no source field. Bind actual artifact/source through
its separately admitted receipt; never invent a health source property. Config,
compiled RenamedRepos, ready-row disposition and transfer checks from v3 persist.

4. First-case collaborator invitation acceptance is done by the OPERATOR in the
GitHub UI after transfer. It is an explicit credential act, not implicit Runtime
use of the proposed PAT. Record actual accepted actor/repo id and subsequent role
readback; pending/unknown invitation HOLDs. Do not accept programmatically without
a separately admitted operation-bound capability and explicit grant.

No code/service/App/key/PAT/repo/seat/transfer/invitation/production/Studio act was
performed. The initial live empty-set/reachability proof, actual privileged custody,
708/709 issuer/location/lifetime/operation receipt and private-rule/plan proofs are
still null/unbound. The first case remains uncreated. This note changes no old
receipt or source. Implementation and independent isolated refusal fixtures belong
to Seats; no fixture can prove GitHub's live capability or operator consent.
