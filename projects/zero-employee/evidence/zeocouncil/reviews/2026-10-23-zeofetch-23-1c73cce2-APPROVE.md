Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev11
Council review: rodriveracom/zeofetch #23 at 1c73cce205948e03970489219256bb39fda308c7 (tree 12b7443a; 1 ahead of main and 1 behind, the PR22 merge commit 2fa1aba). Lane precheck: RESULT PASS. APPROVE, with the PR22 rollout conditions carried. Written 2026-10-23T00:44:37Z, after a live head re-read. I read the runtime diff and the test and mutant diffs myself; static, no python run. make verify PASS (270 tests, 223 kills) is the owner's.
- It closes my PR22 N3 (Reviewer ZF22-CROSSNS-F1). validate_raw_intent (arxiv_purge.py about 134-146) now accepts an intent when a decision is either arxiv:public, or has its own raw_sha256 equal to the intent's digest (path.stem). The identity-hash, recorded_at and decider checks still apply.
- So a foreign namespace, Gmail for example, can authorise only its own exact globally withdrawn digest. Expansion by stable ID to other blobs stays arXiv-only.
- This removes the lock wedge, where a refused foreign intent would have blocked every lock.
- Tests: the old cross-namespace test now uses a different mailbox_ref (gmail:distinct-fixture), not only another kind or ID under arxiv:public. New tests cover the unwedge for both Atom and article, and refuse a foreign intent for an unrelated RAW.
- Mutants kill both directions: removing the new clause ("or False") and widening it ("or True").
- docs/arxiv-frozen-raw-v1.md states the rule.
ROLLOUT CONDITIONS, carried unchanged from PR22 (2026-10-23-zeofetch-22-c5574cb3-APPROVE.md):
- C1 (pre_deploy): no article freeze until every RAW-root opener runs c5574cb3 or later, and already-open old handles are stopped or excluded.
- C2 (post_deploy): never roll an article-bearing root below c5574cb3 after its first article freeze. The marker is one-way and covers the whole store.
Open P3s from PR22 retained: N1 a corrupt blob locks the store on withdrawal; N2 lexical CC0; N5 complexity; N6 validate_raw_intent field tests.
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-zeofetch-23-1c73cce2-verdict-v1.json (sha256 66197d008f84cee6b42ab61df78b9af75fd561a7e355096ba6889550976bf28c)
