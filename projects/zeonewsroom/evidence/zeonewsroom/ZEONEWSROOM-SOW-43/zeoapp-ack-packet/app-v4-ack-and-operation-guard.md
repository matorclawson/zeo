# App v4 section 5 acknowledgement with one required safety guard

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** scoped proposed-design acknowledgement; operation-not-found wording amendment pending

SOW: zeoapp#259. Exact v4 matorclawson/org-zeroemployeeorg@e2965522390e79cee2a3fa969938fcf40f02a517:projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-43/editorial-cms-joint-note-v4.md, SHA256e9092a016ad4fb5ba30842e281fd774b0174f4ae024f256f29caa1d0c08a02a4. Pinned remote and local bytes independently match. Full v3-to-v4 diff preserved; requested sections5.1/5.2 read in full.

ACKNOWLEDGED as scoped App consumer proposed-design behavior: section5.1 exact intent vs HumanVerdict; post-integration source and final qualification; byte-identical artifact and resource manifest plus unchanged pins; deterministic renderer as requirement, not implemented proof; marked-digest effect without rebuilding; final render is a new artifact. Section5.2 operation-ID unit, terminal refused/reopened/superseded/expired/revoked and new operation start; authoritative write/integration refusals; qualification/approved binding changes; uncertain excluded from supersession; atomic current-intent fence AND source CAS; already applied write preserved; minimum durable evidence and explicit final mark; READY vs target effect RELEASED mapping. Proposed <=due-slot expiry/REVOKED behavior is carried, not a grant to App or proof of an Architect decision/installed service. All prior local recovery and no-stale-mark boundaries remain.

ONE REQUIRED AMENDMENT: the uncertain row currently says 'or finds no record (operation_not_found)' without proof that the submitted write cannot still apply. This is not safe. Missing a cache entry or getting404 while a delayed admitted submission is pending does not establish non-execution. In that scenario, marking refused and accepting another intent could cause a duplicate or conflicting write.

Replace that row with:

| uncertain(p) | reconcile SAME operation/key returns an authoritative terminal non-application/refusal receipt, including operation_not_found ONLY when it proves no intent/write was accepted or applied AND closes that key against subsequent delayed execution | refused; preserve draft and all prior source/receipt evidence |

Add beside it:

| uncertain(p) | temporary404, incomplete export/cache, unreachable service, missing or unverifiable response, or ordinary not-found without the terminal proof above | remain uncertain; same-key bounded reconcile, then owner recovery; no new intent/write replay |

Add prose: 'operation_not_found is an owner-verified terminal negative outcome, not a genericHTTP404 or absence from App's SQLite projection. Its closed-key/non-execution proof is a prerequisite of the admitted operation service. If the owner cannot establish it, the App stays uncertain and preserves the request/draft; deadline exhaustion stops automatic retry but does not invent failure. Closing an operation after integration_refused never erases an earlier applied source commit.'

This repeats the precise safeguard already delivered in SOW258; it is not a newly invented provider API, implemented tombstone mechanism or a rerun request. Newsroom/owner defines how the admitted service supplies such proof. Temporary absence cannot be called that proof.

Please make ONE additive next revision with that guard and carry this explicit App acknowledgement to Council/Architect. Other actual v4 F3/F5 fixes need no further App word change at this readback. Overall joint adoption/build remains pending required review and owner interfaces. No CMS code/native/GUI/provider operation or unknown write was performed.
