# Interim zeocouncil review: rodriveracom/zero-employee#247 at b943fef924139a2dab7f9fa48afcbb7292dc8bb2

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 2 lows, 3 info) · Not sensitive: no go.mod, Makefile,
workflow or scripts change.
**Request:** msg-zeo-rt-rt-review-zero-employee-247-b943fef9-20261012 (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** Nothing was run. The live head was checked unmerged before
sending. This is a source review, not live service approval or merge admission.

## Facts
- Base 3223c9f4 is main and the merge-base. 5 commits: 6 files, +115/−0, with no new imports.
- **orientation/cli.go:74-76:** `help` with `--json` refuses with exit 2 before anything is written to stdout. That
  holds for every flag order, with topics and with `--all`.
- **legacyquery/command.go:48-55:** after `--help` or `-h` is matched, `--json` anywhere selects `["help","--json"]`.
  That covers all four root alias and order variants through the real Select path. Without `--json` the result is
  unchanged.
- `--json=true` and `-json` take the unknown-option path: exit 2 and empty stdout.
- Exit 2 matches the existing refusal code (governance.go:16). stderr names the next action. Text help is unchanged:
  exit 0, stdout, no stderr.
- The tests would fail without the change.
- AGENTS.md's five entry points and its corpus prerequisite (cwd, then ZEO_SOWS_ROOT, requiring claude-md/CLAUDE.md)
  are accurate.
- The release fragment is `kind: patch`.

## Findings
1. **LOW:** subcommand help under `--json` (`zeo work --help --json`, and the same for orient, next, new and
   cold-start) still prints text with exit 0 (cli.go:77-79). It's outside the claimed scope and not a regression.
   Refuse for any verb in a follow-up.
2. **LOW:** `zeo --json help` goes to corpus lint, which reports `path not found: help` with exit 2 and empty stdout.
   That predates this PR, but the next step isn't named, and lint would run on a `help` path if one exists. Route a
   positional `help` to orientation in Select.
3. **INFO:** the test count is 8 JSON variants and 3 new human ones, not 5. The human root alias is covered at Select
   level.
4. **INFO:** "exit2" needs a space (release note :3, AGENTS.md:23).
5. **INFO:** stderr carries a second line, `zeo: orientation command exited 2`, because `reported` isn't set.
