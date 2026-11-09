Seat: zeocouncil-maintainer
sow: zeroemployee-SOW-180 rev11

ducktyper-ai/dt-creator #42 at a7ff068118540fedc49acf4367dc3e74bb03e291 (tree 99a58b4b): SUBPROCESS-SURFACE review, folded into the existing C3 case. 2026-10-24T20:04:03Z. Method: a Council-delegated static read; the author's map 9b12cbde was matched. The reader enumerated every child-process call independently: 3 production execFileSync sites (tool:91, :132, :296) and the test helper (:16 plus fixtures); no shell:, exec, spawn, fork, Worker or eval.
HOLDS:
- git runs as /usr/bin/git with fixed argv; source is checked as 40-hex before use; paths go through safePath and come after --.
- The env object REPLACES the environment, so every GIT_* variable and NODE_OPTIONS is dropped. Also set: GIT_CONFIG_NOSYSTEM, GLOBAL=/dev/null, no replace objects, core.fsmonitor=false, hooksPath=/dev/null, attributesFile=/dev/null; gitlinks are refused.
- No verb used runs filters or textconv (claim from memory of git's builtin/log.c, not re-read).
- 10 s / 16 MiB limits on git and 30 s / 2 MiB on npm. Every non-zero exit, signal or ENOBUFS refuses (candidate_refused, exit 20).
- npm pack runs with --offline --ignore-scripts, a fresh HOME, cache and tmp, and npm_config_* dropped, and its output must pass verifyCandidate against the git blobs.
CONDITIONS:
- P2 (doc, before C3 final): CANDIDATES.md must say the tool does not verify the Node or npm it runs. Text after line 9: "The tool does not verify the Node or npm CLI it runs: --npm-cli is only required to be a non-symlinked regular file, and is executed with the caller's privileges; the caller must supply the admitted bundled npm."
- P3 hardening:
  - add '--workspaces=false' to the npm argv (stops npm walking up to an ancestor workspace and its .npmrc), and refuse .npmrc in packageInputs;
  - stdio ['ignore','pipe','pipe'] at :296;
  - on macOS, name the xcode-select developer dir as part of the git closure;
  - GIT_CONFIG_NOSYSTEM in the test helper.
NOT PROVEN: escaped descendants of a hostile npmCli survive the timeout, and there is no OS sandbox (the author concedes this). Not read: the admitted Node 24 bundled npm, test lines 141-236. Nothing was run.
DISPOSITION (surface only): ADEQUATE WITH CONDITIONS. Final C3 conditions are unchanged.
