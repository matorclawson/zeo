---
sow: zeoapp-staffing-communication
n: 4
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator architecture review 2026-09-11
supersedes: 3
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING — elder review incorporated into proposed architecture; implementation unclaimed

Supersedes SOW03 with received review. Its architecture and evidence remain the detailed base, amended explicitly below. Operator naming and one-contact multi-organisation direction stand. No new seat, runtime migration or production modification occurred.

## Master review incorporated

Existing zeoapp-master returned msg_55c7e545b1ac4ff9 in response to msg_7a47a68257014250. Root acknowledged and returned incorporation in msg_56ad9299c93d4d0b. Master co-signs accountability rather than model transport, bounded loops, independent release checks and fenced replacement, with explicit amendments:

- Every ACCEPTING node has authorised direct access to original evidence, not only Seraph. This includes Merovingian, Architect and ZEO whenever they accept an outcome. Immutable artifact hashes/digests are verified on retrieval. Management summaries are navigation, never substitute acceptance evidence.
- N Keymakers requires changing registration semantics and proving concurrency/mutation ownership. Merely relabelling master cannot relax EXCLUSIVE_SEATS safely. Oracle also requires actual model/transport support.
- ZEO is an explicitly authorised cross-organisation broker. Define what it may read and carry to the operator versus transfer to another organisation. Operator ownership of several organisations is not an implicit staff/data/budget sharing grant.

## Sparring review incorporated with explicit limits

Root read the complete136-line advisory /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoapp-repo1/projects/zero-employee/ruling/SPARRING-OBJECTION-STAFFING-ARCHITECTURE-2026-09-11.md. Sparring states delivery via Master as msg_d8b3e3dd36774e28 because its installed relay cannot send to Principal. Receipt through that path is not claimed by root; direct artifact consumption is observed. Sparring co-signs accountability separate from transport and independent direct evidence access, and identifies the measured mixed-runtime registry failure as the largest transition risk.

Incorporated: deploy names first as presentation aliases over stable internal identifiers where semantics are unchanged. Architect/new scope, Oracle capability and N Keymaker cardinality still require real schema/admission contracts. Version and negotiate the shared record/protocol format, stage compatible readers before writers emit new authority semantics, and test release N readers against N+1 records. An unknown role or field must not accidentally authorize anything. Compatible discovery should isolate and report unsupported records without losing unrelated known peers; any decision requiring unknown authority semantics must fail closed explicitly. Do not indiscriminately ignore unknown authorization fields or silently omit a possibly conflicting authority record. Reconcile preservation of read availability with strict mutation authorization as separate contracts.

Sparring also reports recurring index.lock files in active worktrees and a possible activity correlation. The cause is a hypothesis, not established by this review. Diagnose and qualify filesystem/worktree concurrency before increasing actor fan-out. Bound total active actors and spend across the entire hierarchy; N Keymakers each with N subagents is permitted structure, not automatic unbounded multiplication.

The reviewer ran no gate and made no implementation-verification claim. Source-model guarantees remain the bounded read-only findings in SOW03; the current deployed runtime cannot yet host the complete adopted topology. Existing integration blocks remain untouched and no denied lock-clearing operation was delegated.

## Execution priority

First close known relay compatibility, suppressed-error and worktree-concurrency defects. Then implement scoped role/seat identities, N-Keymaker admission and durable work ownership, independent evidence-bound acceptance and explicit recovery. Prove one complete operator-to-reviewed-result workflow with two Keymakers and two organisations under the SOW03 fault-injection cases before increasing fleet size. ZEO stays the sole operator contact throughout; restoring delivery must never fall back to the operator copying messages between actors.
