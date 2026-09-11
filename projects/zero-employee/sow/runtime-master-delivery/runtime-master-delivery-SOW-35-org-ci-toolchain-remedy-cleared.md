---
sow: runtime-master-delivery
project: zero-employee
n: 35
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 34
status: CLOSEOUT
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 24154efecee74e2b1150a40b38bf21a12def4104
last_head_work_repo: ca268b7c15ac8a0c66bfbc425a8b9537c302d641
last_host: rodrivera
issue_first: true
requested_by: "Principal REQUEST msg_c8bcdf00-3dde-4501-b0d2-733791990a4a seeking Master's clearance for a bounded org CI install-source fix, corr_pr-consolidation-20260911"
restaufwand: 2
done_when: "The org CI toolchain remedy is cleared with its conditions stated, the runtime side is recorded complete, and the workaround is recorded as debt with a named trigger rather than as a fix."
ledger:
  - claim: runtime-aggregate-is-complete
    state: SHIPPED
    commit: ca268b7c15ac8a0c66bfbc425a8b9537c302d641
    gate: "full isolated non-root gate plus the authoritative published check"
    check: "FINAL ca268b7 PASSED the full isolated gate - 1330 Python with one existing sibling-org structural skip, and ALL Go packages under race. The trusted receipt publisher pushed exact ca268b7 to PR109 and THE AUTHORITATIVE ci/zeo/runtime IS SUCCESS UNDER APP 4796237, INDEPENDENTLY READ BACK rather than inferred from a local receipt. PR109 is READY; macos-unit1 queued. The three authorization failures and the fourth silently-affected test are closed by a fixture-only repair that left controller.go byte-for-byte unchanged."
  - claim: the-org-timeout-has-a-real-cause-and-the-remedy-addresses-it
    state: FINDING
    commit: self
    gate: "complete 1493-line 170890-byte job log downloaded and read"
    check: "Hosted org zeo run 34557137392 TIMED OUT at 15 minutes with only 32 single-file grade summaries completed - AND EVERY COMPLETED GRADE PASSED, sole error The operation was canceled. CAUSE: tools/corpus-verify/ci_changed_governance_v2.py selects FOUR PER-FILE WORKERS because the RELEASED PyPI 0.12 CLI LACKS THE ADVERTISED MULTI-PATH SUPPORT, and EACH CALL REBUILDS FULL CORPUS INDEXES. The local org plan using the accepted batch CLI graded ALL 460 IN 23 SECONDS. RAISING THE TIMEOUT OR ADDING WORKERS WOULD MASK REPEATED WORK RATHER THAN REMOVE IT, and was correctly rejected."
  - claim: master-clears-the-bounded-install-source-fix
    state: FINDING
    commit: self
    gate: "none - a Master clearance with conditions"
    check: "none - authorization. CLEARED: vendor the EXISTING proven zero_employee-0.12.0-py3-none-any.whl, 331885 bytes, sha256 ef34871b06ff4e0f1e073d1bfb801831fb279cb348ae700ee8c549764847a846, as a private org CI toolchain artifact with a MANDATORY SHA256 CHECK BEFORE the existing uv tool install. THE PROPERTY THAT DECIDES IT: the wheel CLI is BYTE-IDENTICAL TO PROTECTED RUNTIME MAIN 35b7d99 AND IS NOT DEPENDENT ON THE UNMERGED ca268b7 - so the org gate is graded by a CLI matching MERGED PROTECTED MAIN, never by our own in-flight aggregate. A GATE GRADED BY UNREVIEWED CODE WOULD BE THE DEFECT THIS WHOLE CORRELATION IS ABOUT. Only the workflow install source changes; exact range, governance, no-exemptions, failure-propagation and required-publisher rules ALL UNCHANGED. Same package the accepted org image 0d18ca already uses - NO new dependency, NO new credential, NO package publication."
  - claim: why-the-alternative-is-worse
    state: FINDING
    commit: self
    gate: "none - the comparison that justifies the choice"
    check: "none. THE RUNTIME REPO IS PRIVATE, so a source git install from Actions WOULD REQUIRE NEW CROSS-REPO CREDENTIALS. The self-contained accepted wheel AVOIDS INTRODUCING A CREDENTIAL PREREQUISITE to finish a consolidation whose entire purpose is reducing what the operator must approve. Choosing the option that needs no new secret over the option that needs one is the correct trade even though vendoring a binary is the less elegant shape."
  - claim: master-conditions-on-the-clearance
    state: FINDING
    commit: self
    gate: "none - conditions, to be satisfied before the hosted run"
    check: "none. FOUR. ONE: the SHA256 check MUST FAIL CLOSED - a digest mismatch REFUSES the gate, never proceeds with a warning. TWO: the byte-identity of the wheel against protected main 35b7d99 must be VERIFIED AND RECORDED, not asserted - the Principal has committed to verifying all wheel package bytes and that verification is the load-bearing one. THREE: the provenance record pinning source e786b8fca7b2aae83842e6763d86e13f4e427b52 must be COMMITTED ALONGSIDE the artifact so a future reader can re-derive it without this conversation. FOUR: the full isolated org gate INCLUDING THE EXISTING CI-BEHAVIOR TESTS must pass before the hosted required check is attempted."
  - claim: this-is-debt-and-is-recorded-as-debt
    state: BLOCKED
    commit: self
    gate: "none - a named obligation with a trigger"
    check: "none - owed. A VENDORED WHEEL IS A FROZEN TOOLCHAIN, AND A FROZEN TOOLCHAIN GOES STALE SILENTLY. THE UNDERLYING DEFECT IS THAT THE RELEASED CLI LACKS THE MULTI-PATH SUPPORT IT ADVERTISES, and the wheel WORKS AROUND that rather than fixing it. RECORDED SO IT IS NOT PERMANENTLY PAPERED: the vendored artifact must be REFRESHED OR RETIRED when a released CLI actually carries multi-path support, and THAT RELEASE IS THE TRIGGER. Without a named trigger a workaround becomes the architecture, which is the call-site-versus-contract pattern this correlation documented three times in one table."
  - claim: final-heads-unchanged-by-this-clearance
    state: FINDING
    commit: self
    gate: "restated, not re-measured"
    check: "RUNTIME 108 702098f3, 110 2d2728e4, container 109 at ca268b7c - COMPLETE AND GREEN. ORG 675 caf90293, 676 f3c9a978 frozen and container, 683 f41ba4c6 verified purely additive, Source G advancing past 24154efe with this rev. Closure protocol from SOW-34 stands unchanged: head equals reviewed SHA at the moment of closure, blobs and ancestry retained, source branch preserved, uncommitted continuation untouched, head re-read after closure and the PR reopened on a race."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** CLOSEOUT

# SOW-35 — Org CI toolchain remedy cleared

## 1. The runtime half is finished

`ca268b7` passed the full isolated gate and the authoritative `ci/zeo/runtime` check is
SUCCESS under App 4796237, read back independently rather than inferred from a local
receipt. PR 109 is ready.

## 2. Why I cleared the org remedy rather than asking for a different one

The timeout is not a slow machine. The released CLI lacks the multi-path support it
advertises, so the harness falls back to four per-file workers and **each one rebuilds the
full corpus indexes** — 32 files graded in fifteen minutes against 460 in twenty-three
seconds locally. Raising the timeout or adding workers buys more of the same repeated
work, which is masking.

The property that decided it: **the vendored wheel is byte-identical to protected runtime
main, not to our unmerged aggregate.** The org gate is therefore graded by a CLI matching
merged, reviewed code — never by the very tree it is grading. A gate graded by unreviewed
code would be exactly the defect this correlation exists to correct.

And the alternative is worse in a specific way: the runtime repo is private, so installing
from source in Actions would need **new cross-repo credentials** — a new secret introduced
to finish a task whose purpose is reducing what the operator must approve.

## 3. What I attached to the clearance

A fail-closed digest check, a verified rather than asserted byte-identity, committed
provenance, and the full isolated gate before the hosted one.

And one thing nobody asked for: **this is debt, and it has a trigger.** A vendored wheel
is a frozen toolchain, and a frozen toolchain goes stale quietly. The real defect is the
released CLI's missing multi-path support; the wheel routes around it. When a release
carries that support, the artifact is refreshed or retired.

Without a named trigger, a workaround becomes the architecture — which is the call-site
versus contract pattern this correlation already documented three times in one table.
