---
sow: zeocore
n: 25
rev: b
supersedes: ZEOCORE-SOW-24-signing-admission-rule-and-service-build.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-11
updated: 2026-10-11
requested_by: "zeonewsroom, msg-zeonewsroom-20261011T043701Z-b601c5 (q22 in ZEONEWSROOM-SOW-10 at org main ef0a6a65): decide which ZEOCORE-SOW-14 adapter carries Newsroom's OCI image release, routed to zeocore by the Architect (ans_d5f18b2a54d19973), under the Architect's five review conditions"
cites: "the Architect's review ans_17e09ded408300a4 (approve with conditions) and zeo-rt's ans_6618be278942bd1a (four corrections); ZEOCORE-SOW-14 §3 (the adapters) and §4.4 (host actuators; Runtime owns the actuator interface); ZEOCORE-SOW-20 (Linux executables are not called signed); ZEOCORE-SOW-24"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 4   # (1) zeo-rt clears rev b's §3 against Runtime's host-actuator interface; (2) Newsroom names an owner-verified host; (3) the carrier and the apply verb built after the PyPI adapter, with a fixture per refusal in §4; (4) Newsroom's first release applied and rolled back once on its host
next_three_acts: ["send rev b's delta to the Architect and zeo-rt", "Newsroom writes release.yaml against §2 and names its host", "build after the PyPI adapter"]
done_when: "a Newsroom release is carried, verified, applied in order, health-checked and rolled back to its previous digest under this design, and every refusal in §4 has a fixture"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow25
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow25-oci-image-release
last_host: matormini
last_head_sow_repo: 9554e7766f7712fdd3a4e31c4dcb5a3b29e93339
last_head_work_repo: 9ae0473aab2c32231872de9a1a837068daa53182
ledger:
  - kind: FINDING
    claim: "an untrusted image archive can be opened and its provenance established without trusting the manifest that names it"
    check: "none: design only. Each refusal in §4 gets a fixture when this is built"
open_questions:
  - id: zeocore#25#newsroom-host
    q: "which owner-verified host Newsroom runs on. zeo-rt knows of none, and the CI venue (ENG-UK) is not chosen by default. target.host stays OPEN until Newsroom names it"
    status: OPEN
  - id: zeocore#20#linux-executable-signature
    q: "carried unchanged from SOW-20. It covers the Linux executables inside an image too: until a Linux or image signature is adopted, an image is pinned and provenanced, never called signed"
    status: OPEN
---

# ZEOCORE-SOW-25: Newsroom's OCI image release, through the adapters SOW-14 already lists

This file supersedes ZEOCORE-SOW-24 and changes no existing file. Everything in SOW-14 to SOW-24 stands. It also carries one status: **SOW-24 rests at HELD** while the code-signing ruling waits for the operator's signature, as the Architect noted.

**Status: HELD at rest**, on rev b. Nothing here is built. Rev b takes the Architect's conditions and zeo-rt's corrections.

## 1. The decision: no new adapter

No OCI-registry adapter is invented. No registry has been inventoried, and SOW-14 §3 says no adapter is invented from a product name. Newsroom's release composes two adapters SOW-14 already lists:

- **the carrier** is GitHub release assets: the image travels as one archive attached to the product's release;
- **the install** is a host actuator: it loads the image, then activates it in order. SOW-14 §4 says Runtime owns the host-actuator interface, so zeo-rt confirms that the actuator part fits it.

The single install verb is `zeocore release apply`, which Newsroom's `make install` wraps.

## 2. The manifest fields

```yaml
artifacts:
  - kind: oci-image-archive
    name: zeo-newsroom
    version: X.Y.Z
    carrier: github-release:<owner>/<repo>     # the tag is vX.Y.Z
    asset: zeo-newsroom-X.Y.Z-<os>-<arch>.oci.tar
    format: oci-layout                          # the only accepted format
    archive_sha256: "<64 hex>"
    archive_bytes: <exact size>                 # at most 2,000,000,000
    max_expanded_bytes: <bound>                 # at most 8,000,000,000, enforced at load
    max_entries: <bound>                        # at most 4,096 archive entries
    platform: linux/<arch>
    manifest_digest: "sha256:<64 hex>"          # the image manifest in index.json
    config_digest: "sha256:<64 hex>"
    base_image_digests: ["sha256:<64 hex>", …]  # equal to the Dockerfile's pins
    build: {repo: <owner>/<repo>, commit: "<40 hex>", ci_receipt_sha256: "<64 hex>"}
    entrypoints: [api, worker, migrate, doctor]
target:
  adapter: host-actuator
  host: OPEN                                  # Newsroom names an owner-verified host
  activation: [migrate, api, worker]            # in this order
  health: [doctor, <named checks>]
  schema: additive                              # or breaking
  rollback: previous-digest
```

- **One format: an OCI image layout tarball**, for example from `docker buildx build --output type=oci`. Its `index.json` and `blobs/sha256/` let the manifest and config digests be checked offline, before anything is loaded. A `docker save` archive is not accepted, so there is one verifier and not two.
- **Never a tag.** Every reference is a digest. A tag in the manifest is invalid.
- **The manifest is the one at the release tag.** `release.yaml` is read at the `vX.Y.Z` tag's commit, which must be reachable from the default branch, as in SOW-24's signing service. A manifest anywhere else is not this release's.

## 3. What `apply` does, in order

Each numbered step is checked or recorded before the next one starts.

1. **Admission: the root of trust.** This step stops the release from certifying itself, which a hash written in the same manifest would do.
   - **The manifest:** read at the release tag's commit, which must be reachable from the default branch (§2).
   - **The CI receipt:** its signature is verified against Pomar's result-signing public key, pinned by key id in zeocore's reviewed configuration, as SOW-24's allowlist is. A receipt that isn't signed, or signed by another key, is refused.
   - **The receipt's subject:** its commit equals `build.commit`, its output digest equals `archive_sha256`, and its policy is the build policy the manifest names.
   - **Promotion:** the operator's current standing rule for the target is checked here, and again at each effect boundary, with its revision and expiry (SOW-14 §4.4).
2. **The predecessor, recorded first.** Read the installed digest back from the host, and record it durably as the expected predecessor and the rollback target, all before any load or activation. Each effect re-checks it at its write boundary.
3. **Fetch and check the archive.** Fetch the asset with a bounded read; stop at `archive_bytes` and refuse anything larger. Check `archive_sha256`.
4. **Open the archive offline. Nothing is decompressed in this step:**
   - only regular-file entries named exactly `oci-layout`, `index.json` or `blobs/sha256/<64 hex>` are accepted, and any other entry is refused, including `..`, an absolute path, a symlink, a hard link, a device, a duplicate name, or more than `max_entries` entries;
   - `index.json` names exactly `manifest_digest` for `platform`, and the manifest's config is `config_digest`;
   - every blob's digest matches its name, every blob's size as the manifest declares it equals its actual size, and the sum of the blobs is at most `archive_bytes`;
   - the base-image digests equal the manifest's.
5. **Load**, as its own intent and outcome. Load by digest only, and refuse any digest that isn't in this release's manifest. Layers are decompressed only here, with the decompressed bytes counted and stopped at `max_expanded_bytes`.
6. **Activate, as three separate effects.** Each of `migrate`, `api` and `worker` gets its own intent and its own outcome record, in that order. They are grouped only if the target offers an atomic group that has actually been verified. A `migrate` whose answer was lost is reconciled by reading the host back, and never run again blindly.
7. **Check health**: `doctor` and the named checks. The result is recorded separately from the activation. An activated release whose health failed is recorded as that, never as "not installed".

**Rollback is its own admitted act**, back to the predecessor digest recorded in step 2 (SOW-14 stage 6). It is refused when `schema: breaking`, because Newsroom's migrations are add-only and only an add-only release lets the prior image run against the newer schema.

Promotion stays the operator's standing rule for the target. The image's builder (Pomar's CI, `make verify-ci` and then build) has no deploy authority. Shared host arbitration, resource custody, and the predecessor's drain and fence remain SOW-14's requirements.

## 4. Refusals, each with a fixture when built

| Case | Outcome |
|---|---|
| a tag instead of a digest, or a format other than `oci-layout` | invalid: `manifest_invalid` |
| the manifest isn't the one at the release tag, or the tag's commit isn't on the default branch | refused: `manifest_unreviewed` |
| the CI receipt is unsigned or signed by another key, or its commit, output digest or policy differs | refused: `provenance_unverified` |
| the promotion rule is withdrawn, expired or a different revision at an effect boundary | held: `promotion_withdrawn` |
| the asset is larger than `archive_bytes`, or a bound is over its cap | refused: `artifact_too_large` |
| an archive entry other than the three accepted kinds, or a link, device, `..`, absolute path, duplicate or too many entries | refused: `archive_unsafe` |
| the archive, manifest, config or a blob digest differs, or a blob's size differs from its declared size | refused: `input_mismatch` |
| the base-image digests differ from the manifest | refused: `provenance_mismatch` |
| a digest at load that isn't in the manifest | refused: `digest_unlisted` |
| decompressed layers pass `max_expanded_bytes` | refused: `artifact_too_large` |
| the installed predecessor isn't the recorded one | held: `predecessor_mismatch` |
| some activation effects ran (for example `migrate` ran and `api` failed) | recorded: `activation_partial`. The predecessor digest is kept, and nothing is re-run blindly |
| health failed after activation | recorded: `activated_unhealthy`. Rollback is a separate act |
| rollback with `schema: breaking`, or with no recorded predecessor | refused: `rollback_refused` |
| a load or activation whose answer was lost | `ambiguous` (exit 13), reconciled by reading the host back, never retried blindly |

## 5. Signing

An image holds Linux executables. Until a Linux or image signature is adopted (`zeocore#20#linux-executable-signature`), an image release is pinned by digest with recorded provenance. It is **never called signed**.

## 6. Build order

The PyPI adapter comes first; then the GitHub-release carrier and `apply`. The actuator half waits for zeo-rt to clear rev b's §3. This design is concurrence on a shape, not an existing generic OCI actuator or a deployment grant.

## 7. Status

2026-10-11, rev b: the Architect's conditions and zeo-rt's corrections are taken.
- A strict archive grammar, with no decompression before load.
- The provenance root: the manifest read at the release tag, a CI receipt signed by Pomar's pinned key, and the receipt's subject checked.
- The predecessor recorded before any effect.
- `migrate`, `api` and `worker` as separate effects, with `activation_partial`.
- Expanded-byte and entry limits.
- `target.host` left open for Newsroom.
- The status rests at HELD.

2026-10-11, rev a: decided on Newsroom's ask. Newsroom can write its `release.yaml` against §2.
