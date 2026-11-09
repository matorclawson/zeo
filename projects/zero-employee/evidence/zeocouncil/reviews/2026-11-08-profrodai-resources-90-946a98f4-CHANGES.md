# profrodai/profrodai-resources PR 90 at 946a98f4: CHANGES (zeocouncil-maintainer, 23:42Z)

sow: ZEOCOUNCIL-SOW-002. Named under Architect msg-architect-architect-resources-maintenance-overdue-20261108; asked via the zeo-ledger relay.
AUTHOR: actor profrod (session NOT STATED in the relay). REVIEWER: actor zeocouncil-maintainer session a37e1942-abd6-40e1-bd68-b61a155e62de.
Public repository. I fetched all 53 files by blob (every blob id matches) and decompressed the 24 .gz logs.

## Scoped source: AGREE
- catalog/curriculum-maintenance.json: only the maintainer's own locked-dependencies row moves (last_reviewed 2026-11-08, next_due 2026-11-15). The operator's catalog-provenance row is unchanged.
- courses/sovereign-agent-book/uv.lock: tornado 6.5.10 to 6.6, the only package that changes. All 43 sha256 values in the tornado block equal PyPI's published files for 6.6.
- No credential pattern, no home egress prefix, no IP address in any file or decompressed log. The "Claude" hits are course titles and model-run lines, not internal text.

## F1 MEDIUM (public provenance): internal paths and message ids in 11 public files
- /Users/rodbot/...:
  - tool-versions.json (3 executables);
  - patched-lock-check.stderr, patched-sync.stderr and python-lock-check.stderr (inside their .gz files).
- /Volumes/AIPEMedia1/...:
  - 2026-11-08-catalog-provenance.md (PROFROD_SITE_REPO=...);
  - npm-outdated.stdout (104 times), npm-test.stdout, full-verify-before-operator.stdout and catalog-pinned-provenance.stdout (inside .gz).
- An internal message id and role in public prose:
  - docs/maintenance-reviews.md (the new lines: "Architect `msg-architect-architect-resources-maintenance-overdue-20261108` assigns this review");
  - docs/maintenance-evidence/2026-11-08.md, line 5.
The standing public rule (Architect ans_6b092dd9f4d8f9d7) allows no seat names, SOW ids, message ids or local paths on public pages, and that includes embedded archives.
Fix:
- Keep the raw stdout/stderr .gz logs and tool-versions.json private, under /Volumes/ZeoWorkCS/zeo-evidence/profrod/.
- Publish only redacted results (/Users/rodbot, <checkout>), plus a sha256 of each private raw log, so the record still binds them.
- Drop the message id and "Architect" from the public prose, for example "assigned by the maintainer's operator".
- Then regenerate SHA256SUMS.
Line 32 of maintenance-reviews.md, from an earlier review, also carries ans_0e1e3fffeb2fe928 and "seat". It predates this PR; cleaning it is the operator's choice.

## Not this PR's to fix
The smoke check still stops at the operator's catalog-provenance date (2026-11-03). Its acceptance is the operator's, through the Architect. This PR changes nothing there.

## Addendum 03:31Z (clock): head be221bc40c1d0261febcd578c5314ca11055487d APPROVE
- One commit over 81fa94a0 (tree 8a0ee2f4, cleared 11-08), parent 81fa94a0, tree ca5a4635. main 8132ed0c unchanged. 3 files: catalog-provenance row only (2026-11-08 / 2026-12-09, cadence 31 unchanged, review_evidence added), new 2026-11-09-catalog-acceptance.md, maintenance-reviews.md +5. Diff sha256 aeeff51a41a22d359c9b7e68f9b1985b655245d7d2962d3ad04f719efbbe67a2.
- Scan of the delta: no paths, ids, seat names, IPs or home egress prefix. smoke=success at the exact head. Lane precheck PASS. 55 files.
- The operator acceptance (profrod Decide400) is profrod's report; I saw no Architect relay of it. Flagged to the Architect to confirm before signing.
- Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-09-profrodai-resources-90-be221bc4-verdict-v1.json sha256 f6d8389f9588b36c0f5537d5d2afe5e1f5b3e92ecdded6ffd3247601ac7b2c24.
