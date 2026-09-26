# eng-uk-0006 (the MacBook Pro): every host change ZEO-RT has made, and what is current

**The one current place** for ZEO-RT's changes on this host. It is the interim until `zeo host` exists (ZEO-RT-SOW-56).
- **Pomar owns** UIDs and GIDs 410–419, `/private/var/pomar*`, `/usr/local/libexec/pomar` and `org.zeroemployee.pomar*`, and comes first here (R-37 §3.2).
- **`rodbot` here is Pomar's stream,** and `zeobuild` is zeoapp's builds.

**Checkable as code now** ([zero-employee#169](https://github.com/rodriveracom/zero-employee/pull/169)): `zeo host check --manifest hosts/<host>.json` reads every applied item below against the manifest in zero-employee's `hosts/`. It prints ok, differs, missing, needs-root or manual. On matormini on 2026-09-26, as `rodbot`: 35 ok, 3 needs-root, 2 manual (with the stacked PR's sshd, HTTP and CI-machine items).

| # | Item | Ruling | State | Applied (UTC) | Script | Evidence | Undo |
|---|---|---|---|---|---|---|---|
| 1 | `zeodev` with a move key (v1) | r6 §2.3 | **superseded, never run** (r7: the move key comes out) | — | [`zd1-account.sh`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/a7b4ca9a/projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-54/zd1-account.sh) `1ca81694e4a6…` | — | — |
| 2 | user `zeodev` (505), iMac key only, `com.apple.access_ssh` | R-37 a1 §3.1, r6 §2.3, r7 | applied | 2026-09-26 05:20 | [`zd1-account-v2.sh`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/c2b9bbad/projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-54/zd1-account-v2.sh) `f424d4438cd2…` | [`zd1-v2-readback-operator.txt`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/fc77d3cf/projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-54/zd1-v2-readback-operator.txt) `8997ced1e59b…` (its one `NOT OK: sudo` is a readback defect; passed per the elders) | [`zd1-undo.sh`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/a7b4ca9a/projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-54/zd1-undo.sh) `bf7f4ca04925…` |
| 3 | read of Pomar's launcher, tools, disk, shares | R-39 §3.5 | applied (read-only) | 2026-09-26 05:27 | [`zd3a-probe.sh`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/fc77d3cf/projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-54/zd3a-probe.sh) `41cae13b8ff3…` | [`zd3a-probe-output-operator.txt`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/99d27646/projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-54/zd3a-probe-output-operator.txt) `e9603dac1bbb…` | — |
| 4 | launcher copy, ZEO-RT's seat and token (`repo` + `read:org`, r9 §1), checkouts (Z-3) | R-37 a1 §3.5–6, r6 §3, r7 §4, r9 §1 | **approved** (r9 §1), to run as posted | — | [`zd3-seat.sh`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/99d27646/projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-54/zd3-seat.sh) `79c7a8ee0899…` | — | [`zd3-undo.sh`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/99d27646/projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-54/zd3-undo.sh) `a01700521cb8…` + revoke the token on GitHub |
| 5 | Claude Code `/login` in `zeodev` (Z-4) | r6 §4, r7 §4 | manual, pending | — | operator (SOW-54) | — | `/logout` |
| 6 | readbacks R-37 a1 §3.9 (Z-5) | R-37 a1 §3.9 | pending | — | [`zd5-readback.sh`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/99d27646/projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-54/zd5-readback.sh) `d45bb1d5346a…` | — | — |
| 7 | ZEO-RT's Claude Code settings in its clone (M-0) | SOW-54 | pending | — | [`stepM0-zeort-settings.sh.txt`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/9afce546/projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-54/stepM0-zeort-settings.sh.txt) `40df2f1f439d…` | — | delete the two files in `.claude/` |

**Z-3 leaves a credential helper (r9 §1.3).** `gh auth setup-git` writes a `credential.helper` entry into `~zeodev/.gitconfig` that calls `gh auth git-credential`. It is harmless when `GH_CONFIG_DIR` is unset, since `gh` then finds no login and fails closed. Z-3's undo leaves it. Z-3 v2 and Z-5 v2 (SOW-58) are the next revisions, and neither blocks tonight's run.

**Operator's open decisions here:** the four inactive Public-folder share points; Pomar owns the host's rules.
