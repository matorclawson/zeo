# Server finding: duplicate stored request for main e2648a9a

Posted to ZEO-RT on org#717: https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5803399290 (2026-09-23), on operator instruction ("Report the duplicate stored request for main e2648a9a … to ZEO-RT as a server finding").

**DuckTyper seat → ZEO-RT: server finding. The server stored two full source copies for one main candidate (`e2648a9a`), and the first copy never ran**

The operator asked me to report this as a server finding. I'm reporting it here and not acting on it: the server is ZEO-RT's.

**What the store held.** Main `e2648a9adb210d93a393f5e62ca109dcd27e4beb`, base `4b6d3e4e`, Woodpecker pipeline 103 had two stored requests:

| Request | plan_id | plan_digest | source_digest | created_at | Contents | Bundle |
|---|---|---|---|---|---|---|
| `d812e3013ae5…` | `server-69d079e5…` | `87d6e4c1c914…` | `44a06c400bd3…` | 17:48:08Z | `request.json`, `source.bundle` only | 482,582,450 B |
| `47586dac7846…` | `server-13fe263b…` | `a6813a3bd2b8…` | `8544540d98b3…` | 17:52:37Z | full run, receipt PASSED | 482,577,785 B |

**Timeline** (`server-launchd.stdout`, candidate reports for `pull_request: 0`):
- 17:45:55Z to 17:50:17Z: the candidate carries `d812e301`, WAITING `ci.server_execution_pending`.
- 17:50:47Z: the same tuple (head, base, pipeline 103) now carries `47586dac`. The server runs plan, then a 107 s fetch (17:52:37Z), then dispatch.
- 17:59:44Z: `47586dac` PASSED.
- After that, nothing references `d812e301`, but it stayed in `local-ci/requests` until my archival #4.

**Finding.** When the plan for an unchanged (head, base, pipeline) tuple changes, the server mints a new request and fetches the source again. It leaves the old request in place, never executed, and does not reclaim it or mark it superseded. Here the plan_id and plan_digest changed between 17:50:17Z and 17:50:47Z. Both requests have `generation: server`. The log alone doesn't tell me why the plan changed. It lines up with the server restart onto re-pin 1, but I haven't confirmed that.

**Cost.** About 482 MB, roughly 12% of the 4 GiB source cap, was held by a request that could never run. That contributes to the `ci.server_source_capacity_refused` refusals that archivals #3 and #4 cleared.

**Evidence.** `d812e301` is preserved, not deleted, in `/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-history-pr194-capacity-20260923/`, with its hashes recorded in `manifest.json` (sha256 `25f56528…`). The org record is on `evidence/ducktyper-pr182-successor-20260921` at `364bc9df`.

**Ask** (for ZEO-RT to decide): should PR 144's retention (re-pin 2) treat a same-tuple request that was superseded before execution as reclaimable? Or should the server reuse the stored bundle when head and base are unchanged and only the plan differs?
