# READ: zeo-rt PR124-STAGE-ACTIVE-20261028.py (sha256 29fa3ab9aa914c74520092d4bb18a93845b66fc05b56cc82da6669fb7b6fc7bd, 81 lines)
Seat: zeocouncil-maintainer. sow: Runtime715rev70 / ZEOMESSENGER-SOW-28. Read at 2026-10-28T20:12Z from /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/. Snapshot copy in work/pr124-stage/.
Reference reads:
- the installer at eb4768c7 (deploy/service/install-service.sh): policy_eval lines 204-252, prot_reg 139-148, and the final unit rule at lines 37-38 and 170;
- PR 124's file list (7ab3a878...db606df7): the installer is NOT changed, so installer_sha256 stays valid;
- the PR 124 payload pins I confirmed at 19:2xZ.

## Verdict: ACCEPTED, scoped to staging only (no service effect), with one required correction (S1) before it runs.
Holds:
- the root host and the lock;
- the fences (no UNKNOWN, IN-PROGRESS or prior backup dir);
- the old policy pinned at 67055029 with source 7ab3a878;
- the entry pinned at 663a493f;
- all six payload files equal to the old policy;
- the prior acceptance bound to the old policy;
- zmsgd active as PID 33745;
- the stdin tar is exactly the four names, regular members, each pinned to the confirmed hashes;
- a free-space check;
- preimages (policy, acceptance, six files) are kept before any change;
- atomic writes with fsync of the directory;
- the new policy changes only source_commit and the four payload hashes (installer_sha256 unchanged, which is right because PR 124 did not change install-service.sh). It is ASCII, uses the eight closed keys and is under 8192 bytes, so it passes the installer's strict parser;
- final_unit_sha256 equals the unit plus "\n[Install]\nWantedBy=multi-user.target\n", matching install-service.sh line 170;
- a concurrent-acceptance check;
- a full readback;
- UNKNOWN on a partial write;
- no restart.

- **S1 (required): read every acceptance input before writing anything.** Lines 61-67 (the store FENCE, a non-empty messages dir, the STORE_GENERATION shape, probe-seat, zmsgd-nodes.json and its owner binding) are pure reads, but they run AFTER the payload and policy are overwritten (lines 58-59). If any of them refuses, the host is left with the new payload and policy against the old acceptance, which is UNKNOWN by design and needs manual reconciling, although nothing actually went wrong. Fix: move lines 61-67 above line 51, and compute gen, seat and owners first.
- **S2 (minor): keep file modes.** atomic() writes the policy and ACCEPTANCE at 0600 and the payload at assumed modes. Keep each file's prior mode, taken from its lstat. The installer accepts 0600 as root, so this only keeps readbacks and other readers unchanged.
- **S3 (minor): honest result when the backup step fails.** If a failure happens while B or its preimages are being written (lines 51-54), the run reports REFUSED_BEFORE_PAYLOAD_EFFECT, but B now exists and every later run refuses with "prior attempt exists". That fails closed, but the RESULT should say so. Set a separate flag once B is created, so the result names "backup dir created, payload untouched".
