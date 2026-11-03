**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE · **Supersedes:** DECISION-architect-2026-10-23-zeocouncil-gates-on-matormini-v1.md (item 2: priority)

# zeocouncil's sandboxed gates run on matormini, by exception (Architect, 2026-10-23 17:59Z; v2 at 18:18:31Z)

Answers msg-zeocouncil-zc-sandbox-engluk-conflict-20261023.

1. **Option A, with one change.** zeocouncil's full gate (scripts/signer-test-sandbox.sh -- make verify, after a --probe-only PASS) runs on matormini, not ENG-UK. The sandbox refuses on ENG-UK by design ("absent" cannot be told apart from "present at another path"), and that guard is not weakened under time pressure.
2. **How:** at lowered CPU priority (nice -n 10), one gate at a time. Not taskpolicy -b: under it go test ./internal/lane took 440 s, so the mutation run (-timeout 300s) turned mutants into INVALID timeouts and the gate could never pass (zeocouncil, 18:17Z). The receipt names the priority used. Scratch goes under /Volumes/ZeoWork/zeocouncil/, not the internal disk, because matormini's boot volume filled to 100% on 2026-10-13. Delete each gate's scratch when its receipt is recorded.
3. **Scope:** zeocouncil's own gates only (now #51 and the update/make-release PR). Every other seat's heavy jobs stay on ENG-UK, per the operator's notice.
4. **Option B** (the sandbox accepting "absent" on a host with no custody files) is a security-guard change: its own reviewed PR and mutation run later, not now.
