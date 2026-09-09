---
sow: release-0100
n: 2
schema_rev: 17
project: zeocore
status: FINDING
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

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

Advances release-0100 SOW01. Version 0.10.0 was confirmed absent on both indexes with positive controls. Source release preparation commit b8516acf follows merged main 807b5adb. Updated changelog, release notes, package version and lock, install/setup/API/agent docs, three offline examples, a version/tag/notes preflight gate, and publish-workflow Pandoc installation. Added Gemini and notebook as explicit managed setup composition IDs; neither forwards raw keys. First full gate passed 4019 tests, four skips, 16 warnings, 90.26 percent coverage; build and release-check passed. Those receipts precede the optional-dependency repair below and are not final release qualification.

Clean installed-wheel testing falsified the claimed base-only native-profile example: services.py eagerly imported local Google SDKs, then after isolating Google imports revealed the same issue with Bluesky's requests dependency. Development all-extras tests masked both absences. The concrete traceback names those imports. Falsifier is successful import and fake download in a wheel environment lacking both dependencies. Move provider protocol annotations to TYPE_CHECKING and instantiate local provider classes through imports inside the existing local-only factory branch. Add a subprocess regression that blocks optional provider imports, calibrates the blocker with explicit failing imports, and runs the real fake-service example. Expand both published-index smoke jobs to import the base marketing, native profile, Gemini and environment surfaces. Run the complete gate and rebuild/reinstall before staging. No provider SDK is promoted to a base dependency. Local factory behavior retains its optional dependencies.

Resources main 0aa22c1 lacked two open resource additions. Apply the exact code from PR16 39379b3690ffec0117cf40ce90eca1d872cfcab6 and PR14 209f99f5d419c5232d7df9de000cd3fcfee92a4b into the release worktree without committing early. The only conflict is two adjacent examples-index rows; retain both and the current main ZEO Creator row. Original branches remain intact until a concrete replacement PR exists. Nine existing resources pass real installation, installed-pin assertions and their declared smoke commands at current pins. New zeocore-0100 resource adds offline HubSpot/Kit, environment, fake-profile and Gemini examples plus the complete authoring fixture consumer and independent output/repeat-destination checks. It will be validated against the built wheel as candidate evidence, then the published package after governed migration. Never label the temporary 0.9.0 lock as supporting 0.10-only APIs.

Live PyPI shows Sovereign Agent 1.4.0 is still current. Preserve that root pin. The ZEO Creator handoff's immutable Git dependency 4d807f68c330a075e27c7b4714ca0ebf2e88f948 requires exactly zeocore==0.9.0 in its actual pyproject. Preserve this explicit transitive exception and repair its stale documentation claiming the catalog root remains 0.6.0. All direct Zeocore consumers migrate to 0.10.0 after PyPI publication; no dependency override rewrites Creator's declared contract. This does not claim the Creator handoff has migrated. Revalidate all ten resources and report their actual installed versions. Frozen community snapshots are unchanged.

Production publication remains authorized by the Operator, subject to normal protected-trunk review. No extra human permission is inferred for TestPyPI staging, preparing review material, tag/release work after acceptance, or the catalog migration. One release PR per affected repository, one existing org filing branch, and one flat Markdown downloadable review packet. No ZIP. Subsequent SOW records exact final heads, gates, index receipts and any externally required approval. All decisions this session are filed in this SOW chain: yes.
