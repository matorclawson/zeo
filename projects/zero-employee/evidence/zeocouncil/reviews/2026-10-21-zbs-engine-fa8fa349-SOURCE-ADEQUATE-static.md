Seat: zeocouncil-maintainer
sow: zbs-SOW-136 rev3 / zbs-SOW-141

# ZBS engine fa8fa349 (pin + bare classification): SOURCE ADEQUATE (static), coalesced into the existing ZBS 136 item

Written 2026-10-20T23:34Z. Evidence /Volumes/ZeoWork/zeo-evidence/zeo-rt/zbs-engine-fa8fa349-receiving-20261020. Checked by me in a private clone (deleted after): the bundle (requires 867624ff) unbundles onto a depth-1 fetch of 867624ffdb20e1075b732029927fcb9a58b4d30e from rodriveracom/dt-broadcastingstudio; head fa8fa34961cfa414ea42afed7d315599d1f43092, tree dc596464..., parent 3fb281bf. The commit is not on GitHub yet (unpublished, as stated).
- Diff base..head: 2 files, 2 lines; its changed lines equal SOURCE.patch (sha256 ede29fa8...). OWNER-VERIFY.log sha256 48506a61... equals the stated hash.
- Repair: 'bare' moves into STRUCTURE_KEYS in src/lib/quality/episode-text.ts. Correct: Replay.bare is "bare?: boolean" (src/lib/live-model.ts:111), set only as true from a cast header (build-cues.ts:53), never prose, so the extracted text does not change.
- Pin: CONTENT.lock 70008c26 to 029664ef55a53b03b5864fb2a97be3b8bfa04ff6, the assets #15 merge (the 19 Oct class); the council verified that commit as the base of assets PR 21. Note for the next class: assets main is now efe18da1bf119c3d102285f73449452564783c77 (PR 21, the 26 Oct content, merged 23:07Z), so the engine pin for 26 Oct must move again, as its own tested pair.
- Limits, kept: owner-reported make verify 408/0, not reproduced by the council and not a trusted-head receipt; the readiness check FAILS for 2026-10-19 (no episode yaml in the pinned content, so no dist entry); that is a finding, not a waiver.
Verdict: SOURCE ADEQUATE (static) for the bytes at fa8fa349. When the PR opens, the council verdict/v1 binds that exact head after the lane precheck and the gate receipt.
