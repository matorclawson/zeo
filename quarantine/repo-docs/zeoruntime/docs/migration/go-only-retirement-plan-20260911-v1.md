**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Proposed Python retirement path plan

Source: `85d6bc0cc3c00522695253aa297f20bfaab99926`. This is a read-only
disposition proposal, following [the source inventory](go-only-source-inventory-20260911.md).
It authorizes no active-tree deletion and certifies no archive transfer or test
result. The delegated worker changed only this new document. No candidate binary,
build, test, packaging job or service command ran on HOST.

## Exact scope and prerequisite

The manifest below contains **262 exact tracked paths**: 75 legacy package files,
120 Python test files, 28 scripts, 17 app-support files, 14 operational files,
five documentation files and three root metadata files. It includes all 190
tracked Python files, the three disguised programs and the package's duplicated
data/templates. It intentionally excludes unrelated older shell scripts and
Swift app implementations.

Before deleting any path from active integration, parent must possess an
independently verified archive repository containing the original Git history or
an immutable imported source ref, original path/blob/mode mapping, license and
provenance, and readback of GitHub's archived state. Every manifest row must
resolve to identical bytes in that repository. A local tar file, proposed remote
name, accepted creation request or prose assertion is insufficient proof.
Preserve the original baseline `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`
and this source commit; earlier embedded implementations require history custody,
not merely a snapshot containing the new Go files.

The two operational documents in the manifest are conditional removals:
publish their current Go-only successor before archiving them. Other code
removals likewise depend on replacement qualification already assigned through
the inventory. This proposal does not overrule an open acceptance gap.

## Replacement and caller disposition

| Retiring family | Retained successor and necessary caller treatment |
| --- | --- |
| `src/zero_employee/**` | Existing `cmd/zeo` routing and `internal/{authoring,corpus,corpusmutation,orientation,tooling,sessiontools,relay,...}`. Package templates are replaced by `internal/authoring/templates` and session hook templates; rates live in `internal/tooling/data/model_rates.toml`. Verify embedded resources and external grandfather-manifest behavior in isolated tests before removing the package bundle. |
| Python tests and oracle generators | Go test families in the source inventory; retain independent oracle bytes and provenance unchanged. Do not regenerate reference output with the new implementation. |
| Repository-check scripts | Existing `zeo check` commands, Makefile, Go hooks and workflows. At the pinned source, `.githooks`, Makefile and current workflows already use Go; their references to the no-Python gate are intentional. |
| App window harnesses and embedded console v1 | `cmd/zeo-app-support`, `internal/appsupport`, `test-operator-console-v2.sh`, current Make targets. Remove only the listed Python/embedded predecessor paths. Swift Accessibility probes and product sources remain. |
| Old packaging and playground tests through v6 | `package-release-v2.sh`, `app/Support/InstallerLayout.swift` and `test-playground-v7.sh`. The old tests assert the old packaging source path, so archive that caller chain together. Receiving-machine signing, DMG layout and screenshot qualification remain separate. |
| Bootstrap scripts | Retain `scripts/bootstrap-isolated-ci-v4.sh` and `scripts/bootstrap-native-worker-v3.sh`, which invoke the reviewed Go bootstrap helper. Update operational instructions to these exact supported versions and qualified binary inputs. |
| Executable pin/provision chains | Retain `ops/bridge-watch-supervisor/pin-zeo-executables-v5.sh`: it uses `zeo-bootstrap install-binary`, superseding source-checkout/venv provisioning. Preserve explicit input SHA and no-overwrite requirements. |
| Old install v2 and five old plists | Retain `bridgewatch-install-v3.sh` and Go `bridge-install`. All five old plists still assume an interpreter bindir, even v3 whose Python spelling only appears in an uppercase placeholder. A Go-only reviewed plist must be supplied/generated through the current installation contract before deployment; deletion alone is not qualification. |
| Signing v4 | Retain `scripts/sign-zeo-binary-v5.sh` and Go signing helper. v1–v3 contain no discovered interpreter execution and are outside this bounded removal set; do not delete them merely because their revision is older. |
| `docs/operator-runtime-operations-v1.md`, v2 | Publish a new v3 with current same-binary PATH, Go bootstrap versions and current signed `zeo-cutover ci` authorization/commands. The v2 fenced interpreter commands must leave the active tree with the original operational document preserved in the archive. Parent's CI-authorization owner must supply final argument names; do not copy an outdated example or invent authority flags. |

The following retained files need explicit editorial disposition, not source
deletion or a broad Python-word replacement:

- `docs/tutorial.md:147,213`: the generic external-project health-check example
  uses pytest. It is corpus data, not runtime execution, but makes the active
  tutorial confusing. Replace the example with Go test evidence and matching
  completion criteria in a documented tutorial revision.
- `.gitignore:6–16`: retire the Python-specific ignore section while preserving
  `build/` and `dist/` if shared packaging still uses them. These ignore rules
  are metadata, not code; removing them does not clean already installed local
  environments or authorize deletion of untracked directories.
- `docs/operator-console-window-proof-20260908.md`,
  `docs/operator-console-window-proof-20260908-v2.md` and
  `docs/operator-console-screenshot-proof-20260908.md`: preserve their dated
  historical measurements and reported limitations. Publish a new current
  Go-harness proof/runbook and route current entry documentation to it. Do not
  rewrite the old report to claim the Go harness produced earlier screenshots.
  The inline old command in v2 is a historical reproduction reference, not an
  embedded program; link it to verified archive custody where needed.
- `docs/fleet-ci-enrollment-policy-pr-brief.md` names the old native bootstrap
  as historical scope; preserve that claim, and point the current operational
  runbook to v3 instead.
- Existing inventory, reviews, qualification notes, release fragments and
  `CHANGELOG.md` deliberately name original source paths or historical
  commands/check publishers. Preserve their truth and add archive navigation in
  a new retirement record. Do not edit source provenance to make a grep empty.

## Data and neutral strings retained exactly

Keep `testdata/python-corpus-sanitized/**`, including `python-semantics.json`,
`pydantic-datetime-oracle.json`, `capture-manifest.json` and corpus documents;
the names describe their provenance. Keep `internal/corpus/testdata/**`,
`internal/tooling/testdata/differential-v1/**`, and the two
`tests/fixtures/sandcastle/{probe,result}.json` files. No dependency on the
retired interpreter is created by these data files.

Keep historic wire keys such as `python_baseline_commit` in
`internal/migrate` and corresponding contracts/fixtures; changing these names
would break migration compatibility. Keep Go tests' synthetic source strings and
no-Python scanner patterns in `internal/repositorycheck/python*.go`.
`internal/orientation/cold_start.go` detects other repositories' technology
stacks; recognizing Python there is required read-only survey behavior.

A string that a Go test writes only as scanner input is distinct from a string
that it launches as a subprocess. The latter still needs migration; a
`_test.go` suffix is not an execution exemption. The reviewed source grep
found remaining neutral examples/provenance, not a need to remove all such
strings. This is source inspection, not the authoritative content-gate result.

## Validation after archival or in a separately authorized simulation

Use exact manifest paths and reject any changed blob/mode before mutation;
never expand a wildcard against a later, concurrently edited working tree.
Archive verification and qualified replacements precede active deletion.
A disposable simulation, if separately authorized by parent, must branch from
the pinned source into a new worktree, apply only this proposed cleanup, and
leave integration/main unchanged. Its receipt must say simulation and cannot
satisfy the archival gate.

In the approved isolated venue, run the full Go gate and `zeo check no-python`
against the exact proposed commit, and inspect both tracked files and each
shipped binary/app/archive closure. The scanner fails closed on uninspectable
archive formats, broken/external links and expansion bounds; use qualified
native extraction for DMG/pkg inspection, not a skip. No tracked symlink or
gitlink was observed at this source. Prove the resolved installed CLI, MCP,
hooks, worker bootstrap and release callers need no interpreter. Gate success
must not be inferred solely from this suffix/consumer inventory.

## Exact proposed removal manifest

Each row is `mode blob-OID path` from the pinned Git tree. This is the complete
proposed deletion set, including the conditional operational-document pair.
There are no implied wildcard deletions.

```text
100644 e4fba2183587225f216eeada4c78dfab6b2e65f5 .python-version
100644 1c2297fd7778498225f104c88f79be57a42959fb app/ZEOPlayground/Assets/ZEOInstallerDMG.py
100755 045228c7d676497e880c0ae5a115a785df0b704c app/ZEOPlayground/package-release.sh
100755 2501b986dc5b5398a3b5eada8d49b205af8b1eaf app/ZEOPlayground/test-operator-console-v1.sh
100644 80eda67705a2c78cdc186d289e29fab78f4e199a app/ZEOPlayground/test-operator-window-v11.py
100644 de003c4c87f2e6b8f864c0e64e0b583226e345d3 app/ZEOPlayground/test-operator-window-v12.py
100644 b1e137754c2fec469f95227889ab119759c07346 app/ZEOPlayground/test-operator-window-v4.py
100644 a56125e9e92a8e0167b3d85a13ac64e3a147ca3b app/ZEOPlayground/test-operator-window-v5.py
100644 a75ae37173649af5bdffa1f69e731e4ec1177a3e app/ZEOPlayground/test-operator-window-v6.py
100644 cb44658d45bf86475d257511d89503aa85f2fd29 app/ZEOPlayground/test-operator-window-v7.py
100644 fc5865b5e26e2a2b851148d63b94efbc3b1830f2 app/ZEOPlayground/test-operator-window-v8.py
100644 3c37e347749e2e56b090743bcf53ed903372b727 app/ZEOPlayground/test-operator-window-v9.py
100755 e9d3363e2c0be66c98c4bd4be7fd12b0e5d3f0e3 app/ZEOPlayground/test-playground-v2.sh
100755 81468f2ff649a09a5f58c842ccf62224c61fcf89 app/ZEOPlayground/test-playground-v3.sh
100755 c01b718b833eac946de932b2baf07231f5c5505c app/ZEOPlayground/test-playground-v4.sh
100755 73069aa7ce574ae6e8b21541116b85c62b14bbfa app/ZEOPlayground/test-playground-v5.sh
100755 36c5e6012e101d3821320026b184116770d8aa7e app/ZEOPlayground/test-playground-v6.sh
100755 caed73b78b4d445b51eacd4ac804f2b073caa03a app/ZEOPlayground/test-playground.sh
100755 5df988eb81b150743e1bc98746fba3069cb1c0fd docs/console-window-experiments/test-operator-window-v1.py.txt
100755 7eb62c4e0f73f22329cceaf6712a7a6d7f0de16a docs/console-window-experiments/test-operator-window-v2.py.txt
100644 14f42d8a0cd8452ee8e21edab326361704c03c0f docs/console-window-experiments/test-operator-window-v3.py.txt
100644 ddbc8093ead676efa85f5bbb94cdac45a1499ff5 docs/operator-runtime-operations-v1.md
100644 1494f9b88f1972c9849b0cc5d5a47c78a7dabf9e docs/operator-runtime-operations-v2.md
100755 541c3347100c7ab95508b93545a63feea3c671ad ops/bridge-watch-supervisor/bridgewatch-install-v2.sh
100755 88a46558cc5d0a8a43b98c644df20a151c485e33 ops/bridge-watch-supervisor/link-pinned-python-bindir-v1.sh
100644 af3fb054885ec90d472c4542042f6d1601a53528 ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v1.plist
100644 d0ae92b64a34a834780be219ff70ff5b766b5fcb ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v2.plist
100644 35b4bc4c4de097e093327a5b737b7dbd090aaf51 ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v3.plist
100644 1501ff9c8186559669745d5d56a4696ec23d286e ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v4.plist
100644 3595dd1d23a880899b24a6cfd4ab5d09760523c1 ops/bridge-watch-supervisor/org.zeroemployee.zeo.bridgewatch-v5.plist
100755 ec55bc20f5b099a09bbe3eb40fe3210981dcc182 ops/bridge-watch-supervisor/pin-zeo-executables-v1.sh
100755 d919da94779cc2f2a61448408a8abd732cff5104 ops/bridge-watch-supervisor/pin-zeo-executables-v2.sh
100755 9f87a9dbe9d58fb5c881a470d423d6d8fe4a79e9 ops/bridge-watch-supervisor/pin-zeo-executables-v3.sh
100755 0e2a9fd880172c4f1d24e8574942c628f8f37d48 ops/bridge-watch-supervisor/pin-zeo-executables-v4.sh
100755 415da24eb5625e086b42878eb2d6bb9084b3207a ops/bridge-watch-supervisor/provision-dedicated-source-v1.sh
100755 14a8ade2f7a6df45ac3ef6b445b0a0bb4ba4faaf ops/bridge-watch-supervisor/provision-dedicated-source-v2.sh
100755 325bec5d5e5e4f01a90a1dab68b6c88385b10077 ops/bridge-watch-supervisor/provision-dedicated-source-v3.sh
100644 8f7a547d098ef2bfb04b1a3f6aaaa71228720415 pyproject.toml
100644 c1ae1a45e89b3b84263990a14841a7eccf3ae492 scripts/bootstrap-isolated-ci-v1.sh
100644 5d08d39a98cab7b009c747ad29f4c42cbec132a5 scripts/bootstrap-isolated-ci-v2.sh
100644 e292a50dc89d0ac0878d5e218e4c8c1e772beef8 scripts/bootstrap-isolated-ci-v3.sh
100755 80c9860d77949ccfff9f6530b267ca2ff670d825 scripts/bootstrap-native-worker-v1.sh
100755 fea2525c6a731c1451d0ce8ebedaa522c9dff0a0 scripts/bootstrap-native-worker-v2.sh
100644 970e9db0f8dbb49def5e314676599cebbe64eeaa scripts/changed_governance.py
100644 add9b7d004d94bb672cb7650def51b6d595b43af scripts/check_app_v0_transaction.py
100644 35b7dfcd89a17bba647a8e00708e96be7efd8397 scripts/check_project_registry.py
100644 713db9615cda6e3454b735f67e24fb56090ea5dd scripts/check_python_distribution.py
100644 2494da2391d53a9fe07b16a971d077843b19667e scripts/check_release_fragment.py
100644 33b0ff41c47d04f13a388d47f0275b40aab196df scripts/check_test_host_safety.py
100644 0262f2e270eacff847c992f204abe99c0c599635 scripts/ci-cutover-v1.py
100644 770a69e2025276ceea24677965c5b601c0385555 scripts/generate_unit2a_datetime_oracle.py
100644 b2d78fa899d6feeabee61e19ec227a31141236b7 scripts/generate_unit2a_golden.py
100644 fc4151f238d8d73e2c00e889707a9131520b8b9c scripts/phased-daemon-transition-v12-harness-test-v2.py
100644 784c81293d67f02a311889a152c4d1a3210fb32c scripts/phased-daemon-transition-v12-harness-test-v3.py
100644 9240235925bbbebac25f618ad848e1c1745cb8ed scripts/phased-daemon-transition-v12-harness-test-v4.py
100644 f01188367ae7c569a83e138e9fa27ae8360edee7 scripts/phased-daemon-transition-v12-harness-test.py
100644 67b4de577ec5b06b4023020e9ccc2276cbdafdfb scripts/phased-daemon-transition-v12.py
100644 353e3cc1aa1c29256860a3fc2c9e994cca9347d2 scripts/phased-daemon-transition-v6-harness-test.py
100644 60b7a4549d658a239fb5c0cf3b2836bd13f634fc scripts/phased-daemon-transition-v6.py
100644 5a646a6ad37aa180c78ed779410ab20579f2a4eb scripts/phased-daemon-transition-v7-harness-test.py
100644 021565c983d0606381bf5c142afe24966caad14e scripts/phased-daemon-transition-v7.py
100644 e31928425265c62edb8dfa284adf7e31862ae00f scripts/phased-daemon-transition-v8-harness-test.py
100644 af04cb17593c8d91bcc0ff5edf57be5f93dd46df scripts/phased-daemon-transition-v8.py
100644 10f5c24b30c74c08b6ec82388414e8265a722926 scripts/phased-daemon-transition-v9-harness-test.py
100644 c956f134b39b666ae922df8a07fefcefbfec5309 scripts/phased-daemon-transition-v9.py
100755 23e380f62df9b2818cd00a5aad6e93e72367c793 scripts/sign-zeo-binary-v4.sh
100644 e88caaf4c7cda564a7dead17eba23642fd5a5bb2 src/zero_employee/__init__.py
100644 d6d44cc5454a6686cec8093d22b94a94ff370616 src/zero_employee/adapters/__init__.py
100644 602b3b0533fccb9e19dca939db566a214f24d414 src/zero_employee/adapters/sandcastle.py
100644 2439fc252e304a443e07d7ec1ecdd58db11c51e7 src/zero_employee/cli.py
100644 5609f86c58a6d903d045303a79ce829beaaa528d src/zero_employee/cold_start.py
100644 4ffa80b4731179a12e3fa6a7cc22e857df32554e src/zero_employee/core.py
100644 68a5353913473a7450a92bb61d4c21939ab03402 src/zero_employee/cost.py
100644 808bbf1b0f0465c2e953e8cd6ae406c4d9997801 src/zero_employee/data/model_rates.toml
100644 f9d410f85a19077e5c6f53b974a22a066be39652 src/zero_employee/dispatch.py
100644 1c2de48850b0488d5efd7d2151686d49a7703e21 src/zero_employee/envelope.py
100644 254598129a0b559b844de32c666c9dd653821916 src/zero_employee/execution.py
100644 8ca463ac0d767804c6408f63b96344c442106cde src/zero_employee/git_session.py
100644 598df1e02c666dedde266532b31094ea0bdb1685 src/zero_employee/grandfather_manifest.toml
100644 a81d87a440338fbf05ca626e468f301e54e23a9b src/zero_employee/hooks.py
100644 502eaddc4384bb4c78d158696340638ff6d7bac1 src/zero_employee/hooks_templates/cc-pretooluse-git.sh
100644 c08c34955fe2f98c62b4dd0f50ab6c3530a7ce31 src/zero_employee/hooks_templates/cc-session-start.sh
100644 8bc2144962f0a194ae7a5fe8b6b5c53ec3fdc9cf src/zero_employee/hooks_templates/cc-stop.sh
100644 4c01f8c8ef0925ff501edbe0922ecc1382c7bb2b src/zero_employee/hooks_templates/commit-msg
100644 d36edffbbe6a30d6c0caf00d64b6d3d2ee4e75aa src/zero_employee/hooks_templates/install.sh
100644 7b927383480f703515632868410a5e2bad21e2b3 src/zero_employee/hooks_templates/pre-commit
100644 3ed1e79ef02f26dc443b48f8a8679f3a97cd1154 src/zero_employee/intake_authoring.py
100644 20969f758447ce99bfef83b7194d0f320b1ef5aa src/zero_employee/mcp_server.py
100644 df1558b0ef6b6e700e38fd5d8bed38621f51870c src/zero_employee/migrate.py
100644 ffebe07485f27cec240100a5b9a93aab899453c3 src/zero_employee/ollama_client.py
100644 1574c860e3d3244b4ea7a63cff50efe22e3f51b0 src/zero_employee/orient.py
100644 ee6ed51be8685ec86b2b71afc5ae047ed83af412 src/zero_employee/provisioning.py
100644 e69de29bb2d1d6434b8b29ae775ad8c2e48c5391 src/zero_employee/py.typed
100644 2c2df21218710d5d84db1efc90c0c511fbdec74e src/zero_employee/relay.py
100644 08d287fc6e5ee7036774e019b4fe99288a709374 src/zero_employee/relay_read_view.py
100644 45de65a9bb23eff62e02b6a5837798c60a62c6e9 src/zero_employee/runtimes/__init__.py
100644 0948e5337a1eacad797c10ea0c884c53d8cd5363 src/zero_employee/runtimes/codex.py
100644 97cc0e5b85d587a4c0aad7074e585b9b45801cd7 src/zero_employee/scaffold.py
100644 770b17e944951e12eecdf2793420d6fe07e47410 src/zero_employee/scaffold_templates/000-governance.mdc
100644 d26a766559e2ad76412b7c072d3e6cac3e82d636 src/zero_employee/scaffold_templates/AGENTS.md
100644 9b1e90f33589ef5dce01f68b705db59e37f5e66d src/zero_employee/scaffold_templates/CLAUDE.md
100644 08a114ddc1eede1343fd1bbbd37dc350c70ec5e1 src/zero_employee/scaffold_templates/GEMINI.md
100644 270b847414a1e5a1855dd3bb44db27dde12024c2 src/zero_employee/scaffold_templates/agents/zeo-architect.md
100644 c47ea4e7aa6ea699e6ad1a75aea884f04ef0a780 src/zero_employee/scaffold_templates/agents/zeo-claimant.md
100644 4f94e3a8aba036161fa9993da0b43c4404d9a27d src/zero_employee/scaffold_templates/agents/zeo-master.md
100644 0411dd91ef4fb12a453013d5ea13df619dbee500 src/zero_employee/scaffold_templates/agents/zeo-sparring.md
100644 711a93946b2b6dab0daaecf761948326f10b1422 src/zero_employee/scaffold_templates/agents/zeo-stream.md
100644 9e2a7162d3dcb880b9a8299afab652bd1e1c9f82 src/zero_employee/scaffold_templates/agents/zeo-verifier.md
100755 76eaee2247a715d7c9f7d3afa947484c043b7a87 src/zero_employee/scaffold_templates/claude-hooks/check-trunk-guard.sh
100644 7e194ca8699173547070a69495f505c3b85cc4d0 src/zero_employee/scaffold_templates/claude-md/CLAUDE.md
100644 cc41914d7aad5141b7f1d98e77c64e6c17854bce src/zero_employee/scaffold_templates/claude-settings.json
100644 ab0b933a80c6aba6cc9c9ee7599177b92bffd52e src/zero_employee/scaffold_templates/codex-agents/zeo-master.toml
100644 e223b7ad0019a39fba239dca58d139ee6075cf32 src/zero_employee/scaffold_templates/codex-agents/zeo-sparring.toml
100644 4eebbda11c8a3a346d974f2cf66219e0117ab0b9 src/zero_employee/scaffold_templates/codex-agents/zeo-stream.toml
100644 c6edbfb215a4666b88a62ddbf6e0af8c9fcb27f3 src/zero_employee/scaffold_templates/codex-config.toml
100644 3a15c481dba91ff6d2b887138b983ad947991642 src/zero_employee/scaffold_templates/governance/GOVERNANCE.md
100644 c264a4b15fbb23845605bd1142345c2472992518 src/zero_employee/scaffold_templates/project-CLAUDE.md
100644 bf6eeda0034ec4d6a2fd5d054c1deb581d58292a src/zero_employee/scaffold_templates/skills/zeo-cold-start/SKILL.md
100644 19adabc77bdf154477f8d021862f0f050bb6f798 src/zero_employee/scaffold_templates/skills/zeo-intake-promote/SKILL.md
100644 6c927c13296c67cf48e0488a1665007f59d7e593 src/zero_employee/scaffold_templates/skills/zeo-merge-ritual/SKILL.md
100644 f239c21efc5c566347dde86a81155eedad8f30d2 src/zero_employee/scaffold_templates/skills/zeo-orient/SKILL.md
100644 cc335919cdaddfcfc31f8f635fe8daca6d10ebf5 src/zero_employee/scaffold_templates/skills/zeo-relay/SKILL.md
100644 0fc04ed410483f88d56e5fe21ccd5b08bdbe0b84 src/zero_employee/scaffold_templates/skills/zeo-ruling-authoring/SKILL.md
100644 c8ac855aba4cc35c6ed509b7af32754ae0dcbad5 src/zero_employee/scaffold_templates/skills/zeo-sparring-review/SKILL.md
100644 4e3ba0db1081d9c4e5aecc4125b7f8d95ad642a6 src/zero_employee/scaffold_templates/skills/zeo-stream-work/SKILL.md
100644 be739dfe1886a24fa8ab7f1fa10b3c84e11b711d src/zero_employee/schemas/__init__.py
100644 e77051bcb3f2d89aafa9de18b49039c1f891e598 src/zero_employee/schemas/charter.py
100644 d8c180d6e09ba68670aceb131f002f9322b82924 src/zero_employee/schemas/common.py
100644 2d656be78383924a77189671efd9a956186195a1 src/zero_employee/schemas/design.py
100644 cbf174c5b2dbf34f76da552a2aa53fd68c0a9bb1 src/zero_employee/schemas/execution_receipt.py
100644 cc3a69d68639a8e3265acf102c9670f89af16eef src/zero_employee/schemas/executor.py
100644 9ace651561f8e924b3f546547275f1bab6c7553b src/zero_employee/schemas/intake.py
100644 f221015e9aba2293cf052a2d62042c41da26a5bd src/zero_employee/schemas/learnings.py
100644 4b21faacf194a145335bd4e123822b46f9351a7b src/zero_employee/schemas/relay.py
100644 f47b7ccf0a2286a85f244577b177c0ae7ff1bcfb src/zero_employee/schemas/ruling.py
100644 426524aedf9d3d527bc6a36c835957953c6cb0b3 src/zero_employee/schemas/sow.py
100644 03186798e3afa2fa34e3aa332ad4e0e375d8f8eb src/zero_employee/seat_poll.py
100644 1f2395a9bd4f78f5c389bd6d69d5112d6dfb8f08 src/zero_employee/seats.py
100644 0cebf4ce4e261a468e559fc23af416c2de401a2b src/zero_employee/session.py
100644 7538f930306e8460347597de5343fca776ea8b7a src/zero_employee/sow_authoring.py
100644 dd19025ff3669a08150dd2957d57b2444ad184d1 src/zero_employee/workspace.py
100644 c3f1d62cd7653c96b0d237d230183eefd395c963 tests/conftest.py
100644 8e6338fc369fb56b7a6cf745a8bc6fc53237ac9d tests/test_adapter_isolation.py
100644 c9252c82b0b8151a3785cb43e830de574ee04623 tests/test_app_v0_transaction_check.py
100644 6604a0809dfd32f850fc3e2461fdb7c49a6b8b56 tests/test_backfill_apply.py
100644 9d8d5aff75ff0a8beae9bef4390216d55fd2e02d tests/test_bind_native_session.py
100644 1c20fa6a321c56b1462596c782d03edf658f6f9b tests/test_binding_rulings_inbox.py
100644 2337e9cae38efdc7ccb030b01763b635bd667784 tests/test_board.py
100644 67d6b537f273f72a5fe2738983e877b20123c086 tests/test_branch_gates.py
100644 de6d8ec3546d01a549506dbd65a8f15915490e08 tests/test_changed_governance.py
100644 859316f85511af2c93f27186cc17f8f061d7c250 tests/test_charter_and_working_fields.py
100644 884493c3c9d909263ace50a54e58cf022ae73261 tests/test_check_test_host_safety.py
100644 60682aa1ea134c07ee408f0161552209f5bca028 tests/test_ci_cutover.py
100644 e054dc918fb83788719ce086106cc55ff8d7e977 tests/test_citation_scan.py
100644 d6530ae6f9a51a2a2f377b86e49efd0bcdb8bc69 tests/test_claude_import.py
100644 c252ce35ce46b5b6d3fcd0f7e87a95c2fe1e5cc5 tests/test_cli_ordering.py
100644 2ed1d7e5cae88743393287d5dcfcf03ce204544e tests/test_cli_promote_resync.py
100644 cd2f9ee88059f5990d3a5c37583b4ce308e5b4bb tests/test_cli_scaffold.py
100644 8c25a1e65420644914c25199de116f1c38af0111 tests/test_cli_stream_index_and_receipts.py
100644 73c9dc8ff2088ebf83189cd91b56fdbe369ddc0f tests/test_codex_runtime.py
100644 2c72a3f9414043d71f4726fbe290dea5488ca09e tests/test_cold_start.py
100644 103a5691db5b3b2c83137804c11f2e40d189957c tests/test_collision_stream_scope.py
100644 6194b5d1e4f1d131c8287ea884c3faadb71c5538 tests/test_commit_check_batch.py
100644 26cb473f95e620e05d882f118ebe0982b2ea49ed tests/test_conftest_git_location_guard.py
100644 271e5fde3cb025f36ee0ba7bcaa19d6e0112ed4f tests/test_conftest_relay_root_guard.py
100644 915e999325464154f3c9c690305e476b70df313b tests/test_context_glossary.py
100644 566ea5ca63ad5a11a120f6d61b9ff3eaf7aeec6c tests/test_corpus_perproject.py
100644 d8ab9b827b4f88281c37dd5989acdbb262c2cc3c tests/test_cost.py
100644 a25202477f6073e7736ba207b91ab8ee25cea244 tests/test_decider_native_session_lifecycle_coupling.py
100644 2f555ade79e56a594b1e8f455aedd9e49c9b9280 tests/test_design_genre.py
100644 3817848269e1fe67f8069d2063e605953e13a971 tests/test_design_genre_does_not_poison_dark.py
100644 890ea24291c40dc5a7740cb24ed5024b30629b92 tests/test_digest_identity_isolation.py
100644 6cc63ec4ee3b01a33f3643ea0a4274f81e092ca3 tests/test_digest_item4.py
100644 fcd6bc990f5e702658fe77caca8df71f85caf244 tests/test_dispatch_safety.py
100644 4e5ce80688446fd5efda1b5b1866b0d214620743 tests/test_doctor_error_names_field.py
100644 c1c33f467585e32666bb9c7c5a67bfda9280234e tests/test_envelope_gate.py
100644 2bb4601b61498143a105844bd7ab19a28663d113 tests/test_execution_receipts.py
100644 09765532d53e6b8403b05004d195473f06630b65 tests/test_executor_capabilities.py
100644 b6cc58d98cca85339f3a19abf93fb48b04bdd207 tests/test_ghosts.py
100644 6405845b56f9f2b6fe171d03589adfeb4d46b44f tests/test_git_session.py
100644 faa5d594c3d83ccb04ddf55f54697e6543e85f2a tests/test_governance.py
100644 93d270a3d3672b8c57e66c881a848922bb7d1ced tests/test_hooks_install.py
100644 97f40f9c1c9c6fdbecb47f035b218a9d800392da tests/test_identity.py
100644 967779f27b6a12ca33781a75f475b37bdecc7f3e tests/test_intake_authoring.py
100644 7f36d6a0ef7d456933397e86e409a03f62fe68c2 tests/test_keystone.py
100644 1509c848ec802b5b557f23f6d0d1f6dc0df93f60 tests/test_locate.py
100644 f5262bba225c66f39b541bba949c529b16acabf4 tests/test_locate_declared.py
100644 36b6d68e0e23dbe686e306ee867daafb6ee5ba75 tests/test_managed_relay.py
100644 46c518050df99e23b59e0e05f86959ed698e8b8c tests/test_mcp_server.py
100644 c7290c7f094925f9d9bf0fb8956b04d3d6e81c96 tests/test_migrate.py
100644 6a6df295af00f5ebad5695084b6292424b1b71af tests/test_migrate_multipath.py
100644 35ff2cefe1c6bdab130f90e3227011554f1c147d tests/test_n_collision_reassign.py
100644 a7936e71c35fb4e7975221e2e3905754a49b92fd tests/test_ncollision_arming.py
100644 a75266b57ec4e216946619cab88d7be0af61c700 tests/test_needs_rename.py
100644 772d73df9b6ea3037b877b0809d6d0bed50195cb tests/test_no_corpus_dod.py
100644 e6e2af3e666b97266ae46a9a919ad0e3fc0c8b6b tests/test_npattern_arming.py
100644 e4f122370bd060f81bcd75c4bf9100a3be058f94 tests/test_nutzwertanalyse.py
100644 43977f726f0153b5957e3416bd512c063f4c5f7d tests/test_open_questions_byte_identical.py
100644 1daa6e16b0e5ae5faef2f0f3761d43e30886fef8 tests/test_open_questions_inbox.py
100644 9e4b1ff9343e8faa508a8c2c5f2886e37b6736ed tests/test_open_questions_schema.py
100644 aea388fb4bc1bb655c9137afdf8b689960de10eb tests/test_open_questions_sow25_chain_fixture.py
100644 101d6285e4b33d15e712d90cfa2d3b7bfd8b0896 tests/test_orient.py
100644 b83f1bf096987a3844fb4aca7fde3b8aba93a67c tests/test_packaging.py
100644 c604e33200d9f33f98a3cb5cdacdd7802a338883 tests/test_plan_inputs.py
100644 f521e9851e472f9162635de659a86d0985884327 tests/test_predecessor_target.py
100644 2b9eaf54c000bca9018c68e19c84b311d974cb77 tests/test_priority_cli.py
100644 bad7f60d37cdc2c9dfb5a938539819a1ac6ed558 tests/test_project.py
100644 f600db6418e32b494ede01ef8efae0634d3dc134 tests/test_project_b1.py
100644 a9b7c476e9d881c029e2d44adb1fdd37f9403660 tests/test_project_backfill.py
100644 ad772a291d195f5d0dccfdf9e2abbdb31d0f8589 tests/test_project_registry.py
100644 80cf41d8474705a8ad813452fc55015bff2ddb19 tests/test_project_repair.py
100644 2c666f2ebbdc9c19e9b18b15fd48bed67b0bbad4 tests/test_projects_container.py
100644 f878f2224d37f4ff4e423857644d5594c1ce99ba tests/test_promote_apply.py
100644 d0e7946cbdb39a991cac11d14cfad31bc92c9342 tests/test_promote_engine.py
100644 437a5506c7bab816eb699b6bd1e48d62c013891b tests/test_promote_era_key.py
100644 5f9a81ce21f34ba46e62264a085c70b8db6431ad tests/test_promote_plan.py
100644 0e880aad6cd4efaa1795587dd90d0c7d4742f8cf tests/test_promote_preserve.py
100644 55d2404f4f6aba07222dd903cf9119497cf3e12c tests/test_rebind_decider_native_session.py
100644 a0e3062e39d9c0bd85f0f42adb9e55d2c4b136c8 tests/test_relative_paths.py
100644 57001875ece8b05bf794d457d2a22e4c649614e9 tests/test_relay.py
100644 a749949868be91514d13fc6d7d304dbdfb8bbeb4 tests/test_relay_read_view.py
100644 546576fbd814e3bee09eacf62e9f057985edfe6b tests/test_release_fragment.py
100644 6a24b081095af29f12583137533ba02b9d0c9968 tests/test_requested_by.py
100644 20dbdcc362fa0a8e19255c1ea8fb8c01c08de877 tests/test_requested_by_presence.py
100644 c9cfc3402c75e40363e501f365e3a246fbdc12cd tests/test_resolvedby_paths.py
100644 90a2c49cc7e967cdf41f2d0f24bb16f40f0a9e3b tests/test_resolves_addressing.py
100644 ccd69e152f053f96b4c2520788dcbb1e1481cfb0 tests/test_restaufwand.py
100644 cace29a9f9034034e3ea8bcd7bb73e3ce330b41e tests/test_resync_apply.py
100644 75069072ef654eb06379fec098ca82034bb5c2b0 tests/test_resync_check.py
100644 f18af469f18526fba01810197e5211fd9412acd1 tests/test_revsuffix_fa.py
100644 c446b56043e220863ddf105ff15a0b7221ff742c tests/test_ruling210_intake_row.py
100644 44d09193c926be3e4394fae036831f114706d2fe tests/test_ruling210_skip_causes.py
100644 fbf3135f5fa835021ebb7d41460630ea6f840f42 tests/test_ruling216_detect.py
100644 6af25ace85fdbaf9cc2e06376e4744fe7712b30d tests/test_ruling216_root_discovery.py
100644 84edb4a42a9009e1cb38947ffdb7d0f069cb4205 tests/test_ruling216_survive_mint.py
100644 c3377221d30c9f969f7a23e37b7242ee4ec2ae38 tests/test_ruling218_airgap.py
100644 4cbfad2545d7dfb260b4340a4a962d36fdcd97cd tests/test_ruling220_a1_mint_value_honesty.py
100644 a92e669eef2a4f13aa3b5032d919d654d725a9e8 tests/test_ruling220_ref_disclosure.py
100644 33a6a6a374764650246bbc921069fa6d9b8c3d41 tests/test_ruling_receipts.py
100644 a18f2314fbd3c7ca9dd405d59678c2ccf9c883d7 tests/test_sandcastle_adapter.py
100644 0f3eb918208da7082fe78c124cd3798a09d64cad tests/test_scaffold_bridges.py
100644 be92192921b25830d6c5d494db0e72036dfd1af8 tests/test_scaffold_equip.py
100644 5cf16b41a5e261d81323a03f2b3db6e9faeaeee4 tests/test_scaffold_equip_override.py
100644 682dab617a7fb0cb42b77a8dac5f0f8493e78f80 tests/test_scaffold_init.py
100644 516e705daf0b0e85e6ef0e3b8f900061930617f5 tests/test_scaffold_stream.py
100644 fcda4e1f0670b039d61c0dd44b6564d79d13dc17 tests/test_scan_root.py
100644 7acb62b4d78696b90f3c3fe17e47b21d57e60dea tests/test_schema_shaped.py
100644 f82a917b26a4c4b74c210a3c84e91fb5e7b87cd7 tests/test_schemas_hint_mint.py
100644 dd486dfc62a052c46c88125d48c0863ed5786697 tests/test_seat_poll.py
100644 8d3e052c247eea64050c0e5a7d68f1514c5f8603 tests/test_seats.py
100644 9d9657b6abf6b335b0f499bd10ebe737152614c2 tests/test_session.py
100644 1ac12cb58e321a5ae13ecd0ab875990a7637ad41 tests/test_sollist.py
100644 39d4daadb66c08508416cfe252f2e1026ba706bd tests/test_sow_authoring.py
100644 d2247f9f2daf94f751c97ba1fbfa685abce79e16 tests/test_sow_repo_placeholder.py
100644 86511ae5d98685719439f4181dcb30ec8534992d tests/test_sowroots_container.py
100644 8f1d760f504fe797366bac829832056ba0629776 tests/test_state_fence_hardening.py
100644 4f751fd8aaf6bf84400da53759f94646ce43477b tests/test_stream_index.py
100644 9a6b0e1d4126b351007687d44f2c29dd787df624 tests/test_triage.py
100644 1e73742579236a0eb87e770f937d22814bbb3f6c tests/test_trunk_guard_hook.py
100644 cdad6d4a5697d5e86d60cb9031965c32e0af244e tests/test_v2_genre_ruling.py
100644 17f1192867d1a0940081ef7c985381c974a96313 tests/test_workspace.py
100644 08fa6eef7e9bb7fd9fb1a2c21d0589c2e4248915 uv.lock
```

