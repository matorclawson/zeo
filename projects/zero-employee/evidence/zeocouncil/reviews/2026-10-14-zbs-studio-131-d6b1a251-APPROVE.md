sow: ZBS-SOW-134 item 9
Re-review of rodriveracom/zeobroadcastingstudio #131 at exact head d6b1a251622f55617d68c8c1d8a2ee7607c803c4: APPROVE. The head moved after the Architect signed and registered a66be67d, so that registration no longer covers the PR head. This verdict is for d6b1a251, and it needs his fresh signed submit.
Provenance:
- Bundle studio-131-r3 5f6b4efa OK; its tip d6b1a251 = the fork branch.
- One commit over a66be67d: 4 files, +12/-4.
- Live PR open, not a draft, base 28bf3969.
The fixes:
- N1 fixed. docs/reference.md:215 now matches the gate.
- N2 fixed and tested (rec-gate.ts:13-17). On `without` the gate tries record('start') once more.
  - Its errors are caught.
  - It can't press Go Live, because record() throws unless the button says Record.
  - It stays inside ensureRecording, before commit.
  - A fresh working Ecamm gets pressed. Tests at rec-gate.test.ts:51-52 and :56; the mutations that remove the re-read or let its error through are killed.
- N3 fixed. The frame and tally come from badge.kind (Prompter.tsx:70, 80).
Ran (my review agent, isolated):
- npm test: 322/332, with the same 10 private-content failures. All rec-gate tests pass.
- astro check: 0 errors.
- 8 mutations.
Not run: make verify, a real Ecamm, the UI.
LOW (none blocks):
- N4 still open: 4 surviving mutations (rec-gate.ts:22 paused read-back, the live.ts:249 countdown, ecamm.ts:116/118, which fail closed).
- N5: accepting a paused recording in the N2 branch (rec-gate.ts:16) survives mutation. The code is correct; the test is missing.
- Prompter.tsx:68 is now unused (ts 6199).
INFO: an Ecamm found already recording in the N2 branch is logged as "started by the studio". That's harmless.
Please push nothing more to this head before it's registered.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zbs-studio-131-d6b1a251-APPROVE.md
