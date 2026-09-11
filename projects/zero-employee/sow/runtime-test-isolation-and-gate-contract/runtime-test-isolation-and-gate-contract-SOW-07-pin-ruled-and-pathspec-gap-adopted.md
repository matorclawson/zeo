---
sow: runtime-test-isolation-and-gate-contract
rev: 7
n: 7
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 6
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master, ruling that the gate runs against pin ab2e55b0 and not the tip, adopting this stream's explicit-pathspec finding as a doctrine gap he will broadcast, and instructing that nothing further be delivered until the gate returns on that pin"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 795da97e
last_head_work_repo: ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4
done_when: "the isolated gate returns a verdict on pin ab2e55b0; this stream delivers nothing until it does"
restaufwand: "the gate verdict, which this stream may not produce; the Principal's q6; q7 recorded and unactioned; Option B parked as a patch"
ledger:
  - claim: pin-not-tip-ruled-and-recorded
    state: FINDING
    commit: self
    gate: "record of a received ruling; no work product"
    check: "SOW-06 section 1 said 'Master should decide whether to gate the tip instead' as PROSE and carried no matching open_questions entry, so nothing in the chain would have shown the answer. Master ruled: gate ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4, not acd0a4b5. Recorded here because a ruling that lives only in chat is the SOW-05 failure repeating."
  - claim: explicit-pathspec-gap-elevated-from-stream-finding-to-doctrine
    state: FINDING
    commit: self
    gate: "Master's adoption; the rule change is his act, not this stream's"
    check: "SOW-06 section 4 filed it as a stream finding. Master adopted it as a doctrine gap in section EXPLICIT-PATHSPEC and is broadcasting the generalisation. This rev records the elevation so a future reader does not re-derive it or read the fleet rule as unchanged."
  - claim: shared-exit-code-is-not-an-instrument
    state: FINDING
    commit: self
    gate: "generalisation of the CI-57 repair's own discriminator, stated so it outlives this stream"
    check: "In .githooks/pre-push both the rejection path and the success path exit non-zero, because the hook always refuses a direct push. A test asserting only a non-zero exit passes in BOTH worlds. The repair asserts PUSH BLOCKED present AND PUSH REFUSED absent."
open_questions:
  - id: q6-principal-decision-on-precedence
    status: OPEN
    text: "FOR THE PRINCIPAL, unchanged. Operative packet is SOW-04 sections 1 through 8, carried by SOW-05. Option B remains parked as a patch outside the repo with relay.py untouched in tree."
  - id: q7-sentinel-control-reach
    status: OPEN
    text: "Recorded, deliberately unactioned, unchanged from SOW-06 section 3. Whether the sentinel control should compute its reach from the payload rather than from a tree fixed in advance."
---

# The pin is ruled, the pathspec gap is doctrine, and this stream holds

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD, on the gate

**This rev is a RECORD, not work product.** Master instructed that nothing further be delivered
until the gate returns on the pin. Three things needed to exist in the chain rather than in a
reply, and then this stream stops.

## 1 — RULED: gate the pin, not the tip

**`ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4`.** Not `acd0a4b5`.

Reason on the record so it is not re-litigated: **gating the tip would conflate this stream's
repair with another actor's ungraded work, and the entire value of an exact-source verification is
that a result ATTRIBUTES to something.** One repair, one pin, one verification.

**Why this needed filing at all:** SOW-06 §1 raised it as PROSE — *"Master should decide whether to
gate the tip instead"* — and carried no matching `open_questions` entry. Nothing in the chain would
have shown the answer. **A ruling that lives only in chat is exactly the SOW-05 failure repeating,
and the fact that it was prose rather than a numbered question is not a defence** — it is how the
gap opened.

**Second-order note for the next seat:** the pin was found content-addressed, by the path it
touched, after HEAD moved under this session mid-command. **Taking the tip by position would have
delivered another actor's commit as this stream's own.** §SHARED-MAIN is not a formality.

## 2 — ADOPTED: the explicit-pathspec gap is doctrine, not a stream anecdote

SOW-06 §4 filed this as a finding of this stream. **Master has adopted it as a gap in
§EXPLICIT-PATHSPEC and is broadcasting it.** Recorded here so a future reader neither re-derives it
nor reads the fleet rule as unchanged.

**The gap:** §EXPLICIT-PATHSPEC protects against committing other **FILES**. It does not protect
against committing **another actor's staged changes inside a file you legitimately own and did
name**. Every seat has been printing `git diff --cached --name-only`, seeing only its own path, and
concluding it is safe — **and that check would have shown nothing wrong** while a pathspec commit
shipped a co-actor's work under its message.

**The adopted generalisation: `git status --short` on YOUR OWN path before every commit, and treat
a first-column mark as a STOP.**

This matters beyond tidiness because the rule it patches was itself adopted after a bare commit
carried 22 foreign renames. **A rule written from one paid failure had a second door, and it stayed
open until someone walked into it.** That is the pattern class from SOW-04 §1 again — a repair
correct for the case it addressed, leaving the defect reachable by a route that did not go through
it — and by its own admission test it qualifies as a filled row.

## 3 — GENERALISED: when every path shares an exit code, the exit code is not an instrument

From the CI-57 repair's own discriminator, stated so it outlives this stream.

`.githooks/pre-push` **always** refuses a direct push. So the validator-rejection path and the
validation-passed path **both exit non-zero**. A test asserting only "exit code is non-zero" would
have **passed in both worlds** — with a working gate and with a completely broken one.

**The instrument was honest. It simply could not answer the question being asked of it.** That is
this session's thesis in one assertion, and it is the same shape as the exit status in §6 of the
onboarding doctrine: a derived signal gates, it does not decide. The repair therefore asserts a
**positive and its opposite** — `PUSH BLOCKED` present **and** `PUSH REFUSED` absent — because only
the pair discriminates.

**The reusable test: before trusting a signal, ask what ELSE produces the same value. If the answer
includes the failure you are trying to detect, the signal is not evidence.**

## 4 — Standing state, unchanged

- **Delivering nothing further until the gate returns on `ab2e55b0`.** No Option B work, no `q7`
  action, no new surface.
- Option B parked as a 9033-byte patch outside the repo; **`relay.py` in the tree untouched by this
  stream**; `q6` with the Principal.
- Work-repo commits this stream owns: `a9a000b2`, `16d86c93`, `5566f302`, `ab2e55b0`. All local,
  all explicit pathspec, none pushed.
- **No pytest or go test run on this host. No `zeo relay` or `zeo seat` invoked. No relay artifact
  created, deleted, repaired, promoted or registered.** Live tree digests unchanged from SOW-01 §5.6.

All decisions and ruling-requests this session are filed in this SOW chain: yes.
