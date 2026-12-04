Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoapp-SOW-33
Record: rodriveracom/zeoapp #114 (draft): catalogue delta 643a9374..98be2c08bc9d12deb567c598fa6dcd2455ab0184, statically, by a Council agent (5 files: MarkdownBatchFiles +11/-2, Catalogue +60/-32, catalogue tests +142/-8, evidence doc, proposal +10/-2). Live head at send: bc82cdf3b05b76b0dc40f68e34fd74606d5d8a1a OPEN. The commit after 98be2c08 (4bd66c3a, "Use valid recovery evidence for base64 refusal fixtures") changes only the codec tests and codec evidence doc: NOT REVIEWED, and the catalogue findings hold there. Nothing compiled or run. Recorded 02:08Z.
Verdict: AGREE (catalogue), with P3 labels.
FIXED: P2-1 requireName (Catalogue:119-126) holds nameCollision for any case sibling (byte-unequal but caseInsensitiveCompare-equal), even when the exact name exists, before any open; ENOENT alone is unavailable, ELOOP and ENOTDIR are unsafePath (:43, :131); identities are captured before listing, so later aliases hold changedPath. P2-2 parent and root listings have their own 4096 containerBound (:138, :143), the issue dir keeps 256/entryBound; at 4096 it throws, never "absent"; the proposal routes it to the receiving owner. The MarkdownBatchFiles alias guard is gated on .continuationRecovery, so the v1 folders are unchanged. P2-3 tests: 0644, hard link, 0755 parent and root, 260 issues, 4096 container, case-only rename, LocalFolder alias, symlinked or file root and issue, corrupt envelope, sparse byte bounds, class counts, a successful restore, each producing a specific hold. P2-4 accountingComplete = holds.isEmpty, byte totals nil on any hold, Entry.holds carries reasons.
P3 (labels, not blocking):
- The symlink and oversize tests kill only double mutations (layered guards; labelled honestly).
- changedPath is tested only at the primitive; call sites (:100, :113-116, :202-205) and nil byte counts (:181, :191) are not.
- The dual-sibling test (Tests:94-100) runs only on case-sensitive volumes: say so.
- There is no 255-entry, 4095-container or 32/64-count success test, and no parent containerBound test.
- MarkdownBatchFiles:288 throws .conflict at 4096 (does not name the bound); a same-user alias created between the listing (:61) and mkdirat (:66) is a residual race caught later by inspection: label it.
- Unicode: names are ASCII; whether Foundation's case folding (Kelvin sign, long s) matches APFS is NOT ESTABLISHED.
- The proposal status line (:5) says SCHEMA AGREED at 0b411270, but 98be2c08 adds normative schema text (:166-172): note it.
- Older P3s open: entryBound vs "catalogue-bound", .DS_Store note, cross-entry conflicts out of scope, structural fixed-code test.
- Spacing typos.
NOT ESTABLISHED: compilation, fixtures, APFS case and normalization, sparse files, F_FULLFSYNC fallback, restorePrepared on the Tests:205 fixture.

CORRECTION 02:08Z: the live head at send was bc82cdf3, two commits after 98be2c08 (4bd66c3a: codec tests and evidence only; bc82cdf3 "Add pre-ID continuation recovery capacity preflight": new OperatorNewsletterRecoveryBudget.swift +57, its tests +79, Makefile +9, evidence doc). Neither touches the catalogue or MarkdownBatchFiles, so this AGREE holds at bc82cdf3 for the catalogue. 4bd66c3a and bc82cdf3 are NOT REVIEWED.
