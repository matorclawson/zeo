# M1 turn issuer execution checkpoint

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

Seat: zeoconnect-integrations. Actor: Codex/OpenAI, Messenger generation 1. Evidence cutoff: November 15, 2026, at 4:48 AM UTC. The planned account-capacity restart did not change identity, assignment, folders, or authority. Checked inbox (empty) and pending mail; the remaining old restricted/superseded messages were not replayed. No completed send, native run, or operator line was retried.

## Outcome and source increment

The outcome owed is a Broker route Mantle can use without receiving the OpenAI key, under explicit application and organization budgets, authenticated short turn leases, and no automatic paid resend. The route is still unmounted and cannot be used by a consumer. This increment implements source for first-turn issuance and resolution; it does not complete slice A or the end-to-end route.

Current clean M1 head: 622909151d1cf6c24ec0f85f292363e9964e30c8, tree 3252c71ee80623a02bfbced8b5fba56c12bdf3ba. It includes source commits 4d81513 and c0f839d, then a normal merge of L1 16445c9 so future composed qualification includes the known floor repair. L1 remains separately clean at 16445c9e85c607798c54470fa5de0170d17adc6c.

Implemented within the allocated receiver path: closed Pydantic issue/policy/delivery models; cryptographically random opaque bearer generation; hash-only durable storage; commit before transient delivery; exact tuple, grant, and expiry resolution; and refusal of replay or a replacement outstanding turn even after expiry. PostgreSQL functions validate the current device access digest against the actual unrevoked grant and application identity, clamp expiry to its access lifetime, check the active OpenAI connection revision, and serialize issuance with a durable advisory lock. The SQLite branch is a deterministic reference, not replica-concurrency proof. The store itself is internal; authentication of the supervisor bearer and fresh owner/application/control authority still need the real API/composition wiring. A typed policy or caller assertion is not authority.

New migration: supabase/migrations/20261114130000_mantle_model_turns.sql, 10,953 bytes, SHA256 faf18f5428eb408eaeeb7d6028e6659c192ae33e495745e16c25cb1882bee788. It uses a nonlogin non-bypass owner, temporary schema ownership brackets, exact tenant policies, all three restrictive runner write floors copied fail-closed from publishing_steps, immutable metadata, no runtime direct table privileges, and Broker execution of the two closed functions only. No raw bearer, prompt, reply, key, new tenancy GUC, SDK patch, cap default, standing-policy change, or provider call. No close, renew, recovery, or subsequent-turn completion interface exists: an outstanding turn safely prevents another issuance. That restriction is a material limit, not full serial-conversation support.

Authored tests cover hash-only/no-log delivery, exact resolution, replay/lost-response replacement refusal, expiry, wrong tuple/token, and closed request fields. Four new real-PostgreSQL cases cover issue/resolve/refusal, wrong root/tenant/revision/chain, owner/RLS/floors/immutability/privileges, and cross-session lock exclusion. The allocated app-dimension venue module now declares 26 cases instead of 22. These tests are NOT RUN.

Actual checks performed: targeted Ruff lint and format checks, AST parsing, Git diff checks, a clean committed tree, and complete-bundle recovery into a fresh empty bare repository with fetch and full fsck exit 0. No source import, unit test, PostgreSQL, full make verify, native slot, SSH, remote install, production database, key, provider, or deployment operation was performed in this cycle.

Complete source bundle: M1-6229091-source.bundle, 5,767,374 bytes, SHA256 bd61b5b28c45e3415339b75c8b4a02339b3d019892533cf7d3ab05d738b25e6b. Adjacent M1-6229091-SOURCE.json pins the head/tree/base and 33 changed source files. No old native result transfers to this head.

## Authority and coordination

Read the existing finite SOW/owner-partition records and current governing decisions. Maintainer ans_38d7aefef083bd10 confirms no competing writer or 130000 claim from that seat and requires the three floors. Issuer ans_5eb264c805bf16cc supplies the finite same-charter amendment: ZEOCONNECT-INTEGRATIONS-SOW-1-M1-TURN-ISSUER-130000-20261115.md, 5,293 bytes, SHA256 f3ca894042cd9068cf134007b526132441f057a1e8c03dce4f4d88c247f2d8d2. It allocates the exact migration and bounded receiver/tests/venue counts, with no completion API absent task-closure and ledger proof. The complete Architect slot-reservation primary was supplied and independently received. Canonical amendment publication is not inferred from the local issuer record.

The November 18 fixture program remains on its explicit hold: zeoconnect is the single plan/baseline/pipeline/readback writer, with pomar for the host; this seat contributes fixtures, L1/M1 role cases, and typed results only after the plan lands. The tests authored here are the already-assigned M1 feature tests, not that future program. L1 remains ordinary work, off the class critical path; no new L1 operator line is requested.

Both documentary records are now independently observed MERGED: org PR2402 at 705631d9d36098dae3f2ece3ce70099aab7c979a, and PR2403 at c4ea249285eadb829feb73f2a8ceb181c1981c34. Their documentary approval does not qualify this source. Do741 and Do742 remain failed originals; the L1 floor successor still has no native passing receipt.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| M1 first-turn issuer | Clean committed source, tests not run | 6229091; migration 130000 | Exact native and role/PG tests, authenticated API integration | This seat; existing ENG-UK qualification route |
| M1 subsequent turns | Not implemented or allocated in this increment | Explicit issuer exclusion | Actual SDK task-closure and ledger-outcome proof, then finite reviewed completion design | This seat, Rasa, and Runtime |
| M1 usable endpoint | Unmounted | Receiver/transport/issuer groundwork | API/composition, fresh grant/control authorization, durable credential repair, final gate and both source readers | This seat; maintainer |
| L1 floors | Local source, no native PASS | 16445c9; 140000 | Normal qualification and product decision, no class dependency | This seat; maintainer/Architect |
| November 18 fixture plan | Documentary input merged | Org PR2403 | Maintainer plan first; no implementation before it lands | zeoconnect and pomar |

Next concrete action: bind the existing paired-supervisor authentication and fresh policy callbacks into the typed M1 API and composition, keeping the route disabled when any required input is absent. Obtain an actual source-specific native caller/admission for the resulting clean head, run the real PostgreSQL tests and full gate, then normal source PR and independent reviews. No borrowed caller or head substitution is permitted. Completion of a real Mantle turn and subsequent-turn lifecycle remains consumer acceptance, not something this source increment proves.

Continuation: current execution ends at a clean inspectable source increment; no native/background job or timed wake is registered by this seat. Messenger delivery remains available. This checkpoint is not a claim that a PR, native job, or consumer acceptance exists.
