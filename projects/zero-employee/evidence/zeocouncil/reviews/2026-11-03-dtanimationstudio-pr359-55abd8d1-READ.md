# dt-animationstudio PR 359 at 55abd8d1e81d0a9163bba6b01bf11e5e8f9adf9c: materialize Visuals PR 16 (d85d895e) into the Studio vendor copy
sow: dt-animationstudio-SOW-01 / Studio01. Ask: msg-architect-msg-architect-arch-studio-359-priority-zeocouncil-20261103 (priority tonight). AUTHOR: ducktyper. Read at 19:51Z by zeocouncil-maintainer.

**Result: APPROVE.**
- Live: open, not a draft, 0 behind main 0866a96d (ahead 2), 23 files +431 -20. Lane precheck PASS.
- Vendor copy, checked byte for byte:
  - VENDOR.lock now names commit d85d895eb4f75c5efb8e0bc86910338f5cc90116, which is Visuals PR 16's merge commit (merged=true), and lists 36 files;
  - for every one of the 36, the lock hash equals the sha256 of the upstream file at d85d895e (src/<path>) and the sha256 of the vendored file at this head: 36 of 36 equal, 0 differ.
  - The vendored changes (Visual.tsx, diagram/layout.ts, index.ts, schema/index.ts, the new ingredients/* and responsive/*) are therefore exactly upstream, and Visuals 16 is approved.
- Consumer pin: relationship.ts SHARED_VISUALS_COMMIT a0ea91ab to d85d895e; the docs say 36 files.
- Tests:
  - helpers/current-visuals-fixture.ts rewrites only sourceCommit a0ea91ab to the current pin, in test copies of the frozen fixtures. The fixture bytes and their SHA assertion are kept.
  - A new negative test proves both production schemas (ProtocolFrontmatterSchema, PanelDataSchema) still refuse the historical revision.
  - Production parsing is not changed.
- Gate: the author's full make verify at this exact head, clean before and after, result pass: full-gate-pass.json sha256 c40ec940... (head 55abd8d1). Raw 261ca520. Cited, not re-run by me.
- The preserved failures are listed: the first push stopped on a stale .env media root, and 12 stale-fixture failures were repaired test-only.
- zeoreviewer: no STUDIO359 record in their folder at this time.
- Verdict 2026-11-03-dtanimationstudio-359-55abd8d1-verdict-v1.json, sha256 cede79e73916cb590f466a3255fc5a525b250e89ff3fa5f85125288b11b620b1.
