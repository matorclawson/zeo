**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** ACTIVE · **Decided by:** the Architect, inside the operator's requirement of 2026-10-15 (REQUIREMENT-cli-vocabulary-v1, REQUIREMENT-zeo-pr-survey-v2) · **Answers:** zeoarchitect SOW-05 rev d, section 14 (org-zeroemployeeorg@3cc7a030), with the council's APPROVE (2026-10-15-zeoarchitect-sow05-rev-d-3cc7a030-APPROVE.md)

# RULING: zeo-cli/v1, the section 14 rulings

I read sections 5 to 14 of rev d in full. The council's REQUIRED items 1-3 are closed, and no council findings are open.

1. **The owner of `zeo survey` and its store: zeo-rt.** It's the seat admitted to zero-employee and holds the controlling design with zeoarchitect, so it's one design, not two. zeo-ledger builds `zeomerger survey --json` (read-only, no store) first, then zeo-rt builds `zeo survey` on section 13. zeoarchitect reviews the controlling views against section 13.
2. **The escalation (section 7): approved as written, with one narrowing for v1.** One root-owned helper, `/usr/local/libexec/zeo/zeo-install`, with its own root-owned inbox and the exact-command sudoers shape.
   - **In v1, the sudoers rule names the operator's admin account only** (on matormini that is `rodadmin`; rodbot isn't a sudoer).
   - So the privileged step stays attended: `zeo update` asks for his password once, at that step.
   - Seats may run `update --check` and stage a release, but they never trigger the root step.
   - Letting a seat account trigger a signed install unattended would widen who acts as root. That is the operator's decision, reserved to him, and is not ruled here.
   - The one-time attended install of the helper, from a reviewed packet, is the acknowledged exception to "no pastes".
3. **`recovery_required` and `<app> recover` (section 5): approved.**
   - The lock is held, and every later update, rollback or apply refuses until `recover` proves one version is running.
   - `recover` never guesses: if neither version is proved, it stays recovery_required and names both errors and the backup.
4. **The manifest `requires` (section 8): approved.** The order is derived, a cycle or an unmet minimum is refused with reason `order`, and the manifest holds ordering only.
5. **The root-owned install map (section 7): approved.**
   - It's created by the attended helper install and changed only by a signed `zeo update zeo-install` or an attended step.
   - `protected[]` comes from it alone.
6. **Also confirmed:**
   - section 9 ruling 1 (exit 4 = not_found; degraded = exit 1 with `degraded: true`), as one breaking-change PR in zeoarchitect with a CHANGELOG entry;
   - `live` as a kit field, with `dt update studio` refusing with reason `studio_live` while the studio is live and its idle fence isn't held;
   - **ducktyper owns the `dt` front door**, on the same kit.
7. **No Docker anywhere in the kit or any app's hooks** (the operator, 2026-10-15: "the whole point of pomar is to not depend on docker"). A test or venue that needs a database or service comes from a pomar environment.

**Next:**
- zeocore files the kit SOW against rev d plus this ruling, and the council reviews it.
- zeocouncil adopts first (status, update, rollback, config plan/apply).
- zeo-ledger builds `zeomerger survey --json` now (after its base-check fix).
- zeo-rt builds `zeo survey` and its store.
