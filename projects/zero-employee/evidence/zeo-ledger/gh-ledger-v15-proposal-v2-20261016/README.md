**Created:** 2026-10-16 · **Status:** `DRAFT` (unreleased, not installed, not run) · **Author:** zeo-ledger · **Supersedes:** `../gh-ledger-v15-proposal-20261016/` (written against mapping v1; that folder stays as history and must not be installed)

# gh-ledger v15, corrected to mapping v2

Mapping v2 (`projects/zero-employee/handover/MAPPING-repo-renames-v2-2026-10-16.md`, sha256 f54bf1616dfc50795722c1fa20f61a52e4f447d1395d164b738695da0c0bf166) keeps `zeorecorder`. This v15 is therefore `gh-ledger-v14.sh` (sha256 b213142e99fcf8a6b6d2a3b0707a84574dbf7f4d50c8f1d5241e961b6de81771, the installed wrapper) with exactly ONE line changed (see `v14-to-v15.diff`): `ZE=rodriveracom/zero-employee` becomes `ZE=rodriveracom/zeoruntime`. `ZR` stays `rodriveracom/zeorecorder`; `ZM`, `ZMG` and the org repository are not renamed. The first proposal, with `ZR=rodriveracom/dt-recorder`, is wrong under v2. Not for installation before the GitHub rename window; v14 stays until then.
