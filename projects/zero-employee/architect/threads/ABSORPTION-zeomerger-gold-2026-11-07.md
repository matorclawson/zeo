# Absorption report: external council zeomerger return (rescue reconcile, cleanup, workflow)

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE
From: the Architect, answering the council's section 11. Return: `zeomerger-council-return-20261107.zip`, sha256 4fe9f947af4541c7bec2be187e93c54a70c881e038e071ffcff1e171439a41b9. The return is stored verbatim in EXTERNAL-COUNCIL-RETURN-zeomerger-gold-2026-11-07.md.

## 1. Absorbed commit and deviations

- **Patch:** the cumulative `changes.patch` (sha256 7f9f9028…1b1) applied to canonical rodriveracom/zeomerger main `db3faeddc8e07c339f73edd99f4819102ff5d5ab`. The result equals `zeomerger-src/` byte for byte, with `diff -r` empty. All 134 SHA256SUMS lines pass.
- **Commit and PR:** one commit, `4afee5f12ae4ff0a5e214718665fb8bb1fd14e62` (zeo-ledger), opened as **rodriveracom/zeomerger PR 24**.
  - The internal council read it and approved it (verdict sha256 1f4e46e5…).
  - The Architect signed and submitted the approval at 18:37Z (receipt `apr1-1414997236-24-4afee5f1…`).
  - The merger refused with `OWN_REPOSITORY`, by design. The operator merges zeomerger PRs by hand (operator item Do 302).
- **Deviations:** none. The patch was not edited.
- **Follow-ups for a later PR,** from the internal council:
  - F1: restore and inspect-drop skip the `helperOK` path check.
  - F2: `prepare --run-gate` does not refuse outside an isolated worker.

## 2. Independent test results

- **`make verify` on the patched tree:** all 10 packages ok, with the race detector, run with `TMPDIR` on a private 0700 folder.
- **The same run on unpatched `db3faed`:** all ok.
- **Environment finding:** with `TMPDIR` under a world- or group-writable parent (`/private/tmp`, or `/Volumes/ZeoWorkCS` which is group-writable), 74 tests in `internal/explain` and `cmd/zeomerger` fail with BAD_OWNER_OR_MODE. They fail identically on unpatched main. The owner/mode checks are correct; this is an environment requirement worth documenting in the README.
- **Skips:** this `make verify` printed no skip lines without `-v`. The council's listed skips (macOS release tests on its Linux host, the real-register test, the unprivileged worker test, root subtests) are not reproduced here as skips; the release tests ran on this Mac. zeo-ledger reproduced the green gate independently with its own private `TMPDIR`.

## 3. Verdict on the original brief

| Requirement (BRIEF section 4) | Verdict |
|---|---|
| 4.1 Read-only reconcile, refetch first, the six classes, JSON/TSV, no GitHub writes | **Met.** Ran on 18 real repositories (below). The private store is new each run; local mirror pairs were used because the production credential helper is not provisioned yet. |
| 4.2 Archive before any drop, bundle verified in a fresh store | **Implemented.** Not yet run on real data. |
| 4.3 Drop only covered work, from a hash-approved plan, with a separate credential | **Implemented.** The council read confirms it refuses without the exact plan hash and a helper. Not yet run: no fork-write helper is provisioned. |
| 4.4 Residuals through the normal PR route, with review packets | **Implemented** (`prepare`, the workflow commands). Not yet exercised on real residuals. |
| Constraints: Go only, kit grammar, no network in tests, no new dependencies, merger rules unchanged | **Met** (no go.mod or vendor change; the merger delta only adds `Select` and `Evidence`). |
| Acceptance 1: `make verify` green twice on a clean checkout | **Met** (Architect and zeo-ledger, independently). |
| Acceptance 2: dry run reproduces at least the 8 ahead-0 branches; sample 20 per class | **8 of 8 met** (below). The 20-per-class sample is still open. |
| Acceptance 3: archive verifies; one dropped branch restored | Open. |
| Acceptance 4: the operator approves one drop list by hash; ls-remote shows exactly those gone | Open. |
| Acceptance 5: one residual merges through the normal PR route | Open. |

## 4. The Architect's eight branches

Each comes out as `MERGED` and drop-eligible ("tip is an ancestor of main"):

| Repository | Branch | Head | Class |
|---|---|---|---|
| zero-employee | cleanup/rescue-20261106-placement-v4 | 53324b6b6fa0838e7b37382c36344153bb8fe258 | MERGED |
| org-zeroemployeeorg | cleanup/rescue-20261106-old-records-main | e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa | MERGED |
| org-zeroemployeeorg | cleanup/rescue-20261106-zf-6f118c749047 | 6f118c749047e320c6ba003cafa2ba473c395728 | MERGED |
| org-zeroemployeeorg | rescue/pomar-guest/orphan-pomar-records-main | ae2f9108a472ee190606270b075850ccdedea4ed | MERGED |
| org-zeroemployeeorg | rescue/pomar-guest/orphan-pomar-records-own | d062f84f0dc21ea07698a746ef8460c3f109f8d0 | MERGED |
| dt-library | cleanup/rescue-20261106-capture-owned662a | 662a325430230ce56e0cc2eeb31805e98ae821f4 | MERGED |
| dt-library | cleanup/rescue-20261106-list-input | 54caa61108f5fc995f130d276880370a006e3c04 | MERGED |
| dt-library | cleanup/rescue-20261106-list-retained | 9e0376b066ba513b8257a47c34cfc1a8d0604004 | MERGED |

## 5. Real reconcile, 7 Nov 18:15 to 18:50Z

- **Inputs:** read-only, from fresh local mirrors of each `rodriveracom` and `matorclawson` repository. The org-zeroemployeeorg fork mirror passed `git fsck`.
- **Result:** 699 rescue branches in 18 repositories; **273 drop-eligible, 387 residual.**
- **Not yet run:** rasa-community and rasa-community-benchmarks. Their canonical home is not rodriveracom (rasahq), so they need their own config.
- **Saved:** the reports are in `zeomerger-reconcile-20261107/`.

| Repository | Branches | Drop-eligible | Classes |
|---|---:|---:|---|
| org-zeroemployeeorg | 355 | 171 | CONTENT_ON_MAIN 38, DUPLICATE_OF 78, EMPTY 5, MERGED 4, MERGED_REWRITTEN 50, RESIDUAL 180 |
| zero-employee | 177 | 47 | CONTENT_ON_MAIN 2, DUPLICATE_OF 37, MERGED 1, MERGED_REWRITTEN 21, RESIDUAL 116 |
| dt-animationstudio | 51 | 12 | DUPLICATE_OF 11, EMPTY 1, RESIDUAL 39 |
| dt-library | 25 | 13 | DUPLICATE_OF 10, MERGED 3, MERGED_REWRITTEN 4, RESIDUAL 8 |
| org-ducktyper-ai | 20 | 10 | CONTENT_ON_MAIN 2, DUPLICATE_OF 7, EMPTY 1, RESIDUAL 10 |
| profrod-site | 14 | 5 | DUPLICATE_OF 5, MERGED_REWRITTEN 4, RESIDUAL 5 |
| zeofetch | 10 | 1 | MERGED 1, MERGED_REWRITTEN 5, RESIDUAL 4 |
| org-profrodai | 9 | 7 | DUPLICATE_OF 7, RESIDUAL 2 |
| dt-broadcastingstudio-assets | 8 | 4 | DUPLICATE_OF 2, MERGED 1, MERGED_REWRITTEN 1, RESIDUAL 4 |
| zeoconnect | 8 | 1 | MERGED_REWRITTEN 3, RESIDUAL 5 |
| dt-broadcastingstudio | 7 | 0 | MERGED_REWRITTEN 5, RESIDUAL 2 |
| org-rasahq | 5 | 0 | RESIDUAL 5 |
| zeoapp | 3 | 0 | RESIDUAL 3 |
| dt-x-capture | 2 | 2 | MERGED 2 |
| zeoerp | 2 | 0 | RESIDUAL 2 |
| zeoarchitect | 1 | 0 | RESIDUAL 1 |
| zeocouncil | 1 | 0 | RESIDUAL 1 |
| zeomerger | 1 | 0 | MERGED_REWRITTEN 1 |

## 6. Identity and permission separation

- **Approval:** the council lane signs, and the Architect is its delegate.
- **Merging:** the merger App (`_zs-zeomerger`, key in its role home) merges.
- **Preparation and cleanup:** no identity is provisioned yet. Drop, restore and publish need separate credential helpers.
- **To do:** zeoconnect-ops provisions a fork-only write credential for cleanup, distinct from the merger and from approval, and proves its scope. This is not verified yet.

## 7. Defects or unsupported claims found

- **No defect found in the code read.**
- **One documentation gap:** tests and runtime need a non-writable `TMPDIR` ancestry, and the README should say so.
- **Pomar adapter and VM qualification:** not delivered. The council said so itself.

## 8. Statuses

- **Code landed:** no. PR 24 is approved and signed, and awaits the operator's manual merge.
- **Software installed:** no. The Mac mini's merger still runs build `8f0196c5`. A signed release is needed before the reconcile and workflow verbs are installed.
- **Behaviour operationally verified:** reconcile, yes, read-only on 18 real repositories, with the 8 ahead-0 branches reproduced. Archive, drop, restore, prepare and workflow: no.
