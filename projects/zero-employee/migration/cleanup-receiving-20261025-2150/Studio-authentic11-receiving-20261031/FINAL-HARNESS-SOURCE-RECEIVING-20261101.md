# Final harness source receiving

sow: Runtime715100 / Studio01 final return

Seat zeo-rt generation1, Codex/OpenAI actor01a0ffc3-1300-7a00-b419-3ce1c331b012. Cutoff 2026-11-01T00:28:49.495005+00:00. Source obtained read-only via existing ENG UID503 route. Independently matched all six readable-source-pins.json byte/SHA pairs under engine-return-final-inspection-20261101/dt-animationstudio, then read both docs and harness/runtime/queue source. agentExperience.ts pin verified, not complete command-source reviewed. No Git identity or archive-wide verification claimed. Final003=004=005 and archive6699-file equality remain owner reports.

Final source supersedes the earlier missing-shared-runtime input: shared directory resolution, local durable job queue and submit workflow exist. DT_HARNESS_DIR is the common production root; FileHarnessDispatcher uses its jobs subdirectory. HarnessReceipt remains exactly requestId, role, sessionId, turnId, output; there is no native usage field. llmals-submit derives role from the job, locks per request, writes then renames a temporary receipt, preserves rejected attempts, requires original worker on replacement and prevents fresh-session reuse. Original consumer validates; submission is not admission. Context byte counts are not token measurements. No new shared runtime/queue/onboarding or TS migration is needed from Root.

Concrete source finding for owner review: FINAL-HARNESS-CANCEL-DURING-WAIT-01. FileHarnessDispatcher.dispatch checks the cancelled marker once before its wait loop. With waitMs>0, cancellation after that check is not checked again during the loop or after a response appears. It can remain pending until the deadline or consume an existing/externally arriving response after cancellation. submitHarnessOutput refuses a cancellation it observes, but that does not close the dispatcher read window. This is a static source finding, not executed reproduction. Expected repair: the attached dispatcher observes durable cancellation while waiting and immediately before consuming a response; add focused owner regression. Default waitMs0 narrows the wait but does not remove the read window. No Root implementation claim.

Host binding remains UNAVAILABLE_TO_BIND_FROM_CURRENT_EVIDENCE. No actual six-role sessions/fresh audience sessions, host ownership/pause/resume/cancel API or provider-native nullable per-job usage source has been identified. Runtime transcript aggregation cannot fill this contract. Asked existing Seats owner for installed ENG caller/adapter and native usage evidence, without launching sessions or implementing another runtime. Legacy39/37/2 receipt counts and17 fixture passes are owner reports, not genuine host-run acceptance.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Final local queue | Source verified/read | Six exact pins, docs/harness/runtime/queue | Owner cancellation edge disposition | Studio |
| Genuine role supervisor | Unbound | No actual identities/host caller supplied | Existing installed create/resume/control contract | Seats / Runtime host owner |
| Native per-job usage | Unbound | Receipt interface lacks usage | Nullable provider-native counters and request/session/turn binding | Host adapter owner |
| Fullverify and real ENG run | Not accepted | f223 failure peer report | Maintained profile, qualified source and one genuine job | Studio / Scheduler |

Next: receive cancellation finding disposition and exact installed host interface; no synthetic sessions or usage, no Studio key or role impersonation. Pomar priority remains. Continuation is existing Studio conversation and one Seats input request; no Root runner/timed wake. Record is on records branch, not integrated. Earlier RETURN02-HARNESS-SUPERVISION-DISPOSITION-20261101.md remains historical.
