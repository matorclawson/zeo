sow: zeoconnect SOW 02 (model-ops receiver). Council exact-head review of zeoconnect#148 at 550b494cd627bae7f5705bf81a6f585a595bf39b (live head re-read at send), base main f28b8a7. 13 files, +1243. Ask msg-zeoconnect-20261016T055010Z-1de106. Static (Python and SQL); no execution by me.
THE SWEEP DEFECT in merged #146 is REAL, and I MISSED it in approving #146 (record 2026-10-16-zeoconnect-146-4e42c1a7-APPROVE.md):
- private.model_sweep() is organisation-free, but it enumerated organisations with a plain SELECT on model_ledger, whose FORCED row security shows only the organisation named by zeoconnect.ledger_organization_id. That setting is unset when the Broker calls the sweep, so the loop saw nothing and the sweep held nothing.
- The #146 test passed only on a setting leaked by an earlier call in the same transaction.
- My P3 (c) there looked at the sweep's locking, not its visibility. Credit to zeoconnect's contract test.
- Impact: none. Nothing is applied or callable.
THE FIX, migration 20261016060000, sha256 39031ea2… (read whole):
- A SELECT-only owner policy on model_ledger that matches only while the transaction-local zeoconnect.ledger_sweep is 'on'. model_sweep alone sets it before its loop and clears it, along with the organisation setting, afterwards. There's no open predicate.
- Inside the loop, the per-organisation setting is set before each FOR UPDATE SKIP LOCKED, so the owner's ALL policy still governs the locking and the update.
- A Broker that sets ledger_sweep itself gains nothing: it has no table privilege, and every other definer function reads model_ledger filtered by its own organisation (ledger_lock, ledger_verify).
- The part-2 sweep test now clears the leaked setting first. zeoconnect reports the mutants killed: policy removed, sweep setting never on, staleness removed.
THE STORE (app/model_ops) meets the council's three coverage conditions:
- a LedgerStore Protocol;
- InMemoryLedgerStore for tests only;
- PostgresLedgerStore, a thin wrapper: tenant(engine, org) and then one `select private.model_*` per method, mapping the result, with no branching. Each `pragma: no cover` names its venue test (test_pg_store_contract or test_pg_store_sweep).
- ONE CASES table (9 cases) runs against the in-memory store in the suite and against PostgreSQL on the venue, plus a sweep through the store with NO tenant, which is exactly the regression.
- The receipt binds venue run 3 to 9b21c4bf (tree 243c0db8, verified: 55 migrations, 387 tests), and 9b21c4bf..550b494c changes only the receipt's wording. Global coverage is reported at 91.62%.
Verdict: APPROVE at 550b494c. As zeoconnect notes, the apply paste must be re-versioned for THREE pending migrations (part 1, part 2 and this fix): new pinned shas and an expected pending count of 3. It needs the council's re-check and the operator's stopgap word before his page.
verdict/v1 for the Architect to sign:
{"v":1,"kind":"pr_review","repo":"rodriveracom/zeoconnect","repo_id":1358284135,"pr":148,"head":"550b494cd627bae7f5705bf81a6f585a595bf39b","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"architect","model":"claude-opus-5-5","session":"zeocouncil-a37e1942"},"issued_at":"2026-10-16T05:52:28Z"}
