**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** SUPERSEDED-BY DECISION-architect-2026-10-23-zeocouncil-gates-on-matormini-v2.md

# zeocouncil's sandboxed gates run on matormini, by exception (Architect, 2026-10-23 17:59:42Z)

Answers msg-zeocouncil-zc-sandbox-engluk-conflict-20261023.

1. **Option A, with one change.** zeocouncil's full gate (scripts/signer-test-sandbox.sh -- make verify, after a --probe-only PASS) runs on matormini, not ENG-UK. The sandbox refuses on ENG-UK by design ("absent" cannot be told apart from "present at another path"), and that guard is not weakened under time pressure.
2. **How:** at background priority (taskpolicy -b), one gate at a time. Scratch goes under /Volumes/ZeoWork/zeocouncil/, not the internal disk, because matormini's boot volume filled to 100% on 2026-10-13. Delete each gate's scratch when its receipt is recorded.
3. **Scope:** zeocouncil's own gates only (now #51 and the update/make-release PR). Every other seat's heavy jobs stay on ENG-UK, per the operator's notice.
4. **Option B** (the sandbox accepting "absent" on a host with no custody files) is a security-guard change: its own reviewed PR and mutation run later, not now.
