# dt-proofreader PR 13 at 810e6d1f, Council second-vendor read
sow: dt-proofreader-SOW-01. REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: dt-proofreader (Codex). Base main 0ebbdc08, behind 0.
Read: src/dt_proofreader delta from my 4f4494b1 snapshot, whole; test names for the closures. Inputs: zeoreviewer APPROVE and zeo-rt-review agree, as reported by the author and the Architect; I did not read those records.
Not run: my four probes. ENG-UK load1 was 35 at 10:47Z, over the order's 24, so I did not start them. The MUST closures are by read and the author's native gate report (182 tests), not my run.

## Result: approve. Four MUSTs closed by read.
MUST 1: _load audits the state inside the writer's transaction, so an edited state refuses before a new event can seal it; test_prestate_edit_cannot_be_resealed_by_claim_or_submit.
MUST 2: rebase maps span boundaries, not whole opcodes, so 95% to 96% keeps a span and rereads the value.
MUST 3: prefix and suffix trim, a 1,000,000 product bound, and all lint and alignment before BEGIN IMMEDIATE; the state digest is rechecked under the lock and a change refuses.
MUST 4: unknown_usage is set before the budget branch; the event records the expired lease.
Export reads state, audit and report in one transaction and does not commit a caller's transaction.
Limit noted: above the bound, a large interior edit sends spans to -1 and refuses, by design.
Separate: peer CI fails on missing ruff; the owner of that route repairs it.

11:28Z: probes run after all. My "load 35" stop used a rule withdrawn by the order's current top (memory free 25% or above; it was 83%). Results at 810e6d1f on ENG-UK: P1 budget path unknown_usage True; P3 95 to 96, 95 and 12 keep the span with the new value; P4 unrelated 100,000 chars 0.0 s in the lock; audit edit: refused on the next claim, no laundering. All four MUSTs closed by my own run. Loop tests 120 of 122 pass; the two failures are my tar lacking examples/ (Errno 2 on examples/loop/policy.json), not the code; the author's gate log shows 182 OK. SHOULD still open: db created 0644.
