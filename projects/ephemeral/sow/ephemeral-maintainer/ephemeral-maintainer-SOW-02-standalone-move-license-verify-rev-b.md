---
branch: ephemeral-maintainer/verify-followup
created: "2026-11-23"
done_when: PR 4 and PR 5 merged (done); PR 6 (three lows) and a separate release-check PR merged into rodriveracom/ephemeral main, each with a production-03 gate receipt at the exact head, two readers and the operator merge.
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 2
project: ephemeral
restaufwand: 2
restaufwand_unit: hours
requested_by: "operator direction 2026-11-22 (standalone project under rodriveracom, MIT license); Architect mail 2026-11-23 (verify gate, ephemeral-maintainer/ branch prefix)"
rev: b
supersedes: ephemeral-maintainer-SOW-01-standalone-move-license-verify.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: PROGRESS
updated: "2026-11-23"
work_repo: rodriveracom/ephemeral
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main
your_next: "Wait for the production-03 gate and merge of PR 6. After PR 6 merges, open a separate small PR on main (branch ephemeral-maintainer/release-check) adding make release-check: copy dist/*.tar.gz and SHA256SUMS to a fresh mktemp -d, run sha256sum -c there, fail on mismatch or missing file. Send the Architect each head."
---

# ephemeral-maintainer-SOW-02: standalone move, MIT license, verify gate

sow: ephemeral-maintainer-SOW-02

## Assignment

Make ephemeral a standalone community project under rodriveracom: module path, standalone docs, an MIT LICENSE (Dreamhuggers Pte. Ltd., 2026) and a `make verify` that runs gofmt, vet, race and portable tests, then the release checksum check. Public PR bodies carry the line `sow: public`; this SOW id stays out of them.

## State (checked 2026-11-23, rev b)

- PR 1 merged (module move, 0.2.2); tag v0.2.2 and its Release assets exist.
- PR 4 (MIT license) merged as 8b931b4462875e8eba69d6267a532980233fc526. PR 5 (make verify gate, darwin LDFLAGS) merged as 823f12c6593a3af502702ca52ec6600fa47cedac. Both had production-03 gates and two reader approvals. Replaced closed PRs 2 and 3.
- PR 6, rodriveracom/ephemeral#6, head d2782044f930c2ab4e9c7904e0a64eb92953031a (branch matorclawson:ephemeral-maintainer/verify-followup): the three review lows (LICENSE in the binary tarball, drop the self-referential checksum check, exit-status checks in verify). OPEN. ENG-UK passed (gofmt, vet, test, race, build, repeat5); production-03 pending. Not merged.
- Next after PR 6 merges: separate small PR adding make release-check (Architect ruling by mail).
- Standing rule: nothing is built or tested on the Mac mini; only ENG-UK and production-03 results count.

## Ledger

```yaml
ledger:
  - claim: module-move-0.2.2
    state: MERGED
  - claim: mit-license-pr4
    state: MERGED
  - claim: verify-gate-pr5
    state: MERGED
  - claim: follow-up-three-lows-pr6
    state: PROGRESS
  - claim: release-check-pr
    state: NOT-STARTED
```

## Channel audit

Decisions this session were in Architect mail and are recorded here: SOW line for public PR bodies is `sow: public`; branch prefix `ephemeral-maintainer/`; no Mac mini builds; VERSION 0.2.2 and no integration section.

## Resume pointer

`git -C /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main log --oneline -5`; `gh pr list --repo rodriveracom/ephemeral --state all`. Evidence: /Volumes/ZeoWorkCS/zeo-evidence/zeo-rt/runtime-endpoints-20261121/ and /Volumes/ZeoWorkCS/zeo-evidence/architect/ephemeral-pr3-20261123/.
