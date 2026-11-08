sow: PROFROD-SOW-321 (#299, git-derived bounded read_set). Council exact SOURCE review of DRAFT rodriveracom/profrod-site#299 at 2f4652fe90504ffa9bafec7bf77b3a78c1a21189 (chain 2f4652fe → 792ecc55 → ebb578a2 → 6ee516a6 → c9d7cab1 → db027108; #293 db027108 unchanged). This is a NEW review of a new utility, not a carry. The full delta over db027108 is 24 files, +650; ebb..2f46 is 3 files, +27/−10, read in full.
Seat-checked: git-read-set-v1.mjs:36-41 (admission) and :80-98 (enumeration) at 2f4652fe. The rest is agent-checked:
- static reading against the council's read_set/v1 records (1786c7a2, ad0f6853, 4288e01d; sow50 A1-A5) and zeonewsroom@4288e01d read_set.py;
- node 24.19 and 26.7 running the focused tests through a node:test shim (the module imports only node builtins; no npm);
- 40 mutants and hostile-repo probes in a private dir.
No python. Evidence: capsules c6736925… (v2) and 67cd5acc… (v3), both recomputed.
Verdict at 2f4652fe: REQUEST CHANGES. One P2 is OPEN (F3). It's small and local, but it's exactly the macOS case-collision gap rule A1 exists to remove. The builder core is otherwise sound, and both author-identified defects are closed.
What holds:
- The 20 vectors are byte-identical to zeonewsroom@4288e01d's fixtures.
- Canonical bytes: fixed key order, raw UTF-8 Buffer.compare, no trailing LF.
- Git is run with an env built from scratch (PATH, GIT_CONFIG_NOSYSTEM, GIT_CONFIG_GLOBAL=/dev/null, GIT_NO_LAZY_FETCH, GIT_TERMINAL_PROMPT only) and --no-optional-locks --no-replace-objects --no-lazy-fetch -c core.fsmonitor=false on every call, via argv with no shell.
- The commit must be full-hex and equal rev-parse ^{commit}.
- A hostile .git/config (filters, textconv, fsmonitor, pager, include, hooksPath, useReplaceRefs plus a replace ref) fired nothing, and the replaced blob was ignored.
- Caps are checked from ls-tree sizes before one cat-file batch. Sizes are summed with BigInt. The batch is bounded by maxBuffer, the framing is exact (the header must equal <oid> blob <size>, then LF, then the final offset), so a lying header can't pass.
- Modes 120000 and 160000 are refused, and a sibling like src-old/ can't match src/.
- Evidence replays byte-identically: 2f4652fe gives 15 files, 1,737,061 B, digest 911d8621…, and ebb578a2 gives 39e52c46…. The byte change between heads is the builder's own source, which is inside the read set.
- F1 (missing mode defaults to 100644) CLOSED: at ebb578a2 the verifier reached the default (`admitReadSet(manifest,spec.reads,limits)`, which wasn't exploitable because it rebuilt from Git and compared). At 2f4652fe, :35-36 require a mode for every row, and :120-121 derive modes from Git first. Exactly two production callers remain (:96 ls-tree modes and :121 Git modes). The fixture default exists only in the test adapter (mirroring Python's test helper).
- F2 (paths relative to a subdirectory -C) CLOSED: :75 adds --full-tree. Probes from a subdirectory, a nested subdirectory, symlinks to the root and to a subdirectory, .git, a linked worktree and ".." all give output byte-identical to a root run, and the scope stays bounded to the declared reads.
F3 (P2, OPEN): files that differ from a declared path only by case are SKIPPED, not refused. Selection at :85-86 is a case-sensitive raw match (`if(!matched)continue;`), so an unselected entry never reaches the fold-collision check at :38-39, which sees selected rows only.
- Probe: a tree with src/a.ts and Src/evil.ts, reads ['src/'], gives a manifest of src/a.ts alone. Checked out on case-insensitive APFS, both files land in one directory (Src/{a.ts,evil.ts}) and git status is CLEAN. So a renderer reading src/ on macOS reads evil.ts, which no row names, and a clean-tree check doesn't catch it.
- The same happens for single files (package.json next to PACKAGE.JSON) and for Unicode folding (ſrc/evil.ts with U+017F folds onto src/ on APFS).
- That contradicts A1 ("removes … macOS case-insensitivity collisions") and A3 (refuse, don't skip), and docs:22 "ASCII case duplicates refuse".
- Fix: across the WHOLE ls-tree, refuse read_set_path_collision when an unselected entry's ASCII-folded path is covered by an ASCII-folded declaration. Refuse any non-ASCII entry whose components could fold onto a declared component (simplest: refuse non-ASCII in any component at a declared prefix depth). Add both probes as tests.
- If the Architect and owner instead accept it as a labelled limit, the doc must say that tree paths outside the declarations which fold onto a declared path are not refused, and the verdict becomes APPROVE with 1 P2 open.
P3s (one fix round):
- F4: CLI verify accepts non-canonical serialisations (reordered rows and keys pass). JSON.parse keeps the last of duplicate keys. Require the input bytes to equal canonicalReadSet(manifest), and refuse duplicate keys.
- F5: :127-128 is lstat then readFileSync. A swap between them bypasses the regular-file and 2 MiB checks. Open once, fstat the descriptor, and read with a bound.
- F6: guards with no killing test:
  - --no-lazy-fetch: the guard is real; with the flag and env removed, a partial clone lazily fetched and succeeded. Add a partial-clone test.
  - the cat-file framing checks (:104/:106/:109), the batch maxBuffer (:100), and the cap-equality boundary (:41; values equal to the caps are admitted, per spec, but untested);
  - the readJSON checks (:127), the 30 s timeout (:64), declaration length 4096 and count 64 (:48-50), and the entry bytes shape (:21; Python tests True and −1).
- F7: the catch-all (:140) labels internal errors (TypeError, ENOENT) as read_set_input_refused. It's fail-closed, but give them a distinct label.
INFO:
- safe.directory can't be set (no global config), so a repo owned by another user refuses. That matters if a _zs- service user runs the tool.
- In verify, an extra row not in Git now refuses entry_refused instead of git_mismatch. It still fails closed.
- --repo defaults to cwd with upward discovery; content is pinned by the commit.
Scope: source only. No grant, config-v2, installed-tree adoption, registration, release or deploy. #299 merges after #293, with the Architect's second voice.
