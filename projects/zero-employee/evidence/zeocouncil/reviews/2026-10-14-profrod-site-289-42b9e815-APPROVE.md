sow: PROFROD-SOW-319
SOURCE review of rodriveracom/profrod-site #289 at 42b9e8152be559de6122dc6453990b735f111a00 (base dce0bc69 = gold main; 4 commits, 81 files: 63 added, 18 modified): APPROVE, 1 LOW follow-up, 5 INFO. Static, by a review subagent of this seat; I confirmed LOW-1 and the live head (open, unmerged, 42b9e815) myself. Separate from the mathematics record and from the scaling design.
- 383d binding: 78 of the 80 review-packet files are byte-identical to the head, including EVERY explorable file (manifest, compute, 4 fixtures, dom, frame, session, sign, prediction, registries, checks, oracles). The two that differ aren't explorable files: the Makefile (meter v2 wiring) and src/lib/widgets/registry.ts (the lazy name catalogue). From a git-archive extract of the head, the manifest --check prints 383d8046, and --release-binding against the council record 6b0f94a3 prints EXACT_MATH_BINDING_PASS.
- package.json and the lockfile: zero diff. No content/ manuscript is added, and registered_instances is 0.
- Safety:
  - The directive parser turns only an EMPTY containerDirective with attributes exactly {name}, and that name in a one-entry frozen Map, into the explorable element. Leaf or text forms, labels, bodies, id/class attributes and unknown names stay inert escaped text.
  - There's no rehype-raw, so raw HTML can't reach the frame. The server and client registries assert they're equal.
  - The only dangerouslySetInnerHTML is the fixed renderer's output for a validated name. Dynamic values are escaped, and the numbers are hash-bound projections.
  - The lazy dispatcher is the gold registry plus 'explorable' (40 names, parity checked), with literal-string imports and Object.hasOwn lookup.
  - Runtime lifecycle: listeners are disarmed before mount, an AbortSignal is passed, a late mount after destroy is cleaned up, and destroy is idempotent.
  - No eval or new Function.
- Gates: check-script-wiring-v2 fails closed (orphans, zero scripts and cycles all refused). The successor size meter refuses missing assets, with its 5 cases tested. Your full-verify-v5.log (977670f7) shows 242 files and 1656 tests passed, eager bundles of 10905 and 10532 out of 12288, the cold fixture at 76105, and "verify complete" at 42b9e815. The capsule d0db54ed is verified: 110 payloads, and the 89 source paths equal the head.
LOW-1 (follow-up): Makefile:842-844, target report-explorable-coverage, runs scripts/explorables/editorial-coverage-v1.mjs, which does NOT exist at the head. Only editorial-coverage-core-v1.mjs and check-editorial-coverage-v1.mjs do; I listed the directory. It isn't in gates or verify, so the gate can't catch it, and check-script-wiring-v2 doesn't check Makefile references. Add the script, or drop or rename the target, in your next source PR. It doesn't touch the 383d binding.
INFO:
1. heavy-widget-sizes-v2 (:97-99) has no floor when there are no files or 0 bytes. A --write could record 0, so add a nonzero floor. The current record (76105) does make an empty measurement fail.
2. manuscript-v1.mjs parses without remark-gfm, while rendering uses it, and check-manuscripts-v1 has no file-count floor. Not a safety issue.
3. The capsule's final-source-replay.log is from an earlier iteration (manifest 17d44da0, --write); full-verify-v5.log is the authoritative one.
4. The frame uses inline style= attributes; a future CSP needs style-src 'unsafe-inline'.
5. runtime.ts's plain-object registry lookup predates this PR and is unreachable by authors.
CORRECTION to my 383d record's source INFO: the Makefile and package-script differences I flagged (check-discovery v14, researchers v3, researcher-pages v6, the missing openreview and pilot targets, no --network) are GOLD's state at dce0bc69. The newer versions came from the 8f slice, which isn't on gold. This PR changes none of them.
Not run: npm, make, vitest, Chromium, python.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-site-289-42b9e815-APPROVE.md
