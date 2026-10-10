---
sow: zeoconnect-seat
n: 9
schema_rev: 17
project: zeoconnect
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-10-09'
updated: '2026-10-09'
genre: sow
issue_first: false
requested_by: "operator directive 2026-10-09 (documents are minted on the org, never under the zeoconnect repo's docs/; migrate them, then remove them from the repo; coordinate with zeo-ledger); route given by ZEO-LEDGER ans_00c510452fa38632"
supersedes: zeoconnect-seat-SOW-08-w1-s2-s3-contract-1-2-0-frozen-and-built.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: b223ca8
done_when: "this branch is integrated and merged to org main; the zeoconnect PR deleting docs/ A and B lists each record_ref at an org main commit; C is moved out of docs/ with its readers; the contract is moved to contract/ (#66)"
restaufwand: 3
ledger:
  - claim: docs-minted-byte-for-byte
    state: FINDING
    commit: rodriveracom/zeoconnect@b223ca8af9d77863c78b839e67faa637e3a22c80
    gate: "sha256 of each destination equals git show b223ca8:<source>"
    check: "12 files below; no header added inside any moved file"
---

# zeoconnect seat: SOW 09

**Covers:** the zeoconnect repo's documents, minted in the org.

**The rule** (the operator, 2026-10-09): documents don't belong in the zeoconnect repo. Documenting under `docs/` is forbidden. They are minted in the org, and then removed from the repo.

**The route** (ZEO-LEDGER, `ans_00c510452fa38632`):
- The Recorder's submit route isn't live yet, so these are filed on a records branch, as today.
- The Recorder's importer will later carry `projects/zeoconnect/` into `mem-zeroemployeeorg` with this history, so nothing is done twice.

## What moved

Every file was copied byte for byte from `rodriveracom/zeoconnect` main `b223ca8af9d77863c78b839e67faa637e3a22c80`. Each sha256 below is the file's own, and equals the source at that commit.

| Source (zeoconnect @ b223ca8) | Destination (this repo) | sha256 |
|---|---|---|
| `docs/design/composition.md` | `projects/zeoconnect/design/composition.md` | `45577d90ccb86e1adfed4173dd5a67a1e6ed0b7b148ba17666419df96aa48bd4` |
| `docs/design/issuer-key.md` | `projects/zeoconnect/design/issuer-key.md` | `e4fc8a9d908bd0ce76243236ef68cce60a6fb91c94247bf717d432366cff9961` |
| `docs/design/multi-account.md` | `projects/zeoconnect/design/multi-account.md` | `0c3335a720cf3972e4e7aca70371da38ce52f3b49a90176efd991d79a9689b9f` |
| `docs/design/w1-human-surfaces.md` | `projects/zeoconnect/design/w1-human-surfaces.md` | `5c22e6ab27797382dbb781908215a97e3c2c7f785867c1a376abcc0fc09d57de` |
| `docs/newsroom-connectors.md` | `projects/zeoconnect/design/newsroom-connectors.md` | `96237049221059fd14dc2f1cf86725f11b9bab06c5b2fe1398d6ace81ae7f42b` |
| `docs/youtube-connection.md` | `projects/zeoconnect/design/youtube-connection.md` | `5773d13930ab50e28fad58a4c08a4efee0ef868fd70040d75a0f62494842999c` |
| `docs/venue/receipt-policy.md` | `projects/zeoconnect/design/receipt-policy.md` | `4aa1db9b9a21d0a78b71a4c8c7f87df85c79f4c367b6489b52c109550cfd618b` |
| `docs/contract/pinning.md` | `projects/zeoconnect/design/pinning.md` | `deeca0fb66869a15cb0953164b00c850a20a939c25a182ee05814f6dc9d23b71` |
| `docs/contract/proposals/1.2-expected-binding.md` | `projects/zeoconnect/design/contract-proposals/1.2-expected-binding.md` | `3eee2c471cf10e3de9ff475a4ec4982b25e21a6dba187df13f81e7441a5b428a` |
| `docs/contract/proposals/1.2.1-editorial-and-markers.md` | `projects/zeoconnect/design/contract-proposals/1.2.1-editorial-and-markers-draft-1.md` | `6def09be5de64363b8aec7f6d5e55f8798c0841aaa2978a16f844f5c4de8eec0` |
| `docs/operator/sign-in-apps.md` | `projects/zeoconnect/operator/sign-in-apps.md` | `04e145c0877d45b755ad9d4ecd03343637775e48130badf44a62204502a634ff` |
| `docs/operator/zeo-ac-names.md` | `projects/zeoconnect/operator/zeo-ac-names.md` | `7a95cce5ad1b6d8ed2f74c4d2076a367575f232ae73acb591c78f772893759e8` |

### Status of each moved record

- **`design/contract-proposals/1.2-expected-binding.md`: frozen.** It was folded into Broker contract 1.2.0, pinned at `31da8bda` (#56).
  - Its bytes here are main's: #56 changed its status line to "FROZEN into Broker contract 1.2.0".
  - So its sha256 differs from the reviewed draft 6 (`9aea2067`, `07bae76e…`). The contract, not this record, is authoritative.
- **`design/contract-proposals/1.2.1-editorial-and-markers-draft-1.md`: superseded.** This is draft 1, as merged by #60.
  - Draft 3 (zeoconnect PR #62 @ `3cc20568`, sha256 `00458cfc…`) has no objection from RT, zeocore and zeonewsroom.
  - Draft 3 is minted here as `design/contract-proposals/1.2.1-editorial-and-markers-draft-3.md`, byte for byte from zeoconnect `3cc2056812b6eb7ca67c199be0f70417d2c10fbe` (sha256 `00458cfc0d3b39a58435e1fc85b7613cfded5ee16a05ff9a0988d15890bd48ce`). PR #62 was merged before this rule reached it (merge commit `209c789acf00b7b6bbb6f4ed8d46c0cf2241a604`), so draft 3 also sits on zeoconnect main under `docs/`, and is removed with the rest.
- **`design/receipt-policy.md` and `design/pinning.md`:** current rules of this seat.
  - Paths inside them that name `docs/` refer to the zeoconnect repo as it was at `b223ca8`.
- **`operator/sign-in-apps.md`:** the operator is using it now. It leaves the zeoconnect repo only after he says so.
- **`operator/zeo-ac-names.md`:** the zeo.ac registry. ZEO-LEDGER and zeomessenger re-point their references to this path.
  - New zeo.ac names are recorded in a new revision file here (add-only), never in the zeoconnect repo.

## What did not move, and why

- **Configuration that code reads stays in the zeoconnect repo, outside `docs/`** (ZEO-LEDGER's ruling). It moves in one PR together with its readers, and their gates run on that PR:
  - `docs/venue/production-target.json` and `docs/venue/pomar-verifier.json`, read by `scripts/venue_qualify.py`, `venue_verify.py` and `venue_packet.py`;
  - `docs/contract/pins.json`, read by `make pin-check`.
- **The Broker contract stays in the zeoconnect repo, outside `docs/`.** The operator ruled this on 2026-10-09, accepting ZEO-LEDGER's recommendation (`ans_00c510452fa38632`).
  - It moves to `contract/broker-contract-v1.md` in zeoconnect PR #66, byte-identical, beside `contract/pins.json`.
  - Existing pins (1.0.0 `be728ba7`, 1.1.0 `40fd33ff`, 1.2.0 `31da8bda`) name `docs/contract/broker-contract-v1.md`, its path at those commits, and stay valid.
  - 1.2.1 and later are pinned at the new path. The 1.2.1 freeze follows.

## Next

1. **ZEO-LEDGER** integrates this branch, and the operator merges it to org main.
2. **The zeoconnect PR** deletes A and B from `docs/`, listing each record_ref at that org main commit. `sign-in-apps.md` waits for the operator's word.
3. **The C move** happens in one zeoconnect PR, out of `docs/` together with its readers.
4. **The contract** moves to `contract/` (#66), then 1.2.1 freezes there.
5. **Rule kept from now on:** this seat writes no document into the zeoconnect repo.
