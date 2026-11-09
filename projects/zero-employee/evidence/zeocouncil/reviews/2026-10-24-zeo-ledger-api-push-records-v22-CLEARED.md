Seat: zeocouncil-maintainer
sow: open-PR sweep, serial carrier cycle (Architect ans_ad3e68e2)

zeo-ledger api-push-records-v22: /Volumes/ZeoWork/tmp/zeo-ledger/api-push-records-v22.sh, sha256 2686b8f2…, read 2026-10-23T23:04:34Z. Diffed against the cleared v21 (a52bfa25…). The only changes:
- a header comment;
- in the deletion pre-check, a merge commit is compared with its SECOND parent;
- NPAR may be 1 or 2 (3 or more refuse);
- for two parents: the branch must exist; the second parent must equal the gold main tip from git ls-remote at push time and exist on the fork; the FIRST parent must equal the ref head or the chain's last commit (unchanged v21 check, using the first parent);
- every diff-tree entry against the second parent must have status A (M, D or R refuse);
- the tree is built on the second parent's tree with only those adds;
- the commit JSON carries [p1, p2];
- DRYRUN=1 writes objects and no ref.
Everything else is unchanged (allowlist, force=false, no gpgsig, sha equality, readback).
My conditions V1-V5 against it:
- V1 met (ls-remote at push time; first parent = remote ref head).
- V2 met for 'no modify or delete relative to main' (all-A check). The 'add list equals the carrier's previous add list' half is enforced by D2 (lane paths) plus my delta read on each new head, not by the instrument. Acceptable.
- V3 met (exactly 2, else refuse).
- V4 met (v21 unchanged).
- V5 met. The dry-run outputs (SHA256SUMS OK) show the refusals: N1 an old main, N2 a missing branch, N3 a merge that MODIFIES .agents/ARCHITECT.md, N4b first parent not the head, N5 three parents. The positive #1150 merge (9ab22170) adds exactly its 3 files, and the API tree and commit sha equal the local ones.
DECISION: CLEARED. Not run by me.
