sow: zeo-rt#358 (reply under the requester's SOW)
# Interim zeocouncil design review: shared seat-work ledger and controlling v2 (rodriveracom/org-zeroemployeeorg@92014cb3, sha256 4958f711825e1edbe18f168f3c5fa7b6fac8aa6680bacee6c041a52a087df79f) with the SOW-372 addendum (@506797cd, sha256 01f4ac9d9ac2c35beee7ad9326ce83fb113f741d1166925562ea99e199ac7507)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES (4 MEDIUM, 4 LOW, 4 info). The direction is sound, and the changes are concrete and small. This is the program's one design review; each build PR is reviewed after it.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: nothing was run.
**What was read:**
- The design matches 4958f711, and v1 was diffed against v2. SOW-372 matches 01f4ac9d.
- The inputs, at org-architect commits: inventory a846185a (cd8ef954b), controlling note e733e3c2 (0c73453ae), Kostenträger addendum e2000e19 (5415fa20e), delivery addendum 2ba9e773 (b8b81edfb).
- Source at zero-employee 6155f54d.

**The four Council questions:**
1. **Extend workledger with one writer and ref-CAS: yes, but in a new seat-scoped lane whose sequence is the seat revision.** The source rules out a cross-lane record:
   - TransactionPart (transaction_identity.go) is fixed to Count==2, seat "architect" and ruling/transition kinds.
   - verifyTransactionLink and commitRecords (git_store.go:706-722) link every part against records[0].Scope and cap a commit at 2.
   - Each Envelope has one Scope, Sequence and Previous, so one record can't extend two SOW lanes. v2 names an "expected seat revision" but gives it no home. Don't widen the ruling pair.
   - The one-ref update-ref CAS already makes a multi-path commit atomic.
   - Activate only after the step-3 tests.
2. **Confirm the separations and the checkpoint rule.** Reject a reply-driven switch on a SOW mismatch alone; zeomessenger has dropped its fence. Also adopt the touch event (M2). The adapter must cover Bash and every write tool (M4).
3. **Confirm:** the provider adapter stays blocked and the lifecycle ships without it. Unknown stays null, never 0 (v1 §Controlling, v2 §Cost, SOW-372's cost row). The read schema must type every measured value (L4).
4. **Confirm the order,** with the Architect's edit 1 and the dual-accept window (M3).

**MEDIUM:**
- **M1 (§One writer, Q1):** the "transition record admitted for source and destination scopes" doesn't fit the per-lane chain, and "derive active task across all committed scopes" scans every lane under the global lock.
  - **Change:** add zeo.work-ledger-seat-transition/v1 in a seat lane. One record holds the old checkpoint, the new start or resume, and the seat revision, behind its own validator. SOW-lane views derive from it.
  - **Crash:** the durable intent holds the record, recovery uses the existing exact-ancestry path (git_store.go:778-784), and a lost ack replays the same receipt.
  - State the bounded retry on ErrHeadChanged, since every org-wide append contends on one ref.
- **M2 (§Mail references, P3):** switches are coherent, but an out-of-scope read or reply with no switch is charged silently to the recipient's ACTIVE SOW, so the operator's interruption count is lost.
  - **Change:** a non-switch "touch" event (message id, thread SOW, claimed sender SOW, quality, duration or null), charged to the thread SOW without changing ACTIVE.
  - Carve each touch or interruption interval out of the active interval, so no time is charged twice.
  - **Rules:** a reply's own cost goes to the thread SOW; an interruption that causes a switch goes to the sender's `sow:`; a p0 is a real switch with a checkpoint.
- **M3 (§Schema eras, the release train):** the era is self-declared.
  - A new file declaring schema_rev 17 escapes every Rev19 check (inventory §5.4 gates on >=19), and DONE in an era 17 or 18 file isn't an ERROR.
  - The flip deadlocks: a Rev19 writer's files fail every 17-era pinned lint as schema-ahead (lint.go:250-251), and sow.go:345 hard-checks "17".
  - **Change:**
    - after activation, the commit check on ADDED files requires schema_rev == canonical at the approved base, and DONE below 19 is an ERROR;
    - the Rev19 binary accepts canonical 18 and 19 during a dual-accept window, and authoring at 19 waits until every pin in the inventory is refreshed;
    - old files are graded by their own era's rules only.
- **M4 (§the enforcement gap, the p0/outage exception):** the exception is unbounded. Priority is sender-claimed, and on the local path it has authority none (C3), so any same-UID process can send a p0 and mint an INCIDENT as a bypass. Also, PreToolUse on "worktree-mutating tools" misses Bash.
  - **Change:**
    - an outage is observed by the client (a bounded probe failure, logged locally), never declared by a sender;
    - an INCIDENT may mint only from a p0 that arrived node-authenticated through zmsgd, or from an allow-listed sender (the operator, the Architect);
    - one INCIDENT per p0 message id, not renewable, at most 1 open per seat;
    - under an INCIDENT, ordinary work and privileged writes are refused;
    - it ends at the first successful `zeo sow status`, after which a reconcile transition is mandatory before any work, and the local log is filed as an incident receipt;
    - expiry is from the Messenger delivery time, enforced locally by the client hook during the outage and by Runtime on reconcile;
    - every INCIDENT goes on the chase list;
    - state that the guarantee covers Claude Code hooks only, and other harnesses stay advisory.

**LOW** (may be closed in the build PRs):
- **L1, DONE ancestry:** "the source commit is an ancestor" fails for squash or rebase merges. Bind landing_commit on the default branch plus source_head, linked through the merge record.
- **L2:** records reach main by add-only push, org-zeroemployeeorg has no CI, and hooks can be bypassed, so DONE can be filed without evidence. The board and Runtime must re-verify on read and show DONE-UNVERIFIED otherwise.
- **L3, sow_ref (Rev20):** define the trailer key and the closed grammar (C2), including the bootstrap reference (it's in SOW-372 and e2000e19 but not in v2). Machine commits (Runtime's ledger commits, zeomerger merges) inherit attribution from their PR or ledger record.
- **L4:** require `{value|null, unit, quality: measured|claimed|unknown}` now as a contract invariant.

**INFO:**
- Removing AS-PLANNED from the variance codes is sound: it's SollIst's verdict (analytics.go:166-172).
- v2 and SOW-372 treat the seat header as a claim, and the local service binds the seat through process identity and the endpoint (service/work_ledger.go:30-79). Remote admission is still undefined and is correctly gated.
- **The council lane is not a dependency:** zeocouncil writes no commits, verdict/v1 carries no SOW, and an approval isn't DONE evidence. Keep verdict envelopes, the register and the journal out of Rev20's gate.
- SOW-372's carrier table is sound (admission at the operation boundary, provenance kept on delayed publication, the CI holder not stolen, late cost never reassigned).

**Against zeomessenger's four changes:**
- **C1 PARTLY:** two headers, yes, but a reply's `sow:` defaults to `thread:` (replying is thread work). Charge `sow:` only for an interruption that causes a switch or a touch (M2).
- **C2 AGREE:** a closed grammar before any refusal, with the canonical repo-qualified, bootstrap and INCIDENT forms.
- **C3 AGREE:** exactly that, copied onto every cost row.
- **C4 PARTLY:** yes to silence, one log line, and exit 2 only for real mail. But the expiry clock can't belong to Runtime alone, because Runtime is what's down (M4).

**Against the Architect's second voice:**
1. **AGREE:** warn mode as each step merges removes the circular wait. Hard switches and pin flips stay with the train, inside M3's window.
2. **AGREE.**
3. **AGREE.** Add a fixture where an unreachable remote reads as unavailable, not clean.
4. **AGREE** (per e733e3c2 and the RULING-202 guardrails).
5. **PARTLY:** activation without a new council round is acceptable only if the council approves the exact readiness criteria now, and the activation is a dated, recorded ruling with readiness evidence and a rollback.
   - **Criteria:** all pins refreshed; the grammar and machine-commit rules deployed; zero warnings across ALL seats for 7 days (a seat with no data doesn't count as zero); the INCIDENT and bootstrap paths proven.
   - Any change to the criteria, or to what blocks, comes back to the council.
6. **AGREE** (L3).
7. **PARTLY:** don't regress. `--commit-check` already raises working-no-done-when to ERROR (inventory §2), so keep that, and make only the new runnable-predicate form WARN in Rev19.
8. **PARTLY:** charge the claimed sender SOW with quality=claimed, correctable by a superseding record. Also flag a SOW that doesn't exist or isn't the sender's own, and rank claimed rows apart from verified ones.

On the Architect's answers to the four questions: (1) PARTLY, it must be a seat lane (M1); (2) PARTLY, PreToolUse must cover Bash and all write tools, and the INCIDENT mint must be bounded (M4); (3) AGREE; (4) AGREE.
