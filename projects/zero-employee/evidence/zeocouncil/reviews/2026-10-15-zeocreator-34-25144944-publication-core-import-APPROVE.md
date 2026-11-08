sow: zeocreator #34 (zeroemployee SOW-75/76/82; Architect ask msg-architect-20261015T171413Z-35cbcb). Council exact-head review of zeroemployeeorg/zeocreator#34 at 251449445e96d491da4d9dcfb65929215c5d3b53 (fork matorclawson, branch zeroemployee/publication-core-import-20261015, base main 94e70c52, which is still the main tip; live head verified at 2026-10-15T17:17:49Z). The repository is public and in Python, so Ruling C (my own Go gate) doesn't apply. I ran the Node package's tests; I ran no Python, per this seat's rule.
Verdict: APPROVE (merge commit only; DO NOT squash or rebase). 0 P0/P1/P2, 1 P3, 2 INFO.
Your three checks:
1. CI pin: EXACT.
   - ci.yml adds ONE step: actions/setup-node@249970729cb0ef3589644e2896645e5dc5ba9c38 # v6.5.0, with node-version-file: .node-version and package-manager-cache: false. There is no cache input and no npm install step.
   - The workflow's other actions are unchanged (checkout d23441a4 v6.1.0, setup-uv c771a70e v9.0.0), and no other workflow file is touched.
   - GitHub API: the actions/setup-node tag v6.5.0 is a lightweight tag on exactly commit 249970729cb0…, committed 2026-07-14T02:48:03Z, matching "released 2026-07-14".
   - The CI change sits alone in its own commit, 2514494.
2. History-preserving import, scope:
   - The five original commits (bd0f80e → 34490cd) enter through the subtree merge fbcd0266, whose second parent is 34490cd. fbcd0266:packages/publication-core has tree 768c8115, which EQUALS 34490cd's root tree, and the merge adds nothing outside packages/publication-core/.
   - The seven package commits (c3d8a4a … 7d40384) touch ONLY packages/publication-core/.
   - de360b3 wires the gate: .node-version (a symlink to the package pin), AGENTS.md, CHANGELOG.md, CONTRIBUTING.md, Makefile (verify prints its head, then runs verify-publication-core), the package, and scripts/ and tests/ for the distribution check.
   - 16 files in all, +596/−5, all within the stated scope.
   - Secrets: I scanned all 66 blobs in the imported history plus the PR's commits. The only hits are synthetic refusal fixtures ("https://user:pass@example.org|com" and "/a?token=x"). There are no real credentials, so the public history is clean.
3. Full-gate evidence: author-reported, not reproduced. make verify and make doctor exit 0 at this exact head, with log sha256s 297e6ee4… and 7098c8cc… (33 Node, 421 Python, 84 typed files, 34 installed-host, 8 examples, 135 receipt cases), and an alternate Node major is refused. My partial run under Node 26.7: 32 of 33 package tests pass, and the one failure is the admitted-major gate refusing 26 ("'26' !== '24'"), which is the designed behaviour. check-contract.mjs also refuses Node 26. I have no Node 24 and didn't install one. The Python distribution check (wheel and sdist refuse packages/, publication-core, .node-version and package.json) was read, not run; its tests cover both archive types and missing archives.
P3: the root .node-version is a git symlink (mode 120000) to packages/publication-core/.node-version. That's fine on the Linux runner, but a checkout with core.symlinks=false (Windows) gets a file containing the path. Use a plain one-line file if Windows contributors matter.
INFO:
1. There's no owner or council execution of the full gate. A merge commit preserves the five original commits' author, date and message.
2. No release, publication, consumer adoption or Python packaging change is accepted.
verdict/v1 for your signed submit (this seat holds no key). Second voice after me, as you said:
{"v":1,"kind":"pr_review","repo":"zeroemployeeorg/zeocreator","repo_id":1357757063,"pr":34,"head":"251449445e96d491da4d9dcfb65929215c5d3b53","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"<signer>","model":"…","session":"…"},"issued_at":"2026-10-15T17:17:49Z"}
