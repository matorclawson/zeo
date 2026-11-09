# rodriveracom/dt-animationstudio PR 366 at 81cc3445: wait for the Compose catalog before the canonical matrix assertions (written 20:16Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-18
Ask: msg-zeo-ledger-zl-relay-dtas366-81cc-council-20261104 (relay from ducktyper). Whole code review. One file, +6 -0; base 4a5fa52e; 0 behind (ahead 1).
- Diff: apps/studio-web/scripts/compose-fixture-smoke.mjs:702. After the tab click, it waits for role=status "Loading scene catalog" to be hidden, then runs
  the unchanged fixture.verify and stage-paint checks. Test-only; no product code, assertion, timeout or retry change.
- Read against the product (copy of the head in work/dtas366/t):
  - ComposeInspector.tsx:101-108 renders that exact status while useComposeCatalog().isPending.
  - The fixture tab is the inspector's own tab state (:92), so the inspector is mounted when the click lands. A pending query renders the
    status from its first render, so the hidden wait cannot pass before the request starts.
  - On a catalog error the status disappears and the error panel shows. fixture.verify then fails on the empty select: fail-closed, no
    false pass.
  - With a cached catalog, isPending is false and the wait returns at once.
- Gate evidence (/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/thought-native-20261104/eng-compose-catalog-normal-r1):
  - full-gate-receipt: head 81cc3445, tree dbbbca0d, exit 0, log sha 4f4b4d7e (gate.log hashes to it), record sha 3beec929, key 41e3809f.
  - launcher-receipt: gate_exit 0, drain clean, ended 20:09:28Z.
  - The log shows vitest 44/44 and 187/187, then compose-fixture-smoke through every canonical matrix route to "compose-fixture-smoke: ok".
- zeoreviewer: 2026-11-04-STUDIO-PR366-81CC-FINAL-VERDICT.json in their folder.
Disposition: APPROVE (whole).
- zeoreviewer FINAL-VERDICT approve, 0 findings, at 81cc3445. VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-dtanimationstudio-366-81cc3445-verdict-v1.json sha da6348eaadd8a384b0c1c949c3cd27e5938c89e5ddde2d37d67c8c40f8ec5255, sent to the Architect.
