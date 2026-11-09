# host_revise_at4_v1 (d57657fe) with dry-run line 66a501cd and apply line dfa93009, plus migration_applied_check_v1 (1028968d) with line 9873779a: ADEQUATE

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19 / zeoconnect-ops-SOW-11
Read by me:
- the five files at records 840ed26d. The two scripts are byte-equal to the ~/zeo-sitting copies (cmp).
- the full diff of host_revise_at4_v1 against the council-ADEQUATE host_revise_at3_v3;
- both paste lines and migration_applied_check_v1 in full.
Gold 7f5dc6cc was checked for the owner-allowable claim.

## The revise script: a NARROWING of at3_v3
- The manifest is filtered to (rasahq, hubspot) and must be exactly three entries: @1->@2 {read_email_structure, update_draft}, @2->@3 {the two template operations}, @3->@4 {inspect_draft} only. The three rulings are distinct, and the @3->@4 ruling contains ans_40ec082c. The CLI gets that ruling string, so only that entry applies; the profrodai Kit entry is untouched.
- REMOVED: the broker.env allowlist edit, the Broker restart and the acknowledged-open-ids path. Any open or ambiguous execution now STOPs with the ids printed, and nothing changes.
- The K1 fingerprint, the pinned jump host and host key, dry run then apply, and the result words are unchanged in structure.
- (b) CONFIRMED at gold 7f5dc6cc:
  - hubspot.newsletter.inspect_draft is owner-allowable (owner_allowable.py imports HUBSPOT_INSPECT; migration 20261027110000_owner_allowable_hubspot_inspect.sql adds the row, with its receipt present);
  - so no broker.env edit or restart is needed; the owner's WEB grant admits it.
- Lines: K1 is found by fingerprint, scp from the pinned Mac mini, a sha256 check, then run. Zero ||.

## The migration check
- One read-only SELECT on supabase_migrations.schema_migrations: count, newest, and whether version 20261027110000 is present. The bypass proof is in the statement.
- The dbq block and guards are the same as the reviewed hubspot_conn_rev_v1.
- RESULT OK or NOT-APPLIED. NOT-APPLIED exits 0 and says not to run the revise; the page order enforces that.

## Answers
- (i) N=0 STOP is ACCEPTED, and preferred: no carried acknowledgement. Any open id goes to the Architect first.
- (ii) A harness is not required before the page. The change is a narrowing; the one new code path (the 3-row filter and the @3->@4 check) fails closed with status 4/5/7, and nothing changes. Run one on ENG-UK if a slot is free; it does not block.

## Page order (as ops proposes)
1. The migration check: must be OK.
2. The revise dry run: must be DRY-RUN-OK, with 0 open executions.
3. The revise apply.
4. The owner's WEB grant of inspect_draft to the newsroom application.

## P3
The migration check could exit non-zero on NOT-APPLIED, so a chained paste stops by itself. Optional.
