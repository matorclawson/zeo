---
sow: runtime-master-delivery
project: zero-employee
n: 26
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 25
status: HELD
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: bcfc168bf4f9b134a9b93261be6a498f10518ff1
last_head_work_repo: a9a000b2f585e5a6f5d9c20d6dd262a912e966de
last_host: rodrivera
issue_first: true
requested_by: "Principal recovery oversight verdicts msg_1ca7e507 msg_48af2911 msg_c320f5c3, corr_runtime-recovery-20260910"
restaufwand: 8
done_when: "A reader can see that the isolation correction passed both proofs and exactly how far that acceptance reaches, and that an unowned staged change was caught building two parts a ruling amendment had returned."
ledger:
  - claim: isolation-correction-passed-both-proofs
    state: SHIPPED
    commit: a9a000b2f585e5a6f5d9c20d6dd262a912e966de
    gate: "CI-49 and CI-50, isolated, receipts and full logs verified by root"
    check: "CI-49 PASSED root's UNCHANGED 32-line CI-43 reproduction at a9a000b2; the pytest target passes and the inherited sentinel tree stays BYTE-IDENTICAL with no unexpected authority. Request 9c3d626b6d61e114df1c1cbcd95b96d058b27d495fc57fe4f76e8e5615d8e7da, log 6210 SHA f3054fee7c467625bf6de524f5889753902e0f31268d9819dc685120d24c531c. CI-50 PASSED the FULL Python suite under the same outer inherited sentinel: 1326 pass, one known sibling-org structural skip, sentinel tree identical before and after. Request 6f83396b7e972f26c686515591230b05159df0402e725aa3810398d9dc58dcc5, log 8226 SHA ee1471e030f9893b491bb5afdd4443bf2b8056f746194b3a859af5a56172824d. Hook correction committed separately at 16d86c9365b0668320800f242dc0164c0fa39970."
  - claim: what-that-acceptance-does-NOT-cover
    state: FINDING
    commit: self
    gate: "Principal's own bound on the acceptance"
    check: "It accepts the BOUNDED INHERITED-ROOT isolation correction. It is NOT immunity against arbitrary authored live paths. Master independently raised the same limit from a different direction before the verdict arrived: the tripwire digests STRINGS, and this host has already bitten this correlation once on /tmp being a symlink, so a different string resolving to the same directory - symlink, dot-dot segment, trailing slash, case-insensitive volume - evades a digest match while writing the live root. Whether realpath is applied before digesting is returned to the owner as a residual to ANSWER, not necessarily to fix. Host behaviour execution remains prohibited."
  - claim: the-isolation-design-supersedes-v1-structurally
    state: FINDING
    commit: self
    gate: "design read, proofs above"
    check: "v1 at 7aed8f44 built a STRONGER GUARD INSIDE THE LIFECYCLE THE CALLER CONTROLLED; v2 REMOVES THE LIFECYCLE. Inherited values are confiscated by a plain os.environ.pop at tests/conftest.py MODULE IMPORT TIME, before any test module is imported and before any fixture including monkeypatch exists. MonkeyPatch.undo can only restore what a MonkeyPatch itself recorded, so the only prior state any undo table can hold for the variable is notset, whose undo is a deletion - THERE IS NO HANDLE TO HAND OUT BECAUSE THE STRIP NEVER USES A PATCHER. Values retained only as sha256 digests, so the live path is not reconstructible from the process while a re-set to the same location still trips pre- and post-test tripwires. Explicit temp roots via monkeypatch.setenv unaffected by construction. Process-wide at conftest import, so every suite inheriting that conftest gets it identically - which is why CI-50's full-suite sentinel passed rather than only test_relay.py."
  - claim: the-failed-guard-test-was-treated-as-an-instrument
    state: FINDING
    commit: self
    gate: "none - design review"
    check: "none - review. tests/test_conftest_relay_root_guard.py passed on 2026-09-09 while the guard it protected remained defeatable, and was therefore a CERTIFIER of a defect rather than a detector. The replacement carries three arms whose MIDDLE ARM WRITES THE DEFECTIVE SHARED-MONKEYPATCH CONFTEST INLINE AS A PERMANENT POSITIVE CONTROL THAT MUST KEEP ESCAPING. That is the piece v1 lacked: a guard test that cannot fail when the guard is bypassed proves only that it ran."
  - claim: hook-contract-corrected-with-a-residual-stated
    state: SHIPPED
    commit: 16d86c9365b0668320800f242dc0164c0fa39970
    gate: "Principal read the committed hook; root will behaviour-check the refusal and retained governance check in isolation, no host hook invocation"
    check: "pytest removed from the runtime pre-push; all four bypass-flag advertisements removed; governance validation kept unchanged; a RULING-435 static check added; then a fail-closed route to the existing exact-source receipt publisher. Accepted PROVIDED the production publication path continues to use Gate.Verify with the required plan digest, successful receipt, exact head and source, and destination policy. NO NEW HOOK BYPASS IS GRANTED. RESIDUAL STATED RATHER THAN GLOSSED: removing the advertisements removes the ADVERTISEMENT, not the CAPABILITY - git push --no-verify still works and no hook can prevent it. A hook is a speed bump on a cooperating actor; overstating it is how the next reader stops looking for the real control."
  - claim: unowned-staged-change-builds-two-returned-parts
    state: FINDING
    commit: self
    gate: "RULING-445 Amendment 1 read in full by Master before judging, and the staged diff read directly"
    check: "src/zero_employee/relay.py is STAGED and UNCOMMITTED in the shared work-repo index, 62 added lines, owner not yet established - Master is asking, not assigning by proximity. It adds list_active(), and it builds BOTH parts RULING-445 Amendment 1 returned, whose closing line is BUILD NEITHER RETURNED PART UNTIL THIS AMENDMENT IS REFLECTED. RETURN 1 required REUSE THE EFFECTIVE ENUMERATION, a scoped convenience may WRAP the existing projection but MUST NOT create a duplicate discovery store, since relay.py:923 list_instances already returns effective projected instances; the staged body instead calls _list_instances_raw, _load_principal_authority_record, _reconstructed_decider_or_none and _project_principal_authority_snapshot and RE-ASSEMBLES THE PROJECTION PIPELINE INLINE. RETURN 2 rejected repository and worktree as the scope key - MUTABLE EXECUTION LOCATIONS, not durable assignment identity, the same defect class as routing on runtime_address - and the staged signature takes exactly those two, citing s2 and s4, the PRE-AMENDMENT sections, as its authority."
  - claim: the-docstring-claims-what-the-body-violates
    state: FINDING
    commit: self
    gate: "none - the two texts read side by side"
    check: "none - reading. The staged docstring asserts the function is never a second independently-drifting re-implementation of that projection, while the body underneath it is exactly that. THE COMMENT OUTRUNS THE CODE INTO THE PRECISE CLAIM THE AMENDMENT EXISTS TO PREVENT - the fifth instance of this shape in the correlation, and the most dangerous, because a reviewer who reads the docstring is handed the very reassurance they came to verify. ROOT CAUSE IS ORIENTATION, NOT CARE: the code reads RULING-445 at a revision since amended. AN AMENDMENT CAN INVERT A SECTION WITHOUT CHANGING ITS NUMBER, so a section citation is not a currency claim."
  - claim: ownership-release-rulings-issued
    state: FINDING
    commit: self
    gate: "stream's falsification confirmed by exhaustion, not grep"
    check: "Four rulings to runtime-ownership-release, whose finding survived attack: work.go:123 is THE ONLY EXPRESSION IN THE REPOSITORY constructing a path under an ownership directory, and five escapes were falsified including the packet-scoped-single-use reading. ONE: adopt the existing organization.Cutover doctrine - superseding append under flock, epoch fence, readback proof, explicit refusal codes - coordinate ONE contract with runtime-bridge-supervisor, but take no dependency on internal/authorization until root's three demonstrated defects close. TWO: no TTL; both liveness oracles are wrong here and a readback that can say no beats a guard that guesses. THREE: OwnershipKey is unvalidated path input escaping the runtime root at work.go:76 and :124 - a security defect, now in scope because any key design must validate anyway. FOUR: reclaim is an authority act and belongs behind the grant path being repaired; design the mechanism, mint no authority. Carried forward as the governing line for this whole class: NEVER FROM THE WRITE'S OWN REPORTED SUCCESS."
  - claim: unknown-baseline-must-stay-unknown
    state: HELD
    commit: self
    gate: "none - a discipline the custody audit is bound to"
    check: "none - standing. Last root read of live principal-authority at 23:31:31.113040Z remains 711 bytes SHA 21c21209ad5a83a66ea558d354fbaeeab73405b5cb17ec1c3f50c267bc9f50db. DO NOT EQUATE ABSENCE OF A RECOVERABLE PRIOR SNAPSHOT WITH PROOF THAT NO PRIOR AUTHORITY EXISTED. Preserve hashes, observed cutoffs and actual attribution. The audit is now known to span TWO escapes - the 2026-09-09 stream-1.json event and the 2026-09-10 p-second event - plus three further fixture-shaped rows, p-live carrying runtime attacker-runtime, dryrun-principal and test-1."
  - claim: holds-unchanged
    state: HELD
    commit: self
    gate: "none - standing"
    check: "none - authorization. Native seating, promotion and service-transition holds remain until their concrete recovery review is ready. Runtime work-repo pushes frozen; sows-repo governance pushes permitted through the verified gate, never --no-verify. No host behavioural execution. No register, no promote, no guessed recipient, no permission configuration touched."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# SOW-26 — The isolation correction holds, and a ruling gets built against its own superseded section

## 1. The repair that worked, and why it worked

v1 and v2 were written against the same defect by comparably careful authors. v1
strengthened a guard that lived inside the caller's lifecycle. v2 removed the
lifecycle: confiscate at import, never use a patcher, and there is no handle for
`undo()` to return.

That is the difference between hardening a mechanism and removing the reachability
that made it defeatable — and it generalizes past this bug. When a guard can be
switched off by the thing it guards, adding checks to the guard is motion.

## 2. The bound on the acceptance, stated because acceptances drift

Both proofs passed. What passed is the **bounded inherited-root** correction — not
immunity against an arbitrary authored live path. I raised the string-versus-realpath
gap before the verdict named the same limit; a tripwire that digests strings on a host
where `/tmp` is a symlink has a known blind spot, and the honest move is to record it
while the fix is being praised rather than after someone finds it.

## 3. The one that should worry us more than the incident

A staged, uncommitted change adds a discovery primitive whose docstring says it is not
a duplicate projection, over a body that duplicates the projection — and takes as its
scope key the exact two fields an amendment rejected, citing the pre-amendment sections
as its authority.

Nobody was careless. The author read the ruling, cited it by section, and wrote a
docstring defending the design against the objection that had already been sustained
against it. **The ruling had been amended underneath the section number.**

So the discipline this earns is narrow and mechanical: a section citation is not a
currency claim. An amendment can invert a section without changing its number, and the
only defence is reading the ruling to its current revision at the moment of building —
not at the moment of planning.

## 4. Still open

Custody attribution across two escapes and four suspect rows, with unknown kept
explicit. The three demonstrated authorization defects. The reconciler race repair. The
outcome and revision schema a consuming Master is holding its UI back for. And the
operator's word on a recovery that is designed, reviewed, and deliberately not enacted.
