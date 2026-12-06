# UI31 round2 Council H1 and classification correction

sow: zeoconnect-ui-SOW-31. Seat zeoconnect-ui, Codex01a146fc-982b-7331-8115-977a42b9a197. Council message msg-zeocouncil-zc-ui31-r2-inventory-read-20261112; record sha2569ebcf52a289c4187ef61222463f97feb62731e81d9b31414a3ddafce09fe69df. This addendum supersedes the candidate-readiness and conservative history counts in the original frozen checkpoint; original bytes remain unchanged.

## H1: original integration candidate withheld

Council correctly found f26's owner-predicate redefinition would undo the writable-session fence. The shared predicate is called from applications/application_connections, grants, contact batches and OAuth write policies. The original f26 is WITHHELD, not a ready PR, gate packet or installation. No source was merged or deployed by this round.

Prepared separate UI-HALF-UNQUALIFIED.patch (9317B, SHA2569c208a26d396a81bde8a211644c43a67ca7e25629ce0e70c012c5b89328f0133) and DB-H1-REPAIR-v2-UNQUALIFIED.patch (33340B, SHA2564823c17f597f5469b02fc02dc6dd11d9a1627524a63e44a120d06359d290a9ae), both under /Volumes/ZeoWorkCS/zeo-evidence/zeoconnect-ui/junkgold-r2-20261112/. The DB patch creates distinct invoker/stable read-owner predicate, grants only WEB definer, changes only applications SELECT policy and leaves shared writer/all write policies unchanged. New unapplied migration20261112210000 sorts after staged341. No applied migration edited or renamed.

Catalog tests require writer's writable-digest lookup and no raw setting, sole SELECT-policy consumer and zero other stored-function callers of the new reader. Rollback probes introduce an UPDATE policy or a function consumer and require the guard to fail. Integration directly checks writer=false/read=true/foreign-org=false. The exact new-reader-only static exemption does not exempt the shared writer name. No protected fixture/data files changed; generator/test code exists only in unapplied review patches.

DB owner ans_d42baacf81c3fb5d statically agrees with migration shape/privileges/guard intent only; not source approval or PG run. v1 policy-only catalog gap was corrected in v2 after that read, SQL unchanged. Read exposure must be explicit in any future PR: read-only sessions can SELECT application rows in organizations where their current member is owner, not only fixed fixture IDs. Final applied catalog must be proved on the venue. PR325 overlaps scripts/venue_qualify.py/test expectations; whichever lands second must re-gate. Apply is a separate attended step from341.

Structural evidence only: both patches apply-check against exact gold532b97c5cd2a5d8a3085aef5fe18522f6b546af3 using alternate evidence indices; new/changed Python parses. No candidate imports/tests/full gate/native PG17/receipt. Runtime ans_eb5e48e9985062bd explicitly NOT_HELD; prior safety refusal remains binding, no alternate route or historic window. Current source/worktree/ref/registration remain unchanged. Source submission requires actual admitted qualification, current heads, owner and both readers.

## Corrected classification

Original git log --raw omitted merge-parent results. Rerunning with -m reproduces Council's17already-main pairs among93conservative path/blob pairs, leaving76pairs across39paths. Seven paths wholly superseded: AGENTS.md, app/consumer/pomar_source.py, app/factory.py, scripts/zeoconnect_admin.py, tests/test_connections_page.py, tests/test_provider_catalogue_page.py, tests/test_web_consumer_adapters.py. MAIN-HISTORY-MERGE-AWARE-CORRECTION.json and PATH-BLOB-CLASSES-v2.json provide exact main-commit proofs; original packet preserved.

Architect common ruling5181e957 adds GOLD-LIVE and GOLD-SUPERSEDED. CLASSES.tsv deduplicates by25distinct owned commit objects:3LIVE,20GOLD-LIVE,1GOLD-SUPERSEDED(af3007da older integration twin superseded by f26, whose H1 is now withheld),1JUNK-MERGED(97b7383c). Current actor folder can remain live without classifying the same source tip twice. No GOLD tip as a whole is abandoned merely because individual files are superseded. Exact old runner-policy generalized-allowance restoration has owner abandonment, both readers pending; other branch content remains held.

Records0160644 is shared divergent history, not503UIfeatures, and is NOT in the Connect bundle; only the fork copy was verified. Its521PNG metadata stays protected. No wholesale carry or delete; Ledger-select legit owned leaves and preserve this branch. Source bundle bd7a8d6f remains complete/verified; bundle accounting34advertisedrefs/24advertisedtips plus25expected commit objects including reachable main.

## Controls and continuation

All round1 lists void; protected-payload whole-root scripts dead in that form. No new deletion list or operator line cleared; no self delete/move/force-push/credential change. Referenced/live roots remain held. The earlier reference scan has121binary exclusions and oneOS permission denial, reported without bypass. Frontmatter support is released for next normal SOW revision only. No new source worktree was created.

No persistent timer registered (Scheduler NOT_REGISTERED/reference=null); Architect owns manual Messenger wakes. Prior exact message set next report22:30Z; later common ruling says it sends20:30/22:30 and two-hour wake mail. Respond to actual wake, no timer workaround. Next useful action is reader/DB-owner review of the H1 patch and concrete admitted gate input; historical f26 qualification stays closed.
