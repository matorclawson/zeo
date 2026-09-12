---
sow: runtime-go-only
n: 13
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
supersedes: 12
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING — packaged Go execution passed; removal qualification continues

## Source and recovery review

Active integration is `360f7ab1f3eca251ee24a9794160ac4865f80d3e` on `master/runtime-go-only-20260911`. Its implementation through `515fd3faa0a41182c4f07fc4ce69aa73888f1fb4` includes the cost selector correction, shared pure relay decoder, original setup-held filesystem capabilities, preserved private-directory policy, verified publication/replacement staging and direct-file accepted-work anchors. Later commits add immutable reviews only. Python remains in this active branch. No product push or live transition occurred.

Independent reviews rev5 and rev6 are committed as `6745a68` and `360f7ab`. Review rev5 found that descriptor traversal had regressed valid single-file snapshot anchors to a directory-only operation. The correction classifies the final anchor through its held parent without following symlinks; regular files and directory trees retain their supported behavior. Tests cover immutable/append files, unchanged and appended recovery, prefix rewrites, truncation and symlink refusal. Rev6 found no remaining source blocker within its explicitly bounded review and the trust boundary filed in SOW12. That is source review, not native execution acceptance.

## Packaged execution without Python

Request `7ed4a94099d637879eb16b41a3e5f75eb37b6991e6104b30f68eca202cf7f121` PASSED at source `dbf1d4acb7ca756f6097918a9cfd32dc698ea773`, before the direct-file correction. Its plan digest is `ddbd25326998b5cbcb79e475b2beb6915a8253896cb5181ca61287cd47456448`; full log SHA256 is `48a185d160c6290869e9378a9487e8128b1601dc35bc1aa0e1f8b2d80457fa11`. Runtimecutover, bootstraptools, relay, cmd/zeo and legacyquery race tests passed. All 32 commands across Darwin/Linux and amd64/arm64 built, and all four archives passed content inspection.

The Linux arm64 archive SHA256 is `f7c414cf3f6bc3d92e0ffe9090a55e446511be5f0263c46635b1f170cbb9f80a`. The accepted isolated worker then constructed an empty chroot and ran the packaged binaries as UID/GID 65532 with an empty environment, without Python, a shell, a source checkout or package manager in the root. All eight executable identity checks, zeo/sow-lint version and help, initialization/scaffolding with idempotence, board/cost queries, read-only installation refusal, valid/refused receipt validation and MCP requests passed. The runtime test output contains expected refusals with their expected exit statuses; these are not silently omitted failures.

The clean-root receipt explicitly records `daemon_service=NOT_QUALIFIED` because real procfs is absent and `receiving_release_G20=false` because a builder-owned chroot is not a separately receiving machine. Its SHA256 `ffa47f999da41ed4ae4f55703d4def0b1fb10796bf443d4e6066bf196ee5f553` was independently matched after read-only retrieval. Evidence-manifest SHA256 is `c3196f98f9f85a576cc66b9abeee5528ee227e670257c8a3876f144de67c59fc`. The actual cost invocation exposed a dispatcher defect in earlier failed request `a091bb0d792e5bc4a733462b396e04903e5f72caf1301c12d4367b4e5605cf09`; `aad9792` corrected common `--root` and `--rates-file` option selection and added a real initialized-corpus CLI regression. The prior receipt remains FAILED.

## Removal rehearsal

The first simulation request `9c2b3d8286f66c981f1042674d17d4e2053163558d6440d9ffe7060dcaf7dafa` FAILED with one content finding: an embedded Python-dependent package-upgrade command in `docs/codex-swap.md`. Its log SHA256 is `4015c290c6b9c81db6668e5e9b53eeecd5219077aee9d70417a092f20dc353ee`. The retained guide now uses qualified Go distribution/source checks, imported as `7fe3e77`; the no-Python checker was not weakened.

The disposable simulation is now `108e8c10b99f72d563f597c58bd08e80e042e724`. Its tree differs from active implementation `515fd3f` by exactly the original 262 manifest deletions and nothing else. Request `1ae92bdd15532c7d940758bc0a71c1f2390f2b91d38a3eb1607fdb885e5b22ef` is running the content gate and full `make verify` against that exact source, plan digest `a2dc18fc86d7f229a77794506928e21d731f863c285f553d8bf81988e95ccbfd`. No outcome is claimed at this checkpoint. Prepared request `ea94434db60dea3cbdf1bd2c9c963fe8bdf145f75d214c86d730fe28112cb517` was not executed because the direct-file fix arrived before dispatch.

## Archive and remaining acceptance

The complete original history bundle and 262 retiring blob/mode identities remain as recorded in SOW12. Redacted archive review revision 2, product commit `26ac25c`, proposes 91 non-secret and 27 synthetic dispositions; 21 findings across 11 distinct values remain unresolved. No values were printed, authenticated against providers or transferred. A separate contributor is independently checking the proposed dispositions against raw-object structure and consumers. These proposals do not modify the original scanner report or authorize archive transfer.

The authenticated principal still lacks permission to create the requested private archive under `rodriveracom`; the Operator's earlier access request remains pending. Archive custody, independent destination clone/ref/content checks and archived-state readback remain required before importing removal. Native Swift/app execution, real service/cutover interruption, installed consumer/enforcement changes, approved CI image/controller promotion and separately received signed distribution remain open. CI policy writes retain the signed-preimage refusal decision in SOW11. Staffing's 69 SA, 13 MX, 16 scenarios and five actual operating days remain separate.

Next: inspect the complete removal-gate outcome; repair any concrete failure and rerun on exact source; finish independent archive disposition review; update the acceptance matrix and preserve a runnable continuation for external prerequisites. All decisions through this checkpoint are filed in the SOW chain. Implementation continues under the Operator's accepted directive.
