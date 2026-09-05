---
sow: ducktyper-engine-release-hardening
n: 7
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: cee6b774
done_when: 'DuckTyper PR #128 merges, make assets-deploy-key-bootstrap exits zero under one subject with admin permission on both repositories, the authenticated clone proof matches the immutable asset lock, and engine/v0.1.4 attests green and publishes.'
restaufwand: 2
abweichung: DISCOVERED-WORK
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'operator directive 2026-09-05 that Make must perform the complete private-asset credential setup without manual secret handling'
branch: principal/dtp1/assets-deploy-key-bootstrap-sow-20260905
depends_on:
  - 'sow: ducktyper-engine-release-hardening-SOW-06-v014-private-asset-ci-held'
  - 'sow: single-asset-store-SOW-07-asset-lock-integration-shipped'
issue_first: true
last_head_sow_repo: ba7cad05689f349b529aecb6b19d200537c69e63
last_head_work_repo: 7f093db9b3b6731955ed6233907fdff2acfba77d
last_host: matormini-01.local
next_three_acts:
  - 'Operator merges DuckTyper PR #128 only at exact reviewed head 7f093db9b3b6731955ed6233907fdff2acfba77d.'
  - 'An authenticated GitHub subject with admin permission on both rodriveracom/ducktyper and rodriveracom/ducktyper-assets runs make assets-deploy-key-bootstrap; require its real clone proof and second no-op run at exit zero.'
  - 'Principal cuts engine/v0.1.4 from the resulting merged trunk, requires green tag-owned attestation and GitHub Release, then provisions the copy-mode release worktree and renders the fresh acceptance slate.'
sow_worktree: /private/tmp/org-dtp1-assets-deploy-key-bootstrap-sow-20260905
work_worktree: /private/tmp/ducktyper-dtp1-assets-deploy-key-bootstrap-20260905
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: 'The available GitHub subjects matorclawson and profrod-ai can read the private asset repository but cannot administer its deploy keys; the target refuses before mutation, and no available credential can lawfully grant itself that missing repository permission.'
supersedes: 6
ledger:
  - claim: make-owns-private-asset-credential-lifecycle
    state: HELD
    commit: ducktyper@7f093db9b3b6731955ed6233907fdff2acfba77d
    check: 'make assets-deploy-key-bootstrap performs key generation, read-only deploy-key registration, encrypted Actions-secret storage, public fingerprint registration, exact-lock authenticated clone proof, legacy empty-token cleanup and idempotent repeat; rotate=1 is the only rotation path.'
    gate: 'DuckTyper PR #128 merge and authorized live execution'
  - claim: credential-bootstrap-refuses-before-partial-mutation
    state: HELD
    commit: ducktyper@7f093db9b3b6731955ed6233907fdff2acfba77d
    check: 'Under matorclawson, make assets-deploy-key-bootstrap exits nonzero after naming missing admin permission on rodriveracom/ducktyper-assets; post-probe secret and variable census remained unchanged.'
    gate: 'Real negative permission control'
  - claim: release-ci-consumes-repository-scoped-key-with-independent-public-identity
    state: HELD
    commit: ducktyper@7f093db9b3b6731955ed6233907fdff2acfba77d
    check: 'The workflow derives the stored private key public half, compares its SHA-256 fingerprint to a separate Actions variable, pins GitHub published ED25519 host bytes, and clones only the asset repository before the existing tag, commit, manifest and asset checks.'
    gate: 'Green engine/v0.1.4 tag-owned attestation'
  - claim: exact-head-source-and-release-shaped-gates-green
    state: HELD
    commit: ducktyper@7f093db9b3b6731955ed6233907fdff2acfba77d
    check: 'make verify-ci exited zero with assets/v0.1.1 materialized and all ten fonts matching fonts.manifest; the full provisioned pre-push gate independently exited zero and origin resolves the branch to exact head 7f093db9b3b6731955ed6233907fdff2acfba77d.'
    gate: 'Protected PR checks and merge'
---

# DuckTyper engine release hardening SOW-07 — deploy-key bootstrap held

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** HELD · **Lifecycle:** HANDOVER

## Outcome

DuckTyper PR #128 is open at exact head
`7f093db9b3b6731955ed6233907fdff2acfba77d`. It replaces SOW-06's manual
fine-grained-token procedure with one Make-owned, repository-scoped deploy-key
bootstrap. The Operator no longer creates a token, copies private bytes, or types
an Actions secret value. The script generates the key in a mode-0700 temporary
directory, registers only its public half with `rodriveracom/ducktyper-assets`,
stores the private half directly through `gh secret set` on DuckTyper, proves it
can clone the exact immutable locked release, and destroys the local temporary
bytes on exit.

The empty `DUCKTYPER_ASSETS_READ_TOKEN` is not evidence of a configured secret.
It remains untouched while the successor is held and is deleted only after the
new deploy key, fingerprint and authenticated clone proof all exist.

## Algorithm and invariants

The setup is one fail-closed transaction with a repair-forward repeat:

1. Parse and validate the repository, semantic asset tag, tag object and commit
   from `ducktyper-assets.lock.json`.
2. Require the active GitHub subject to report `permissions.admin=true` on both
   the asset source and DuckTyper consumer before any credential mutation.
3. If exactly one owned deploy key, its public fingerprint, encrypted consumer
   secret and clone-proof variable already form the complete state, return zero
   without rotating anything.
4. Otherwise remove only state carrying the script's fixed owned title, create
   one ED25519 keypair, and register it read-only on the asset repository.
5. Stream the private half into DuckTyper's encrypted Actions secret without
   printing it. Store only the public SHA-256 fingerprint as an Actions variable.
6. Clone through strict SSH host-key checking, fetch the exact locked annotated
   tag, and require both tag-object and peeled-commit identity to match the lock.
7. Record the proved tag object, verify all remotely observable state, delete the
   obsolete empty token, and erase the temporary directory. `rotate=1` is the
   explicit rotation input; every other repeat is idempotent or repairs partial
   state forward.

Release CI performs the corresponding consumer proof: it derives the stored
private key's public half, compares its fingerprint to the independently stored
variable, uses GitHub's published ED25519 host key instead of trusting a dynamic
scan, and then passes the clone into the already-landed byte-level asset lock and
copy-materialization gates.

## Verification and the remaining external fact

`bash -n` and `git diff --check` passed. The complete `make verify-ci` gate exited
zero after exact `assets/v0.1.1` link materialization and manifest-matching font
provisioning. Its browser matrix loaded the real brand fonts and completed every
Compose fixture. The protected pre-push gate independently repeated the full
provisioned repository gate and pushed the exact commit named above.

The happy-path external mutation has not been attested. Both GitHub subjects
available on this host were measured: `matorclawson` and `profrod-ai` can read the
private asset repository, but its deploy-key administration endpoint is denied.
The strengthened target therefore refuses before mutation. A repository
credential cannot safely or lawfully grant itself the repository-admin authority
needed to install a deploy key; claiming otherwise would turn missing authority
into hidden partial state.

This is the only remaining setup dependency. Once an already-authorized subject
is available, the entire mechanical act is exactly:

```text
make assets-deploy-key-bootstrap
```

No secret value is created or stored by hand.

## Resume pointer

Code review is DuckTyper PR #128. Coordination is org issue #412. No
`engine/v0.1.4` tag may be cut until PR #128 is merged and the target's live
authenticated clone proof exits zero. Master and Sparring remain paused; this SOW
preserves their catch-up boundary without inventing either review.

All decisions, requests, incidents and findings this session are filed in this
SOW chain or as linted envelopes on issue #412: yes. Chat contains only
Operator-addressed envelopes. No rotation is authorized.
