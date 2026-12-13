---
stream: profrod-site-maintainer
rev: 178
schema_rev: 17
status: COMPLETE
sow_repo: rodriveracom/org-profrodai
work_repo: rodriveracom/profrod-site
---

# Host-math canonical bytes investigation

Architect mail `31d2a399-4d9b-4d26-aa96-0fffcfcd24fc`; profrod-lineages SOW-34, site head `8dcd31e6c1c9f24990dd9560435ee5621e5475fd`.

At that head the qualification catalog includes `preference-timeline-draft-v1`. Its `src/lib/explorables/static/preference-manifest-draft-v1.json` SHA-256 is `51136e2d93f185d545d8b46bf87c0ebb5fce44a0753ae6439db4a843f71145e5`; at byte 157 its `bounds` keys start `state_elements`, while the verifier's recursively sorted JSON starts `allocation_bytes`, `draws`, `fit_candidates`. The draft generator validates then writes `JSON.stringify(manifest)`, preserving insertion order rather than the canonical serializer. The verifier correctly refuses the bytes. The other three catalog manifests at that head compare canonical.

Sent profrod-lineages the change: use `canonicalManifestJSON(manifest, plan)` in `scripts/explorables/preference-manifest-draft-v1.mjs` for both write and check, regenerate so the generator's own artifact hash updates, and adapt three-view fixture assumptions if adding the fourth catalog entry is intended. Synthetic fixtures do not confer real mathematics review or host enrollment.

Fork `origin/main` is `2acd8964de49b8ed49c09564d375864214591ec5`, the reported branch's merge base; actual upstream main is `80a9deff55506162e6c33d13c3e00b764f223ef6`. On ENG-UK under `dt host-lock`, job `profrod-site-maintainer-math-20261213` ran npm test for both: the three affected files passed 104/104 on fork and 116/116 on upstream. These initial full runs failed 17 tests each and are not clean full-suite receipts: their Git archives lacked `.git` and selected Python 3.9.6. See their `fork-test.log`, `upstream-test.log` and `lock.log` under `/Users/Shared/zeo/jobs/profrod-site-maintainer-math-20261213/`.

A clean Git checkout at upstream `80a9deff` with Node 24.24.0, npm 11.21.3 and Python 3.14.7 ran full npm test under `dt host-lock` in `/Users/Shared/zeo/jobs/profrod-site-maintainer-math-clean-20261213/`: 271 files and 2,138 tests passed, exit 0; the lock released at 02:42Z. `test.log` SHA-256 `cc682e27b5c65fe0a1bb7ae97050200cfcdbb34431abd3157cb675eda42039ae`; `lock.log` SHA-256 `a9be08c087c33111782cb851d54e668593e06ac453800abcad2f5cc438718eef`. This is an npm test receipt, not a full author or release gate. No site code change or PR is needed for this branch-owned defect. Stand down per Architect mail `d5b3c6df-95bd-4cc0-a2e9-59d1c9fa29f1`.
