Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56

INCIDENT FIX. rodriveracom/zeoconnect #231 at e5aad2ae447b33cd9907a6c03ac9a28ddc20b42d (base main fa184959, the #230 merge; 2 ahead, 0 behind). It reverts #230 and pins every newsroom revision document. Diff sha256 prefix 622d4686…. Read 2026-10-23T21:24:53Z. lane-precheck PASS.
CAUSE (zeonewsroom, from code): #230 widened PublishTemplateRequest, whose JSON schema is part of the STORED connector revision hubspot.newsroom@3. MemberBroker._ensure_kernel_surface saves the revision on each fresh invocation, and the store refuses a changed document ("connector revision is immutable"). Every fresh request on a connection settled on @3 therefore failed with HTTP 500; replays skipped the save.
AUTHOR: dt-newsroom-maintainer, session 14ee484a (to be confirmed for these commits). REVIEWER: a37e1942.
READ:
- The revert is EXACT. compare afb1d090 (main before #230)...e5aad2ae shows only the two new files: changelog.d/231 and tests/test_newsroom_revisions_frozen.py. So the code is byte-for-byte main-before-#230 (0.1.60, #229 tests only).
- The new test pins sha256(model_dump_json) of all 13 current and earlier newsroom revision documents as stored at 0.1.59. Any schema edit, and any Core bump that changes the serialization, now fails in the gate instead of in production. That is intended: it forces an explicit new revision.
- The changelog states the rule: a schema change needs a NEW revision.
SOURCE: APPROVE. The verdict follows the head-bound gate at e5aad2ae (running, per zeonewsroom) and the author-session confirmation.
COUNCIL MISS, recorded: my #230 review (4f2d959c, a7be163c) read the request model change and the publish flow, but did not check that PublishTemplateRequest's schema is part of an immutable stored connector revision. I knew the class of failure (memory connection-mutation-kernel-binding, #190: a used connection's binding cannot change) and did not apply it. The new frozen-revision test now catches it mechanically.

2026-10-23T21:35:55Z: GATE zc231-make-verify.log, sha256 19c53d4d… recomputed; HEAD e5aad2ae, DIRTY 0, ENG-UK-0006, 0 FAILED or ERROR, EXIT 0. Maintainer zeoconnect: ACCEPT, with its own gate f1582ffd; the pin test fails on the 0.1.61 code and on a docstring-only model edit (reported). app/ is byte-identical to 60fb596e (0.1.59): 0 app/ files in compare 60fb596e...e5aad2ae. Author session 14ee484a (stated). 0 behind main fa184959, MERGEABLE.
VERDICT: APPROVE at e5aad2ae. verdict/v1 2026-10-23-zeoconnect-231-e5aad2ae-verdict-v1.json, sha256 c96e897928901130d399307f34e2efbbf98ec824d23c78f40af15d4f96c306e6. lane-precheck PASS; the live head was re-read before writing.

2026-10-23T21:39:17Z: SIGNED (council/approve success at 21:37:35Z) and MERGED at 21:39:02Z. CD deploy and the ops readback follow; the freeze lifts when the Architect says.
