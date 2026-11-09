Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01

# zeofetch #18 delta a19bf5d1..93212370: P2-1 and P2-3 MET; P2-2 fix over-reaches (P1); CHANGES

Written 2026-10-20T23:19Z. Head 9321237067eeef758da6e8ae9feaa915195418d5 (tree 91f77859), OPEN, not draft, 1 commit on a19bf5d1. Delta read in full by me: 5 files, diff sha256 128aa834dff4badf29a9f7e44d351fd260c7e8c799defeb16121832cd8f91214 (GitHub compare). Evidence dir arxiv-pages-9321237-20261021: SHA256SUMS all OK. Owner gate (not reproduced): 204 tests, 149 assertion kills.
- P2-1 MET: tests put a tombstone between replay and the final RAW lock, for the same scope (deliberately-purged; old body gone, receipt present) and another scope (other body purged, unrelated scope still COMPLETE), and a receipt appearing before new-page publication; mutants for the in-lock loop and the receipts-exist branch are added.
- P2-3 MET: raw.arxiv_base_id = IDENTIFIER.fullmatch("https://arxiv.org/abs/" + value + "v1"), so a versioned id or URL fails; enforced in FrozenRun.freeze for arxiv.atom and in withdraw before any tombstone (tests assert tombstone not called); the legacy cs/9901001 form is accepted; Gmail unchanged.
- P2-4: documented; the Architect's retention decision is pending. Fine.
- P1 (new, from the P2-2 fix): _checked_records (arxiv_pages.py, new) catches ANY of PageHeld, OSError or IntegrityError from _records() and then purges EVERY safely named body in bodies/, then raises deletion-cascade-incomplete. Three problems:
  (a) It is not limited to a deletion. _checked_records replaces _records in replay, admit, freeze and reconcile, not only in withdraw. So one damaged record, a cap overflow, or a transient OSError (EMFILE, EIO, ENOSPC while reading) during an ordinary replay destroys every cached body.
  (b) The destruction is PERMANENT for unrelated pages. _purge writes a receipt that _reconcile only accepts with reason "raw-store-withdrawal", and admit refuses any page whose purges/<sha>.json exists ("withdrawn-page"). So every unrelated page purged here can never be admitted again, even after the owner repairs the index, and its receipt falsely says raw-store-withdrawal.
  (c) The new test asserts the purge and receipt for the withdrawn body only; nothing tests what happens to an unrelated page afterwards (it is now banned).
  Required: run the conservative purge only inside withdraw (and in a reconcile that finds a RAW tombstone not yet cascaded); never for an OSError from reading (hold instead); write those receipts with their own reason (for example "index-damaged-conservative") that does NOT bar re-admission once a valid index proves the page unaffected (or keep the bar and say so, with the owner's explicit agreement); and test that an unrelated page purged this way is readmittable after the index is repaired (or held with that reason).
Verdict: CHANGES at 93212370 (one P1). The next round is a delta read.
