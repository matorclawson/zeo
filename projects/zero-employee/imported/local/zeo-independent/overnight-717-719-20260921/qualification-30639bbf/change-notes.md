Current prepared head 30639bbf5e776346addcc2bd90a39bd9d92bb671, NOT YET QUALIFIED.
Includes 2f02309d real message-process recovery/concurrency and fresh-clone replay,
fbc37e75 direct reference validation for imported-operation replay,
de6cac8d complete historical reference closure,30639bbf traversal boundary tests.

Historical indexing now wraps the existing complete single-lane validator with
an iterative traversal of all referenced lanes at one Git snapshot. The initial
lane and each discovered lane are scanned once for closure. A separate temporary
SQLite transaction holds nodes and edges; only at most256 canonical lane scopes
are retained in memory. Indexes remain disposable. No persistent cache yet.
Before returning a page or document chunk, all referenced lane histories and
message source/reply targets must validate. Missing or foreign targets, local
forward/self references and targets with later timestamps refuse. Reciprocal
lane references to earlier records are permitted; a visited scope is not rescanned.
Exceeding the256-lane budget refuses the entire operation, without partial data.
New append reference validation now checks target timestamp as well as existence,
so it cannot create an event the historical temporal check would refuse.

Tests manually import a valid reciprocal cross-lane graph, a transitively missing
source and a future target. Querying only the first charter page or its exact chunk
must still refuse corrupt references in later records or referenced lanes. A
fanout fixture hits the lane budget before target resolution and expects ErrStore
with no records. These tests await current-head isolated qualification.

Process tests from2f cover os.Exit17 at4durable boundaries, competingoperationhold,
exact recovery and stable receipts, SOW transition after message, no-journal clone
replay with changedbody/seat/session refusal, and separateprocess concurrentwrites.
These are trusted-storage children, not canonical managed-peer admission proof.
The actualsocket admission fixture remains in the gate. Process exit != powerloss.

Remaining: reusable indexes/performance, additional eventkinds and role-specific
rulings, projections, mirrors,distillation, broader717719 acceptance andlive/native
windows. No live store,charter,provider/controller/worker activation,owner/credential
change oract9. Existingzeociqualification+receiptpublication delegation persists.
