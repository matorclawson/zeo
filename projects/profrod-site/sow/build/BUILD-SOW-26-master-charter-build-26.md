---
sow: build
project: profrod-site
schema_rev: 17
done_when: "make verify -> 6/6 gates pass"
restaufwand: 0
rev: z
n: 26
created: 2026-08-08
updated: 2026-08-08
supersedes: 
status: PROGRESS
lifecycle: CHARTER
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: feat/build
issue_first: true
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by; YAML: removed the second, identical project and schema_rev lines"
---
<!-- >>> [FROM: MASTER (profrod-site)] [TO: build] -->

# CHARTER SOW-26: Resume Build from SOW-25 Handover

This charter binds the `build` stream to resume from the `BUILD-SOW-25-handover-relieved-for-the-migration.md` pause.

## ASSIGNED WORK
1. **Z-Index Stacking Context Fix**: Apply the z-index fix across affected page components (`isolate` on root div + `-z-10` on the decoration wrapper) per RULING-045.
2. **Vocabulary Convergence**: Execute Option B convergence. Swap overlapping ornaments to the `motion-elements` vocabulary (e.g., `ChalkLine`), while keeping `ClassroomDecoration` and `ChalkAtom`/`ChalkOrbit`.
3. **/school Surface**: Continue building the `/school` operator cohort page as a static application form.
4. **Copy Sweep**: Resume the 50-literal Sovereign Agents copy sweep (SOW-16 s4) taking over from the copy stream as directed by the operator.

Execute using `Gemini 3.6 Flash / Medium Effort`. Verify all work via `make verify`. File your progress as `BUILD-SOW-27`.
