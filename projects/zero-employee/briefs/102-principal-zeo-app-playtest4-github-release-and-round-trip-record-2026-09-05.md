---
genre: principal-implementation-record
project: zero-employee
scope: "zeo-app:github-release; playtest4; download-back; gatekeeper; delivery-law"
created: 2026-09-05
updated: 2026-09-05
status: SHIPPED
authority: "Operator-directed publication of the reviewed and integrated ZEO App installer through the only admitted delivery channel: a verified GitHub release URL. It grants no perceptual acceptance, production status, ambient-capture expansion, organizational-memory admission, or external effect."
correlation_id: corr_zeo_app_dmg_installer_20260905
org_ground: 15f8a5ad15611847e49572da040183d69e62e845
work_merge: 67fe59d5c2cb8997cb8e953caa98ec707692fbca
implementation_pr: "rodriveracom/zero-employee#69"
release_tag: zeo-app-v0.2.0-playtest.4
release_url: "https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.2.0-playtest.4"
canonical_issue_comment: "rodriveracom/org-zeroemployeeorg#190 issuecomment-5554027733"
prior_record: 101
supersedes: "none; additive publication and round-trip record"
---

# Principal implementation record — ZEO App playtest.4 GitHub release

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `SHIPPED`

## 0. Outcome

The reviewed drag-to-Applications work is integrated into protected work main at
`67fe59d5c2cb8997cb8e953caa98ec707692fbca`. The canonical-main app was rebuilt, signed,
notarized and stapled, and the resulting artifact was published as a GitHub prerelease:

<https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.2.0-playtest.4>

This URL is the only Operator delivery. Every host-local DMG is build evidence and never an
Operator-consumable release, because matormini is a remote host.

## 1. Exact-head reconciliation

PR 69 was initially packaged at feature head
`325ad1f2b5b750d33dfd0f091ef2291b3610e698`. Before merge, main was merged into the branch,
moving its head to `8f9cdb400a1c39370b735712eb4230b93f20717b`. Hard-byte reconciliation established:

- the packaged feature head remained an exact ancestor;
- the only intervening paths were `.github/workflows/ci.yml` and `.github/workflows/zeo.yml`,
  already merged separately on main;
- the five-path installer diff against main was unchanged; and
- every required PR check completed successfully at the moved head.

The merged main commit is `67fe59d5c2cb8997cb8e953caa98ec707692fbca`. Publication used a fresh detached worktree at
that exact commit; no branch artifact was relabelled as canonical.

## 2. Canonical build and Apple receipts

The fresh worktree compiled the pinned Neuphonic llama.cpp helper and native decoder. Previously
downloaded model files were used only as cached inputs; `prepare-local-voice.sh` independently
reproduced their pinned sizes and SHA-256 digests before accepting them.

| Evidence | Value |
|---|---|
| App notarization | `5faff1b6-795d-4e4e-9e8b-47cafd04a516` — `Accepted` |
| DMG notarization | `06d15f4e-5caf-4cbf-9e5d-8450fea4f21c` — `Accepted` |
| App binary SHA-256 | `5b44ad0c3581e6813ba0061d8936f2ab09e9fd1de10ae4d16f6e82537280266f` |
| DMG SHA-256 | `a28a4e9b50de14bc2fb8ede934ee7c696a754bb47fc85b6c5f4d80318cd89ed9` |
| GitHub DMG size | `519278491` bytes |

The package script exited zero only after the final DMG was mounted read-only, the mounted app
passed deep/strict signature verification, Gatekeeper accepted both DMG and app, the Applications
symlink resolved to `/Applications`, `.DS_Store` existed, and the embedded background byte-matched
the authored input.

## 3. GitHub round trip

All three release assets were downloaded from GitHub into a fresh directory:

```text
zeo-app-v0.2.0-playtest.4.dmg
SHA256SUMS.txt
PROVENANCE.md
```

Verification of those downloaded bytes, not the upload source, established:

- `shasum -a 256 -c SHA256SUMS.txt` returned `OK`;
- provenance names protected-main commit `67fe59d5c2cb8997cb8e953caa98ec707692fbca`;
- the downloaded image mounted read-only;
- the mounted app passed deep/strict signature verification;
- Gatekeeper accepted downloaded DMG and mounted app as `Notarized Developer ID`;
- `Applications` remained a symlink resolving exactly to `/Applications`;
- `.DS_Store` was present at 16,388 bytes; and
- `.background.png` reproduced governed evidence digest
  `f86173bb47c327776fb2d743b4c316c78855e07aa70dbddc2e6ff5c267504eb9`.

The durable evidence envelope is on canonical issue 190:

<https://github.com/rodriveracom/org-zeroemployeeorg/issues/190#issuecomment-5554027733>

## 4. Delivery law and Operator checkpoint

The paid correction is binding for future work:

> ZEO App builds are delivered only as GitHub release URLs whose uploaded bytes have been
> downloaded back and verified. A local path on matormini is never a delivery.

The Operator now downloads from GitHub, opens the DMG, drags ZEO into Applications, and judges the
real Finder composition plus the recording companion and meeting flow. No seat claims visual or
audible acceptance from mechanical proof.

## 5. Returning Master and Sparring

A returning Master should treat Brief 101 as the implementation record and this Brief 102 as the
publication record. A returning Sparring should verify the release target, downloaded asset digest,
mounted installer contents, Apple tickets and Gatekeeper verdict, then leave the Finder and app
experience to the Operator.

All decisions and findings from publication are filed here and on canonical issue 190; none remain
only in chat.
