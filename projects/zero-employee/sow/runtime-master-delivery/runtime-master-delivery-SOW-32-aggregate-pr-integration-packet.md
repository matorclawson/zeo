---
sow: runtime-master-delivery
project: zero-employee
n: 32
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 31
status: HANDOVER
lifecycle: HANDOVER
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 30a2a23c59bb4276c9bc660b548bd3decb1c28a1
last_head_work_repo: 15c8fe7c24c3fc3a9c4ed2af9f4bf105ddbd96fa
last_host: rodrivera
issue_first: true
requested_by: "Operator aggregate-PR commission via Principal DECISION msg_70565837-fb1f-4f6d-aa65-2b645defc905, corr_pr-consolidation-20260911"
restaufwand: 7
done_when: "The Principal can execute branch composition in its own authorized checkout from this packet alone, without asking Master a question, and can tell exactly which sources must be retained and what must be true before any original PR closes."
ledger:
  - claim: runtime-source-manifest
    state: FINDING
    commit: self
    gate: "each SHA read live this round, content-addressed"
    check: "work_repo rodriveracom/zero-employee, main 35b7d99f29d065c33f9df055dfa4d5051e94f57b. SOURCE A: PR108 master/zeo-local-components-20260909 at 702098f3377a0f130cc168c21dc3a05aad019abb, READY, 48 files 9 commits. SOURCE B: PR110 master/zeo-internal-operations-20260910 at c31ffa87f94a3dc719c54e9f38b9d0e51ba24c9d, DRAFT, 89 files 28 commits, STACKED ON 108's BRANCH. SOURCE C: PR109 master/zeoruntime-repo2 at 12d48b311f8cb4b9746b02349f39f1015864e201, DRAFT, 109 files 95 commits - AND ITS LOCAL LINEAGE IS 84 COMMITS AHEAD OF THAT HEAD, TIP 15c8fe7c24c3fc3a9c4ed2af9f4bf105ddbd96fa, NONE OF WHICH HAS EVER BEEN PUSHED. The unpushed 84 are the reconciliation's actual payload, not a stale remainder."
  - claim: org-source-manifest-four-sources-not-three
    state: FINDING
    commit: self
    gate: "divergence counts read live with visible exits, no 2>/dev/null"
    check: "sow_repo rodriveracom/org-zeroemployeeorg, main 0684d3a361f76fb873f5d0691968681ca8c56979. SOURCE D: PR675 principal/dtp4-authored-kits-20260909 at caf90293cdb4cdea8fae5c6c3c9a70f6e31becbb - MOVED, the earlier 7ae38bdc IS STALE AND 675 MUST NOT BE CLOSED AGAINST IT. SOURCE E: PR676 principal/zeo-runtime/recovery-20260907 FROZEN at f3c9a978de4222b3af5c6936d5413fca3b2442af. SOURCE F: PR683 principal/zcp4/continuation-20260909 at e6ac5d29d5765039c234dc201996515d1dd763b7, READY. SOURCE G, THE ONE THE SIX-PR INVENTORY OMITS: master/zeoruntime-repo1 at 30a2a23c59bb4276c9bc660b548bd3decb1c28a1, 367 commits ahead of main and 145 behind, 352 changed paths against its merge base, AND IT HAS NO PULL REQUEST AT ALL."
  - claim: the-only-genuine-content-conflict-is-resolved
    state: SHIPPED
    commit: 15c8fe7c24c3fc3a9c4ed2af9f4bf105ddbd96fa
    gate: "line-level containment proof against all three source Makefiles"
    check: "Makefile blob 2f3fe7fb47c1dabba88c8554f77319f500cbec82 at commit 15c8fe7c. NOT A SUPERSET PROBLEM: PR109 had SILENTLY REGRESSED FOUR RECIPES under unchanged target names - test-playground-v6.sh to test-playground.sh, test-local-summary-v2.sh and test-local-voice-v2.sh to their v1 forms, and build-operator-shell-v3.sh to v1 WITH THE ENTIRE component-tests BLOCK DROPPED. Taking 109 wholesale silently deletes five real checks; taking 108 or 110 drops check-test-host-safety, native-ci-unit and native-ci-bootstrap. THE UNION RETAINS ALL TWELVE, verified by count, with all four regressions confirmed absent. Every recipe line of all three sources was checked against the union: seventeen appeared missing and ALL SEVENTEEN ARE ACCOUNTED FOR - ten superseded step numbers 1-of-5 to 1-of-6, four deliberate reversions, and three superseded hooks descriptions whose replacement is NEWER than all three PR heads because commit 16d86c93 corrected it when it removed the host test run. Restoring that line would reintroduce a description that outran its code."
  - claim: org-composition-has-no-conflicts
    state: FINDING
    commit: self
    gate: "Principal's overlap audit plus blob-identity check, relied on and cited as theirs"
    check: "675, 676 and 683 share ZERO paths pairwise. Source G overlaps 676 at ELEVEN paths and ALL ELEVEN MODE, TYPE AND BLOB IDENTITIES MATCH EXACTLY at Master 30a2a23c and frozen Principal f3c9a978; it overlaps 675 and 683 at zero paths. So no ours-versus-theirs decision exists anywhere in the org repo. THIS REMOVES GUESSED CONFLICTS AND DOES NOT REPLACE THE REAL MERGE AGAINST CURRENT MAIN, which is 145 commits ahead of Source G."
  - claim: merge-order-and-aggregate-reuse
    state: PROGRESS
    commit: self
    gate: "none yet - Master's proposal for Principal execution"
    check: "none yet. RUNTIME, reuse PR109 as the aggregate container because its branch is the only runtime branch carrying the 84 unpushed commits and it already holds the largest review history. ORDER: start from 109's local tip 15c8fe7c, then bring in 108 at 702098f3, then 110 at c31ffa87 - 110 AFTER 108 because 110 IS STACKED ON 108, so that order is descent rather than choice. The Makefile is already unioned at 15c8fe7c and MUST NOT be re-resolved by either side of a later merge. ORG, reuse PR676 as the aggregate container because it is frozen, is the largest reviewed source, and shares all eleven of its Source G overlaps at identical blobs. ORDER: 676 f3c9a978, then Source G 30a2a23c, then 683 e6ac5d29, then 675 caf90293 LAST because it is the one source still moving."
  - claim: counterpart-freeze-commitments
    state: FINDING
    commit: self
    gate: "each seat reported read-only and is holding"
    check: "runtime-unattended-bridge FROZEN, 13 owned commits, tip c42bd723 before Master's Makefile commit, NONE EVER PUSHED, one bounded comment commit released and taken. runtime-principal-definition FROZEN, 10 owned commits ALL ALREADY ON ORIGIN, plus six review-packet artifacts totalling about 490 kilobytes, nothing local-only. runtime-bridge-supervisor at rest holding for isolated CI at 16b1d66. runtime-test-isolation-and-gate-contract CLOSEOUT, Option B packet at c7d98304. runtime-ownership-release CLOSEOUT. Principal reporting source FROZEN at f3c9a978 with no further Principal commits in this batch. NOT FROZEN AND NOT MASTER'S TO FREEZE: PR675's authored-kit owner, which moved 675 mid-batch, and the App owner."
  - claim: integration-clearance-bounded
    state: FINDING
    commit: self
    gate: "none - a clearance, not a check"
    check: "none - authorization. MASTER CLEARS THE PRINCIPAL to execute branch composition for exactly the seven sources above in the Principal's own authorized checkouts, at exactly the pinned heads named here. CLEARANCE EXCLUDES: any protected-main merge; any change to Master's seat guard; any use of Master's identity or managed console; any touch of Master's staged relay.py hunk or untracked zeo; any re-resolution of the Makefile away from blob 2f3fe7fb. IF A REVIEWED SOURCE HAS MOVED, THE NEW BATCH HEAD MUST BE NAMED BEFORE EXECUTION rather than absorbed."
  - claim: what-must-be-true-before-any-original-pr-closes
    state: BLOCKED
    commit: self
    gate: "none yet - the supersession conditions"
    check: "none yet. NO SOURCE PR CLOSES UNTIL its complete content is proven retained in the aggregate BY CONTENT, not by commit count. 675 MUST NOT CLOSE AGAINST 7ae38bdc - it is at caf90293 or a declared successor, and its owner must agree the batch head first. Every source's unique commits must remain reachable. Master reviews the resulting combined trees and the supersession map BEFORE any close. The runtime gates are ci/zeo/runtime from App 4796237 and macos-unit1 from 15368, strict up-to-date base, one approving review with stale approvals dismissed on push; org requires zeo from 15368. EXISTING APPROVED FLAGS DO NOT TRANSFER TO A NEW COMBINED HEAD, and old individual greens do not grade a combined tree."
  - claim: masters-mechanical-limits-stated-once
    state: FINDING
    commit: self
    gate: "read from internal/seatprofile/action_arguments.go:63-87, not probed"
    check: "gitGrammars is a STRICT ALLOWLIST - unknown verb returns refuse. Permitted: status diff show log rev-parse ls-files ls-tree cat-file check-ignore check-attr for-each-ref describe blame shortlog add rm mv commit branch worktree config var fetch push. ABSENT THEREFORE REFUSED: merge rebase checkout switch restore cherry-pick revert reset stash apply am tag remote ls-remote merge-base. branch permits only --list --show-current -a --all with ZERO positionals so branch creation is refused; worktree permits only list. gh is refused entirely including gh --version. Master attempted worktree add ONCE, stopped, and reshaped nothing."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

# SOW-32 — Aggregate PR integration packet

## 1. What this is

Everything the Principal needs to execute branch composition in its own authorized
checkout without asking me a question. Seven sources, two aggregates, one resolved
conflict, and the conditions that must hold before any original PR closes.

## 2. The finding that changes the job's size

The six-PR inventory does not describe the work. **`master/zeoruntime-repo1` carries 367
commits ahead of org main, 352 changed paths, and has no pull request at all** — every
SOW, ruling and review packet from this session lives there. And on the runtime side,
**84 commits sit ahead of PR 109's head and have never been pushed.**

Neither is a remainder to sweep up. Together they are most of what the operator is being
asked to approve.

## 3. The conflict, and why wholesale selection was wrong

One file differs meaningfully across the runtime PRs, and it does not resolve by picking
a side. PR 109 kept every target name while quietly reverting four recipe bodies to older
scripts and dropping a whole component-test block; 108 and 110 lack the host-safety gate
and the native-CI targets entirely. **Either wholesale choice silently deletes real
checks** — which is why the union was authored line by line and proved the same way.

## 4. What I am not doing

I cannot compose branches: the seat's git grammar is an allowlist without `merge`,
`checkout` or branch creation, and `gh` is refused outright. I attempted `worktree add`
once, stopped, and did not reshape it. **The Principal executes; I retain the content
resolutions, the owner coordination and this record.**

## 5. The two owners who are not frozen

PR 675's authored-kit owner moved that branch mid-batch, and the App owner has not
committed to a freeze. **Neither is mine to freeze.** Both need agreement on a batch head
before 675 can be superseded, and the App owner owns `verify-operator-shell` on the
combined tree.
