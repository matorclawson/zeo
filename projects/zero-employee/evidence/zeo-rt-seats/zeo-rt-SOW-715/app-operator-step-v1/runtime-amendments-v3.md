#715 v3: selected App scope and explicit fork credential

Design delta only, no implementation/credential/provisioning. Governs over v2
at88332dd0 where different; old files remain unchanged. Council
zc-rt715-v2-8833-design-v1 closed every P1 and most P2s, with N1/N2 still open.
zc-rt715-n2-amend-v1 now defines the personal-phase exception. Runtime's N2
incompatibility report was confirmed against current GitHub docs, not resolved
by inventing a read-only personal collaborator role.

## N1 exact Runtime App repository selection

Runtime's ORG provisioning App installation MUST be Only select repositories,
never All repositories. Read back repository_selection=selected and the complete
paginated reachable numeric-id list through its own installation. Compare with
the Runtime operation journal's exact created-and-currently-authorized repository
ids for that installation/owner. Any extra foreign id, incomplete page/read or
unknown ledger projection is HOLD before effects. Selected existing governance
App access remains the separately reviewed operator UI step fromv2, not permission
to widen the Runtime App. No automatic All-repositories fallback.

First installation's expected set is empty. Its ability to create with selected
scope and receive access to that new repo is a REQUIRED first-case live proof,
not assumed from docs or a fixture. The explicit requested create is journalled;
afterwards its actual positive repo id must be the sole new reachable id.
Persist the response/id before readback. If GitHub does not grant reachability,
HOLD the owned partial operation; do not re-create, auto-adopt, delete or broaden
selection. A fixture may prove this refusal protocol, never the API capability.

On manual transfer, update eligible installed scope only from the same numeric
repo's owned transfer receipts; retain original Runtime creation provenance.
A destination profile's selected repo ids must still be Runtime-created and
operator-admitted, never an arbitrary existing repo discovered by name. No local
editable allowlist is authority; same reviewed Runtime/Ledger store/projection.
Actual selection, expected-created set and first-case reachability are null today.

## N2 token type, observable rights and actual blast radius

Proposed fork credential: a CLASSIC PAT, exactly scope repo, NO workflow,
admin:org, delete_repo, admin:public_key or other extra scope. The fork operation
does not push new workflow files; bootstrap is the org App's one approved main
commit. The token stays in the distinct protected zeort file fromv2, never501
readable and never borrowed from gh-matorclawson. Token creation and its blast
radius require explicit Architect/operator approval; NONE is claimed here.

At EVERY start read authenticated actor id261499607/matorclawson, X-OAuth-Scopes
normalized exact set{repo}, and actual canonical repo permission. Scope header
missing/unreadable/wrong type or any extra scope HOLDs. Do NOT claim fine-grained
PAT permission introspection: that API is not available, and it cannot reach
another user's private repository in this topology. Classic PAT scope metadata
IS observable; no key bytes are printed, inspected by an agent or journalled.
Operator-issued token type/custody provenance is a required separate receipt.

Blast radius, stated plainly: write to EVERY repo matorclawson can push to,
including all served fork PR heads and, after personal transfer, canonical
unprotected branches. The protected Runtime host concentrates that power.
Custody does not reduce the token's GitHub scope. No deployment, protected-main
bypass, new App grant or role is approved by Council's technical acceptance.

ORG phase requires actual read-only canonical role. PRIVATE PERSONAL phase
cannot have a read-only collaborator: GitHub permits collaborators write.
Council zc-rt715-n2-amend-v1 accepts WRITE there only after ALL actual API proofs:
active main ruleset, EMPTY bypass_actors, required PR, council/approve producer
integration_id5289508, non_fast_forward and deletion; rules/branches/main agrees;
private plan eligible. The same-name matorclawson fork-only lane rejects canonical
branch heads. Tag/release automation is MAIN-ONLY, never tag/release-triggered;
read back the actual reviewed workflows/consumer source. If not provable, HOLD.
Classic PAT and any personal transfer still require the Architect/operator's
explicit decision; Council's amendment is not that grant. Missing full bypass
map or main-only automation proof cannot become READY_ENFORCED.

[GitHub personal repository roles](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/repository-access-and-collaboration/permission-levels-for-a-personal-account-repository).

## N3/N4 actual privileged-custody and operator-capability inputs

Custody receipt must enumerate actual root/UID0 access, SSH public fingerprints,
sudo-to-root/sudo-to-zeort principals and effective command grants, systemd/unit
control, and key-reading process/service identities on zeo-internal-production-01.
Operational App/PAT reader is zeort; operator root is explicit break-glass, not
pretended nonexistent. No501 seat obtains a general sudo-to-zeort/key-export
capability. Actual list is UNBOUND pending operator one-time audited setup.

The708/709 operator-capability issuer, protected holding custodian/location,
profile/ref, lifetime and operation-bound receipt are mandatory first-case inputs.
They are NULL today. Tailnet/SSH/shared501 seat identity cannot fill them. The
CLI refuses before effects while absent. No newly invented signing key or
borrowed692 Broker/session proof substitutes for the adopted operator API.
The CI release signer is separate from Runtime provisioning, K1 and deploy keys.

## N5/N6 installed admission and operator transfer checklist

For Council admission bind the config MERGE commit and actual content byteSHA256
of deploy/config-v1.json at that commit, the installed root-owned0644 file's
identical SHA256, health's installed version/source, and an actual doctor coverage
PASS for this repo. A Git blob SHA1 is not the file SHA256. Transfer also binds
compiled RenamedRepos binary/source and old ready-row disposition. Council's
unprotected-allowance policy/doctor implementation and Architect per-repo ruling
remain Council-side prerequisites, not current Runtime receipts.

Operator transfer checklist, replacing impossible pre-transfer Runtime proof:
confirm destination eligible plan and ability to grant matorclawson access;
perform manual transfer; restore/accept the destination collaborator access;
then Runtime reads actual role/rules/fork/private/parent identity and either
keeps a surviving same-name fork or re-creates only on proved deletion. No
claim of pre-creating access on a nonexistent destination repo. Any loss/unknown
or ineligible role/rule outcome is HOLD, not a suffixed fork or automatic delete.

Scope of reviews stays explicit: v2 P1 closure and D1 artifact adequacy are not
v3 source approval or live provisioning. Planned N1 empty/extra/unreachable tests,
classic-scope/actor/role and every post-transfer rule refusal must run in the
implementation owner's isolated fixtures. No real private repo/App/PAT/seat,
server root or Studio act was performed by this design delta.
