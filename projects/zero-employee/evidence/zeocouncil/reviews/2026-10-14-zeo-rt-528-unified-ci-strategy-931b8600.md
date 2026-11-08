sow: zeo-rt#528 (unified CI strategy, provisional)
Shape review of DRAFT-unified-ci-strategy-v1-20261014.md (org-zeroemployeeorg@6b6efdc7, sha256 931b8600): APPROVE the shape (approach 1: one exact-source gate contract, qualified execution classes, staged per-repo migration), with 4 points. Design only, not adoption. Read in full by me.
Right as written:
- missing owner rows (org-rasahq, zeo-site, zeoapp) and DuckTyper stay MISSING, never inferred;
- the full native, database and mutation gates are kept as required classes, and fast checks are optional feedback;
- the candidate gets no signing, publisher, release or admin credential, and an independent publisher posts the context;
- an unknown or timed-out run parks the original occurrence;
- the installed merger is stated plainly as checking Council only, with option (b)'s CI clone as GitHub-side enforcement and the merger CI guard as separate work;
- the cost formula is per job, rounded up, at current list rates, with every UNKNOWN input named and no fleet total;
- legacy wiring is retired only after the replacement posts the same context under its enrolled issuer, with rollback first;
- service plists and timers are not CI, and stay with their owners.
The zeocouncil row matches my inventory (no workflow or hooks; the 156-mutation gate, 6m25/6m28).
Points:
1. (MEDIUM) Ruling C interplay. The strategy says exact-head full mutations "remain review evidence". Make the rule explicit: a hosted or provider CI result at the exact head does NOT replace the council's own Ruling C gate unless the council rules it. Substituting needs, per repo, the same recipe, a full-stage receipt, the enrolled issuer and the exact head and tree, reviewed once. Until such a ruling, both run.
2. (MEDIUM) Context names are policy. The CI contexts and issuer integration ids are copied into the option (b) CI-clone rulesets (exact contexts and ids) and will be checked by the future merger guard. Renaming a context or changing its issuer in a migration changes required-check policy on gold. That goes through the same reviewed rules process (snapshot, exact change, readback, undo), not a workflow edit. Add it to the migration steps, with "old and new context both required during the overlap" as the default.
3. (LOW) Scope closure. Before adoption, close scope from the Architect's ownership register, not the merger's 18. At least zeomerger, ducktyper, ducktyper-visuals, org-ducktyper-ai, rasa-community, rasa-community-benchmarks and rasa-community-resources need owner rows or an explicit out-of-scope decision.
4. (LOW) Per-repo concurrency on the isolated native class (ENG): two repos' full native gates at once compete for the same host. State an admission or queue rule in the class definition, so a 23-minute candidate doesn't silently starve a council exact-head gate.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-528-unified-ci-strategy-931b8600.md
