# Ruling — Go organizational coordinator

**ID:** ZERO-EMPLOYEE-GO-COORDINATOR-2026-08-25
**Verdict:** APPROVED WITH PRODUCT-LINE BOUNDARY
**Scope:** Zero Employee Go 1.0 product line, beginning with SOW-01 Unit 1

Zero Employee Go may run a resident, `launchd`-managed coordinator. The
coordinator is the durable organizational supervisor: it owns fencing,
recovery, addressable runtime bindings, bounded scheduling, evidence, and
operator-visible health. It is not an embedded model harness and does not
reimplement an intelligence provider's agent loop.

This ruling does not change Python 0.10.0 behavior. Python `zeo relay start`
remains an operator-started foreground process, and the Python package does
not invoke the Go daemon. During the dual-run period, the Python wheel owns the
installed `zeo` entry point; the Go binary is built as `bin/zeo`.

The resident coordinator is allowed because the Go product's accepted
architecture requires work and recovery to survive terminal exit, provider
exit, and Mac restart. That authority remains bounded:

- durable organizational files, not provider transcripts, are authoritative;
- providers run behind replaceable runtime contracts;
- the coordinator enforces budgets, leases, approvals, and recovery outside
  prompts;
- unsupported recovery is quarantined, never inferred from a live PID;
- one fenced coordinator owns each organization runtime root;
- Python's foreground-only semantics remain in force until a separate ruling
  changes them.

This reopens only the resident-supervisor clause of R1 for the Go product
line. The rejection of copied container lifecycle, prompt expansion,
provider-as-seat semantics, and transcript ingestion remains in force.
