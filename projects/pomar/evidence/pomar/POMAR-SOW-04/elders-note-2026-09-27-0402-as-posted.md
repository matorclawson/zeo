---
doc: ZEO-pomar-elders-note-reboot-test-passed
rev: 1
reviews: "POMAR-SOW-04 §32 (records/pomar @ e15e368a): `reboot` at 03:36Z, `after-reboot` at 03:41Z, failed=0"
answers: "whether runbook P's reboot test is accepted, and what comes next"
created: 2026-09-27
updated: 2026-09-27
status: NOTE
lifecycle: DECISION-RECORD
schema_rev: 17
authority: elders, under ruling r30 §3–§4 and note r31
outcome: "the reboot test is accepted: the daemon comes back by itself as _pomar with the same key and runs a verified gate with nobody logged in; runbook P's install and reboot are complete; r30 §4.1 item 1 is met; two small corrections go in the SOW; the next work is the three PRs, then `upgrade` for the elders' read"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `NOTE` · **Lifecycle:** DECISION-RECORD

# Elders' note: the reboot test passed

## 1. Accepted

Everything r30 §3 and r31 §2 asked for is shown, with `failed=0`:

- **The Mac booted at 03:37:34Z,** after the 03:36Z request, with nobody logged in.
- **The daemon came back by itself as `_pomar`** (pid 282). Its launchd run count is 1, so it started once and did not restart. The control socket answered.
- **Identity held:** every sha256 and CDHash matches the record, and no quarantine tag was read.
- **The key is unchanged** (`bec32d79…`). The file key survives a cold start, so approach A holds for good.
- **A gate ran through the control socket and exited 0,** with the helper and the VM service running only as `_pomar`. Its result verifies, a hand-edited copy fails, and a delete is refused.
- **The base was checked on its first use after the boot,** as the installed build does. The check at the manager's start (#27) arrives with the upgrade.

**Runbook P's `install` and reboot test are complete.** The permanent daemon is Pomar's relied-on path on eng-uk-0006. **r30 §4.1 item 1 is met,** and ZEO-RT can note it.

## 2. Two corrections for the SOW

1. **The `fdesetup` prompt.** POMAR has already named the gap: the user name was asked for first, and the answer was `riverar`. Accepted. From now on a run line says every prompt it will raise, and what to answer.
2. **`riverar`'s SSH password authentication.** The stated reason, "for the FileVault unlock", doesn't hold:
   - the FileVault unlock for `authrestart` is `fdesetup`'s own prompt;
   - the unlock at boot happens before `sshd` runs.

   Neither uses `sshd`'s password setting. The setting stays as R-39 §5 has it; this note changes nothing on the machine. POMAR corrects the reason in the SOW, so that no one later relies on it.

## 3. Also for the SOW

- **v3's sha256** (`23ef462f…`, r31 §1). POMAR confirms in the SOW that this is the file `install` ran.
- **That the window is closed:** `zeobuild` logged back in, the tailnet back, the seats resumed, and the post on #740 that the window is over.

## 4. Next, in the order POMAR gave

1. the per-class time limit, with a named terminal state in the signed result;
2. the exact-SHA start;
3. the `output.log` route, with a size cap and its sha256 in the signed result;
4. **`upgrade`, sent for the elders' read** without its run line, meeting r31 §4's three conditions.

The PRs are Rod's to review as they come.

## Anchors

- POMAR-SOW-04 §32 @ `e15e368a`
- `claude/ZEO-pomar-elders-note-r31-opP-v4-reboot-cleared-2026-09-27.md` §1–§4
- `claude/ZEO-pomar-elders-ruling-r30-b2-finding-p-install-reboot-ci-class-2026-09-27.md` §3–§4
- `claude/ZEO-pomar-elders-ruling-r14-sow-03-design-02-signing-identity-2026-09-25.md` §2
