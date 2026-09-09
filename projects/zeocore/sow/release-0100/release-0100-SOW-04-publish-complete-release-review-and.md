---
sow: release-0100
n: 4
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Versioned release passes full gates, TestPyPI and PyPI exact-version smoke
  checks, tag and GitHub release exist, and maintained resources migrate and pass
  their full gate
restaufwand: 1
sow_repo: example-org/org
work_repo: example-org/zeocore
requested_by: operator new PyPI release and full sovereign-agent-resources update
  2026-09-09
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

Advances SOW03 with publication custody. Issue https://github.com/rodriveracom/org-zeroemployeeorg/issues/651 is the complete release-review coordination record. Its flat Markdown download is pinned to org commit ded05085a9520f00d9e675c1c534e30355754993 at projects/zeocore/reviews/release-0100-review-cbb875e4-v1-20260909.md. The file contains 128 complete records, 4,140,268 bytes, SHA256 81c37cbc7e4e9dfaee5afaeb5dd51c29fd997588590a8a392bd7e9dfaa33163d. Every embedded byte round-trips and the actual uploaded Git blob was downloaded and compared byte-for-byte. Introductory spacing typos were corrected before publication; embedded records were unchanged and revalidated. The source selection includes all27 release changes and all38 resource changes plus supporting code, diffs, tests and SOWs. The packet builder now lives in the private tools/stream-instruments home. No ZIP.

PR63 description links the successful TestPyPI run and issue651. Exact source head remains cbb875e42a4f6d56e6eefa8cd0095d46c71c2862; main remains807b5adb and all source PR checks pass. GitHub still reports REVIEW_REQUIRED. TestPyPI artifact receipts and independent installed-wheel checks are in SOW03 and the packet. Real PyPI0.10.0 remains absent, and make migrate-dry correctly returns REFUSED before writing anything. The new resource remains an explicitly labeled candidate, not a falsely passing0.9 catalog release. All nine existing resources now pass their actual installed-pin check and an executed behavioral smoke; all eight direct consumers have compatibility evidence against candidate/staged0.10. No final catalog migration or production release is claimed.

Org make verify passed using the existing Zeocore development interpreter with pytest; the system Python lacks pytest and its initial environment check was a genuine prerequisite failure. Normal org pre-push then passed and persisted SOW01–03 and the packet. Historical corpus placeholder warnings remain outside this release scope. Prior org PR647 is CLOSED, so no closed governance review was silently reopened. The current source-code approval target is PR63. The pending resources candidate is durably reconstructible from the packet and remains in its dedicated worktree based on0aa22c1; original PR14/16 branches and their code are preserved.

Resume directly from SOW03's production sequence after the Operator accepts PR63: verify accepted main, real PyPI version availability and hosted checks; create/push annotated v0.10.0; require publication, exact-version smoke and GitHub release; independently verify downloads/install; run governed resources migration and all ten full checks; update actual verification dates/versions and candidate wording; publish one complete resources PR replacing14/16; close predecessors after that replacement exists. Keep Sovereign Agent1.4.0 and the immutable Creator/Zeocore0.9 exception. Do not rerun the pre-stage both-index-free check expecting the consumed TestPyPI version to be absent. No new release permission is required. The active protected-main review rule is the sole immediate external dependency. All decisions this session are filed in this SOW chain: yes.
