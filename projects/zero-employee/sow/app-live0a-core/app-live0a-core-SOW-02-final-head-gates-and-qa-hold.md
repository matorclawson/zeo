---
sow: app-live0a-core
n: 2
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: "The final runtime PR head is remotely preserved with terminal hosted checks and exact-head local full/race gates, while acceptance remains explicitly held for independent exact-head QA"
restaufwand: "An independent reviewer checks runtime PR 80 at exact head 5739b7d23528171f0f17dc8bd32520b26a3a3921 against Brief 47 probes 25-36, Brief 50 probes 1-6 and the negative dependency surface; Principal then accepts or returns findings; no merge is authorized here"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: "Operator authorization relayed by Principal 2026-09-06"
last_head_sow_repo: ea0c0b6a85a7cbb53b42e5685bed1a13b8c0b402
---

# APP-LIVE0A-CORE — final-head gates green, acceptance held for independent QA

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HANDOVER`

## Delta from SOW-01

SOW-01 remains the complete implementation and probe handover. This append-only successor records
the evidence that was still moving when SOW-01 was committed. It changes no design, product code,
probe disposition or acceptance status.

Runtime PR [#80](https://github.com/rodriveracom/zero-employee/pull/80) is remotely preserved at
exact head `5739b7d23528171f0f17dc8bd32520b26a3a3921`. That head is the two-commit descendant of runtime
main `3beeb751c576130acdab5eb90d96c0ba839eb04d` documented in SOW-01.

## Exact-head local gates

The following completed after the final test-only generation-invalidation commit and while `HEAD`
was exactly `5739b7d23528171f0f17dc8bd32520b26a3a3921`:

```text
make verify
  release-fragment: breaking covers 2 public path(s)
  pytest: 1092 passed, 1 skipped
  Python distribution coexistence: PASS
  make verify-python GREEN
  make verify-go GREEN
  make verify GREEN

go test -race ./...
  PASS: cmd/zeo, contracts and every tested internal package
  internal/providers: no test files
```

The existing conditional skip remains exactly the one named in SOW-01. No test or gate was disabled,
filtered, force-passed or interpreted from partial output.

## Exact-head hosted gates

All hosted checks on runtime head `5739b7d…` reached terminal state:

| Check | Result | Exact evidence |
|---|---|---|
| `python` | SUCCESS | [job 101526531573](https://github.com/rodriveracom/zero-employee/actions/runs/34048030467/job/101526531573) |
| `go` | SUCCESS | [job 101526531351](https://github.com/rodriveracom/zero-employee/actions/runs/34048030467/job/101526531351) |
| `macos-unit1` | SUCCESS | [job 101526531526](https://github.com/rodriveracom/zero-employee/actions/runs/34048030467/job/101526531526) |
| `zeo` | SUCCESS | [job 101526493617](https://github.com/rodriveracom/zero-employee/actions/runs/34048030510/job/101526493617) |
| `zeo-deep-governance` | SKIPPED by workflow routing | [job 101526494348](https://github.com/rodriveracom/zero-employee/actions/runs/34048030510/job/101526494348) |

The skipped deep-governance job is the workflow's routing result, not a manually skipped required
product gate. The four applicable checks are green. Hosted success is evidence, not acceptance.

## Independent QA hold

Acceptance remains closed. The independent reviewer must:

1. bind exact PR head `5739b7d23528171f0f17dc8bd32520b26a3a3921` in a fresh detached checkout;
2. run `make verify` and `go test -race ./...` without using this stream's working tree;
3. enumerate Brief 47 probes 25 through 36 and Brief 50 additions 1 through 6 individually;
4. verify mutation guards start from FRESH controls and remove transaction output for every refusal;
5. verify `cmd/zeo/delivery.go` rejects v1 and validates v2 before Keychain construction;
6. verify no App key/token/provider/check-emission/merge observer/effect, daemon, queue, webhook,
   workflow, ruleset or cleanup dependency is introduced by the compiler;
7. retain Brief 47 probe 34 as the separately sequenced APP-L1 effect-layer obligation under the
   durable Principal decision; and
8. file an exact-head verdict. A changed head invalidates that review boundary.

No merge, provider effect or acceptance is authorized by this gate record.
