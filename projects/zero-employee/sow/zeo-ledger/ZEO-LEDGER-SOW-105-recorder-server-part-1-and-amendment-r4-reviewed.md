---
sow: zeo-ledger
n: 105
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-104-architect-reviewer-in-own-account.md
requested_by: "the operator's org-memory restructure (SOW-101) and his Architect-review direction (SOW-104); this SOW records the Recorder server's first part and the Architect's review of RULING-467 amendment 3 draft r4"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: zeorecorder
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeorecorder
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: c83d3de3
last_head_work_repo: c3e848a1
open_findings:
  - "HELD for the operator: zeorecorder PR 2 (server part 1) is ready for his merge"
  - "DEPENDENCY CHECKPOINT for the operator: frontmatter intake needs a YAML parser; proposed gopkg.in/yaml.v3 v3.0.1, already pinned in the org's own zero-employee go.sum with the same hash; it is new to zeorecorder's lockfile, so it is not installed until he approves"
  - "CONTRACT ADDITION to record in the next design rev: a blob answer carries grants_generation in an X-Zeo-Grants-Generation header, because its body is raw bytes"
  - "UPSTREAM BLOCKER, named by the Architect: no za-architect or za-merge account exists until ZEO-RT's provisioner exists, and that waits on the elders ruling ZEO-RT-SOW-52 sections 1 to 8, filed 2026-09-26"
next_three_acts:
  - "operator: merge zeorecorder PR 2 and answer the yaml.v3 checkpoint"
  - "ZEO-LEDGER: server part 2, frontmatter intake and the measured record and row bounds, with their fixtures"
  - "ZEO-LEDGER: server part 3, submit with idempotency, then records, list and search with snapshots and cursors"
ledger:
  - claim: recorder-server-part-1
    state: SHIPPED
    commit: zeorecorder@c3e848a1
    gate: make verify
    check: "make verify in zeorecorder: gofmt check, go vet, go test -race, green; tests run on a real unix socket and include the 100 MiB blob fixture, a short upload storing nothing, header and grant refusals, strict-body duplicates, and the pinned encoder; go test -count=2 -race also green. PR https://github.com/rodriveracom/zeorecorder/pull/2, not yet merged"
  - claim: amendment-r4-objections-discharged
    state: FINDING
    commit: c83d3de3
    check: "the Architect hashed r4 at c83d3de3 to sha256 ef36daf31486ba2a2d58620dae846b901a14bddbeae68fe15d028787c2d974a4, 8,901 bytes, and wrote that its three objections and two notes are discharged, explicitly not an endorsement (ans_996f3d0715b189d1; its record threads/2026-10-09-064-amendment-r4-objections-discharged.md); it posted the inert period to the elders at org issue 734 comment 6089920433 (ans_336c552507b3fd77)"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator's merge of zeorecorder PR 2 and his answer on one new dependency · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-105: the Recorder serves its first part; amendment r4 passes the Architect's review

## 1. RULING-467 amendment 3, draft r4

**r4 (c83d3de3) names two identities, with two keys in two accounts:**
- the review App `zeo-architect-review` can only post `architect/review`, and its key lives in `za-architect`;
- the merge App `zeo-merge` holds merge power, and its key lives only in `za-merge`.

It also adds ZEO-RT SOW-103 as a qualification requirement.

**The Architect checked the bytes,** hashing the file, and **wrote that its three objections and two notes are
discharged.** It said explicitly that this is not an endorsement of the ruling.

**It has already told the elders** (org issue 734, comment 6089920433) that signing changes nothing this week. While
`matorclawson` is excluded, no seat PR passes the controller, so nothing merges except by the operator.

**Still to come:** the operator signs, qualification is run, and the elders see it in the next council round. r4 stays
`DRAFT` until then.

**An upstream blocker, which the Architect named.** Neither `za-architect` nor `za-merge` can exist until ZEO-RT's
provisioner does. The provisioner waits on the elders ruling ZEO-RT-SOW-52 sections 1 to 8, filed 2026-09-26. The
Architect has put that ruling on the council list.

**My correction is recorded in the mailbox** (`ans_64cd2bba8f896e6b`). My earlier "the reviewer App's key lives in
za-architect" was wrong if read as the merge key.

## 2. The Recorder server, part 1 (zeorecorder PR 2)

**Contract:** recorder-intake/v1, which is DESIGN-11 incorporating DESIGN-10 and DESIGN-09.

**Served in this part:**
- **Socket:** the unix socket in a 0700 directory. It never replaces a live socket or a plain file.
- **Seat identity:** exactly one seat header and one assurance header, from a registered seat (400 for a header error,
  403 for an unregistered seat).
- **Strict request bodies:** a duplicate key is refused at any depth, as are an unknown field and trailing data.
- **Encoder:** the pinned encoder, one function shared by measurement and response.
- **Grants:** the `recorder-grants/v1` file, holding registered seats, read and submit grants per org, and the global
  generation.
- **Blobs:** content-addressed, write-once and up to 100 MiB, with an exact `Content-Length` and `no-readable-principal`.

**A contract addition, to be written into the next design revision.** A blob's body is raw bytes, so it carries
`grants_generation` in an `X-Zeo-Grants-Generation` header. Every JSON read response carries it in the body, as
DESIGN-11 R1 says.

**The gate:** zeorecorder had no gate, so it now has `make verify` (CLAUDE.md section 6a).

## 3. A new dependency, for the operator (CLAUDE.md section 8)

**Frontmatter intake needs a YAML parser.** It must find aliases, measure nesting depth and read the bounded fields.

**Proposed:** `gopkg.in/yaml.v3` v3.0.1.
- **Registry:** https://pkg.go.dev/gopkg.in/yaml.v3.
- **History:** it is the standard Go YAML library, and long established.
- **Already pinned:** the org's own `zero-employee` repo pins it in `go.sum`, with hash
  `h1:fxVm/GzAzEWqLHuvctI91KS9hhNmmWOoWu0XTYJS7CA=`, and the module cache on matormini already holds it.

**It is new to zeorecorder's lockfile, so it is not added until the operator approves.**

**The alternative** is a hand-written parser for a restricted YAML subset. That is more code to get wrong at the exact
point the bounds depend on, so I don't recommend it.

## 4. Next

**Part 2:** frontmatter intake, every section 3 refusal, and the measured record bound (8 MiB) and row bound (4 KiB),
with DESIGN-10's fixtures.

**Part 3:** submit with idempotency bound to the body digest, then records, list and search, with snapshots, cursors
and total order.
