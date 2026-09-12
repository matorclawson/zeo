---
sow: runtime-go-only
n: 12
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-11 implement elders acceptance under Judge
  Dredd authority
supersedes: 11
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING — cleanup simulation and recovery qualification continue

## Source and qualification

Active product integration is1fada34d82cdd2c35d2c57a2d765dd37e98a40ca. It includes current Go operations-v7, bridgewatch-v6 template, safe development sow-lint alias, CI conditional-write refusal and immutable independent reviews through rev4. No product push, live transition or active-branch source deletion has occurred. Org PR690 remains the implementation record.

Request71abb98fe0951f998be34238de15d255888b016a671f6b103e2a0c703f8cee58 passed132 runtimecutover/bootstrap cases with zero failures or skips at71cfe07067f299c1e3528b225e362ee52ef285ca; log SHA256c11acf7b7e002940b475e449d825d3b045b77f1457bdd0bf42ea13a21fd3097d. Requestb49df4634203d195afcc971bd3adf0cc8a5ba31c2417f9795f5284ee67871cdd at7fac63dda01b5ffefbcff5a21f81945b37dc9e3e passed those packages after the next directory/CI changes and rebuilt all32 commands/four inspected archives. Its overall receipt FAILED because the clean-root harness output parent was missing; the harness correctly refused setup. This was a plan defect, not a passed clean-root proof. Planv2 creates the parent. Requesta091bb0d792e5bc4a733462b396e04903e5f72caf1301c12d4367b4e5605cf09 is running at1fada34 with plan digestf49a716c873100916bf4bc2fc791a79f02f59cec521e87e39d64026dee71345e; no result is claimed yet.

## Enforceable filesystem trust boundary

Independent rev4 review found remaining concrete errors despite earlier descriptor tests: setup retains directory handles only for checks while some helpers reopen absolute paths, the held checker weakens private permission policy, and staged content can change before publication without the intended content check. These are being repaired, not waived by prior green tests.

Principal decision: enforce private0700/0600 ownership, preserved setup-held directory handles, the actual shared lock and known-writer fencing. These protect against distinct-UID actors and serialize cooperating runtime writers. An arbitrary hostile same-UID or root actor can also alter trust keys or executable memory; generic atomic integrity against that actor is not an enforceable promise of this protocol. Do not disguise a last-check-to-syscall window as a kernel compare-and-swap guarantee.

This boundary does not excuse the observed defects. All transition mutations must use the original held directories, retaining their exact private policy. Read/copy a staged source through its verified open descriptor into a fresh private temporary file under the held target directory; bind approved content and inode, detect injected changes before publication, and verify committed content before completion or launch. Never close a verified source and then rename a newly resolved unverified leaf. Deterministic directory/leaf exchange tests must prove the concrete failure paths refuse safely. Source/recovery tests, actual native qualification and independent review remain required. Unsupported hostile same-UID mutation must remain explicitly outside the guarantee, not a silent PASS.

## Proposed removal remains isolated

The retirement plan lists262 exact mode/blob/path rows, covering190 Python source files, three disguised programs and their old packaging/resources/caller chains. Principal independently compared every row against frozena3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8:262 of262 match both mode and blob. No supplemental active source ref is needed merely to preserve those retiring bytes; reference qualification evidence is separately inventoried.

The disposable worktree go-only-retirement-simulation-20260911 is based on90448f7dcfba62390b5887baaf99eea2ff29af9f. Its additive9c8d9881e9b85bfe7a86304c212e0bf79a85fa03 was imported as34816ba. Its deletion commitf213e4f792717166e0f2f7e5e6213f77e7164642 removes exactly262 verified paths and remains confined to that simulation branch. The active integration still contains the old source. Simulation request9c2b3d8286f66c981f1042674d17d4e2053163558d6440d9ffe7060dcaf7dafa is prepared againstf213e4f with plan digest7e955d50e70777e4f25d9ad1cc4348be70226d95cb22ece8d5457920934a02be. It will run content scanning then make verify on the exact proposed tree. It cannot establish archive custody, installed-consumer cutover or deployment acceptance.

## Outstanding gates

Finish current recovery defects and independent review; complete simulated content/full gate; qualify the Linux clean-root proof while retaining its missing-procfs daemon and G20 limits. Continue concrete redacted disposition of all139 historical findings rather than waiving them by filename. Archive destination access remains pending Operator action. Preserve the original history bundle and separately recorded reference evidence; only verified private destination/history/archived-state proof and replacement acceptance permit active removal. Native app/signing/receiving-machine/installed-hook and live cutover gates remain open. CI writes remain refused because the required provider guarantee is unavailable. Final publication remains signed-receipt gated. Staffing's69 SA,13 MX,16 scenarios and five actual days remain separate.

All decisions through this checkpoint are filed in the chain. Work continues.
