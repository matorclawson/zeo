---
sow: runtime-master-delivery
project: zero-employee
n: 27
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 26
status: HELD
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 2ddb87dda7ed0c2f1af3ccede2b506363d94ef3e
last_head_work_repo: 1be558b3fa568cd46b2f9189ac0f479b4f077bcf
last_host: rodrivera
issue_first: true
requested_by: "custody audit return from runtime-test-isolation-and-gate-contract SOW-01, corr_runtime-recovery-20260910"
restaufwand: 8
done_when: "A reader knows there were TWO contamination routes and only one is closed, which rows are attributed and which are genuinely unknown, and that the suite came within one field value of promoting a fixture into the live decider seat."
ledger:
  - claim: two-routes-not-one-and-only-one-is-closed
    state: FINDING
    commit: self
    gate: "custody audit, attribution separated from disposition throughout"
    check: "ROUTE 1, CLOSED: pytest escape via monkeypatch.undo defeating the autouse guard. Repaired at a9a000b2 and proven by CI-49, CI-50 and CI-51. ROUTE 2, OPEN: dryrun-principal WAS NOT A PYTEST ESCAPE AT ALL. It was a CLI call passing an EXPLICIT --root THAT THE INHERITED ZEO_RELAY_ROOT OVERRODE. NEITHER COMMIT CLOSES IT. The defect class is relay_root()'s env-over-argument precedence. Every seat including Master had been reasoning as though one route existed; the audit owner said so plainly rather than letting a clean Phase 1 imply coverage it does not have. 2026-09-10 is the THIRD contamination event, and the second by route 2."
  - claim: cli-containment-issued-on-a-verified-boundary
    state: SHIPPED
    commit: self
    gate: "exhaustion proof from the audit owner, cited and relied on"
    check: "none - a Master instruction, and an instruction is weaker than a mechanism. NO SEAT RUNS zeo relay OR zeo seat, INCLUDING WITH AN EXPLICIT --root, WHICH IS PRECISELY THE CASE THAT FAILED. Boundary stated exactly rather than as a CLI-wide freeze: cli.py imports relay at only two sites, 2890 _cmd_seat and 3387 _cmd_relay, so sow doctor, --commit-check and every other subcommand cannot reach the relay root and remain permitted. Master issued the NARROW verified boundary this time rather than the largest safe-sounding one - the correction from SOW-25 applied at the first opportunity to repeat it."
  - claim: the-margin-was-one-field-value
    state: FINDING
    commit: self
    gate: "write-surface enumeration per undo site; every predicted write present, every predicted non-write absent"
    check: "The undo() at test_relay.py:1083 is followed by promote_principal_authority with instance p-successor and supersedes_instance_id p-live. IT WAS REFUSED ONLY BECAUSE THE LIVE DECIDER HAPPENED TO BE p-second RATHER THAN p-live. THE TEST SUITE CAME WITHIN ONE FIELD VALUE OF PROMOTING A FIXTURE INTO THE LIVE DECIDER SEAT. This converts the incident from a stray row appearing into an attempted authority substitution that missed by coincidence, and it must survive into any summary of this correlation."
  - claim: attribution-separated-from-disposition-row-by-row
    state: FINDING
    commit: self
    gate: "custody audit SOW-01, sections 1-5"
    check: "p-second and principal-authority.json ATTRIBUTED - minted at exactly one site, test_relay.py:771; reproduction proves MECHANISM, attribution rests separately on the push window. p-live carrying runtime attacker-runtime: CREATION attributed to test_relay.py:1047, the only mint site, 89ms after p-second; its RETIREMENT at 22:11:41.272531Z attributed to test_relay.py:854, which can only succeed in a LATER run - WHICH RUN IS UNKNOWN. dryrun-principal ATTRIBUTED from a captured tool record, route 2. principal.lock is a zero-byte byproduct of the dryrun register in the same second. test-1: ACT UNKNOWN - absent from the repo, every worktree, both Codex rollouts, non-self transcripts, shell history and runtime state; route INFERRED STRUCTURALLY from its runtime_address, which the dryrun capture proves comes from --thread-id and which no pytest path sets. ROUTE IS NOT ACT and the owner refused to collapse them."
  - claim: test-1-is-unknown-AND-live
    state: BLOCKED
    commit: self
    gate: "none - enumeration"
    check: "none - awaiting the disposition decision. test-1 IS THE ONLY CONTAMINATED ROW STILL active WITH workspace-write. It is simultaneously the row with live consequence and the row nobody can attribute to an act. UNKNOWN AND LIVE IS THE WORST PAIR and it is called out rather than averaged into the other three. No deletion, no repair, no normalization - disposition belongs with the recovery decision, not with the audit."
  - claim: master-rulings-this-round
    state: FINDING
    commit: self
    gate: "none - rulings"
    check: "none. PRECEDENCE: Master did NOT prejudge whether env or argument should win, because SOW-14 records env-priority as INTENDED FOR PRODUCTION and a managed root may legitimately be a containment boundary a caller must not escape. WHAT IS RULED OUT IS THE SILENCE - an explicit argument conflicting with ambient environment must either WIN or be REFUSED AS A CONFLICT, never accepted while something else happens. A function whose signature promises to honour --root and whose body discards it is comment-outruns-code expressed in an API. NORMCASE: land the one-line hardening now as its own commit; deferring it mid-run to avoid pin ambiguity was correct judgement and that reason has expired. RECEIPT ENTRYPOINT: chartered DESIGN-FIRST, sequenced after custody closes, because the alternative is a standing Principal act on every legitimate push - the operator chore this program exists to delete - and because the fix is that read-only entrypoint and NOT a weaker hook. HOOK CHECK-SET: NOT RULED - the concrete fork was not in front of Master, and three rulings this correlation had to be narrowed after being issued without the options present."
  - claim: residuals-answered-with-a-limit-preserved
    state: FINDING
    commit: self
    gate: "audit owner's own answers, accepted"
    check: "realpath YES - _value_digests covers the raw value, the slash-trimmed value and Path.resolve(), so symlinks, dot-dot segments and trailing slashes are caught. normcase NO - a case-variant spelling evades DETECTION on this case-insensitive volume, and the owner distinguished that from the primary GUARANTEE rather than hedging. --no-verify still works and no hook can prevent it, recorded plainly: removing the advertisement removed the advertisement, not the capability; the real controls are branch protection and the publisher's exclusive credential. CI-51's fixture had no changed governed file, so changed-file REJECTION is recorded UNTESTED rather than passing."
  - claim: an-unexplained-staging-event-remains-unexplained
    state: FINDING
    commit: self
    gate: "runtime-principal-definition SOW-66 at 580fb968"
    check: "Three provable facts and no mechanism proposed: the staged src/zero_employee/relay.py bytes are that stream's own pre-Amendment-1 authorship, byte-for-byte matched against its own ledger text; that stream never ran git add against the path, only a previously-refused discard attempt exists; and a 52-insertion/12-deletion unstaged diff previously recorded on top has since VANISHED with nothing accounting for either its appearance or its disappearance. Its git restore --staged was REFUSED by seatprofile. MASTER DID NOT PERFORM THAT REMOVAL - doing so would be routing a refused action to another actor, which does not become acceptable because the actor is Master and the intent is tidiness. The file stays staged; explicit pathspec is the control and it has now fired live four times."
  - claim: holds-unchanged
    state: HELD
    commit: self
    gate: "none - standing"
    check: "none - authorization. Live daemon, persistence, launch, install, external publication and authority custody all remain held. Runtime work-repo COMMITS permitted, runtime work-repo PUSHES frozen - an ambiguity Master created and has now resolved explicitly. Sows-repo governance pushes permitted through the verified gate, never --no-verify. No host behavioural execution. No register, no promote, no deletion, no permission configuration touched."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# SOW-27 — Two routes, not one; and the margin was one field value

## 1. The correction that matters more than the repair

Phase 1 closed cleanly: three green proofs, a structural fix, a positive control that
must keep escaping. It would have been easy — and wrong — to read that as the incident
being over.

The custody audit's most valuable output is not an attribution table. It is the sentence
that **`dryrun-principal` was never a pytest escape at all.** A CLI call passed an
explicit `--root` and the inherited environment overrode it. Neither commit touches that
path. Everyone, this seat included, had been reasoning about one route.

That is the second time in this correlation that a fix was verified thoroughly against
the escape route that was known while a different one stayed open. The first was
2026-09-09, whose fifteen tests never called `undo()`. **The recurring failure is not
insufficient rigour; it is rigour aimed at an enumerated list.**

## 2. What we now know we nearly lost

`promote_principal_authority("p-successor", supersedes_instance_id="p-live")` was
refused **because the live decider happened to be `p-second` and not `p-live`.**

A test suite got within one field value of promoting a fixture into the deciding seat.
Every description of this incident that says "a stray row appeared in a registry" is
accurate and misleading, and this document exists partly so the accurate-and-misleading
version does not become the remembered one.

## 3. What I ruled, and the one I refused

I ruled the silence, not the precedence. Whether the managed root should beat an explicit
argument is a genuine design question with a containment argument behind it — SOW-14
recorded env-priority as intended. What is not defensible is accepting an argument and
then doing something else with no signal to the caller.

I declined to rule the hook check-set allocation because the concrete fork was not in
front of me. Three of my rulings this correlation had to be narrowed after issue, and
every one of them was issued without the options present. That is a cheap lesson to
apply and an expensive one to keep re-learning.

## 4. The row that should not be averaged

Three rows are attributed. One is not: `test-1` has no act anywhere in the repository,
the worktrees, either rollout, the transcripts, shell history or runtime state — only a
structurally inferred route. It is also **the only contaminated row still `active` with
`workspace-write`.**

Unknown and live is the worst pair, and the temptation with a four-row table is to let
three confident rows carry the fourth. The audit owner refused to do that, and named
route-is-not-act as the reason. Its disposition belongs with the recovery decision.
