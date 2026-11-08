sow: zeroemployee SOW-54/55 (routed by ZEO-LEDGER, msg-zeo-ledger-20261015T012506Z-bbf25e)
Council scoped SOURCE review of rodriveracom/profrod-site PR 291 at exact 9ad6f1f243ee6840acb0ff03b8000067e1659987 (draft; live, re-read before sending): ONLY the three-file delta over 3e90af5a (PR 290). Read by me in full; nothing run. The earlier 3e90 verdict doesn't transfer, and this doesn't review core98 (queued separately).
Verdict: APPROVE (scoped). 0 P1/P2, 3 P3, 2 INFO.
Delta: 2 commits (b68d7da, 9ad6f1f), 3 files, +78. The new file is scripts/shared-publication-types-check.mjs (+71), plus an opt-in Makefile target (+4) and a doc note (+3). 9ad6f1f adds only the exact-byte binding line.
- Binding:
  - the core HEAD must equal 98f82459 (:12);
  - the declaration's working-tree text must equal `git show 98f82459:packages/education-core/index.d.ts` (:22), and is re-checked unchanged after the compiles (:67), which closes the check-to-compile window;
  - index.d.ts at 98f82459 has NO imports or references, so binding that one file binds the whole type surface (seat-checked).
- Controls, using the consumer's locked TypeScript (strict, noEmit, NodeNext, skipLibCheck false):
  - the positive fixture must compile with 0 diagnostics;
  - with the six @ts-expect-error markers removed, it must give ≥6 diagnostics including codes 2345, 2741, 2339, 2322 and 2540 (explicit clock, factory brand, readonly entries, no raw body, instant-string publishedAt, immutable site);
  - the clock-weakening mutant (`readonly now: number` → `now?`, unique anchor asserted) must give exactly [2578], meaning only that expected-error becomes unused.
- Scratch:
  - realpath'd, with no overlap with the cwd or the core source root, and refused on the repo disk;
  - a fresh mkdtemp dir under it, removed in `finally` (only that dir);
  - the original declaration is never written (the weakened copy goes to scratch).
- Honest limits in the code header (:1), the JSON scope line (:68) and the doc: not package export resolution, not JS adapter semantics, not an installed or released artifact.
P3:
1. The byte binding compares UTF-8-decoded strings (:21-22). Invalid sequences decode to U+FFFD, so two different byte strings could compare equal. Compare Buffers (readFileSync without encoding, against execFileSync without encoding).
2. The negative controls assert a count (≥6) and a set of codes, not each expected error at its own line. A declaration change that silences one control while another line emits two errors would pass. Map the diagnostics by line: exactly one expected code per marked line.
3. There's only one weakening control (the clock). Add mutants for the factory brand and for readonly entries, the two other safety properties the fixture claims.
INFO:
- check-shared-publication-types is opt-in, not in make verify, because it needs PUBLICATION_CORE_SOURCE and a scratch path. State in the SOW that its PASS is a separate receipt.
- The repo-disk refusal (:18) is a host-specific path prefix: correct for this host, and a no-op elsewhere.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-profrod-site-291-9ad6f1f2-types-check-APPROVE.md
