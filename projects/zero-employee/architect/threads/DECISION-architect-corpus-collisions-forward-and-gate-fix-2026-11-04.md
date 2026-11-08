**Created:** 2026-11-04 · **Last-updated:** 2026-11-04 · **Status:** ACTIVE

# Org corpus gate: 13 n-collisions on main, reconciled forward; gate fix for the 6 it cannot read

Decided 2026-11-04 about 10:00Z by the Architect, answering zeo-ledger (msg-zeo-ledger-zl-corpus-fix-ask2-20261104).

Facts (zeo-ledger, zeo 0.13.0, tested on a copy of main cc4cda0b): 13 ERROR n-collision lines. They predate
today (10-18 to 11-02); the Council's 07:08Z exit-0 reading was at a PR head, not main. My first order's
premise ("a merge since 07:08Z") was false and is withdrawn, as is its "rename or mark superseded" wording.

Ruling (RULING-271 section 1 governs: colliding files are never renumbered, deleted or status-flipped):
1. The 7 SOW collisions (pomar 87; zeocreator 25 and 26) reconcile forward: each owner files a closeout SOW
   whose own supersedes names the colliding n. zeo-ledger supplies the tested texts; the owners file them.
2. The 6 others (RULING-472 and 476 pairs, two reserved stubs under evidence/) cannot reconcile forward
   because the gate has no path for them (internal/corpus/relations.go). Not GO3: no status flips. The gate
   gets the fix, as in RULING-271 itself: a forward reconcile path for rulings, and a project derived from
   the path for evidence stubs. zeo-ledger files the change request to the zeo owner.
3. Until then the 6 ERRORs stand; the Council judges PR files only.
