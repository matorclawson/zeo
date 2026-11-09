# rodriveracom/dt-animationstudio PR 369 at 2fbdd223: retire the unused Postiz integration and every tracked reference (written 22:35Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-21
Ask: msg-zeo-ledger-zl-relay-dt369-retirement-whole-council-20261104. Whole review. 34 files, +15 -15131; base 44561216; 0 behind (ahead 1).
Paired records: org PR 2061 (no Council records request yet).
- Removed outright:
  - packages/studio/src/postiz/* (7 files), the native smoke scripts, 5 postiz unit tests, the episode 945 fixture with its caches and public assets;
  - the Makefile target postiz-native-smoke, and the package export "./postiz" and index re-export;
  - the tsconfig include entries for the two deleted scripts.
- Edited:
  - CAPABILITIES.md and capabilities.generated.json are regenerated: 231 make targets become 230, the one row is gone, and only the timestamp and repoRoot change otherwise.
  - The SocialDeliveryReceipt provider enum drops "postiz" in content-collections.ts, the server's isSocialReceipt and the shared type,
    all three consistently. SOCIAL_DISTRIBUTION.md loses the future-adapter sentence.
  - package.json: the em dash in the description is re-serialized as —. The JSON value is the same.
- History documents (provenance, not code):
  - docs/history/experiments.json loses the "watcher-alternative" entry (commit b1ec4028 plus the pinned file digests).
  - remote-reconciliation-20260919.json loses two commit entries (54d96f77, b1ec4028).
  - The pr161 dossier is curated (+4 -5693) with a stated note: "retired integration-specific embedded records are omitted ... the
    original complete capture remains in the pinned Git revision; this curated copy is not that original capture".
  - The full removed bytes are preserved in the paired records evidence (distribution-retirement-20261104: originals/, the 34-path
    patch, the dossier curation file and its digests).
- Zero references: grep -rIil postiz over the whole head tree finds nothing; the author's remaining-whole-tree-matches.txt is empty.
- LOW (operational, outside the repo): a stored SocialDeliveryReceipt with provider "postiz" will now fail both the schema and
  isSocialReceipt. None exists in the repo. Any out-of-repo store (runtime or receipts) should be checked before release.
- Gate (/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/distribution-retirement-20261104):
  - r2: full-gate-receipt head 2fbdd223, tree 2baee0cf, log 6f05b02f (full-verify.log hashes to it), record ffd8f5d1;
    launcher gate_exit 0, drain clean, ended 22:30:00Z; all suites pass and compose-fixture-smoke is ok.
  - r1 (retained): gate_exit 1 at MomentWatcher "no 'change' event within 2500ms" in tests/unit/watcher.test.ts. That is the studio
    watcher, not the removed postiz one: a pre-existing flake (STUDIO-CHECK-INTERMITTENT-ROBUSTNESS-01). The primary (d1a95e78/4f8a4e24)
    allowed exactly one unchanged rerun, and no timing or assertion was changed.
Disposition: APPROVE (whole). The paired records PR 2061 gets its own records review when asked.
- VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-dtanimationstudio-369-2fbdd223-verdict-v1.json sha b85049922cb2bbfcfbbea6e36234c722fa7cdc87c1550234bfe13c38840caf65, sent to the Architect.
