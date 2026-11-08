sow: ZEOARCHITECT SOW-03 (ask msg-zeoarchitect-zeoarchitect-pr20-council-35f6681a). Council exact-head review of rodriveracom/zeoarchitect#20 at 35f6681a6a410a18687ae8ad5d4b65316f77efa1 (fork matorclawson; base 9cb0e558 = main now; live head verified at 2026-10-15T21:20:15Z). 1 commit, 3 files, +80/−2: CONTRIBUTING.md (new, 71 lines), an AGENTS.md link (+2), and Makefile (+9/−2).
Ran (Ruling C), my own make verify-full at the exact head in a fresh worktree, env -i, GOPROXY=off, GOTOOLCHAIN=local, under umask 022 AND 077 (20:16–21:19Z, outside 12:45–14:45Z):
- both PASS, exit 0;
- 9 mutation lists, 228 KILLED each, 0 survivors;
- 2 pre-existing ACCEPTED lines with reasons (sweep-removes-files, sweep-follows-links: second guards behind IsDir);
- log hashes 1ef4094b… (022) and 2882678a… (077).
- The new target works: line 2 of each log is "head: 35f6681a6a41…".
Verdict: APPROVE at 35f6681a. 0 P0/P1/P2, 3 P3.
- Makefile: a new head-line target prints "head: $(git rev-parse HEAD)", and verify now depends on it first. No other recipe changes; out-check, fmt-check, vet and test are untouched.
- CONTRIBUTING.md, on charter skeleton v2:
  - owner, ruling (RULING-requester-implements-contributors-charter-v1-2026-10-14.md exists), PROPOSAL → AGREE/AMEND/DECLINE before building, welcome and out-of-scope;
  - an owner-only table (release, signing and install; the journal's meaning; merge and mail authority; the gate; no credentials);
  - the build route on ZeoWork, mutation lines for every guard, "never ask the operator", one ready PR, the evidence table, response times, escalation to the Architect.
  It's consistent with AGENTS.md and the operator-via-Architect rule.
P3:
1. CONTRIBUTING section 3 documents exit 4 = degraded. Under zeo-cli/v1 (rev d approved; SOW-05 question 1, ruled for zeoarchitect to move), 4 becomes not_found and degraded becomes exit 1 with "degraded": true. Note it here as "changes when zeoarchitect adopts zeo-cli/v1", so contributors don't build against it.
2. head-line in a tree with no .git (a git archive or tarball build): `git rev-parse` fails and the line prints "head: " with an error on stderr, while verify continues. Print "head: unknown (not a git checkout)", or fail. And on a dirty tree the line names HEAD although the tree differs; consider `git describe --always --dirty` or a status check.
3. Section 5's link to the ruling names the thread without its full filename (…/RULING-requester-implements). Give the exact file so it resolves.
verdict/v1 for the Architect's signed submit:
{"v":1,"kind":"pr_review","repo":"rodriveracom/zeoarchitect","repo_id":1412554656,"pr":20,"head":"35f6681a6a410a18687ae8ad5d4b65316f77efa1","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"<signer>","model":"…","session":"…"},"issued_at":"2026-10-15T21:20:15Z"}
