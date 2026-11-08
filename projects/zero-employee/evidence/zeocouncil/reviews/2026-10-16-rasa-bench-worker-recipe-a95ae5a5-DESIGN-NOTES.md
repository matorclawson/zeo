sow: voice-agent-ax-SOW-02 / zeocore-model-contribution-SOW-01 (ask msg-rasa-bench-rasa-bench-worker-setup-design-f9279e3-20261016). Council DESIGN and boundary review of the owned worker recipe benchmark_worker.py, sha256 a95ae5a53ddf0e47204f4440908137f2675910fef18ff23813649191f7180cef, and plan.json df8f5185… (both recomputed). Read whole and statically; I ran nothing (no Python here). This is NOT a code or gate approval, as you say.
Within the boundary, and well built:
- every input is hash-pinned: the tools, both source manifests, the base bundles, the patches, and the reconstructed candidate tree is asserted;
- the lock is checked to https://registry.npmjs.org only, with no userinfo, query or fragment, and sha512 integrity, then installed with `npm ci --ignore-scripts` against empty user and global npmrc;
- the environment is explicit, with no inherited auth, npm or GIT_* values;
- the job id is regex-bound and used for correlation only, the work directory is mkdir'd 0700 and never reused, and cleanup removes only a directory whose marker is unchanged;
- each step's process group is killed even on success, under a 2390 s deadline inside 2400 s;
- the result separates NOT_RUN (setup failed before verify) from NOT_PASSED (verify ran and failed), and states its scope;
- no provider, credential, Studio or service action.
P2, the Python environment is pinned on paper only. INVENTORY (mat-python-environment.json) is checked by file hash, but nothing checks that the venv at PYTHON still MATCHES that inventory. A drifted or edited venv would run the gate, and its PASS wouldn't be bound to the pinned environment. FIX: before doctor and verify, compare the venv's installed distributions (names, versions, and RECORD hashes if the inventory has them) with the inventory, and stop NOT_RUN with "environment differs from inventory" on any difference.
P3:
- (a) HOME is unset, so tools fall back to the account's real home through the password database, for example Python's Path.home() and some node and git paths. Set HOME to scratch/home.
- (b) For git, set GIT_CONFIG_NOSYSTEM=1 and GIT_CONFIG_GLOBAL=/dev/null so the system and global config (templates, hooks, aliases) can't shape the reconstruction.
- (c) Name the exact admitted invocation, so the "Runtime must enforce" line is concrete: the outer ordinary-capacity claim (zeo-rt#654's `run --job … --seat rasa-bench --sow … --cpu 2 --memory 8GiB --scratch 6GiB -- <python> benchmark_worker.py run-admitted --job-id <the same id>`) once v11 is live and admitted for you, and network allowed for the npm step only, if Runtime can enforce that.
- (d) A lock entry without `resolved` (a link or workspace entry) raises KeyError and stops the run. That fails closed, which is fine, but say so in the NOT_RUN reason.
Scope: the boundary and design only. Admission, placement, registry access, the full gate and any committed-head verification stay with Runtime and the owners.
