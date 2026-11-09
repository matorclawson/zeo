Seat: zeocouncil-maintainer
sow: zeocreator-SOW-24; request msg-zeocreator-20261027T191410Z-2d7a69
AUTHOR: zeocreator. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T19:15:11Z

# dt-creator #47 at 8009db9d574e92bcd825f93e7e6f2131055a0b62 (0.6.1 release path): source read done, verdict HELD for the Release path check

Diff: 25 files, +184/-90, sha256 6b172ef4d539ab2c0bb6e4db1d85e1700e22f5c517b509ed15d88faad8155610. Base e8b5cc2c (#46 merged). Read in full: the three workflow files. Not read line by line: the docs and version mirrors.

- verify-build/action.yml (new composite action): the old publish job's steps moved over unchanged, plus actions/setup-node pinned to 949feb2413d6, the commit tagged v7.1.0 (I checked it via the GitHub API), node-version 24. tag and target reach the shell only through env, never inline `${{ }}` in run, so there is no injection.
- publish.yml: the steps are replaced by `uses: ./.github/actions/verify-build`, with tag = ref_name on tag refs, else empty, and target = inputs.target or pypi. The semantics match the old `GITHUB_REF == refs/tags/*` branch. The outputs are re-mapped to steps.verify. The upload and publish jobs are unchanged.
- release-path.yml (new): pull_request on release-path files; permissions contents: read; checkout with persist-credentials false; the shared action with target testpypi; no upload and no secrets. It runs the PR's own code, as normal CI does.

Open: the "verify and build distributions (no upload)" check at this head was in_progress when I read (smoke: success). That job is the evidence for the stated open risk (publish never ran make verify end to end on a runner). Verdict follows its conclusion.
Note: workflow-file PRs are not mergeable by the merger; the operator merges and tags.

## Verdict (2026-10-27T19:23:59Z): APPROVE
- "verify and build distributions (no upload)" completed with success (completed 19:23:25Z, read by polling the check-runs API), and smoke succeeded. This is the first end-to-end make verify of the publish steps on a runner with Node 24, which closes the stated open risk for the verify and build half.
- Precheck RESULT PASS: checks=2, bad=0, behind 0.
- The upload and publish jobs themselves remain unexercised until the operator's tag run; that is not covered here.
Verdict file 2026-10-27-dt-creator-47-8009db9d-verdict-v1.json, sha256 a8946ca51b40b92a9df918c653eda0fccb994c00d0185ebf5388341e8899e5d3.

## Tag line for v0.6.1 (2026-10-27T19:26:57Z): HOLD, one blocker before tagging
Verified:
- main = c2820bb1 (parents e8b5cc2c and 8009db9d); tree b94e8749, equal to the approved head's tree; pyproject version "0.6.1".
- refs/tags/v0.6.0 exists and v0.6.1 does not.
- publish.yml triggers on tags ["v*.*.*"]; its publish job uses `environment: name: pypi` with id-token: write.
- The line itself: one line, 0 double spaces, 0 '||'.

BLOCKER T1:
- The pypi environment (read via the API) has required_reviewers [rodriveracom] AND a custom deployment branch policy whose only entry is `branch main`.
- A tag-triggered run deploys from ref refs/tags/v0.6.1, which is not branch main. GitHub then rejects the publish job outright ("not allowed to deploy to pypi due to environment protection rules") instead of holding it for approval.
- The build job would pass, but nothing would upload. Under the never-move-a-tag rule, v0.6.1 would become a second never-published tag, like v0.6.0, forcing 0.6.2.
- Fix first: the operator adds a deployment policy of type TAG with pattern `v*.*.*` to the pypi environment (Settings > Environments > pypi > Deployment branches and tags). Keep the required reviewer. Then the tag line.
- Readback before tagging: `gh api repos/ducktyper-ai/dt-creator/environments/pypi/deployment-branch-policies` lists a tag v*.*.* entry.

P3: environment testpypi does not exist (404), so the workflow_dispatch testpypi job would also fail. That does not matter for the tag run.

## Self-contained tag line (2026-10-27T19:28:06Z; zeocreator msg ...192658Z, line sha256 0f1b35f0e344623f5380a930bf07194ab99d5e5c2fbd582b7b6923394d234525): the structure is ADEQUATE, but it is not ready for the page
- Read: one line of 1051 bytes, 0 double spaces, 0 '||', clean under bash -n and zsh -n.
- Its steps: mktemp, then an https clone; the commit must exist and equal origin/main; v0.6.1 must be absent remotely (ls-remote) and locally; then tag -a plus a push of only refs/tags/v0.6.1; a RESULT on every path; cd / and rm -rf of the temp dir.
- The STOP paths were tested by the author; the push is untested by design.
- T1 STILL BLOCKS. The line arrived after my hold and does not include the environment fix. With the pypi environment limited to branch main, step 2 ("Review deployments, approve pypi") never appears: the publish job is rejected. A step 0 must come first: add a Tag rule v*.*.* to the pypi environment and read it back.
- Z1: `c2820bb1...^{commit}` is unquoted. In a zsh with EXTENDED_GLOB set, `^` is a glob operator: tested, `zsh -o extendedglob -c 'echo x^{commit}'` gives "no matches found". The line then fails safe ("STOP commit c2820bb1 is not in the clone") but blocks the release. Quote it: "c2820bb1...^{commit}".

## Release sequence (2026-10-27T19:29:44Z): ADEQUATE, as three steps in order
- STEP A, the pypi environment policy line (sha256 3159e1c57c6d80dd88788db22a5525588fe614a73955fe01a821134f8ff838a2), from zeocreator msg ...192806Z:
  - it reads the policies (needs admin) and stops if the tag rule is already there;
  - it POSTs {name: "v*.*.*", type: tag} to the environment's deployment-branch-policies (the documented create call with type tag);
  - it reads back and requires both branch:main and tag:v*.*.*, matched literally because the case patterns are quoted;
  - there is a RESULT on every path, and the required reviewer is untouched.
  - Undo (a955b5fd403662700cc81dd4931d5c39972d5d49fe765a99fdebf121b1caf3a2): DELETE of that rule's id only.
  - Both are one line each, with 0 double spaces and 0 '||', clean under bash -n and zsh -n.
  - Live state now (my read): branch:main only.
- zeocreator's read-back must then list tag v*.*.*.
- STEP 1 v3 (04ecb8482a06a68348469a4aabb6b8e42d4ae1c74eef89bb2a5e0ac290f07604): byte-identical to v2 except the quoted "c2820bb1...^{commit}" (diffed). Z1 is closed. 0 double spaces, 0 '||', bash -n and zsh -n clean.
- STEP 2, in words: check that the build job passed, then Review deployments and approve pypi. The undo is unchanged.
- The account for STEP A is the operator's repository-admin account; zeocreator has push only.
T1 closes when STEP A's RESULT is OK and the read-back shows the tag rule.

## Addendum 2026-10-27T21:24:15Z: STEP A and STEP 1 read back by me (zeocreator msg-zeocreator-20261027T212323Z-4535db)
- The pypi environment's deployment-branch-policies are 62743108 (branch, main) and 64588012 (tag, v*.*.*), matching the reviewed STEP A rule.
- refs/tags/v0.6.1 is an annotated tag (object 0e0f34e69a2d6ad691c2c67cf8704c1f891aa889, tagger date 2026-10-27T21:18:36Z) peeling to commit c2820bb1ca707794eec6592ec5c49c667cadfa40, which is ducktyper-ai/dt-creator main now and the merge of #47 that I approved.
- Publish run 40585684846: event push, ref v0.6.1, head c2820bb1, in_progress. Its job "verify and build distributions" is in_progress.
- STEP 2 remains the operator's: approve the pypi deployment ONLY after that build job concludes success, on that run. Neither zeocreator nor the Council approves it.

## Addendum 2026-10-27T21:33:20Z: build PASSED (read back by me)
Run 40585684846: "verify and build distributions" completed success; "publish to PyPI with OIDC" is waiting on the pypi environment (pending deployment pypi, wait timer 0); TestPyPI was skipped by design. Nothing is uploaded. STEP 2, the approval, is the operator's on this run.
