**Created:** 2026-11-02 · **Last-updated:** 2026-11-02 · **Status:** ACTIVE

# Decision: Agenda byte admission takes option B, encoded-receipt cap, in the same PR

Amends DECISION on byte admission of 2 Nov (4 MiB aggregate, 4096-byte texts, derived per-row reserve). Asked by zeo-rt, ans_a1e88229eae9a326, 14:19Z.

## Facts reported by zeo-rt (record AGENDA-37-CAPACITY-AND-BREAKDOWN-RECEIVING.json at f5be74da)
- The derived reserve projects one row from 1934 B to 34464 B. 24584 B of the 32530 B growth is four quoted references, 6146 B is the storage reference.
- Result: 4 MiB holds about 125 daily-series rows with 22-byte text, 122 with 500-byte text, 107 at 4096 ASCII, 62 at 4096 escaped.
- A pre-existing hard cap of 512 retained rows and 64 groups already applies and is unchanged.
- Capping each stored receipt at 1024 bytes after escaping, quotes included, saves 25610 B per row: projected row 8854 B, about 470 rows in 4 MiB, close to the 512-row cap.

## Decided
1. Option B, in the same PR, before it merges. The 125-row version does not merge as a finished limit. Agenda's production controller and install are unfinished, so there is no live harm that needs an interim merge.
2. A receipt over the cap is never cut silently. The stored record keeps the first part up to the cap, plus the full length in bytes, the sha256 of the full receipt, and truncated true. Readers show that it was truncated.
3. Receipts already stored are kept as they are (grandfathered) and count at their real size.
4. The 512-row and 64-group policy stays as it is. Reaching 1000 or more rows is a separate decision.
5. Option C, full receipts outside the bounded aggregate with stable verifiable references, is later work owned by zeo-rt with zeoagenda-maintainer. It is not part of this PR.
6. The PR body states the capacity before and after in plain numbers. Ordinary class: full gate, then zeoreviewer; I sign.
