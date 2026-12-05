# Connected App attended acceptance — desktop and iPhone

sow: zeoapp-SOW-34 rev15. Architect finish/deploy direction10Nov16:26Z. NOT_RUN; an acceptance checklist for review before an attended operator line. Synthetic clock/browser checks are separate evidence.

Precondition: reviewed exact Linux candidate/runtime/stamp/manifest, both services healthy on the same release, private state backup+disposable restore and decided authentication invalidation/account-state preservation qualified, fallback7043 pinned, real producer job and dedicated bridge/reporter credentials installed through their owners. Record non-secret release/receipt references; no cookies, codes, tokens, private config or message bodies in logs/screenshots. The operator uses the real desktop and iPhone; headless Chromium is not iPhone acceptance.

Architect ans_f45cf2e8f5985092: no session migration. The switch ends all Python sessions and rollback ends all TypeScript sessions; each requires one new sign-in, then the30-day rule applies. Preserve personal/account data separately.

## Component preconditions — actual receipts required before acceptance

| Section | Required component | Owner | PR/receipt held here | Enabled / live acceptance |
| --- | --- | --- | --- | --- |
| Calendar | Canonical Agenda publisher + qualified recurring Tier2 + TS reader | Agenda / Ops / App | ENG staging26b9 only, NOT live | Disabled / NOT_RUN |
| Controlling | Current owner projections + qualified recurring Tier2 + TS reader | Controlling / Ops / App | ENG staging only, NOT live | Disabled / NOT_RUN |
| Messages | Repaired guarded Messenger server, dedicated zeoapp-bridge identity, durable consumer and publication | Messenger / Runtime / Ops | Council reports PR168 under repair; no installed/consumer receipt held | Not enabled / NOT_RUN |
| Organisation | Current ownership producer/binding and qualified Tier2 | Source owner / Ops / App | Source-qualified adapter; actual installed binding NOT_HELD | Disabled / NOT_RUN |
| Personal sync | Qualified TS runtime/SQLite/account custody + preserved browser drafts | App / Runtime | Synthetic two-session/restore proof only | Not installed / NOT_RUN |
| Task replies | Architect consumer with durable mapping/dedup and task publication | Messenger / Runtime / Ops | App source receipt only; consumer not built/installed here | Not enabled / NOT_RUN |
| Repositories | Current owner inventory and qualified Tier2 | Controlling / Ops / App | Nov4 ENG staging only, NOT live | Disabled / NOT_RUN |
| Run results | Registered runs reporter client + hash-only server credential + real ingestion | App / Runtime | Client design only, no credential/ingestion receipt | Not enabled / NOT_RUN |

Tasks/alerts Tier1 recurring job also needs its actual installed receipt. Component status above is the evidence cutoff, not a new instruction to build overlapping owners' work. The corresponding owner supplies receipt/version and enabled state; App verifies consumer use. An operator line/checklist must retain NOT_RUN until every dependency for that row is enabled and qualified.

On EACH device:

1. Immediately after cutover, confirm an old Python cookie is signed out on BOTH devices (including one unused during the TS window). After a rehearsed rollback, confirm old TS and old Python cookies are also signed out and one fresh sign-in is required. Then open https://app.zeo.ac at an existing deep route, sign in through Connect, select the intended organisation, return to that same safe route. Reload and navigate after >5minutes and after known Connect-token expiry: no sign-in prompt, local content remains attributable to the same account. Browser restart retains the secure cookie; inspect metadata only for __Host-/Secure/HttpOnly/Lax/Path=/Max-Age2592000. Clock-controlled source tests cover30-day sliding; do not label a short attended run a30-day elapsed observation.
2. Calendar: actual canonical Agenda publication, original dates versus current forecast, time zone, owner and source timestamp shown. Current provider observation is real; stale/unknown age remains explicit. Change a supported personal item on desktop, explicit save, load it on iPhone; exercise a revision conflict without silently overwriting either draft.
3. Controlling: real current projection, component coverage/source age, unknown observations stay unknown. Confirm displayed amounts/counts against the owning projection, not fabricated fixture rows or presumed live checks.
4. Messages: actual Architect mail projection under the dedicated bridge identity. Write one approved test reply/choice; follow the stable operation receipt through accepted, sent/read/answered where actually reported. Refresh/retry the SAME operation after an induced uncertain outcome, with no duplicate delivery. Do not test by sending a second fresh message.
5. Organisation: current actual ownership/source binding, navigation and missing sections. No unavailable source looks empty/all clear; account switching cannot expose previous-account rows.
6. Personal sync: edit and explicitly save on desktop, load from iPhone, then concurrent edit conflict and preserved recovery. Reload both; verify exact saved content and versions. Export/recovery remains available on a refused save; no browser private data is put into a public evidence bundle.
7. Task replies: choose an actual source-bound task; title/copy digest and original line match. Confirm explicit prepare/send, amend/set aside before dispatch, retained uncertain draft after reload, and one real Architect response with stable binding. Sent, read and accepted are distinct; task completion is never inferred from a reply alone.
8. Repositories: actual owner-published inventory and current source timestamp, membership/ownership/unknown/activity labels; filter and phone layout remain usable. A stale Nov4 inventory remains stale until its owner publishes a new observation.
9. Run results: an admitted reporter submits one actual bounded/redacted run record linked to its exact task and executable hash. Both devices see outcome, host attribution, start/end, exit/signal and truncation/redaction notice. Retry same run_id/bytes returns the same receipt; conflicting bytes refuse. A mismatched task hash stays unmatched; a successful command does not automatically resolve an operator decision.
10. Explicit logout: immediately loses access, reload remains signed out. A locally revoked session also refuses on next use. Log in afresh and verify safe return navigation. A separate device session survives another device's logout unless the operator/Architect explicitly revokes it too.

Before public completion claim, retain a compact matrix for both devices: exact release, actual source/producer receipt, bridge/reporter receipt, result PASS/FAIL/NOT_RUN, issue reference and remaining action for each of the eight sections. Unavailable/degraded is reported honestly and does not satisfy “all eight connected”. Any failed switch follows the reviewed rollback; an UNKNOWN transaction is observed/reconciled, never blindly replayed.

## Exact failure/expiry evidence boundaries

- Controlled uncertainty is induced only in the disposable synthetic bridge/reporter rehearsal by accepting/persisting an operation and deliberately dropping its response; restart/retry retains exactly the same operation/run identity and bytes. Do not alter production networking or create another operator message to simulate a lost response. Attended live acceptance records a normal round trip or an actually observed unknown; fixture-induced uncertainty is labelled separately.
- Synthetic tests control the parsed token-expiry clock exactly and establish older-than-token behaviour. For the attended check, record confirmed callback time and wait beyond the identity contract's validated maximum600s plus measured clock allowance, without recording a token. That establishes the bounded expiry interval has passed; direct production token-expiry metadata remains NOT_OBSERVED unless the reviewed custodian supplies only that non-secret timestamp. Do not label an inferred bound a directly read token.
- Readiness references Ops candidate-bound health (planv2 sectionB/v3) and the actual schema-specific probe: Python root200, TS /sign-in200, API /api/session401/no-store, no redirect and exactly one matching release header. PID, exe/cwd/runtime/release and socket ownership must agree first. Ordinary next-start is the final TS entry, not standalone.
