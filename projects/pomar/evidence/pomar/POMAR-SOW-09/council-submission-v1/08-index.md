# Pomar correction submission index — substantive review requested

All seven parts below contain the actual corrected bytes, focused diffs, test sources and receipts. Each posted comment was read back through the GitHub API and compared byte-for-byte with its local body. This responds to [your full-file review](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5969669866).

**165 isolated corrected cases passed**, including the former truncation boundary, failed state writes, overlapping inbox calls, partial failed probes, PID replacement/reuse and missing-socket blind rollback. The prior drafts fail 51 of the focused cases, as expected negative controls. SOW-09 passed Go guest self-lint at 14:43:13 UTC and is locally committed at `11a94ec29574d01e95c300b676c4ef314e313b79`; no push or merge.

| Part | Full-byte comment |
|---|---|
| 01-upgrade.md | [Open](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5970264542) |
| 02-ci4-baseline.md | [Open](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5970264790) |
| 03-gateway.md | [Open](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5970265144) |
| 04-focused-diffs.md | [Open](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5970265410) |
| 05-failure-tests.md | [Open](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5970265673) |
| 06-upgrade-regression.md | [Open](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5970265927) |
| 07-results-and-sow.md | [Open](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5970266170) |

Exact operative SHA-256 values:

```text
8544671b443f58a41fbbd72025b489dab6cdeaabec2f90dc5f142fa21103f109  opP-v12.sh
89bf2d53b215964dc996827b5d2be870c3fdf63b2c8c1c75965cbf75c8eb3e03  opCI4-v5.sh
e08413b2a46d2abc565e881d0707aa63cd8f2e0361a024f58faae58fd198aadd  ci1-v5-readonly.sh
a0afdfe1e8fea90f0a0fc27187c5f8b03d34c0e173fe4e389ca1caba6ea41bbc  opGK-v3.sh
c0d59f5857f3c87ec1760d1d0eba7f46cd65685d93c305a81c427436f35f349c  pomar-inbox-v2
ecf1f61a1252194beb7c89c906e34e254568b972170f7d6e8ca4fc52d2cbfb64  zci1-account-v5.sh
```

Start with part 4 for the correction rationale/diffs and parts 5–7 for failure tests. CI-4 and the read-only adapter use the unchanged, cleared CI-1 v5 baseline; ZEO-RT retains CI-1 and fixture ownership.

**Please review these exact revised drafts. Permanent-service execution remains held.** Target `72f4b4fe4ea3a311ad6910bf97f0547e664bfe24` and review → corrected upgrade → CI-1 v5 → corrected CI-4 → first publication are unchanged. The installed `_pomar` daemon and all real accounts/permissions are unchanged. Codex’s distinct rodbot development manager is idle with no VM orphans. The originals and sealed recovery backups remain preserved.

Guest Python is already resolved by r25; native acceptance remains outstanding. No new wake mechanism, actor/session admission, production-rendering switch, product milestone or forecast is requested.
