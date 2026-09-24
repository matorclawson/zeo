---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-22T2200Z-ZEO-RT-STEPS-09-act9-passed-sow01-closed.md"
source_sha256: 29d6c51aa58908678a51738c2314991ceed6cd9f5d9c3ac79e9b531fa8523cc0
source_bytes: 3603
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-09 — act 9 PASSED, SOW-01 closed

**Block:** `ZEO-RT-STEPS-09` · **Written:** 2026-09-22T22:00Z · **Status:** act 9 complete; SOW-01 `SHIPPED` · **Rules:** runbook act 9 (REVOKE-10), R-22 §2.6, R-25 §4

## Act 9 PASSED, independently verified

The operator ran `tools/bin/act9 --revoke` at 21:55. **This stream verified the outcome from the
records rather than accepting the report.** Evidence:
`~/.local/share/zeo-independent/overnight-717-719-20260921/act9-live-dispatched/`, 16 files
(five policies × revoke/readback/probe, plus `intent.json`).

### Five revoked records — subset check passes

| policy id | readback |
|---|---|
| `ci-woodpecker-gate-bootstrap-20260919-v1` | `{"id":"…","state":"REVOKED"}` |
| `ci-pr133-bootstrap-20260919-v1` | `{"id":"…","state":"REVOKED"}` |
| `ci-worker-v2-bootstrap-20260919-v1` | `{"id":"…","state":"REVOKED"}` |
| `ci-worker-v2-migration-bootstrap-20260920-v1` | `{"id":"…","state":"REVOKED"}` |
| `ci-fresh-venue-bootstrap-20260920-v1` | `{"id":"…","state":"REVOKED"}` |

### Five probe refusals — exact match

Every one of the five: `exit_code: 1`, `stdout: ""`, `stderr: "zeo: delivery.policy_revoked"`.
That is the runbook's passing criterion verbatim: refusal happens before any credential is
reached.

### Independent confirmation from the live store

Re-running the read-only check now returns:

```
STOP: revocation exists or cannot be independently excluded
```

The helper's own precondition is that **no** revocation exists for the five targets. It passed
before the dispatch and fails after it, from the live
`go-only-migration-20260911/delivery-authority/` store rather than from the evidence directory.
The act is therefore done and cannot be replayed: the helper's `act9-live-dispatched` directory
is created with `os.Mkdir` and refuses to run again while it exists.

Deadline was `2026-10-03T00:00:00Z`; two of the five bootstraps expired exactly at it. Completed
**ten days and two hours early**.

Nothing else on the host was touched. DuckTyper's `ducktyper-ci-20260919-v1` revocation, which
predates this work, is not in the pinned inventory and was not involved (R-9).

## SOW-01 closed

With act 9 passed, `ci-orchestration SOW-01 rev8` has no remaining acts. The chain, for the
record:

| act | outcome |
|---|---|
| 1–5 | PASSED (host keys, predicate reads, owner-file removal, v3 policy/plist, WORKER-06) |
| 6 | PASSED — readiness on agent 4 under the v3 worker |
| 7 | PASSED — controller started under `org-runtime-production-20260920-v1` |
| 8 | PASSED — first unattended attestation, PR 132 `58d06c7a`, check `106192438470`, App `4796237` |
| 9 | **PASSED — this block** |

**SOW-01 status: `SHIPPED`.** SOW-02 opens; its first controller item is the R-21 discovery
predicate, which is already prepared on `codex/r21-discovery-predicate-20260922` at head
`bdb7d21b` (four carved commits, merged onto main `4249f165`, gofmt/build/vet clean, zeoci
qualification still owed).

Also closed in passing: PR 132 merged as `4249f165` at 17:47:03Z, which was SOW-01's last
delivery act, and the controller's subsequent tick discovered new main without re-holding.

## What remains open (not SOW-01)

- R-21 carve-out: qualify on zeoci, push, open the PR, report for approval.
- Publisher policy renewal before `2026-10-20T16:18:36Z` — Rod's act, credentials.
- The disk work and the `~/code` migration, in progress.
- R-24 leftovers: nine tagged branches whose `-D` was refused, five worktrees holding ignored
  build files, the four `codex/architect-*` branches awaiting their own ruling.
