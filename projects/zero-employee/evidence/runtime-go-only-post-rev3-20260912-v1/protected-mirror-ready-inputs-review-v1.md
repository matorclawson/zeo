**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD — fresh same-attempt source bindings complete; protected reader custody unresolved

# Actual mirror packet for producer 34698115556

This is a new packet for successful source `4875aa84a219b83ba9ea9f8d00686dcd029a84a9`, preserving the earlier packet for run 34695296721. It consumes `/tmp/go-only-hosted-linux-policy-tools-receiving-20260912-v4.md`, SHA256 `c136a61777b9b21ffda9fc8e73bcb3df6f210fad1dcf34aaef438bdba8bd9f2c`, and the actual receiving receipt below. Both producer and receiver belong to attempt 1. The prior mixed-attempt source 1154a509 is not selected or relabeled; no protocol relaxation was made.

The exact prepared plan is `/tmp/zeo-ci-policy-mirror-34698115556-plan-inert-v1.json`, SHA256 `22c4a97fd8069bb097b6f053a5e1cfb0e9ba87f37ee48df026b56d5b9d497903`. It follows `cipolicymirror.Plan` field order and sorted payload keys. Its only unresolved fields are `environment:null` and `reader_secret:null`; those deliberately fail the production canonical/identity validator. The billing update does not supply those names or establish signing-key authority.

## Exact ready inputs

| Binding | Value |
|---|---|
| Target | rodriveracom/org-zeroemployeeorg, repository ID 1271719396 |
| Source | rodriveracom/zero-employee, repository ID 1328057021 |
| Source commit | 4875aa84a219b83ba9ea9f8d00686dcd029a84a9 |
| Producer run and attempt | 34698115556, 1 |
| Workflow ID | 356492515 |
| Workflow path | .github/workflows/ci-policy-release-v1.yml |
| Workflow Git blob | 5ecfee9ec2a07463253b778515d5774f26e55ab7 |
| Payload ID and name | 10299875220, ci-policy-tools-34698115556-1 |
| ZIP length | 39910982 bytes |
| ZIP SHA256 | 12c23b82b4f89ed196dea6398766acf04f6bd30e30286508f7097d3d96d3632b |
| Source expiry | 2026-10-12T14:12:53Z |
| Receiving artifact | 10299139235, ci-policy-tools-receiving-34698115556-1 |
| SHA256SUMS | dd01832c27c9cb4fea94ee1d111e28e8a2a7f88522c0b0737856fb43087304c0 |
| gh | 553949e2efa12842771efe6012aa4de21f1d591530ec17fc435f610f10e017ee |
| provenance.json | 7a66b5608acf4cb590758f96213bb6666a91669f10aab08e6cb4c8b34c3338eb |
| zeo | 8499eaa5bdb8cee630e0e62c5923afa8797fc7166ae5f709c894a7d8406271c7 |
| zeo-org-governance | c6a988c95334a8467bcdf8e8a48c20e7b9189424fa0b8804d930a5af6da8bd11 |

The receiving receipt is `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/hosted-release-receiving-34698115556-v1/receiving-receipt-v1.json`, SHA256 independently recomputed as `9e3c7d5c0981f50bce967f679a744ea7b1f7ef93dda928913cc52159e8e317e3`. Its sibling `run-final.json` SHA256 is `d228f1376939dda1523f0b70f3c7fa2158fa9a8f379e2aab05b0b86fbc540b55`. The whole v4 receiving report was read; this packet consumes that bounded producer/full-gate and separate receiving result without claiming a new installed or native qualification.

## Current target observations

At approximately 2026-09-12 14:22:43 UTC, each of three read-only API endpoints was read exactly once using installed gh, `GH_CONFIG_DIR=/Users/rodbot/.config/gh-principal`, and explicit `--hostname github.com`:

- `repos/rodriveracom/org-zeroemployeeorg/environments`: successful response, zero environments.
- `repos/rodriveracom/org-zeroemployeeorg/actions/secrets`: successful response, zero repository Actions secrets.
- `repos/rodriveracom/org-zeroemployeeorg`: explicit nonsecret projection reports private repository, owner rodriveracom of type User, `push:true`, `admin:false`, `maintain:false`, `pull:true`, `triage:true`.

There are no environment names requiring further secret enumeration. A user-owned repository has no owner-organization secret inventory to infer. The earlier workflow-permissions endpoint's HTTP 404 remains UNKNOWN and was not retried. No auth failures were polled and no credential values or key material were read. Current account access does not establish the future reader's scope.

Exact returned bytes are in `/tmp/zeo-ci-policy-mirror-metadata-34698115556-v1/`:

| File | SHA256 |
|---|---|
| environments.json | 310b1231b21edb0dde47b2ee59b26a0fc9b4cdd801864140a03561f16fb03c9d |
| actions-secrets.json | 28c5423a249b6b471b90805492666338fab88266ac6a72b4f2b711fa65c03a68 |
| repository.json, nonsecret projection | cbc12ca0ffb49cf2c76091be8fdfc03774b26c19feac5a5b13d7f004f137f978 |

The machine-readable evidence packet `/tmp/zeo-ci-policy-mirror-34698115556-evidence-v1.json`, SHA256 `4afd3a1d49dd763b744a473dfa6420630618d336a318a52c1f645a49213a9c03`, records these observations and explicit unresolved fields. Files are private data; no product source, worktree, authority or remote changed.

## Remaining execution boundary

Actual administrator admission must supply and read back the protected environment's name, review policy and exact allowed workflow/ref route, plus the source-reader secret name, private custody, and source-repository Actions-read/Contents-read scope. This packet invents none. The current Principal credential lacks the reported admin permission. Parent owns any necessary Operator request and actual configuration; this packet makes no credential grant or implicit approval claim.

Once those facts exist, write a NEW complete canonical plan, hash it, and qualify its actual rendering in the admitted isolated venue. The previous build-only plan was pinned to f5295e07 and is not silently rebound to a later checkout. A new request must name an actually frozen reviewed source and input plan digest. No extra worktree or execution request is needed to preserve these ready data inputs.

The mirror source at 4875aa84 retains exactly the previously reviewed blobs: `program.go` b81cbef91bf41fc59b8b1dd1001945452435c81d, `workflow.go` 200a530dae8cee00f4cef9b182d8b5685244785d, tests 05d44ad20805e87be380db745672aa51266538a5, CLI 67d9ca7adf9c518f953c595565ad37efbe83e114. It still requires the exact source attempt, embeds reviewed standalone source, uses the `principal/ci-policy-mirror/**` route, exposes the source reader only in the protected mirror step and independently receives five literal-hash files without executing them. Source equality is not a concrete rendered-workflow or actual target-run receipt.

After independent render review, Parent can publish the reviewed workflow through its admitted route. Both target mirror and independent receiving jobs must succeed. Read back complete target logs, workflow blob, run/attempt, artifact ID, ZIP digest/length, expiry and all five received bytes. Those NEW target identities, currently unknown, are required for the org inner; the source run/artifact IDs cannot stand in for them. Source and target expiry remain independent and require current revalidation at execution.

The separate Operator signing instrument, installed caller admission, genesis, atomic policy activation, and native/installed qualification remain outside this mirror packet. No candidate code was executed, no credentials were created, and no installation, publication or policy mutation occurred.
