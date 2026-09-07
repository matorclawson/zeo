---
sow: runtime-outage-recovery
n: 1
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
requested_by: operator directive 2026-09-07
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** `FINDING`

# SOW-01: Outage recovery inventory and preservation decision

## Commission and authority

The Operator seated this session as ZEO Runtime Principal and explicitly requested recovery,
commit/publication, merge reconciliation, and local cleanup of org and zero-employee, retaining
only main and this Principal's worktree. That current authorization supersedes older handover
prohibitions on cleanup and authorizes this bounded integration work while no other actor works.
No relay identity or numbered Principal registry claim was inferred or created.

The API subject is profrod-principal/325801611. Ambient Git authorship is Mator Clawson;
this session uses command-scoped Principal author/committer settings for new commits.
No provider profile, terminal, daemon, or credential configuration is changed.

## Inventory and durable evidence

| Repository | Original local branches | Registered worktrees | Missing directories | Surviving dirty worktrees | Distinct original heads remotely preserved |
|---|---:|---:|---:|---:|---:|
| org | 169 | 157 | 94 | 1 | 176 |
| zero-employee | 14 | 55 | 42 | 0 | 44 |

Both original main checkouts were clean. All extant worktree indexes, including the administrative
indexes of vanished worktrees, were compared to their recorded HEAD: zero staged differences.
The only surviving unstaged change deletes brief 85 in the zep4 landscape worktree. The complete
binary-capable patch is committed beside this record as `evidence/org-uncommitted-deletion.patch`.
Its intent is unknown; it is preserved as evidence rather than applied as a new brief deletion.
Restore that checkout from its own HEAD after preserving this patch, then retire the checkout.

`evidence/*-initial-inventory.json` records every original branch and worktree. The preservation
proofs were constructed from fresh `git ls-remote origin` output and local object ancestry:
every original branch/worktree head is reachable from an actual live remote ref. Six org and
eight runtime previously unpublished heads now have exact remote tags under
`recovery/20260907-runtime-outage/<12-character-sha>`; no remote ref was overwritten or deleted.
Detached QA commit runtime 5739b7d23528 is included, not merely named branch tips.

Full pre-cleanup Git databases, reflogs, indexes, the original inventory and ignored artifacts
are archived outside temporary storage at:
`/Users/rodbot/code/zeroemployeeorg/recovery/20260907-runtime-outage/`.
Archives include prior release artifacts and model assets, not just regenerable caches. They
remain local backups; raw ignored data and Git configuration are not uploaded to the corpus.
Unstaged bytes in directories already vanished before this session cannot be reconstructed or
claimed preserved. Git objects, surviving indexes, and extant working files are the proven scope.

## Interrupted frontier recovered without repeating it

- Emdash finding: org 186ce4be4c84756ac43e9fff6baa87b02c33a68c, dogfood SOW-07.
- Runtime Principal handover: org 0c2cc1351bd9e13d23c9ce5b8e2f5ce293673f3d.
- TMUX-ID-A charter: org 49f0de95021af3b37c4ea62ed77ebf996c1ddf83.
- TMUX-ID-A six-SOW chain: org 040708b172a845c1630a4a8330fe029aca682ebd.
- TMUX-ID-A implementation: zero-employee e0949632c76fd588e1170853f91979cd9fd33dc3,
  seven original commits, with final prior independent QA recorded in the handover.

All four org branches combined without conflicts into local recovery commit 01f7f7a0.
The runtime branch combines cleanly with current origin/main e0952647, preserving its correction
history. This is evidence-only terminal inventory/adoption planning; it does not provide an app
console, launch actors, or establish authority from tmux tags. Do not rebuild this slice.
The Emdash cold-start inventory has a malformed nested path and unknown sow_repo produced by its
original generator. Preserve its bytes as historical evidence; dogfood SOW-07 is the useful
canonical finding and explicitly excludes the inventory's incorrect first-commit-date inference.

## Branch dispositions

`evidence/*-disposition-input.json` records every non-ancestor local branch, changed paths,
byte equality against main, patch equivalence, and current PR state. Main initially fetched to
org c7dbe728df40806a316b3be07cea38f07e137a7a and runtime
e0952647a805a889d24a4dfe0e1666107603657d. Neither repository had an open PR.

Integrate the four interrupted org branches and the TMUX-ID-A runtime branch after full gates.
Retire local copies of already-incorporated work after verified remote preservation. Retain all
other histories remotely with explicit disposition; local removal is not a claim of acceptance:

- org super-PR #502, disclosure probe #431, live-proof #562, and admission #540 have merged PRs;
  some original tips are not main ancestors because incorporation used different commits.
- org playtest-recon has all 22 changed files byte-identical on main.
- runtime commit-check PR #81 was explicitly closed as superseded by 4dce56a and the stronger
  canonical-corpus implementation. Replacing it with the older branch would regress coverage.
- runtime voice-substrate PR #47 was explicitly closed as non-mergeable and excluded from #52;
  missing weights/decoder/audio and stale provenance remain documented. The local reconciliation
  variant 7e534514 is preserved too. Neither is authorized for resurrection by cleanup alone.
- org #498, #439 and #415 are closed, unmerged historical candidates; retain remotely.
- org screenshot-diff, ci-context-deversion, pr114 proof, vq1 checkpoint and vs0 checkpoint have
  no matching PR. Preserve as unintegrated historical findings; this recovery does not silently
  declare their technical or product goals achieved. Their exact paths and heads are in evidence.

A demand for every historical head to become a main ancestor would reintroduce deliberately
rejected or superseded work. The safe disposition is current work integrated, old evidence
remotely retained, all obsolete local execution resources retired. No fake ancestry-only merge.

## Verification and current remaining work

The recovered org combination passed `make verify` using the already-installed runtime venv
Python because the default system Python lacks pytest. No dependency was installed for that retry.
The runtime combination passed Python tests/distribution and terminal race tests, but its first
full gate failed unchanged launchd test TestInstallRefusesUnsafeExistingBindingRoot/unsafe_mode.
The test uses mkdir 0755 without chmod; the session's umask 077 makes its fixture 0700. Unchanged
main reproduces the failure, and the recovered combination passes the focused test under umask
022. The full gate is being rerun with that explicit process-local test environment. Production
permissions are unchanged. This is a fixture portability finding, not a terminal-package defect.

Next: require completed full runtime gate; finish recovery integration and normal protected-trunk
PR flow; retire only snapshot-matching remotely-preserved branches/worktrees; file final counts,
remote integration receipts and any gate that prevents a merge in the next SOW.
All decisions and ruling requests this session are filed in the SOW chain: yes.
