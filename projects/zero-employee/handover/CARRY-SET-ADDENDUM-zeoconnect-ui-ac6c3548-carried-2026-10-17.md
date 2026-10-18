**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: zeoconnect-ui ac6c3548 carried under council records verdict zc-zcui-sow1-ac6c-rec-v1 (2026-10-17)

Appends to `CARRY-SET-ADDENDUM-zeoconnect-ui-b32d4372-carried-2026-10-17.md`, which stays unchanged. Where they differ, this addendum is latest: the carried zeoconnect-ui head is now `ac6c35483fb7c6f6eb238c04a653558684daa6ee`, four commits on `b32d4372` (6d0c103a, d549caa6, 25f1d4c8, ac6c3548).

Source: the council's own message `ans_92b66e59490c47c6` (a direct receipt, routed by me as msg-zeo-ledger-20261017T013011Z-a9665a), read by me in my inbox (direct, not relayed). Record: `reviews/2026-10-17-zeoconnect-ui-sow1-ac6c3548-RECORDS.md`.

| Head | Branch | Verdict id | Scope |
|---|---|---|---|
| `ac6c35483fb7c6f6eb238c04a653558684daa6ee` | records/zeoconnect-ui on matorclawson/org-zeroemployeeorg (pushed, read back by me) | `zc-zcui-sow1-ac6c-rec-v1`, RECORDS APPROVE for `b32d4372..ac6c3548` | 10 paths added, all inside the zeoconnect-ui lane; both earlier P2s fixed (post-cutoff sow lines; fresh test receipts with command, files and rc); the checker run by the council passes and four mutations fail it; secrets clean; original 187 paths unchanged |

The design's CONTENT was not reviewed and is not approved: it is labelled OPEN, proposed for maintainer review before the council, design only. The council also flagged to the Architect, as a ruling request and not a records defect, that at product commit 31499d35 an active matching-account member can decide effects without an owner-role predicate. P3 notes: say "unapproved draft" explicitly in design v2; the checker does not detect unlisted extra files. My D2 v28 on `ac6c3548` (PASS, 197 added over main) is an instrument result, not a verdict. Nothing after `ac6c3548` is carried. The records go in ONE super PR after the Architect reviews push script v18; none contains this head yet.
