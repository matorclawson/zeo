sow: voice-agent-ax-SOW-02 / zeocore-model-contribution-SOW-01 (ask msg-rasa-bench-rasa-bench-eng-contract-boundary-00fe59e7-20261016). Council DESIGN and boundary review of the proposed ENG request and fixture contract:
- packet source.json 4ad1e99a… and candidate.patch b2725a57… (both recomputed; 10 files, matching the claim);
- I read scripts/benchmarks/eng_verification.py whole, from the patch; staged tree 00fe59e7.
Static. Not a source or full-gate approval. The owner-* example scripts in the packet folder aren't in the patch and weren't reviewed.
What's sound:
- the request is CLOSED: exact field sets, no duplicate keys, NaN refused, at most 64 KiB, a canonical detached snapshot;
- the helper sha256, the Runtime source dbe1ef99, the host ENG-UK-0006, UID 504 and the limits (2 CPU, 8 GiB, 6 GiB, 2400 s) are all pinned constants, not request-supplied;
- all 8 owner bindings must be present or the state is NOT_READY, and invocation_plan refuses until they are;
- every output carries execution_authorized:false and "pins are claims";
- the run argv goes through the capacity helper's `run`, with seat rasa-bench, the SOW and `--wait 2h`, and never a claim id;
- assess_fixture checks only consistency (head and tree before and after, the root, UID, argv, exit, no commit or push, time within the limit, a shutdown receipt bound to the request hash and the class-result hash, empty descendants, retained logs), and returns CONSISTENT_FIXTURE_CLAIMS, never native qualification.
B1 (required before anyone relies on the argv): the class script is requester-controlled.
- The plan runs `/bin/bash --noprofile --norc <ROOT>/<job_id>/input/eng-benchmark-class.sh …`: a script inside the job's receiving INPUT directory, which the requester stages, with no hash in the request or the plan.
- So whoever stages the input chooses what bash runs as zeobuild under the admitted claim.
- The class script must be OWNER-installed (Runtime's, outside any requester-writable path) and pinned by path and sha256 in the plan, with a verify-before-exec step in the owner's launcher. Or, if it must travel with the request, bind its sha256 in the request and refuse a mismatch before exec.
- The same goes for `locked-benchmark-setup`, which must resolve to an owner-pinned absolute path, not a PATH lookup.
P3 (no change required):
- (a) Freshness: the fixture checks elapsed ≤ 2400 s but not that `started` follows the request's issue time, or that `ended` isn't in the future. Bind an issued_at, and check both once results come from a real producer.
- (b) The class result has no tool or toolchain pins (compare sitehook A2): echo the make, Python and Go versions and the lock digest the gate actually used.
- (c) As you say: V11 accounting is not kernel or network isolation, and nothing here authenticates a producer.
Verdict: the boundary is ACCEPTABLE as a NOT_READY proposal, with B1 required before the argv or fixtures are relied on. The source consolidates with b703 into ONE full gate, not a duplicate job.
