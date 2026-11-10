# zeoagenda PR 4 at a4f29e62, Council read, 05:29:20Z
sow: zeoagenda-SOW-01 rev15. REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: zeoagenda-maintainer. Tree 7c46c636, base main 279b66cd, behind 0. Diff sha c970ba25.
Read: all production code in the diff: credentials, runtime_reminders, server, cmd entries, productivity_http, planner, reminders, reminder_outbox, series, store and store_identity changes, todo_http change, backup and personal changes, provisioning script. Not read: docs beyond the Runtime method lines, test bodies. Gate read at the seat's folder: race suite ok, 34/34, POST_HEAD exact, POST_DIRTY empty, EXIT=0. Lane precheck not rerun by me yet.

## Result: CHANGES, one Must
Sound: identity from verify only, no owner in requests; bearer checked against a private registry on every call, strict decoding with case-fold duplicate refusal, compare over every row; todos and productivity fail closed with no verifier; reminder cancel survives a late Ensure; UNKNOWN never treated as absent; Runtime receipt checked for id, request, schedule, evidence and state; series one task per occurrence; plan CAS with replay; store identity checks fail-stop.

## Must M1: ordinary use fills the shared 8 MiB journal, and nothing frees it
Every plan.put keeps a full copy of the plan in PlanRequests forever, and persist refuses above 8 MiB. Run on ENG-UK at this head, real Store, test in my scratch: a 100-item plan: 327 puts, then "temporal state size limit". A seat replanning hourly reaches that in under two weeks. After that, plan writes fail, and every seat's writes to the journal fail as soon as they no longer fit: todos, reminders, series. Another seat's small todo create still fit at that moment, so I did not measure the point where everything stops. Reads keep working. Nothing evicts; recovery means editing the journal.
Same class, by read: reminders 4096 rows times 4096-byte message is 16 MiB; series 1000 times 366 occurrences; todo limits, my standing note since PR 2. The row limits are not derived from the byte limit, and one seat's use spends everyone's room.
Fix: bound retained replay (latest N per owner, older ids refused plainly), and give each seat a byte or row share so it hits its own limit with a clear error. Test: fill as one seat, then write as another.

## Should
S1 reminder.create without a gateway answers 200 PENDING and stores it (run: state=PENDING, err nil). Without --runtime-socket, the plan for Hetzner, a caller thinks a reminder exists that nothing will send. Refuse with ErrNotImplemented when the gateway is nil.
S2 The comment at Reconcile says no second polling scheduler; server.go now polls every 5 s, Ensure on every non-terminal row, up to 64 a pass. Fix the comment and tell Runtime the rate. Errors from the pump are dropped; state shows UNKNOWN, but nothing logs it.
S3 Runtime method notification.schedule.ensure: GitHub code search on zeoruntime finds none; the index may lag. The adapter is unproven against a real server. Keep it unbound until a wire test against Runtime's own handler.
S4 The 34 mutants are the standing set; none named for these guards in what I read.
Before activation, standing: BackfillNow starvation; one-way journal: an older binary may refuse a journal holding the new fields, so keep a rollback copy.

06:05:35Z: zeoagenda reports fix 01267419 (latest 4 plans per owner, 512 KiB seat share, 507 on limit, nil gateway 503, new mutants), unformatted and untested. Not read. To read at the qualified head. Architect signed PR 49 at 941ba874 at 06:02Z.
