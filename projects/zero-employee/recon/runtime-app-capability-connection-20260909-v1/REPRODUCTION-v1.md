# Reproduce the application capability reconnaissance

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

This evidence is a bounded local code and behavior audit. It is not a release gate for the proposed connection. No provider was contacted by the probes; no packages were installed; no application source, live job store, runtime permissions or deployment was changed. The one HTTP mismatch probe used ASGI in-process requests and an in-memory SQLite database, with a synthetic invalid signature and test bearer value.

`source-inventory-v1.json` identifies every repository and full selected commit. `source-exhibits-v1.json` binds each excerpt's full file to a Git object ID and SHA-256. Recover any complete file with:

```text
git -C <repository_path> show <full_commit>:<path>
```

The recon used read-only source snapshots under `/Users/rodbot/.local/share/zeo/app-capability-recon-20260909-v1`. These are plain exported files, not provisioned worktrees or installed releases. Reconstruct them from the pinned commits in the inventory. Preserve package layout: Core/Creator/Newsroom/Video use `src`; Tutorial uses a top-level `quacktutorial` directory. ZEOconnect's service code is under `app`, on the cached origin/main commit, not its initial physical main. Snapshot the repository test files and pyproject as well when repeating the selected tests. Do not assume `git archive` exports every path under all repository attributes; `git show` is authoritative for an individual missing file.

`final-behavior-probes-v1.json` contains each exact command, interpreter, source search path, output, exit and probe-script hash. The canonical probe is `tools/stream-instruments/runtime-app-capability-behavior-v2.py` in the org repository. Its arguments are the mode (`creator`, `tutorial`, `video`, `newsroom`) and snapshot root. The earlier v1 remains preserved because its Video arm used a synthetic error code that the Core contract correctly refused. That fixture error was corrected to a valid `QC_` code in v2; it is not an application defect.

Environment boundaries matter:

| Probe | Interpreter environment used | Source under observation |
| --- | --- | --- |
| Creator | Creator's existing Python 3.14 venv, Core 0.9.0, Creator distribution 0.5.3 | Creator `d5313c6e` snapshot via PYTHONPATH |
| Tutorial | Tutorial's existing Python 3.14 venv with notebook dependencies | Tutorial `9c6e07ee` plus Core `75c02703` source override, specifically to test adaptation to the current canonical contract |
| Video | Newsroom's existing Python 3.14 venv, Core 0.9.0 | Video `42a36dc9` snapshot; synthetic runner replaces media execution. Video has no local `.venv` at the audited path. |
| Newsroom | Newsroom's existing Python 3.14 venv, Core 0.9.0, old `zeo-creator` distribution 0.2.0.dev0 | Newsroom `a301bc98` snapshot and its real test fixtures |

Those are bounded source probes, not proof that Tutorial can upgrade its declared dependency or that Video has a production installation. The Core adapter tests used `75c02703` source via PYTHONPATH with dependencies from the existing authoring-reference venv; that venv's installed distribution metadata still reports Core 0.9.0, while the audited source pyproject is 0.10.0. This distinction is preserved instead of presenting the run as a clean 0.10.0 wheel installation.

The three selected pytest runs have their exact commands and source paths in adjacent JSON receipts. Results: Creator manifest and fake-runner boundary tests, 6 passed; Core capability/consolidation and HTTP/MCP adapter tests, 39 passed; Newsroom service recovery and OpenAPI tests, 2 passed. Source-only overrides used `PYTHONDONTWRITEBYTECODE=1`, and pytest's cache provider was disabled. Tests did not alter the application checkouts.

The Newsroom recovery test creates a replacement worker object over the same in-memory database. It proves the bounded checkpoint/lease and publication-scope behavior exercised by the test; it does not prove durable database/process restart. The HTTP route discrepancy proves admission of an invalidly signed command through one authenticated route. It does not establish provider access, worker execution or bypass of subsequent collector verification.

The two negative Go searches retain their full command, selected commit, path scope, stdout, stderr and exit status. Exit 1 with empty stderr is no match, not an execution failure. This supports the narrower conclusion that no generic application bridge was identified in the audited Go paths. Existing leases, actor/provider execution, meeting admission and effect delivery remain positive evidence; they were not dismissed because an application name was absent.

Only packaging was audited for QuackImage, QuackSlides, QuackDistro and the old QuackResearch/Creator tree. The resources demo was read, not run against Ollama. Newer active feature branches and actual remote deployments are outside this recon's acceptance. Existing ZeoTutorial classroom/adoption gates remain binding.

External protocol references were checked against official MCP 2026-07-28 pages during this recon. They establish transport and tool semantics, not that the local adapters interoperate with every protocol revision. The older SA teaching client's exact protocol pin remains a separate compatibility test requirement.
