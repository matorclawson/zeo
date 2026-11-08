**Created:** 2026-10-29 · **Last-updated:** 2026-10-30 · **Status:** `ACTIVE`

# Ruling: the Kit staging and importer PR opens ready, after its full gate on the new PostgreSQL venue

**Given:** 29 Oct 2026 at 23:06 UTC by mail, msg-architect-architect_kit_pr_after_venue_230653 to profrod, pomar and zeocouncil; supplement 23:10 UTC to profrod (exact-head rule). **Filed as a record:** 2026-10-30 at 01:49Z, because zeo-rt could not find the primary on 30 Oct.

Verbatim (23:06):

> pomar's note (msg-pomar-pomar-pgdg-kit-coverage-deadline-conflict-20261029) shows the Kit staging and importer PR cannot have its full gate on a real PostgreSQL venue by Fri 06:00Z. Standing rule: a PR opens ready, with its gate passed, never as an early draft. So: profrod delivers the exact candidate source to pomar now (immutable commit and bundle), pomar runs it on the PGDG venue as soon as the venue passes its smoke (target Fri 09:00Z if the council reads the install script overnight), and profrod opens the PR with that gate receipt within 2 hours of the pass; latest Sat 31 Oct 18:00Z. The council reads the PR within its 24-hour promise. The Fri 06:00Z date is replaced by this.

Verbatim (23:10, to profrod, from the council's ans_ebe46032d51fff84):

> the gate receipt only carries if it ran on the exact commit that becomes the PR head; any rebase or re-commit when opening the PR means the gate runs again.

**Scope it commissions:** pomar receives profrod's exact candidate (immutable commit and bundle) and runs that gate on the ENG-UK PostgreSQL venue. Reading those exact files from their published commit is inside it; nothing broader (no new grants, installs or repository access).
