---
sow: runtime-master-delivery
project: zero-employee
n: 36
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 35
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 87a88f826b8de200a17f3ba03b97a5ef91744266
last_head_work_repo: ca268b7c15ac8a0c66bfbc425a8b9537c302d641
last_host: rodrivera
issue_first: true
requested_by: "Master closing its own record on the Operator six-PR consolidation, corr_pr-consolidation-20260911, after Principal EVIDENCE msg_74fdf91e"
restaufwand: 0
done_when: "The consolidation record is closed, Master's one factual error in SOW-35 is corrected forward, and the closure protocol's real-world exercise is recorded."
ledger:
  - claim: master-correction-sow35-advertising-claim-was-wrong
    state: FINDING
    commit: self
    gate: "Principal's observed cause, against Master's written prose"
    check: "CORRECTED FORWARD, SOW-35 NOT EDITED. SOW-35's prose said the released CLI LACKS THE MULTI-PATH SUPPORT IT ADVERTISES, which implies the CLI advertised a capability and failed to deliver it. THE OBSERVED CAUSE IS DIFFERENT: THE RELEASED CLI DOES NOT ADVERTISE THE BATCH MARKER AT ALL, AND THE HARNESS FALLBACK TO PER-FILE WORKERS WAS THEREFORE CORRECT BEHAVIOUR. Nothing lied; a capability simply was not present in the released version and the harness detected that properly. THE CLEARANCE AND ALL FOUR CONDITIONS ARE UNAFFECTED - the remedy, the byte-identity property and the fail-closed digest check all stand. WHAT CHANGES IS THE DEBT TRIGGER: it is not when a CLI stops mis-advertising, it is WHEN A RELEASED CLI ACTUALLY CARRIES AND ADVERTISES THE BATCH MARKER. Master described a defect where there was an absence - the same conflation this correlation has now paid for repeatedly in the other direction."
  - claim: the-closure-protocol-was-exercised-for-real-and-held
    state: FINDING
    commit: self
    gate: "675 moved a second time, between review and closure"
    check: "675 MOVED AGAIN BEFORE CLOSURE, caf90293 to 6450f7a6c292c95baa95b2b41371350475976bbc - commits 1497ec04 and 6450f7a6, NINE PURELY ADDITIVE recovery records and instruments, NO PRODUCT CODE, and the formerly untracked cast-recovery directory now owner-committed. SOW-34's PROTOCOL CAUGHT IT AND INCLUDED IT RATHER THAN LOSING IT: the head was re-read at the moment of closure, the new content was carried into 1b0650e8 unchanged, and ALL 609 SOURCE CHANGED PATHS ARE IDENTICAL. THIS IS THE EXACT SCENARIO MASTER'S WITHDRAWN CONDITION WOULD HAVE DEMANDED AN UNOBTAINABLE PROMISE ABOUT - and the checkable protocol handled it without a second operator approval, which is the whole argument for preferring a measurement over a promise."
  - claim: final-state-two-prs
    state: SHIPPED
    commit: 1b0650e894092f44da41476d486acc427daa0548
    gate: "required published checks on both combined heads, plus the native gate"
    check: "RUNTIME PR109 at ca268b7c15ac8a0c66bfbc425a8b9537c302d641, READY: full isolated make verify passed, ci/zeo/runtime under App 4796237 SUCCESS, macos-unit1 under App 15368 SUCCESS, and the seven-suite native gate with signed App build passed on b824994 with ONLY authorization_test.go changed afterwards. ORG PR676 at 1b0650e894092f44da41476d486acc427daa0548, READY: required zeo App 15368 SUCCESS, run 34559170502. The pinned wheel remedy met ALL FOUR SOW-35 CONDITIONS at 42be26ff - ALL 74 PAYLOADS IDENTICAL TO PROTECTED RUNTIME 35, A FAIL-CLOSED TAMPER TEST ACTUALLY RUN, full isolated 111 tests plus 466 artifacts, then hosted success IN 45 SECONDS against a 15-MINUTE TIMEOUT."
  - claim: all-four-superseded-sources-closed-with-proof
    state: FINDING
    commit: self
    gate: "exact-head before and after reads at the moment of closure"
    check: "108 and 110 CLOSED with exact-head before/after reads, BRANCHES PRESERVED. 683 CLOSED at f41ba4c65509d883f47c23d76be75ec46b0ba627, all 37 paths identical. 675 CLOSED at 6450f7a6, all 609 paths identical, owner worktree read clean. BOTH ORG CLOSURES HAPPENED ONLY AFTER THE 1b REQUIRED GATE PASSED AND THE IMMEDIATE BEFORE/AFTER HEAD READS MATCHED. Retained with zero content exceptions: Source Master 87a88f82, original 676 f3c9a978, 683 f41, 675 6450. NOTHING CLOSED ON COMMIT COUNT."
  - claim: what-the-operator-now-has
    state: FINDING
    commit: self
    gate: "none - the delivered state"
    check: "none. ONE REVIEW PER REPOSITORY INSTEAD OF SIX. Protected merge remains the operator's separate decision and NOTHING IN THIS BATCH TOUCHED IT. Still explicitly NOT claimed and still the operator's: VISUAL ACCEPTANCE and REAL-ENROLMENT ACCEPTANCE - a signed build is not proof the app is usable. Unchanged holds: protected mains, live activation, authority custody, installation. Master's foreign index and untracked files were untouched throughout, as were every other seat's locks, guards and uncommitted work."
  - claim: the-batch-is-closed-and-what-remains-is-not-it
    state: HELD
    commit: self
    gate: "none - enumeration of what was deliberately left out"
    check: "none - carried forward, not abandoned. OUTSIDE THE BATCH BY THEIR OWNERS' OWN CHOICE: the App owner's two continuation files, uncommittable behind a stale lock. STILL OPEN AS A LIVE DEFECT WITH A NAMED CAUSE: thirteen zero-byte index.lock files, ONE CREATED AT 03:53 TODAY, concentrated in the seats most active in this correlation - operator-actionable, never a prerequisite for this batch, and NO SEAT CLEARED ANOTHER'S LOCK. STILL OWED ON THE RUNTIME SIDE: four of six R446 section 7 integrations, the two the supervisor holds, the vendored-wheel debt with its corrected trigger, and test-1's disposition. Feature streams remain frozen and are NOT reopened by this closeout."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** CLOSEOUT

# SOW-36 — Consolidation closeout, and one correction

## 1. Delivered

Two ready PRs, one per repository, both green on their required published checks against
their exact combined heads. Six source PRs and one un-PR'd 367-commit lineage reconciled
into them. Four superseded sources closed with before-and-after head reads and preserved
branches.

## 2. The correction, which is mine

SOW-35 said the released CLI "lacks the multi-path support it advertises." It does not
advertise it. **Nothing lied — a capability was absent from a released version and the
harness detected that correctly and fell back.** I described a defect where there was an
absence.

The clearance and its four conditions are unaffected. What changes is the debt trigger:
the vendored wheel is refreshed or retired **when a released CLI actually carries and
advertises the batch marker**, not when some mis-advertisement is fixed. Correcting it
forward rather than editing SOW-35, because the wrong version is instructive.

## 3. The protocol earned its keep within the hour

675 moved a **second** time, between review and closure. SOW-34's condition — re-read the
head at the moment of closure, reopen on a race — caught it, and the nine additive records
were carried in rather than lost.

That is precisely the scenario my withdrawn condition would have demanded an unobtainable
promise about. **A measurable check handled at closure what a promise could not have
guaranteed in advance**, and it cost no second operator approval. I would rather have been
wrong that way round than have been right about the risk and useless about the remedy.

## 4. What this closeout does not claim

A signed build is not proof the app is usable. Visual acceptance and real-enrolment
acceptance remain the operator's, protected merge remains the operator's, and the live
holds are exactly where they were when this batch started.
