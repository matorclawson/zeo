# Architect reliability commission: development review

A Principal command expired while its execution continued. Restoring the
conversation did not establish process termination, recover outstanding
obligations, or authorize replacement execution. This commission implements a
durable Architect interaction and fenced recovery path while preserving unknown
outcomes and keeping unrelated work responsive.

## Implemented behavior

- Durable drafts, delivery and reply reconciliation distinguish queued, accepted,
  unanswered and uncertain interaction across reconnects. Architect inspection
  exposes organization/project topology, obligations and execution evidence.
- Provider startup, restoration, endpoint retirement, callbacks and shutdown use
  bounded waiting and incarnation ownership. Caller timeout does not release
  unresolved process custody or silently start a replacement.
- Standing recovery uses canonical commission/generation checks, durable operation
  identities and the existing Operator approval/revocation journal. Stale work
  cannot commit through the protected checkpoint boundary; unknown outcomes remain
  held rather than replayed.
- Exceptional recovery connects existing protected approval, reservation and
  registration mechanisms. It does not grant authority merely by loading a policy.
- Isolated native preparation reconciles retained allocation, acquisition and
  guest records. Diagnostic admission preserves historical accounting while using
  a separately authorized finite window, monitored net parent-space decline,
  absolute free-space floor, reserves and the unchanged 6 GiB memory gate.

## Provenance and evidence custody

This is a publication projection of local development source
`eab2b32b1b46989eee514de90f52275e72d21145`, based on remotely preserved
`df65a6c714497e45f1b7b7ed8f25824173de0caa`. The original 198-commit development
history remains unchanged in its original worktree and a private Git bundle.
Its operational evidence is not made reachable from this publication commit.

All 234 changed code, schema and release-fragment paths and all 47 administrative
scripts are byte-identical to the development source. Seven technical design
documents are also retained unchanged. The scripts include exact machine and
artifact pins: they are historical, narrowly scoped administrator continuations,
not portable setup commands or fresh execution authority. Do not run them during
review. The implementation has not been split into partial feature branches.

504 operational evidence and custody-document paths are withheld from GitHub.
They include host/workspace inventories, runtime observations and raw validation
logs. Their original bytes, path/size/SHA256 inventory and failed as well as
successful observations remain in private local custody. Links in historical
design documents to those records refer to that retained evidence, not newly
published artifacts. A reviewer can request the relevant redacted evidence through
the Operator; the original bundle must not be uploaded as a PR attachment.

The outgoing history was inspected for credential markers, tokens, key material,
mailbox records and large artifacts. Private-key marker matches were rejection
fixtures, not private keys. No credential payload or raw mailbox record was
identified for publication. Required machine-specific script pins and synthetic
test identities remain; private operational records are excluded. Pattern scans
are supporting review, not a guarantee that every possible secret format exists
in their rules.

## Validation and limitations

| Layer | Exact revision and actual result | Limit |
| --- | --- | --- |
| Linux development | `730ff9b6b02c72511d092b6527effdd885347d48`: focused race tests, full `make verify`, and 13 memory-gate cases recorded exit 0 in the isolated development venue | Development evidence, not a trusted publication receipt for this projection |
| Darwin build | Same source: Darwin arm64 bootstrap cross-build passed | Does not establish Darwin runtime behavior |
| Native diagnostic | Same source: retained guest returned `arm64` and matching nonce/status acknowledgement; supported stop and Tart stopped readback observed | Foreground completion evidenced; wrapper normal exit and universal descendants not independently attested |
| Evidence reconciliation | `eab2b32b1b46989eee514de90f52275e72d21145`: 72 protected records, 14 distinct command hashes and four accounting samples reconciled; independent review passed | Read-only reconciliation, not another diagnostic execution |
| Native containment qualification | Eight required categories mapped; restricted transport, privilege/GUI, RPC closure, tamper and adversarial cleanup proofs remain | Incomplete; no accepted native venue disposition |
| Live activation | Not performed by this development publication | No deployment, signing, canonical authority change or automatic replay authorized |

Code under `internal`, `cmd`, `contracts` and `protocol` is unchanged between the
tested `730ff9b` and development `eab2b32`. The publication projection nevertheless
has a different tree and commit identity. Its exact-source full gate must pass
through the trusted controller before the existing publisher may publish it.
Do not reuse an ancestor's signed receipt or claim this projection already passed.

Recorded log SHA256 values for source `730ff9b`:

- Focused race: `035c044b729fbd144b1ccde8e8572d6016ab52e1887ddd6b01f180b342ea8d00`.
- Full gate: `d6b514ed8f5333e476b99878144b428a74d34c6a0fc11661690d5f2b5e070772`.
- Darwin build: `fccab159257ada9c12754fca7addbcef634e94a653530e05932e7107d7f8e4b0`.
- Memory cases: `d061991affc838c13d84ec74a909eeb0324a984a4709c702204058506cb8b497`.

The latest diagnostic window expired. Its observed 16 KiB maximum net decline is
an unattributed shared-parent change, not measured commission writes. Neither its
unused allowance nor successful acknowledgement authorizes a repeat invocation.

## Review slices and dependencies

Preserve this complete development projection first; use these as review passes
within the draft PR, not a prerequisite to publication or a demand to rewrite it.

1. Architect interaction and read-only projections: `operatorinteraction`, CLI,
   organization/operator/outcome inspection and schema additions. Review durable
   unanswered/unknown semantics before the recovery UI integration.
2. Provider lifecycle ownership and bounded shutdown: `lifecycle`, `boundedtool`
   and service supervision. Establish incarnation fencing and custody retention
   before reviewing replacement execution.
3. Standing recovery and canonical checkpoint fencing: `standingrecovery`,
   organization guards and Operator policy admission; depends on slices 1–2.
4. Exceptional recovery adapter and production reservation: `custodianrecovery`,
   relay/service integration; depends on slices 2–3 and preserves existing authority.
5. Native controller/proof boundary and preparation: `nativecontroller`, `nativeci`,
   `bootstraptools`, `zeo-bootstrap` and administrator scripts; depends on slice 2
   for custody semantics. Separate diagnostic success from containment qualification.
6. Integrated acceptance and remaining deployment plan: inspect the model-to-code
   mapping, exact-revision evidence and exclusions after slices 1–5. Native proof,
   signing and activation remain separately gated and incomplete.

## Remote checkpoint discipline

Every subsequent meaningful checkpoint must report development HEAD, publication
HEAD, independently observed remote ref/HEAD, draft PR URL and exact validation
revision. If blocked, report unpublished commit count and the specific executor,
receipt or destination failure. Local snapshots and bundles are preservation
preparation; they do not close a remote-preservation gap.
