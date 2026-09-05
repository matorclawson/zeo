---
sow: ducktyper-engine-release-hardening
n: 8
schema_rev: 17
project: ducktyper
status: BLOCKED
lifecycle: ESCALATION
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: 54f5ceeb
done_when: 'Operator chooses a font transport consistent with repository visibility, the chosen transport serves all six manifest-identical files, a successor engine tag completes the full release workflow at exit zero, and its GitHub Release publishes.'
restaufwand: 2
abweichung: DISCOVERED-WORK
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'operator approval and new-release directive 2026-09-04; operator completion of the asset-key bootstrap 2026-09-05'
branch: principal/dtp1/v014-font-transport-incident-sow-20260905
depends_on:
  - 'sow: ducktyper-engine-release-hardening-SOW-07-deploy-key-bootstrap-held'
  - 'ruling: RULING-424'
issue_first: true
last_head_sow_repo: 08d62e5758c5a774721ac49213abb062d0cc427d
last_head_work_repo: a0e9befefb4df457445f4c28a81c1638a07c9089
last_host: matormini-01.local
open_questions:
  - id: q1-font-transport
    question: 'Should the six OFL font files ship through a new public dedicated font repository/release, preserving the filed public-transport contract, or through an authenticated Release on the existing private DuckTyper repository?'
    requested_from: OPERATOR
    status: OPEN
next_three_acts:
  - 'Operator answers q1-font-transport on org issue #412; no tag or repository is moved while the fork is open.'
  - 'Principal implements and proves the selected transport, publishes the six exact manifest-matching files with license texts, and cuts the next immutable patch version because engine/v0.1.4 cannot change.'
  - 'Principal requires a green tag-owned attestation and GitHub Release, provisions the copy-mode operations worktree, and renders the fresh acceptance slate.'
sow_worktree: /private/tmp/org-dtp1-v014-font-transport-incident-sow-20260905
work_worktree: /private/tmp/ducktyper-dtp1-engine-v014-cut-20260905
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: 'The filed workflow requires a public font-pins/v1 release, but no such tag or Release exists and both candidate existing repositories are private; choosing private authenticated transport versus new public repository changes the contract or topology.'
supersedes: 7
ledger:
  - claim: private-asset-credential-conjunction-complete
    state: SHIPPED
    commit: ducktyper@a0e9befefb4df457445f4c28a81c1638a07c9089
    check: 'GitHub lists DUCKTYPER_ASSETS_DEPLOY_KEY, fingerprint SHA256:gewbGFGZS627TNhVKpV5Q/GRuuOMPVCds00lvm1ufXM and proven tag object 611f61ccccb86e7b59964e06273c36d768abc662; Operator first run clone-proved and second run returned the idempotent no-op.'
    gate: 'Live Make target execution on the rodriveracom host'
  - claim: engine-v014-is-immutable-red-and-unpublished
    state: HELD
    commit: ducktyper@a0e9befefb4df457445f4c28a81c1638a07c9089
    check: 'Actions run 33941945923 passed asset materialization and immutable release identity, verified all four JetBrains files, then failed with curl exit 22 on the first Space Grotesk URL; no GitHub Release exists.'
    gate: 'Forward-only successor release after q1'
---

# DuckTyper engine release hardening SOW-08 — v0.1.4 font transport fork blocked

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** BLOCKED · **Lifecycle:** ESCALATION

## Outcome

The private asset credential is complete and behaved exactly as designed. The
Operator ran `make assets-deploy-key-bootstrap` on the localhost carrying the
`rodriveracom` authority. The first run registered the read-only deploy key,
stored the encrypted DuckTyper Actions secret, clone-proved asset tag object
`611f61ccccb86e7b59964e06273c36d768abc662`, and deleted the obsolete empty
token. The second run returned the intended no-op.

Principal then cut annotated tag `engine/v0.1.4`, tag object
`24342e26d1622c0128dc27288f76eb803aaed266`, peeling to exact reviewed trunk
`a0e9befefb4df457445f4c28a81c1638a07c9089`. Actions run `33941945923`
proved checkout identity, dependency installation, locked asset
materialization and immutable release identity. It failed before the repository
gate at the first Space Grotesk download. No GitHub Release was published and
the tag will not move.

## Measured cause

The workflow requests six files from a claimed `font-pins/v1` GitHub Release.
Live GitHub state contains neither that tag nor that Release. All six source
files under `SA_Media/source/fonts` independently match their committed
`fonts.manifest` SHA-256 values exactly, so the failure is transport absence,
not uncertain font identity.

The absent transport exposes a contract fork that earlier green source gates
could not see. Both `rodriveracom/ducktyper` and
`rodriveracom/ducktyper-assets` report `visibility=PRIVATE`. A GitHub Release
inside either repository is therefore not the public transport SOW-05 and the
v0.1.4 changelog claim. Authenticated `gh release download` could make the
private shape work, but doing so changes that contract. A new public font
repository preserves it, but changes repository topology. The SVG-only
`ducktyper-assets` repository is not a lawful font-binary store.

## Required decision and forward-only rule

Operator chooses exactly one:

1. **Public dedicated font transport:** create a narrowly scoped public font
   repository/release holding the six exact files and their Space Grotesk and
   Source Serif OFL texts. CI retains digest verification and requires no
   credential for this transport.
2. **Private authenticated DuckTyper Release:** publish `font-pins/v1` in the
   existing private DuckTyper repository and change the workflow to use its
   own `GITHUB_TOKEN` through the Release API. Digest verification remains
   unchanged, but the durable record must correct “public” to “private
   authenticated.”

`engine/v0.1.4` stays immutable and red under either choice. The repair lands
on reviewed trunk, gains a new changelog entry, and cuts the next patch tag.
No tolerance, digest, font identity, or external asset predicate is weakened.

## Resume pointer

Coordination and the Operator decision belong on org issue #412. Master and
Sparring remain paused; they inherit this SOW and the failed run rather than a
reconstructed summary. All decisions, incidents and requests are durable here
or in linted issue envelopes: yes. No rotation is authorized.
