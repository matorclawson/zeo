# SOW schema, gates and skills: inventory for the schema upgrade (2026-10-13)

**Created:** 2026-10-13 · **Status:** FINDING (read-only) · **Author:** the Architect · **For:** zeo-rt (owner), the council

Read from zero-employee origin/main c866ae4e and org-zeroemployeeorg origin/main e4efbfe16. The local zero-employee checkout is stale (df65a6c7, 2026-09-16).

## 1. The current schema
- **There is no JSON schema; it lives in Go.** The read side is the lint, internal/corpus/lint.go (gradeSOW :139-273, workingFields :274-281). The write side is internal/authoring/sow.go: required fields at :331, field order at :370.
- **Canonical Rev 17,** from the DOC-DATE line of claude-md/CLAUDE.md:3 (lint.go:54-76).
- **DRIFT: Rev 18 text landed (297b318bf), but the header and changelog were never bumped** (CHANGELOG.md:5 still says "Rev 18 appends HERE"). A SOW declaring schema_rev 18 fails today with schema-ahead (lint.go:251). sow.go hardcodes `const SchemaRev = 17` (:24) and checks it with an exact equality (:345). 3,520 SOWs are at schema_rev 17.
- **The status enum** (lint.go:142) has no DONE status. The Working set is DRAFT, DESIGN, PROGRESS and RULING-REQUESTED (frontmatter.go:283). The lifecycle enum is WARN-only (lint.go:150).
- **The ledger keystone** (lint.go:156-187) needs a commit and a non-empty check on SHIPPED or FINDING. Nothing ties that commit to main, merged state, a release or a URL.
- **Era-awareness is shallow.** Old SOWs only get schema-stale (WARN, :249). There is no per-Rev rule set, although CLAUDE.md §14 claims one.

## 2. The hard gates
- **zeo exits 1** on FAIL, CANNOT-GRADE or ERROR (command.go:365). `--commit-check` raises requested_by-missing, working-no-done-when and working-no-restaufwand to ERROR.
- **Pre-commit** (sessiontools/hooks.go:251-260) runs `--commit-check` on staged sow/ and ruling/ files, then `--commit-check-corpus`. Both block.
- **The PreToolUse "no SOW citation" check is WARN-only.** It escalates at 3 per session (RULING-277, hooks.go:362-370).
- **The org `make verify`** (Makefile:24-95) runs Go tests, `--commit-check-corpus`, doctrine-check and doctor --changed. It does not run the per-file SOW lint.
- **The pre-push hook** (`zeo-org-governance`, orggovernance/gate.go:150-155) has a header that says "Proposed ... Not selected or installed".
- **CI:**
  - org-zeroemployeeorg, org-profrodai and org-rasahq have no GitHub workflows;
  - org-ducktyper-ai/.github/workflows/zeo.yml still installs zero-employee from PyPI;
  - the exemption list is .github/zeo-ci-known-debt-ruling366.txt.

## 3. The skills
- **Most skills declare "Teaches CLAUDE.md Rev 17":** authoring/{sow,ruling,learnings,stream-instruments,design,message-envelope}-SKILL.md, roles/BOOT-MASTER.md, BOOT-SPARRING.md and TOOL-RUNBOOK.md.
- **The exceptions:** BOOT-SUBAGENT.md's wording misses the regex (command.go:705), so it gets skill-rev-missing. BOOT-PRINCIPAL.md and BOOT-STEWARD.md declare no Rev at all.
- **What they teach:**
  - sow-authoring-SKILL.md:246-258 teaches done_when, restaufwand and abweichung, with the four existing codes;
  - AS-PLANNED is a verdict computed by SollIst (analytics.go:166-172), not a code;
  - the templates (internal/authoring/templates/...) repeat the rules, and 000-governance.mdc hardcodes schema_rev 17.

## 4. Gaps against the operator's requirements
- **A SOW reference on messages and commits:** nothing; only the RULING-277 WARN.
- **The delivery named up front, and DONE bound to it** (a merged commit on main, a release or deploy id, a live URL): nothing. The nearest carriers are the ledger commit/check/gate rows and landing_commit, which is enforced only on rulings and charters (lint.go:298, :333).
- **done_when and restaufwand:** they block in commit mode, but only on WORKING statuses.
- **abweichung:** no enum check in lint. Only the `--soll-ist` analytics read it.
- **One ACTIVE SOW per seat:** internal/workledger (zeo.work-ledger-record/v1, which has a seat in its Envelope at :58) is the natural home. No check exists yet, and no worktree binding is linted.

## 5. The recommended upgrade (zeo-rt decides)
1. **Fix the Rev 18 drift first.** Then cut Rev 19 = schema_rev 19, with a CHANGELOG entry naming the paid failures (stranded work, interruptions, drive bloat).
2. **Fields from 19:**
   - `delivery: {repo, kind: code|release|deploy|record|class, target_branch, commit, release_id, deploy_id, live_url}`;
   - a new resting status DONE, allowed only when delivery.commit is an ancestor of origin/main, plus release_id or live_url per kind;
   - `abweichung` enforced as an enum: SCOPE-CHANGED, ESTIMATE-WRONG, BLOCKED-EXTERNAL, DISCOVERED-WORK, INTERRUPTED, REWORK, RECOVERY-REPLAY, IDLE-STALL, FIXED-CONTEXT-TAX, QUALITY-BAR-ESCALATION;
   - `seat:` and `worktree: {path, branch}`;
   - a standing Kostenträger kind for lanes like the council's review lane;
   - a `sow_ref: <stream>#<n>` trailer on messages and commits.
3. **Blocking from 19:**
   - `delivery` and the abweichung enum: WARN outside commit mode, ERROR under `--commit-check`;
   - DONE without a merged commit: always ERROR;
   - the sow_ref check on messages and commits: blocking from 20.
4. **Era-awareness:** every new check is gated on schema_rev >= 19. No SOW is edited after the fact.
5. **One release that changes together:**
   - the Go code: corpus lint.go and frontmatter.go, authoring sow.go :24, :345 and :370, workledger, sessiontools hooks.go, and the tests;
   - the templates;
   - the org repo: claude-md/CLAUDE.md header and §14, CHANGELOG.md, sow-authoring-SKILL.md, roles/BOOT-*.md, TOOL-RUNBOOK.md, .claude/agents/zeo-stream.md and .agents/profiles/*;
   - the pinned zeo hashes in the Makefile, pre-push and the cipolicygate inner workflow;
   - org-ducktyper-ai's PyPI workflow;
   - a ruling.
6. **Gates that should actually run:** records repos need CI that runs the per-file SOW lint, and the pre-push hook must be installed, not just "proposed".
