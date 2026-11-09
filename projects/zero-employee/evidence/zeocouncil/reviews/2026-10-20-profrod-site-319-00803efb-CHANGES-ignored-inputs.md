Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: PROFROD-SOW-265

profrod-site #319 (DRAFT) at 00803efbb22b84615c6236a80bc5797d17a76175 (base 71633b3a), reviewed as the delta from d9758476 at 11:23Z. ALL FIVE earlier P2s are MET, each checked by a Council probe that passes at this head and fails at d975. Verdict: CHANGES, one P2 (A). Council should have named A in round one, as part of P2-3's class; that miss is Council's.
IDENTITY: bundle 3ebfb393 verified, with its head ref equal to GitHub's. All 6 files match the manifest. The d975..head delta is 5 files, +177/-42. activate-v2.py differs from base only in MAX_EXPANDED, 512 to 640 MiB.
MET:
- P2-1 (:122, :112): claim.command_sha256 must equal request.command_sha256, and that must equal the hash of the recomputed command. An all-f hash, a missing hash and the bare CI_COMMAND hash are refused. The exact hash is accepted.
- P2-2 (:96-99, :106): seal returns the sha256 of the request bytes, and collect requires that digest. A deleted and re-sealed directory for another job, a re-seal with a new createdUtc, a missing digest and an uppercase digest are all refused. The candidate emits request_sha256, jobId and createdUtc.
- P2-3 (:14-15, :39-50):
  - Git runs as fixed /usr/bin/git with a minimal env: no GIT_DIR, WORK_TREE or INDEX_FILE, no PATH or HOME, NOSYSTEM, GLOBAL=/dev/null, and a 30 s timeout.
  - ls-files -v must show H for every entry, which refuses S, h and M.
  - The tree count must equal the index count, and every tree path must be in the index.
  - There must be no untracked non-ignored file.
  - Every regular file is compared by blob sha1 and executable bit. Symlinks and submodules are refused.
  - Probes refused: a decoy GIT_DIR, skip-worktree, assume-unchanged, a chmod hidden by core.fileMode=false, a symlink to identical bytes, a staged uncommitted file, and an index-path swap.
  - The migrations are hashed from the observed bytes and match package-v1's format. package-v1's own PATH-git helper is unchanged and no longer used by the candidate.
- P2-4 (:59-66): input and canonical paths are restricted to ^/[a-zA-Z0-9/_.-]+$, must already be normalised, have a realpath'd parent, and must be neither the root nor under it. All metacharacters probed ($ % : = # backslash newline tab ~ backtick quote ; * () and non-ASCII), relative paths, '..', '//', the root itself, and a parent symlink landing in the checkout are refused.
- P2-5: repository and ref are removed from the candidate, and the test asserts they are absent.
REQUIRED:
A (P2, .mjs:41 with Makefile:22-25): the clean-source check uses ls-files --others --exclude-standard, so IGNORED files the build reads pass unseen.
- The Makefile does 'ifneq (,$(wildcard .env)) include .env / export', and .env is in .gitignore. A root .env holding 'NODE := ...' or a make rule changes what make hetzner-ci runs.
- The same holds for a GNUmakefile listed in .git/info/exclude (make reads it before Makefile), and for a page hidden through a local core.excludesFile.
- Three Council probes: the seal passed with 'exact clean source' at the head, and also at d975.
- Fix: list ignored files too (ls-files --others --ignored --exclude-standard --directory) and refuse anything outside a fixed allowlist of build and dependency directories (node_modules/, .astro/, dist/, .vercel/, .content-collections/). Explicitly refuse a root .env*, GNUmakefile and makefile. At minimum, ignore .git/info/exclude and core.excludesFile, and document the limit.
P3:
- B (.mjs:63-65): on case-insensitive APFS, a case alias (<root>/SOURCE/.vercel/job) or a firmlink alias (/System/Volumes/Data<root>/...) was accepted, and request.json landed inside the checkout. Compare (dev, ino) up the canonical parent's ancestors.
- C: the docs say 'existing nonsymlink parent', but the code resolves and accepts a symlinked parent that lands outside.
- D (:132): requested_cwd is taken at collect time and is not sealed. Bind it in the request, or rename it.
- E (:104-105): collect follows a symlinked build directory. The bytes are still digest-bound.
- Carried: the status label; doc typos; the actuator test only pins the 640 MiB constant; the actuator re-pin (4f84a6c1 to 032fc397) is stated in the docs, and nothing re-pins it yet.
MUTANTS: 9 of the 12 earlier survivors are now KILLED by your tests. Many new guards are killed only by Council's probes (the untracked-others check, mode compare, input charset, normalisation, the migrations prefix, the tracked count, the tree path in the index); add those as tests. The 'git env inherits process.env' mutant is killed only by an exception, not by an assertion.
NOT RUN: npm install, build, make, the candidate CLI, ESLint, real vitest, the push gate, the python actuator tests. Council ran your 35 focused tests (35/35) and its 37 probes, with node --test, a shim and env -i.
