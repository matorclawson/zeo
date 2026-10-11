---
sow: zeocore
n: 25
rev: a
supersedes: ZEOCORE-SOW-24-signing-admission-rule-and-service-build.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-11
updated: 2026-10-11
requested_by: "zeonewsroom, msg-zeonewsroom-20261011T043701Z-b601c5 (q22 in ZEONEWSROOM-SOW-10 at org main ef0a6a65): decide which ZEOCORE-SOW-14 adapter carries Newsroom's OCI image release, routed to zeocore by the Architect (ans_d5f18b2a54d19973), under the Architect's five review conditions"
cites: "ZEOCORE-SOW-14 §3 (the adapters) and §4.4 (host actuators; Runtime owns the actuator interface); ZEOCORE-SOW-20 (Linux executables are not called signed); ZEOCORE-SOW-24"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 4   # (1) zeo-rt confirms §3 against Runtime's host-actuator interface; (2) the Architect reviews this design; (3) the carrier and the apply verb built after the PyPI adapter, with a fixture per refusal in §4; (4) Newsroom's first release applied and rolled back once on its host
next_three_acts: ["answer Newsroom with §2's fields", "ask zeo-rt to confirm §3 against the host-actuator interface it owns", "build after the PyPI adapter"]
done_when: "a Newsroom release is carried, verified, applied in order, health-checked and rolled back to its previous digest under this design, and every refusal in §4 has a fixture"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow25
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow25-oci-image-release
last_host: matormini
last_head_sow_repo: 9554e7766
last_head_work_repo: 9ae0473a
open_questions:
  - id: zeocore#20#linux-executable-signature
    q: "carried unchanged from SOW-20. It covers the Linux executables inside an image too: until a Linux or image signature is adopted, an image is pinned and provenanced, never called signed"
    status: OPEN
---

# ZEOCORE-SOW-25: Newsroom's OCI image release, through the adapters SOW-14 already lists

This file supersedes ZEOCORE-SOW-24 and changes no existing file. Everything in SOW-14 to SOW-24 stands. It also carries one status: **SOW-24 rests at HELD** while the code-signing ruling waits for the operator's signature, as the Architect noted.

**Status: DESIGN.** Nothing here is built.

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
    platform: linux/<arch>
    manifest_digest: "sha256:<64 hex>"          # the image manifest in index.json
    config_digest: "sha256:<64 hex>"
    base_image_digests: ["sha256:<64 hex>", …]  # equal to the Dockerfile's pins
    build: {repo: <owner>/<repo>, commit: "<40 hex>", ci_receipt_sha256: "<64 hex>"}
    entrypoints: [api, worker, migrate, doctor]
target:
  adapter: host-actuator
  host: <a named, inventoried host>
  activation: [migrate, api, worker]            # in this order
  health: [doctor, <named checks>]
  schema: additive                              # or breaking
  rollback: previous-digest
```

- **One format: an OCI image layout tarball**, for example from `docker buildx build --output type=oci`. Its `index.json` and `blobs/sha256/` let the manifest and config digests be checked offline, before anything is loaded. A `docker save` archive is not accepted, so there is one verifier and not two.
- **Never a tag.** Every reference is a digest. A tag in the manifest is invalid.

## 3. What `apply` does, in order

1. **Fetch and check the archive.** Fetch the asset with a bounded read; stop at `archive_bytes` and refuse anything larger. Check `archive_sha256`.
2. **Check the image offline.** Open the OCI layout and check that `index.json` names exactly `manifest_digest` for `platform`. Check that the manifest's config is `config_digest`, and that every blob's digest matches its name. Check the provenance: the base-image digests match the manifest, and the build receipt matches `ci_receipt_sha256` for `build.commit`.
3. **Load.** Nothing is loaded before steps 1 and 2 pass. Then load by digest, and refuse any digest that isn't in this release's manifest.
4. **Activate**, as its own effect with its own intent (SOW-14 §4.4): `migrate`, then `api` and `worker`.
5. **Check health**: `doctor` and the named checks. The result is recorded separately from the activation. An activated release whose health failed is recorded as that, never as "not installed".
6. **Keep the previous digest locally**, for rollback.

**Rollback is its own admitted act**, back to the previous digest (SOW-14 stage 6). It is refused when `schema: breaking`, because Newsroom's migrations are add-only and only an add-only release lets the prior image run against the newer schema.

Promotion stays the operator's standing rule for the target. The image's builder (Pomar's CI, `make verify-ci` and then build) has no deploy authority.

## 4. Refusals

| Case | Outcome |
|---|---|
| a tag instead of a digest, or a format other than `oci-layout` | invalid: `manifest_invalid` |
| the asset is larger than `archive_bytes`, or `archive_bytes` is over the cap | refused: `artifact_too_large` |
| the archive, manifest, config or a blob digest differs | refused: `input_mismatch` |
| the provenance differs (base digests or build receipt) | refused: `provenance_mismatch` |
| a digest at load that isn't in the manifest | refused: `digest_unlisted` |
| the installed predecessor isn't the expected one | held: `predecessor_mismatch` |
| health failed after activation | recorded: `activated_unhealthy`. Rollback is a separate act |
| rollback with `schema: breaking`, or with no previous digest | refused: `rollback_refused` |
| a load or activation whose answer was lost | `ambiguous` (exit 13), reconciled by reading the host back, never retried blindly |

## 5. Signing

An image holds Linux executables. Until a Linux or image signature is adopted (`zeocore#20#linux-executable-signature`), an image release is pinned by digest with recorded provenance. It is **never called signed**.

## 6. Build order

The PyPI adapter comes first; then the GitHub-release carrier and `apply`. The actuator half waits for zeo-rt's confirmation of §3.

## 7. Status

2026-10-11: decided on Newsroom's ask. Newsroom can write its `release.yaml` against §2 now.
