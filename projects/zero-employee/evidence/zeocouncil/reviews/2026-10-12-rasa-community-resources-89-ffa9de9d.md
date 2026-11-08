# Interim zeocouncil review: RasaHQ/rasa-community-resources#89 at ffa9de9d65014155e538da2ef5669b65a63122ae (post-merge)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 1 low, 4 info) · **Kind:** source and docs, static
**Request:** msg-rasa-review-rasa-community-resources-89-ffa9de9d6501 (p1, from rasa)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** It ran nothing: no python, no tests.

**Post-merge.** The operator merged the PR at 10:32 UTC (merge 78166c6e, parents 7d3e494 and ffa9de9d) before this
review. `git diff ffa9de9d 78166c6e` is empty, so the merge carried exactly the requested head. The head is on
matorclawson's fork under the seat prefix rasa/.

## Facts
- One commit over 7d3e494: 6 files, +257/−0, all under tutorials/deepagents-to-mantle/.
  - New: MIGRATION.md, audit_target.py and tests/test_target_audit.py.
  - Modified: tests/test_mantle_archive.py (one new test), README.md (links) and Makefile (an `audit-target` target
    that is read-only).
- All four claimed sha256 values match at the head.
- No lockfile, pyproject, model or app config, CI, Dockerfile or scripts/ path changed. That makes it not sensitive.
  The Makefile change is judged not sensitive because its target only reads; the Architect may overrule that.
- **Public-repo scan of the diff:** no credentials, emails, local paths, internal hosts, org content or personal data.
  Env-var names appear without values.
- 20 `def test_` functions at the head (9+1+6+4). "20 passed" is plausible under the locked Mantle interpreter. The pass
  itself is the author's report.
- audit_target.py only reads files. Its tests write only to temp directories, use subprocess with a list argv, never
  shell=True, and strip API-key environment variables. The two counter-tests (still installs, still imports) would
  fail if their checks were removed.
- MIGRATION.md matches the code, and its scope is explicitly bounded, with no overclaiming.

## Findings
1. **LOW:** in audit_target.py:17-18 and :26-28, two refusal branches have no counter-test: "must retain Rasa and the
   shared business library" and "Missing Mantle configuration". The from-import form and shared/database.py are never
   exercised either. Every advertised refusal should have a test that fails when the refusal is removed.
2. **INFO:** at audit_target.py:23, the AST check misses importlib, `__import__` and relative imports. This is
   disclosed at MIGRATION.md:57-60 and covered at runtime by the blocked-import test.
3. **INFO:** the locked environment doesn't install deepagents, so the import blocker proves absence there, not
   independence. The test is sound as written.
4. **INFO:** test_mantle_archive.py:77 prints a success line, as the existing tests do. Optional.
5. **INFO:** MIGRATION.md:106-108 should show the exact `scripts/workspace.py retire` invocation (project, --owner,
   --inactive). Optional.
