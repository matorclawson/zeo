# CLEANUP zeoconnect-tools — 2026-11-05

**Cutoff:** 2026-11-05T17:35:11.579465+00:00 · **Status:** local audit complete; 6 Nov reseat verified, remote evidence tag verified; final receipt delivered to Architect. Initial phase6 retained; ZeoWork02 addendum included.

Authority: cleanup-only operator direction `DIRECTION-operator-cleanup-only-goal-2026-11-05.md` and Architect `msg-architect-arch-cleanup-only-goal-20261105-zeoconnect-tools`. All non-cleanup work is stopped.

Owned thread: `01a149cf-2e14-77a0-bc43-703f04438f9b`, Mac-mini.local. The plain inherited `zmsg whoami` reports **dt-hud-editor generation1**, so no environment repair, marker workaround or final p1 was attempted. Only after proper reseat and an own-seat result may the one p1 be sent. This report and patch copies are local; no commit or push was attempted.

## Counts and deletion boundary

**Mac: 116 inventory entries = 91 Git worktrees + 24 bare Git clones + 1 uv-cache Git-marker false positive. ENG-UK: 0 checkouts in known owned roots.**

| LAND | PUSH | KEEP | DROP | UNKNOWN |
|---:|---:|---:|---:|---:|
| 0 | 0 | 3 | 113 | 0 |

Verdicts are retention/removal recommendations, **not actions performed**. DROP covers the three initial finished worktrees plus the110 added entries documented below, all only after the Architect/operator word; retained shared Git stores, branches, real evidence and originals stay KEEP. No file/folder/ref/stash was deleted, moved, cleaned, reset, pruned or dropped. No archive compression, install, gate or paid/provider call was started.

**Dirty tracked files: 0 and untracked files: 0 across all91 worktrees; bare clones have no working tree. Stash refs: 0 across all115 actual Git repositories/worktrees. Cache marker: N/A.** There is no current uncommitted tree change to save. The new cleanup artifacts are deliberately outside the checkouts.

## Checkout inventory

`R` below is the same shared source Git store `/Volumes/ZeoWork/zeoconnect-tools/zeoconnect/.git`; its20 candidates are counted once, not80. “No remote” here means outside cached remote-branch reachability; publication cannot be proven while transport checks are refused.

| Path | Repo and branch / HEAD | Dirty / untracked | Commits outside cached remote branches | Stashes and contents | Verdict and reason |
|---|---|---:|---|---|---|
| `/Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg` | `matorclawson/org-zeroemployeeorg` · `records/zeoconnect-tools` · `6556f4c86435` | 0 / 0 | 0 in local cached-ref comparison; live refs not refreshed | 0; none | **KEEP** — Standalone historical records store; keep until remote verification/archive coverage is established after reseat. Clean does not prove the complete old store disposable. |
| `/Volumes/ZeoWork/zeoconnect-tools/qualification/catalogue-boundary-tests-20261019` | `matorclawson/zeoconnect` · `zeoconnect-tools/catalogue-boundary-tests-20261019` · `c7a01401f3f8` | 0 / 0 | 20 historical tagged review commits in R; live publication UNKNOWN | 0; none | **DROP** — Finished clean worktree; its branch/objects and20 evidence-tag candidates remain in the retained shared source Git store. Candidate working-directory removal only, after explicit word; retain common store/refs. |
| `/Volumes/ZeoWork/zeoconnect-tools/qualification/catalogue-row-identity-20261027` | `matorclawson/zeoconnect` · `zeoconnect-tools/catalogue-row-identity-20261027` · `54b9ecde443e` | 0 / 0 | 20 historical tagged review commits in R; live publication UNKNOWN | 0; none | **DROP** — Finished qualified/merged catalogue worktree, clean; branch/objects retained in shared source Git store. Candidate removal only after explicit word; old receipts retained. |
| `/Volumes/ZeoWork/zeoconnect-tools/qualification/currentbase-20261019` | `matorclawson/zeoconnect` · `zeoconnect-tools/provider-catalogue-currentbase-20261019` · `407790a50a48` | 0 / 0 | 20 historical tagged review commits in R; live publication UNKNOWN | 0; none | **DROP** — Historical clean current-base checkpoint, branch/objects retained in shared source Git store and prior local recovery bundles. Candidate worktree removal only after word; do not discard common refs. |
| `/Volumes/ZeoWork/zeoconnect-tools/zeoconnect` | `matorclawson/zeoconnect` · `zeoconnect-tools/provider-catalogue-20261018` · `7b5e995e44bf` | 0 / 0 | 20 historical tagged review commits in R; live publication UNKNOWN | 0; none | **KEEP** — Active legacy native cwd and shared Git store for the three worktree candidates; retained evidence tag has20 historical review commits with publication UNKNOWN. Reseat/handle release and archive/remote verification required before any removal. |
| `/Volumes/ZeoWorkCS/zeoconnect-tools/org-zeroemployeeorg` | `matorclawson/org-zeroemployeeorg` · `records/zeoconnect-tools` · `d4d952104328` | 0 / 0 | 0 in local cached-ref comparison; live refs not refreshed | 0; none | **KEEP** — Current isolated records-authoring home atd4d95210; clean. Network Git is off; keep current source of records and its cached backup refs. |

All6 directory entries in the first authoritative CSV were rechecked with normal read-only Git commands. A scoped filesystem walk of both owned roots found exactly those6 and no extra checkout or walk error. No Tools-named branch outside the owned roots was found in that CSV. Local Git reads succeeded; configured network Git reads were refused. No credential/config URL was printed.

## Local-only candidates and preservation

The unique set is **20 commits**, all in the historical review-packet chain dated21–22September2026, before this seat began. They are retained by annotated tag `refs/tags/evidence/review-packets-20261008`, tag object `6076bb7804e9222f640575f328c3ea3d36eae7ad`, peeled commit `836914d36c6ffec724da74eedbf48a0c145eb9e5`. Historical custody/publication needs confirmation by the Architect/zeoconnect; these are not assumed to be new Tools feature work or disposable tests.

Normal `git ls-remote` reads failed, without changing any setting:

- source origin: exit128, `fatal: transport 'ssh' not allowed`.
- source upstream tags: exit128, `fatal: transport 'ssh' not allowed`.
- records origin: exit128, `fatal: transport 'https' not allowed`.

No alternative URL/account, environment unset, API tag probe or other transport was used to get around these failures. **Definitively absent from all live remotes: UNKNOWN**, not20 proven unpublished. Cached branches alone do not settle whether the evidence tag exists remotely.

All20 candidate commit changes were saved as20 binary/full-index patches, **6879380bytes**, under `cleanup-saved-review-packets-20261105/` beside this report. Each was restricted to its tracked `review-packets/` changes, checked before writing for obvious credential literals, and rehashed byte/length-identical after writing; no credential file was read or copied. No saved script was executed. Keep original Git objects/tag and prior recovery bundles: patch copies are additional local preservation, not a proven remote backup or permission to delete the common store.

Full patch hashes, lengths, source paths, commit tree/parent metadata: `cleanup-saved-review-packets-receipt-20261105.json`, SHA256 `02f0230eb97948a77ddbaf0a301377574a4124e928e66f82dc9f9281050ed071`.

| Commit | Subject |
|---|---|
| `836914d36c6ffec724da74eedbf48a0c145eb9e5` | PR 16 conflict resolution diff (do not merge) |
| `1b0634b348d9789d2e987a44c811b92b8450fac1` | Guard-only PR 17 and PR 16 R16-5..8 diffs (do not merge) |
| `dcd35f9f2a7f23d5f058a9aea25c9c2c1cdccc7d` | PR 16 diff from the reviewed PR 15 head (do not merge) |
| `38ff816514002cc381518a7e2a29ae93431e644c` | PR 16 combined diff (do not merge) |
| `0d956cfbf1568af88c12221985928babedb773cf` | R14-2/R14-3 and R15 correction diffs (do not merge) |
| `e29a305c05e7899886d1ed334f8f3423e50e4a5a` | PR 14 R14-1 diff (do not merge) |
| `c8d8e3eef45beffe7d67dc37252bf21d47d6099e` | Lean diff-only review files for PR 14 and PR 15 (do not merge) |
| `2dd753596f3d9499308825fd6ebb0761d4c9a662` | Review packet r11 for PR 15 head 28f1b3f1 (do not merge) |
| `2ef463669413dbfb4ef88a41b378ed58e4cc3208` | Security design draft 2 at 8eef8a20 (do not merge) |
| `76011c05fa6a004e56616097fcbddf781b2ede9d` | Review packet r10 for PR 14 head 8eef8a20 (do not merge) |
| `9ded1c1aa0782197926e02009375f82c9efd878d` | Security design draft 1 at c3824362 (do not merge) |
| `99279df5d93840d9f949cde33d3bf317c1262500` | Review packet r9 for PR 14 head c3824362 (do not merge) |
| `00d786a1039edab1f8eb63ba4f975ae2b67ec007` | Review packet revision 8 for PR 13 at fba70c0 (do not merge) |
| `349ac3c51d4593f6a23021e01a9a16a4f3d956fb` | Review packet revision 7 for PR 11 at edfaa36 (do not merge) |
| `cc44ed908b155fa0a117818887f7ccf9929dd34a` | Review packet revision 6 for PR 12 at 6a3c194 (do not merge) |
| `e4d504242e3cb9152e340e7e317332e9930ef004` | Review packet revision 5 for PR 11 at 6958581 (do not merge) |
| `f7200f3cc79dda2412ebaed77d10f2eb2542254c` | Review packet revision 4 for PR 11 at 544be49 (do not merge) |
| `9c567e792c5ce52c8ef4240db0ff2d6dccde437e` | Review packet revision 3 for PR 11 at 41173fc (do not merge) |
| `8fdfe700ec4562defedccac41966a61e1efa54e4` | Review packet revision 2 for PR 11 at 855805a (do not merge) |
| `f4103341494c978635ee4c8e820332ca72366cee` | Review packet for PR 8-11 at 1686d0e (do not merge) |

## ENG-UK ownership scope

Actual read-only SSH inventory on **ENG-UK-0006**,5Nov16:44:26UTC: `/Users/rodbot/zeo/seat-gates/zeoconnect-tools` exists (544KiB), contains no `.git` directory/file and has no active source checkout. Retain its small logs/evidence folder; deletion not authorized. The gate checkouts were already removed in the previously completed27Oct operation; that operation was not repeated.

Exact additional known owned roots checked and absent:
- `/Users/rodbot/zeo/code/zeoconnect-tools`
- `/Users/rodbot/zeo/ci/zeoconnect-tools`
- `/Users/rodbot/zeoconnect-tools`
- `/Volumes/ZeoWork02/zeoconnect-tools`
- `/Volumes/ZeoWork02/rodbot/zeoconnect-tools`
- `/Volumes/ZeoWork02/rodbot/seat-gates/zeoconnect-tools`
- `/Volumes/ZeoWork02/rodbot/zeo/seat-gates/zeoconnect-tools`

Coverage receipt: `cleanup-eng-owned-scope-20261105.json`. No global home scan or other seat folder was performed. This covers the known owned roots from the earlier gate/workspace paths; unknown unrecorded locations are not claimed audited.

## Open PRs

Read-only GitHub open-PR enumeration for rodriveracom/zeoconnect returned only330,325,323, with branches owned by zeoconnect, zeoconnect-integrations and zeoconnect-ui. **Tools has0 own open source PRs to land/close.** The records query for head `records/zeoconnect-tools` returned no open PR. No PR was opened, closed, merged, reviewed or modified. Source work and the parked admission proposal remain stopped.

## Other owners and retained non-checkout evidence

- Architect owns completed build copies/shared gate clones per the full direction; `/Users/rodbot/zeoconnect-gates/tmp` and other seat folders were not inspected or touched.
- Current source native cwd/shared source store cannot be dropped before the proper reseat and supported handle release. Root/Seats/Messenger own that operation; this audit does not move a session or prove old-drive independence.
- The20 historical review-packet tag commits need Architect/zeoconnect custody/publication confirmation after transport/reseat is fixed. They are locally preserved; do not discard or merge them as a feature.
- Private249-file preservation at `/Volumes/ZeoWorkCS/zeoconnect-tools/preservation/legacy-evidence-20261030`, its length/hash receipts, old recovery bundles, source/record originals and cited raw evidence remain retained. No compression/move/delete was attempted. The old standalone records store stays KEEP until coverage is established.

## ZeoWork02 addendum — current combined inventory

Updated 2026-11-05T17:35:11.579465+00:00 under Architect `msg-architect-arch-cleanup-zw02-20261105-zeoconnect-tools`. The initial6-entry report did not cover this newly supplied Mac drive; its original6 rows above remain as the first audit phase. Current combined counts are116 entries, KEEP3/DROP113, an increase of110. Nothing has been deleted.

The new CSV contributes76 owned entries:74 actual pytest repositories,1 real readiness source checkout and1 empty uv-cache Git marker. A scoped completeness search of the six owned pytest roots additionally found10 normal test repositories and24 bare test mirrors not listed in the CSV. All34 were audited. There are no Tools-named path/branch matches under `zeobuild` in this CSV; no ownership of other folders/build copies was inferred.

### Classification proof

- **84 normal test repositories:** clean/no untracked/no stashes/no remotes; synthetic author `t`; exact HEAD blob IDs match the literal factories in `tests/test_check_pin.py`, `tests/test_web_consumer_adapters.py` and `tests/test_pomar_source.py`. Subjects are only the fixture base/contract/other/merge/one/two sequence. Source was read as data; no tests/generators ran. This is evidence beyond pytest path names alone.
- **24 bare test mirrors:** actual bare repos, same exact synthetic gold-factory blobs/author/subjects, no stash refs. Their dirty/untracked fields are N/A. The unsupported `git stash list` worktree-only probe was replaced with normal read-only `git for-each-ref refs/stash`; no refusal or setting was bypassed.
- **Readiness clone:** clean HEAD48f977eb5aca384e1d7132cab1c0a57918b01775. Both local branches (main98375066 and readiness48f977eb) are ancestors of retained source54b9ecde in `/Volumes/ZeoWork/zeoconnect-tools/zeoconnect`; the one evidence tag has the identical object in that retained store. Its20 cached-remote-unmatched commit hashes exactly equal the20 already patched review-packet candidates, adding no new genuine candidate set. DROP is redundant-clone recommendation only, not a deletion of retained Git data.
- **uv cache entry:** `.git` is an empty0-byte sentinel, Git reports invalid gitfile format, and the parent has the standard CACHEDIR.TAG signature. It is a tool-cache scan false positive, not a broken source checkout with hidden commits. DROP refers to this regenerable cache entry after permission, not its enclosing evidence directory.

The test repositories/mirrors contain288 synthetic commit observations, 116 distinct synthetic hashes; these are deliberate generated fixtures, not work to push. The20 nonfixture historical review-packet candidates remain publication-UNKNOWN and locally preserved as before. No blocked network Git verification was retried.

Full raw/proof receipts: `cleanup-zeowork02-audit-20261105.json`, `cleanup-zeowork02-classification-proof-20261105.json`, `cleanup-zeowork02-bare-mirrors-20261105.json`, `cleanup-zeowork02-extra-normal-audit-20261105.json` and `cleanup-zeowork02-final-classification-proof-20261105.json`. The first completeness assertion identified the missing10; they were not excluded to make an assertion pass.

### Additional110 entries

Every listed DROP remains subject to the deletion hold. Never remove the enclosing raw-evidence/gate folders just because nested test repos are DROP.

| Path | Repo / branch / HEAD | Dirty / untracked | Commits outside cached remote branches and subjects | Stashes | Verdict / evidence |
|---|---|---|---|---|---|
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/cache/uv/sdists-v9` | uv cache sentinel; no repository/HEAD | N/A | N/A; empty Git marker | N/A | **DROP** — verified cache false positive, after word only |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/p3-readiness-20261024` | `matorclawson/zeoconnect` / `zeoconnect-tools/p3-readiness-map-20261024` / `48f977eb5aca` | 0 / 0 | 20; identical historical review set listed above and already patched | 0 | **DROP** — all local heads/tag covered by retained source store; no unique dirt |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_batch_fails_when_any_pi0` | synthetic / `main` / `a1a463346c3c` | 0 / 0 | 4; merge; other; contract; base | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_branch_commit_is_only_a0` | synthetic / `main` / `81af898f2e73` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_pin_read_from_its_merge0` | synthetic / `main` / `7b1a74adf342` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes0` | synthetic / `main` / `7b1a74adf342` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes1` | synthetic / `main` / `7b1a74adf342` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes2` | synthetic / `main` / `4ca6060f71da` | 0 / 0 | 4; merge; contract; other; base | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes3` | synthetic / `main` / `81af898f2e73` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes4` | synthetic / `main` / `81af898f2e73` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_arguments_are_required0` | synthetic / `main` / `46059b9fc391` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_batch_fails_when_any_pi0` | synthetic / `main` / `e488190ca172` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_branch_commit_is_only_a0` | synthetic / `main` / `4fd2cae8630c` | 0 / 0 | 4; merge; other; contract; base | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_pin_read_from_its_merge0` | synthetic / `main` / `4d7c4405d3a3` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes0` | synthetic / `main` / `056696124015` | 0 / 0 | 4; merge; other; contract; base | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes1` | synthetic / `main` / `5217bb973845` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes2` | synthetic / `main` / `5217bb973845` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes3` | synthetic / `main` / `5217bb973845` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes4` | synthetic / `main` / `5217bb973845` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_arguments_are_required0` | synthetic / `main` / `e488190ca172` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_a_batch_fails_when_any_pi0` | synthetic / `main` / `c2d891a2db84` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_a_branch_commit_is_only_a0` | synthetic / `main` / `c2d891a2db84` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_a_failed_build_adds_nothi0/gold` | synthetic / `main` / `496c64d10843` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_a_pin_read_from_its_merge0` | synthetic / `main` / `92acd0835574` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes0` | synthetic / `main` / `92acd0835574` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes1` | synthetic / `main` / `92acd0835574` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes2` | synthetic / `main` / `c2d891a2db84` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes3` | synthetic / `main` / `c2d891a2db84` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes4` | synthetic / `main` / `c2d891a2db84` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_after_the_interim_expiry_1/gold` | synthetic / `main` / `496c64d10843` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_an_unreadable_newest_feed0/gold` | synthetic / `main` / `44546e519400` | 0 / 0 | 2; two; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_arguments_are_required0` | synthetic / `main` / `9a9cbdefa2cb` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_is_descendant_uses_the_mi0/r` | synthetic / `master` / `05263d59e62e` | 0 / 0 | 2; two; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_the_builder_makes_one_who0/gold` | synthetic / `main` / `69417fe9c161` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_a_batch_fails_when_any_pi0` | synthetic / `main` / `c52bc4498e6b` | 0 / 0 | 4; merge; other; contract; base | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_a_branch_commit_is_only_a0` | synthetic / `main` / `48ddaa704f99` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_a_failed_build_adds_nothi0/gold` | synthetic / `main` / `04845d4fab8a` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_a_pin_read_from_its_merge0` | synthetic / `main` / `ea7194128344` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes0` | synthetic / `main` / `ea7194128344` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes1` | synthetic / `main` / `6936b1b7cbc4` | 0 / 0 | 4; merge; other; contract; base | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes2` | synthetic / `main` / `48ddaa704f99` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes3` | synthetic / `main` / `48ddaa704f99` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes4` | synthetic / `main` / `48ddaa704f99` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_after_the_interim_expiry_1/gold` | synthetic / `main` / `04845d4fab8a` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_an_unreadable_newest_feed0/gold` | synthetic / `main` / `0cdf8e355ed5` | 0 / 0 | 2; two; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_arguments_are_required0` | synthetic / `main` / `868be0291ffc` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_is_descendant_uses_the_mi0/r` | synthetic / `master` / `9c08fc0156fd` | 0 / 0 | 2; two; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_the_builder_makes_one_who0/gold` | synthetic / `main` / `258971bee2f7` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_a_batch_fails_when_any_pi0` | synthetic / `main` / `edc6cc9b4896` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_a_branch_commit_is_only_a0` | synthetic / `main` / `edc6cc9b4896` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_a_failed_build_adds_nothi0/gold` | synthetic / `main` / `29757b87979b` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_a_pin_read_from_its_merge0` | synthetic / `main` / `6f5764b3be79` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes0` | synthetic / `main` / `6f5764b3be79` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes1` | synthetic / `main` / `6f5764b3be79` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes2` | synthetic / `main` / `edc6cc9b4896` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes3` | synthetic / `main` / `edc6cc9b4896` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes4` | synthetic / `main` / `edc6cc9b4896` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_after_the_interim_expiry_1/gold` | synthetic / `main` / `29757b87979b` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_an_unreadable_newest_feed0/gold` | synthetic / `main` / `55db66e8658b` | 0 / 0 | 2; two; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_arguments_are_required0` | synthetic / `main` / `de2c18693cde` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_is_descendant_uses_the_mi0/r` | synthetic / `master` / `88103305b695` | 0 / 0 | 2; two; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_the_builder_makes_one_who0/gold` | synthetic / `main` / `beb24488a960` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_a_batch_fails_when_any_pi0` | synthetic / `main` / `76367202a8f0` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_a_branch_commit_is_only_a0` | synthetic / `main` / `62feb2393bfa` | 0 / 0 | 4; contract; merge; other; base | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_a_failed_build_adds_nothi0/gold` | synthetic / `main` / `11df76ad20c7` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_a_pin_read_from_its_merge0` | synthetic / `main` / `93b569bdab8f` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes0` | synthetic / `main` / `93b569bdab8f` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes1` | synthetic / `main` / `38fe05d0a2d9` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes2` | synthetic / `main` / `38fe05d0a2d9` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes3` | synthetic / `main` / `38fe05d0a2d9` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_a_wrong_pin_fails_changes4` | synthetic / `main` / `38fe05d0a2d9` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_after_the_interim_expiry_1/gold` | synthetic / `main` / `11df76ad20c7` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_an_unreadable_newest_feed0/gold` | synthetic / `main` / `80c315dcbc0e` | 0 / 0 | 2; two; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_arguments_are_required0` | synthetic / `main` / `76367202a8f0` | 0 / 0 | 4; contract; merge; base; other | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_is_descendant_uses_the_mi0/r` | synthetic / `master` / `66ad955db844` | 0 / 0 | 2; two; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_the_builder_makes_one_who0/gold` | synthetic / `main` / `11df76ad20c7` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_failed_build_adds_nothi0/gold` | synthetic / `main` / `2d01aa06a81e` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_after_the_interim_expiry_1/gold` | synthetic / `main` / `41cc543cd54d` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_an_unreadable_newest_feed0/gold` | synthetic / `main` / `3371e7d3c7bf` | 0 / 0 | 2; two; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_is_descendant_uses_the_mi0/r` | synthetic / `master` / `76bb5f5de694` | 0 / 0 | 2; two; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_the_builder_makes_one_who0/gold` | synthetic / `main` / `2d01aa06a81e` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_failed_build_adds_nothi0/gold` | synthetic / `main` / `49e9fc4cede3` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_after_the_interim_expiry_1/gold` | synthetic / `main` / `49e9fc4cede3` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_an_unreadable_newest_feed0/gold` | synthetic / `main` / `a1de555fbbb4` | 0 / 0 | 2; two; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_is_descendant_uses_the_mi0/r` | synthetic / `master` / `a1b6387433e0` | 0 / 0 | 2; two; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_the_builder_makes_one_who0/gold` | synthetic / `main` / `cb975a9cb318` | 0 / 0 | 1; one | 0 | **DROP** — author+factory blob proof, test leftover |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_failed_build_adds_nothi0/mirror.git` | synthetic bare mirror / `main` / `2d01aa06a81e` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_after_the_interim_expiry_1/mirror.git` | synthetic bare mirror / `main` / `41cc543cd54d` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_an_unreadable_newest_feed0/mirror.git` | synthetic bare mirror / `main` / `3371e7d3c7bf` | N/A / N/A | 2; two; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-6ec6-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_the_builder_makes_one_who0/mirror.git` | synthetic bare mirror / `main` / `2d01aa06a81e` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_a_failed_build_adds_nothi0/mirror.git` | synthetic bare mirror / `main` / `49e9fc4cede3` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_after_the_interim_expiry_1/mirror.git` | synthetic bare mirror / `main` / `49e9fc4cede3` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_an_unreadable_newest_feed0/mirror.git` | synthetic bare mirror / `main` / `a1de555fbbb4` | N/A / N/A | 2; two; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/author-gate-b2-evidence-20261024/tmp/pytest-of-rodbot/pytest-0/test_the_builder_makes_one_who0/mirror.git` | synthetic bare mirror / `main` / `cb975a9cb318` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_a_failed_build_adds_nothi0/mirror.git` | synthetic bare mirror / `main` / `496c64d10843` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_after_the_interim_expiry_1/mirror.git` | synthetic bare mirror / `main` / `496c64d10843` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_an_unreadable_newest_feed0/mirror.git` | synthetic bare mirror / `main` / `44546e519400` | N/A / N/A | 2; two; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t245/pytest-of-rodbot/pytest-0/test_the_builder_makes_one_who0/mirror.git` | synthetic bare mirror / `main` / `69417fe9c161` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_a_failed_build_adds_nothi0/mirror.git` | synthetic bare mirror / `main` / `04845d4fab8a` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_after_the_interim_expiry_1/mirror.git` | synthetic bare mirror / `main` / `04845d4fab8a` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_an_unreadable_newest_feed0/mirror.git` | synthetic bare mirror / `main` / `0cdf8e355ed5` | N/A / N/A | 2; two; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3b/pytest-of-rodbot/pytest-0/test_the_builder_makes_one_who0/mirror.git` | synthetic bare mirror / `main` / `258971bee2f7` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_a_failed_build_adds_nothi0/mirror.git` | synthetic bare mirror / `main` / `29757b87979b` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_after_the_interim_expiry_1/mirror.git` | synthetic bare mirror / `main` / `29757b87979b` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_an_unreadable_newest_feed0/mirror.git` | synthetic bare mirror / `main` / `55db66e8658b` | N/A / N/A | 2; two; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t3c/pytest-of-rodbot/pytest-0/test_the_builder_makes_one_who0/mirror.git` | synthetic bare mirror / `main` / `beb24488a960` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_a_failed_build_adds_nothi0/mirror.git` | synthetic bare mirror / `main` / `11df76ad20c7` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_after_the_interim_expiry_1/mirror.git` | synthetic bare mirror / `main` / `11df76ad20c7` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_an_unreadable_newest_feed0/mirror.git` | synthetic bare mirror / `main` / `80c315dcbc0e` | N/A / N/A | 2; two; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |
| `/Volumes/ZeoWork02/rodbot/zeoconnect-tools/t6/pytest-of-rodbot/pytest-0/test_the_builder_makes_one_who0/mirror.git` | synthetic bare mirror / `main` / `11df76ad20c7` | N/A / N/A | 1; one | 0 refs | **DROP** — actual bare clone of test factory, not feature work |

### One-line notification boundary

Counts increased by110 (>10), so the addendum allows one one-line count update. The earlier rule still forbids the final p1 under a foreign inherited identity. Prepare it locally, send only after the proper reseat yields Tools. Use the same stable cleanup ID, not a separate progress-mail thread. The initial6-entry draft was never sent and is superseded by `CLEANUP-zeoconnect-tools-20261105-p1-v2.txt`.

## Exact next action and final p1
After the proper reseat, run the requested own identity check without repairing or overriding inherited settings. If it is Tools, send **one** p1 to Architect with subject **CLEANUP zeoconnect-tools**, counts **LAND0 / PUSH0 / KEEP3 / DROP113 / UNKNOWN0**, and this report path. Prepared one-line data is in `CLEANUP-zeoconnect-tools-20261105-p1-v2.txt`; it has not been sent. Do not send progress mail. If identity is still foreign, send nothing and retain these files.

After reseat/permission, normal remote verification may settle the tag publication/ownership and future archive/retention decisions. No present transport refusal is worked around. Deletion/ref pruning/moves remain prohibited until the specific area receives the Architect/operator word.

## Evidence files

- `cleanup-audit-20261105.json`: current checkout metadata, branches, statuses,20 candidate hashes/subjects, stashes, shared stores, scoped discovery and original CSV rows.
- `cleanup-remote-check-20261105.json`: exact configured-transport refusals, evidence-tag mapping, candidate file paths and author timestamps.
- `cleanup-saved-review-packets-receipt-20261105.json` plus20 `.patch` files: additional local preservation with full hash/length verification.
- `cleanup-eng-owned-scope-20261105.json`: actual observed ENG-UK scope/results, no checkout found.


## Restart recovery — 2026-11-06T03:31Z

User confirmed the rescue identity/transport fault is repaired and explicitly permitted retrying failed Git reads. Own-prefixed `zmsg whoami` now returns zeoconnect-tools generation 1; inbox has 0 unread. Previous-run retained history records only unprefixed `zmsg whoami` identity checks returning dt-hud-editor; no unprefixed inbox/read/send/reply or foreign-seat mutation is recorded. Other reads used the explicit Tools prefix. No final cleanup receipt was sent before this recovery.

Configured Git reads now succeed without changing settings, accounts or transports. Source origin HEAD: af8f22866e978a5dfd4f34386534dce86876d819. Records origin HEAD: 4a69873134b5ff292680e2e42caa2d52532416bf. Source origin has no matching evidence tag; configured upstream returns annotated tag 6076bb7804e9222f640575f328c3ea3d36eae7ad, peeled commit 836914d36c6ffec724da74eedbf48a0c145eb9e5, exactly matching the retained historical chain. Thus the 20 historical review-packet candidates are remotely preserved by this upstream tag; earlier publication-UNKNOWN findings above are superseded. No push of that historical chain is needed.

Counts remain LAND0/PUSH0/KEEP3/DROP113/UNKNOWN0. No deletion, new archive/copy, feature work, gate, install or Git ref mutation performed. Retention of the three KEEP homes remains until checkout consolidation/session detachment and records coverage are resolved. The corrected operator direction keeps active work on AIPEMedia1 and prohibits new archives/copies; no migration or new home was created.

Next action: send the single pending cleanup receipt and identity-history finding to Architect, then remain parked on cleanup awaiting explicit area deletion/consolidation authority. No autonomous job or wake registered. This report is local only, not published to GitHub.

Final receipt delivery verified: `STORED msg-zeoconnect-tools-cleanup-zeoconnect-tools-20261105 -> architect` on 6 Nov recovery. Includes corrected identity, counts, remote tag preservation proof and inherited-identity history finding. No GitHub publication attempted; explicit cleanup word remains required.


## Post-reseat storage closeout — 2026-11-06

Authority: Architect `msg-architect-architect-after-reseat-zeoconnect-tools-20261106`, and the 6 Nov 03:35 UTC After the reseat section of the cleanup direction. No new work, PRs, gates, archives, remote ENG-UK writes or deletions are authorized. This section supersedes all earlier pending-send and publication-UNKNOWN text.

Checkout inventory remains 116 entries, LAND0 / PUSH0 / KEEP3 / DROP113 / UNKNOWN0. There is no outstanding PUSH or UNKNOWN checkout. Source review-packet preservation is verified by the exact upstream annotated tag and peeled commit above. The private records repository was checked using `gh repo view`: PRIVATE. A normal `git fetch origin` succeeded; the existing `records/zeoconnect-tools` branch had zero commits ahead or behind its corresponding remote branch before this record was filed. No historical source commit needs an additional push.

The full report is filed at `projects/zeoconnect/evidence/zeoconnect-tools/CLEANUP-zeoconnect-tools-20261105.md` on the existing private records branch. It contains metadata, paths, commit IDs and audit conclusions only; no patch contents, credentials or raw provider data are included. The source patches stay local and are not uploaded. Filing this requested record creates no archive, clone or backup tree.

Additional retained artifact classification, separate from the 116 checkout inventory:

| Artifact group | Verdict | Evidence and action |
|---|---|---|
| `/Volumes/ZeoWorkCS/zeoconnect-tools/evidence/cleanup-saved-review-packets-20261105/` — 20 patches, 6879380 bytes | DROP | Exact original historical chain is now verified on upstream under evidence/review-packets-20261008. Retain the hash/length receipt; delete no patch until the explicit area word. |

Combined counted groups: 117, LAND0 / PUSH0 / KEEP3 / DROP114 / UNKNOWN0, including the one grouped patch-set row. The checkout-only totals remain directly comparable to the previous receipt. All deletion recommendations remain unapplied. ENG-UK coverage remains the completed read-only owned-root audit above; no new ENG-UK job or write was performed.

No repository push is currently known blocked. On successful normal records push and SHA readback, send one CLEANUP-STORED notification with the verified commit URL. The next delivery action is the explicitly authorized deletion/consolidation batch, owned by Architect/operator. No running job or registered wake is claimed.
