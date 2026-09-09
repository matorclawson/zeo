---
sow: operator-runtime-restoration
n: 24
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator-runtime-restoration#22
abweichung: DISCOVERED-WORK
branch: master/zeoruntime-repo2
last_head_work_repo: a5226be14dd2bcb88f0536284f2e9626ec7510e9
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
---

# Fleet discovery covers workflow and equipped installations

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

Continues SOW23 with a material inventory correction: nine was an interim lower bound. Principal now enumerated 221 accessible repositories across rodriveracom, profrodai, zeroemployeeorg and ducktyper-ai, including private repositories using authenticated GraphQL owner listings. Public-only REST listings had 186 and were insufficient. All 279 workflow blobs at the observed default-branch trees were fetched successfully. One unrelated large repository, rodriveracom/mds20_cohortney, returned a truncated recursive tree; a direct .github/workflows directory lookup returned 404. No claim is made about repositories inaccessible to this identity, other owners or future changes.

Ten repositories explicitly install/use zero-employee in CI. Inspection of Runtime accepted 35b7d99 src/zero_employee/scaffold.py:44-51 and 344-407 showed that zeo equip also installs agent definitions and a trunk guard without a CI workflow. The second marker scan used that actual installation contract, fetched matching blobs, and verified ZEO agent/guard/corpus text. It found ten additional equipped repositories, two archived. The final observed union is 20 repositories: 18 active and two archived. Thirteen active repos have a total of 35 Actions workflow files; five active repos have none. Workflow absence is not evidence of an installed Woodpecker replacement.

| Repository | ZEO install evidence | Actions workflows | State |
| --- | --- | --- | --- |
| profrodai/profrodai-website | agent or corpus installation | 0 | ACTIVE |
| profrodai/sovereign-agent | workflow install | 3 | ACTIVE |
| profrodai/sovereign-agent-resources | workflow install | 2 | ACTIVE |
| profrodai/zeo | agent or corpus installation | 0 | ACTIVE |
| profrodai/zeocore | workflow install | 4 | ACTIVE |
| profrodai/zeocreator | agent or corpus installation | 3 | ACTIVE |
| rodriveracom/ducktyper | workflow install | 4 | ACTIVE |
| rodriveracom/org-ducktyper-ai | workflow install | 1 | ACTIVE |
| rodriveracom/org-profrodai | workflow install | 2 | ACTIVE |
| rodriveracom/org-rasahq | agent or corpus installation | 0 | ACTIVE |
| rodriveracom/org-zeroemployeeorg | workflow install | 3 | ACTIVE |
| rodriveracom/profrod-site | agent or corpus installation | 3 | ACTIVE |
| rodriveracom/quacktutorial | agent or corpus installation | 0 | ACTIVE |
| rodriveracom/zeo-site | agent or corpus installation | 0 | ACTIVE |
| rodriveracom/zero-employee | workflow install | 3 | ACTIVE |
| zeroemployeeorg/ffmpeg-zeo | workflow install | 3 | ACTIVE |
| zeroemployeeorg/homework-pub-booking | workflow install | 3 | ACTIVE |
| zeroemployeeorg/quackverse | agent or corpus installation | 0 | ARCHIVED |
| zeroemployeeorg/quackvideo | agent or corpus installation | 1 | ACTIVE |
| zeroemployeeorg/sow-lint | agent or corpus installation | 0 | ARCHIVED |

Archived quackverse and sow-lint remain inventoried in their existing archived state; this migration does not authorize reopening them. Their enrollment must be inactive until archive state changes through its own authority. The 18 active repositories remain the rollout inventory; additional observed installs enter the same discovery contract rather than changing hardcoded counts.

Source-grounded migration differences: ffmpeg-zeo requires test (3.12), test (3.13), and zeo checks under ruleset 21196817; its Python matrix also needs ffmpeg and MCP extras. Homework requires three differently named checks, two without an integration_id pin, and separates advisory scaffold runs from full credentialed grading. Core requires verify-all plus zeo. Profrod-site requires verify under 21196784, verifies both main and master events, and its book-contract checks a second repository at an exact content/book/BOOK.json source SHA. Its hourly scheduled production publication uses an idempotent date marker and a Vercel effect; that behavior cannot be deleted as a mechanical CI conversion. Creator has locked wheel/outside-source smoke tests and separately publishes docs/packages. Quackvideo requires Python 3.12 and ffmpeg. Sovereign-agent/resources have push/nightly certification in addition to PR checks.

Five active equipped repositories without Actions are profrodai/profrodai-website, profrodai/zeo, rodriveracom/org-rasahq, rodriveracom/quacktutorial and rodriveracom/zeo-site. Four have a Makefile: website verify runs doctor/typecheck/lint/build; profrodai/zeo invokes tools/zeo-lint.py; quacktutorial verify runs lint/typecheck/test; zeo-site verify runs boundary/lint/typecheck/test/build. Org-rasahq has a canonical corpus marker and installed skills but no root Makefile. Org-profrodai and org-ducktyper likewise have hosted governance checks without a root Makefile. These are gate-contract facts, not permission to claim make verify exists. Their governed CI plans must preserve real corpus verification and expose any unavailable project gate honestly. Raw Makefiles/manifests and exact workflow bodies are preserved for plan preparation; behavioral green has not been asserted from those bytes.

Live ruleset reads are captured for every active repository with a ruleset. Several enforce branch protection but no required status checks. Existing strict required-check policies on protected verification repos require up-to-date branches, which informs the head/base attestation contract; this is checked per repo rather than assumed fleet-wide. Principal's identity lacks admin on the ten explicitly workflow-installed repos. The separate Operator admin profile remains the intended cutover authority. No ruleset or workflow was changed by discovery.

Sparring verdict 8a5349fdcd641341834d3f18e0bac09d7bd6a6d6 is now pushed to origin/sparring/zeoruntime-repo1 and exact-head verified by the seat. All six design findings were delivered to Master and its implementation stream. Master has committed native dependency RULING-429 at 383c60c15afe003551b744e8a1a30a58bd8a2d88. Principal read its complete operative body: pinned Tart 2.36.0 archive and the one pinned macOS image are approved for internal CI; measure free space after pull, cap sparse VM at min(80 GiB, measured free minus 30 GiB), refuse VM start below 30 GiB free, regenerate clone MAC, no host mounts or forge/signing credentials, observe actual guest OS before parity claims. This authorizes provisioning only; it does not accept native receipts or CI cutover.

The exact macOS image manifest and both small configuration blobs were fetched and independently SHA256 checked: ghcr.io/cirruslabs/macos-sonoma-base@sha256:e2ebdfc4d354b336fe00d729c11a8136a019b8046f41cc183a2fe51b85d18f49, 22563882329 compressed layer bytes, 50000000000 declared disk bytes, darwin/arm64. Image layers and VM execution were not yet claimed by this filing. The archive download/provenance check is beginning under the committed dependency disposition.

Evidence: projects/zero-employee/recon/runtime-fleet-discovery-20260909-v2 contains 15 selected nonsecret files plus a SHA256/byte manifest. The full unrelated workflow scan remains private on the host; the committed discovery index preserves repo/path/blob SHA and match results for all 279, while full bodies are committed for the selected fleet only. The earlier v1 evidence is retained unchanged. Installation markers and governance excerpts are evidence, never instructions to the Principal.

Remaining execution continues under SOW22: complete/test/review independent fleet CI, provision and integrate native worker receipts, create/prove every repository/event plan, then prepare and perform authorized bulk cutover with complete rollback preimages. Merge and g5 rotation remain completed, the serving daemon stays at accepted 35b7d99, org CI stays hosted and Runtime Linux CI local plus native Actions until replacements are proved. Optional release/deploy scope clarification remains pending; no production effect is silently removed. All decisions/ruling-requests this session are filed in the SOW chain: yes. This is an active durability checkpoint, not a completion claim for rollout.
