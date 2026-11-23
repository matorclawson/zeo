---
branch: ephemeral-maintainer/verify-gate
created: "2026-11-23"
done_when: PR 4 (MIT license) and PR 5 (make verify gate) merged into rodriveracom/ephemeral main, each with a production-03 gate receipt at the exact head, two readers and the operator merge; then one follow-up PR for three low findings merged the same way.
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 1
project: ephemeral
restaufwand: 2
restaufwand_unit: hours
requested_by: "operator direction 2026-11-22 (standalone project under rodriveracom, MIT license); Architect mail 2026-11-23 (verify gate, ephemeral-maintainer/ branch prefix)"
rev: a
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: PROGRESS
updated: "2026-11-23"
work_repo: rodriveracom/ephemeral
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main
your_next: Wait for the council lane and operator merge of PR 4 and PR 5. After PR 5 merges, open ONE follow-up PR from new main on an ephemeral-maintainer/ branch for the three lows, then send the Architect the head.
---

# ephemeral-maintainer-SOW-01: standalone move, MIT license, verify gate

sow: ephemeral-maintainer-SOW-01

## Assignment

Make ephemeral a standalone community project under rodriveracom: module path, standalone docs, an MIT LICENSE (Dreamhuggers Pte. Ltd., 2026) and a `make verify` that runs gofmt, vet, race and portable tests, then the release checksum check. Public PR bodies carry the line `sow: public`; this SOW id stays out of them.

## State (checked 2026-11-23)

- PR 1 (module move, 0.2.2) is merged; tag v0.2.2 and its Release assets exist (tarballs and SHA256SUMS).
- PR 4, rodriveracom/ephemeral#4, head 1dce14fa459211ccd9d1cb8513999fad67841393, branch matorclawson:ephemeral-maintainer/add-mit-license: MIT license. Replaces closed PR 2. production-03 gate passed; both readers approved at this head.
- PR 5, rodriveracom/ephemeral#5, head a390e6687638e459107a277d1fd40332e4b3563c, branch matorclawson:ephemeral-maintainer/verify-gate: make verify plus `#cgo darwin LDFLAGS: -lsqlite3`. Replaces closed PR 3. production-03 and ENG-UK passed; both readers approved.
- Merges were first refused for council/approve; the council lane now serves the repo. Nothing from PR 4 or 5 is merged. No claim here is SHIPPED.
- Standing rule: nothing is built or tested on the Mac mini; only ENG-UK and production-03 results count.

## Follow-up (not started)

One PR after PR 5 merges: (1) scripts/package.py copies root LICENSE into the binary tarball (cx 234500); (2) make the verify checksum check meaningful instead of checking a freshly rebuilt SHA256SUMS against itself (cc zrcc-01); (3) propagate exit status of gofmt and the inner find in verify (cx 237400).

## Ledger

```yaml
ledger:
  - claim: module-move-0.2.2
    state: MERGED
  - claim: mit-license-pr4
    state: PROGRESS
  - claim: verify-gate-pr5
    state: PROGRESS
  - claim: follow-up-three-lows
    state: NOT-STARTED
```

## Channel audit

Decisions this session were in Architect mail and are recorded here: SOW line for public PR bodies is `sow: public`; branch prefix `ephemeral-maintainer/`; no Mac mini builds; VERSION 0.2.2 and no integration section.

## Resume pointer

`git -C /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main log --oneline -5`; `gh pr list --repo rodriveracom/ephemeral --state all`. Evidence: /Volumes/ZeoWorkCS/zeo-evidence/zeo-rt/runtime-endpoints-20261121/ and /Volumes/ZeoWorkCS/zeo-evidence/architect/ephemeral-pr3-20261123/.
