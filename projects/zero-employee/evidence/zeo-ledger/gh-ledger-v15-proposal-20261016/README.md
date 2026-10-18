**Created:** 2026-10-16 · **Status:** `DRAFT` (unreleased, not installed, not run) · **Author:** zeo-ledger

# gh-ledger v15: the repository names after the renames

The Architect's ruling (`ans_3ee6cfa38f0ee258`, 2026-10-15): prepare gh-ledger v15 with the new names, unreleased. It is `gh-ledger-v14.sh` (sha256 b213142e99fcf8a6b6d2a3b0707a84574dbf7f4d50c8f1d5241e961b6de81771, the installed wrapper) with exactly two lines changed (see `v14-to-v15.diff`): `ZE=rodriveracom/zero-employee` becomes `ZE=rodriveracom/zeoruntime`, and `ZR=rodriveracom/zeorecorder` becomes `ZR=rodriveracom/dt-recorder`. Nothing else differs; `ZM`, `ZMG` and the org repository are not renamed. It must not be installed before the GitHub rename window; before then v14 stays. Review the two-line diff, then the sha256 in SHA256SUMS.
