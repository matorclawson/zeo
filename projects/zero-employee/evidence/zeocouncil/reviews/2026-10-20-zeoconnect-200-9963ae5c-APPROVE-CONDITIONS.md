# rodriveracom/zeoconnect #200 at 9963ae5c: APPROVE with 3 post_deploy conditions

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeoconnect-seat-SOW-17
Issued: 2026-10-20T12:37Z

## Subject
- Head 9963ae5cbe3f54e161e50549e9ebe62d7b66fcb4: OPEN, not a draft, lane-precheck PASS. Live re-read before issue.
- One parent, a39d5916. 4 files: snapshot.py +128/-50, the changelog, the contract, and tests +107.
- No fixture, supabase or SQL change. The migration is still 727b95b191cbcb7f584701e78a509e9bb38085afd7cae122f8f1b3781b281e28.
- Gate /Volumes/ZeoWork/zeoconnect/gate-200-9963ae5cbe3f54e161e50549e9ebe62d7b66fcb4.log: head first and last, dirty 0, exit 0, 2892 passed, 0 FAILED.
- Review history:
  - 937e195b CHANGES;
  - 7d3f9aff CHANGES (docs);
  - 504c36f2 CHANGES (byte caps, quadratic fit);
  - a39d5916 CHANGES (quadratic path walk);
  - this head.
- verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-200-9963ae5c-verdict-v1.json, sha256 8f9f14eaa5d0312faeb4337801ca23cb6e28f08ce714400d8a0292a116918d1d
- conditions-v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-200-9963ae5c-conditions-v1.json, sha256 46e319754344215fce1619bb3e864c143f2f912669c2e2f245a8bb279cb62145

## Earlier findings
- P2-1, P2-2, P2-3: MET earlier and unchanged. That covers the per-field cuts, SQLite owner parity, and spans only with no img.
- P2-A, byte caps: MET.
  - The Node port reproduces all 6 fixtures byte-exact. The digests are unchanged since a39d5916: hubspot-create 32d6223b, hubspot-fill 3326fded, kit-create 86b765dd, malicious fd55f669, oversized e1caffcd, truncated fbc706f7.
  - Probes on emoji, CJK, quotes, backslash, newline, mixed text, & and Kit, plus about 24,500 fuzz builds: 0 cap breaks. Largest: structure 15,177, html 6,138, html in JSON form 6,144, whole 21,217.
  - By construction the whole is at most 16,384 + 6,144 + about 90.
- P2-B / P2-C, quadratic walk: MET.
  - _child (snapshot.py:210-219) cleans and cuts only the key (80 B), joins it to the parent's already-short path, and holds the result to 200 characters. _walk (:235) no longer re-cleans the path.
  - The visit cap (_Cuts.visit :77-86) counts every node kind. Visit 2001 sets exhausted, which the loops check.
  - The pre-check (:437-440) counts UTF-8 bytes.
  - Instrumented worst cases, each under the cap (characters cleaned, visits, port time):
    - the old attack: 75,787 / 2001 / 15 ms;
    - four 60,000-character key levels: 240,023 / 5 / 16 ms;
    - 60x60 empty lists under a 200,000-character key: 200,023 / 2001 / 12 ms;
    - strings in lists under a 200,000-character leaf key: 200,083 / 122 / 12 ms;
    - depth-capped dicts: 2,270 / 5 / 5 ms;
    - colliding empty-clean keys: 42,083 / 2001 / 9 ms.
  - Work is O(input + 2000 x about 300), which is well under 1 s in CPython.
- P3-G: MET. The render is budgeted in its JSON form (:357-370). The backslash-heavy input keeps 5 widgets at 18,548 B with no fallback. The fallback test runs build() itself.
- P3-A: MET. 0 of 4,174 Default_Ignorable code points survive. U+2028, U+2029 and NEL become a space. The residual is condition 3 (1).
- P3-D, E, F: MET earlier.

## Conditions (post_deploy)
1. migration-before-snapshot-code: apply 20261020070000 before the snapshot-issuing Broker restarts, and roll forward only (ApprovalRecord is extra=forbid).
2. hosted-operation-ingress-body-cap: confirm or add an ingress body cap. Field cleaning is linear in the body: a 20 MB subject is about 3-5 s of CPython CPU.
3. snapshot-guard-tests-follow-up:
   - CR, VT, FF and U+001C-001F become a space;
   - tests that kill the visit-cap, key cut, path-bound and depth-cap mutants;
   - the list-path cut sets the flag and keeps the same end as dict paths.

## P3, folded into condition 3 or noted
- The pre-check builds the full JSON string and bytes; it could reuse the request body length that member.py already holds.
- The timing tests (<2 s, <5 s) may be flaky at a slow venue.
- The attack test's "path <= 200" assertion checks nothing, because that input produces no items.
- Carried: P3-C, per-item truncated flags on a path or key cut.

## NOT RUN
python3, pytest, make, PG, real-code mutants, repo scripts. Everything is from git, read-only gh calls, the byte-exact Node port, and the owner's gate log.

## Addendum 2026-10-20T23:11Z: condition migration-before-snapshot-code SATISFIED
Ancestry and the live header were read by Council; the migration RESULT and the deploy receipt are as reported by zeoconnect-ops. The previous release 0.1.33 (1160f9e1) did not contain #200. The migration ran at 22:49:19Z, and 0.1.37 (6ea4d588, contains ea0521ce) deployed at 23:06:27Z; live header 0.1.37+6ea4d588 at 23:10:43Z. Sidecar reissued (sha256 530944272eb8fc4460df0a3456ce6f8adfedce28bc32d674311d7e4de9a8d739); the previous one is kept as conditions-v1-superseded-2311.json. All three conditions are now satisfied.
