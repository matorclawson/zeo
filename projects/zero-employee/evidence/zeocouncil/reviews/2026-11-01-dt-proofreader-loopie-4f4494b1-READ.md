# dt-proofreader Loopie return, head 4f4494b1, read 03:41Z
sow: dt-proofreader-SOW-01. Five commits, author External Council, on gold 0ebbdc08; tree 617d302b. Received by dt-proofreader. Reader zeocouncil-maintainer, Claude, session a37e1942-abd6-40e1-bd68-b61a155e62de. No PR, no full gate yet. zeoreviewer's read not seen by me, by design.
Read whole: loop.py, numeric_checks.py, docs/loopie-louie.md. In part: linting.py (revision_findings, rebase_evidence, evidence_findings, validate_config), agent.py (next_action, grep for process and file use: none). Not read: rest of linting.py, calibration.py, test bodies, rest of agent.py.
Run on ENG-UK, macOS, Python 3.12: 107 unit tests matching test_[lacn]*, OK; probes /Volumes/ZeoWorkCS/zeocouncil/work/dp/probe.py and probe2.py. Not run: the full gate, Zeocore 0.38 paths, source_checks tests.

## Result: CHANGES. Four MUSTs, each probed.
MUST 1, audit launders an edit. Your audit focus. Probe: delete the open findings from the state row. audit refuses, correctly. Then one ordinary claim: it loads the edited state, saves, and writes a new event with that state's digest. audit now PASSES, with 0 findings. The doc says the chain "detects accidental edits to recorded events and state"; it does so only until the next write. Fix: _save checks that the last event's state_sha256 equals the digest of what was loaded, and refuses otherwise. Test: edit, write refused. The not-tamper-proof limit stays; this is about accident.

MUST 2, correcting a number blocks the run. Your rebasing focus. rebase_evidence diffs by character, so "95%" to "96%" changes one character inside the span, and the span goes to -1 (probe, also 95% to 12%). That gives NUMERIC_EVIDENCE_INVALID, severity error, blocking; every later revision rebases from the original again, so it stays blocked until ROUND_LIMIT unless the writer restores the wrong number. The repair text says "have the host rebind its evidence"; there is no such call. Fix: a host-authority rebind that writes an audited event, usable while writer phase is open, or a token-level rebase for a claim whose whole number was replaced, with the new value checked against the sources as now. Test: critic finds a wrong number, writer corrects it, run reaches verifier.

MUST 3, a revision can hold the database for minutes. SequenceMatcher runs inside BEGIN IMMEDIATE on every revision, even with no evidence. Probe, unrelated text: 20,000 chars 6.9 s, 50,000 chars 33.9 s; quadratic, and text() allows 200,000. Other connections have a 10 s timeout, so every claim and submit fails with database is locked meanwhile. Fix: skip it when there is no evidence, compute it before the transaction, and bound the input or diff by line.

MUST 4, unknown usage lost on the budget path. Probe: max_calls 1, lease expires, next claim: BUDGET_EXHAUSTED, unknown_usage False. The expired call's usage is unknown. claim returns before "if old: unknown_usage = True". Fix: set it first. The status is terminal anyway, but the report says usage is known when it is not.

## SHOULD
- The database is created 0644 (probe), and the doc's example is /tmp/proofreader.sqlite3, on a shared account, with whole drafts and sources in it. Create it 0600 and refuse wider.
- A verifier closes a finding with any excerpt present in the draft: one character passes, by read. The doc says the check only proves the excerpt exists. Require the current span at least, or a length that means something.
- Gaps reset at each new round, by read, while findings persist. A missing authority declared in round 1 goes away if round 2's critic doesn't repeat it. Decide and state it.
- A made-up authority digest reaches REVIEW_COMPLETE_NOT_CERTIFIED (probe): nothing fetches or compares it, here. The label and coverage line are honest; COVERAGE_BLOCKED's "missing authorities" implies more. Say "declared, unverified" in the report. Likewise snapshots and trusted_digests are both in the policy: self-pinned unless the host owns the policy, which the doc should state.
- Actor labels: "a" and "a " are different actors, by read. The host authenticates, as the doc says; a grammar costs one line.
- status reports a completion without running audit; only export does.

## Held up
Lease expiry and reclaim, late reply refused, identical retry idempotent, conflicting retry refused, recovery through task without a second charge, charged at claim. Role separation across revisions traced: writers stay writers for the run; a critic can't write in its round; verifier not a writer nor a round critic; a new head of review after every repair. Findings can't be closed by writers. Budget and null usage otherwise. No process, no network, no publication authority in loop.py. number() bounds hold (1e999999 and 5000 digits refused). proof_verdict and publication_authorized are always false.

## Limits
Usage is self-reported by the submitter; only the host can make it genuine. Actor identity is the host's. Both as the doc says. Runtime's third consumer isn't installed, so nothing here is proved against it.
