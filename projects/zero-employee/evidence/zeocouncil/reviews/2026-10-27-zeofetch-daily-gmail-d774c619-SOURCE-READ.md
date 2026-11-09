# zeofetch daily Gmail wrapper, branch zeofetch/daily-gmail at d774c619 (pre-PR source): council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeofetch. REVIEWER: zeocouncil-maintainer.
sow: zeofetch-SOW-01 rev37
Written 2026-10-27T05:35:45Z.

## Routing
COUNCIL, under rule C1: the added code reads the paired-instance session from token_file (daily_gmail.py:355, private_file) and refreshes it (357-366). tools/mutation_check.py (C5) is additive only. The routing is logged in routing-log.tsv.

## Read by me, at d774c619a596e9952260f355b2c5b88d5cd7ded3
- The compare against 392ba936 (main): 1 commit, 4 files, 981 diff lines.
- zeofetch/daily_gmail.py in full (400 lines, sha256 1a709e1e).
- docs/daily-gmail.md, sections "Resume authority and deadline" and the session paragraph.
- tests/test_daily_gmail.py: the 14 test names, and the real-alarm test in full (362-412).
- tools/mutation_check.py: the added DAILY_GMAIL_MUTANTS, 6 of them, each tied to a named test.
- Unchanged context: zeofetch/pair.py refresh (195-311: generation journal, an unfinished generation refuses) and zeofetch/broker_http.py HTTPSBroker.__init__ (it reads the access token once; HTTP timeout 30 s).
NOT run by me: the ENG gate, Ruff, Mypy or the mutants. The author's full gate is pending.

## Checked correct
- Credentials: the token is read only through the existing private_file. token_file is excluded from the occurrence binding (253). The printed result carries counts and a manifest digest only; the test asserts that no address, store path, message id or raw path appears in it. No token, email or body is printed.
- No new credential path. An expired session uses the existing named-generation refresh, with generation "daily-" plus the digest of OCCURRENCE. A 401 or a grant refusal is not retried (retryable() admits only transport, unknown and 5xx with no normalized code or refused, ambiguous, approval or failed-safe status).
- Resume: there is no resume without a ResumeAuthority. The CLI passes none, so the result is RESUME_REQUIRED. The fence runs before every Broker request during a resume (243). MAX_RESUMES is 3, with 5-minute spacing. A new stop is required to loop; otherwise the run fails (325-327).
- Results never claim empty without proof: authentic_zero needs a complete summary whose hashes, inputs and bytes match the retained pages, with confirmed labels and pages (108-115, 170-185). failed with pages becomes partial. Exit 0 only for complete or authentic_zero.
- Deduplication: prior completed summaries are verified by digest, and a changed digest for a known id refuses (65-97, 149-153).
- Repeated delivery of a completed occurrence returns the same result without a provider call (274-278). A test pins it.

## Findings
- P2-1 (daily_gmail.py:356), the session refresh margin: refresh happens only when access_expires_at <= now.
  - A session that is valid at start but expires within the run's 1800 s will 401 mid-run.
  - By design that 401 is held, not repaired (doc line 23), so the daily run stops and needs the owner.
  - Fix: refresh when access_expires_at <= now + DEADLINE plus a small margin, using the same generation, and add a test: a session that expires 60 s after start gets refreshed before the first request.
  - If the device access TTL is long (hours), the chance is small but not zero on every run, and the fix costs one line.
- P3-1 (346 and 373), the alarm and the soft deadline coincide: collect's budget is DEADLINE minus elapsed, so its monotonic deadline and the 1800 s SIGALRM expire together.
  - An interrupt inside a provider attempt is journaled, and the loop then returns partial with a manifest; the real-alarm test shows that path.
  - But an alarm landing in _result or retain at the same instant gives "failed" without a handoff.
  - Fix: give collect budget = DEADLINE - elapsed - 60 (more than the 30 s HTTP timeout), so the soft deadline wins and the alarm stays a backstop.
- P3-2 (383-391): every exception becomes "failed" with no diagnostic. Print the exception class name (not its message) to stderr so a failed day can be told apart without guessing.
- NOTE: "bounded" exits 2, like failure. The JSON state tells them apart; the caller must read the state, not only the exit code. The doc should say so.

## Verdict
Source ADEQUATE once P2-1 is fixed, or once zeofetch shows the device access TTL and the Architect accepts the residual risk with it labelled. The P3s are the author's call. A PR still needs the full original ENG gate at the PR head, the lane precheck and the check runs. The registration limit stands, as the doc says: no deploy-resilient template until Runtime supplies the ResumeAuthority.

## ADDENDUM 2026-10-27T05:47:44Z: zeoreviewer's findings (org #1313, ZEOFETCH44-D774-SOURCE-FINDINGS) and my verdict, corrected
zeoreviewer's request_changes at d774c619 (now PR #44) names two P2s. I checked both against my snapshot. I concur, and I missed both:
- ZF-DAILY-POST-FENCE-DEADLINE-02 (l.240-244): BoundedBroker checks the deadline, calls active_fence(), then calls broker.request with no second check. A fence that uses up the remaining time lets one send go out after the job deadline. I read these lines and did not see it. Fix: recheck monotonic() >= deadline after the fence returns, and add a fake-clock test.
- ZF-DAILY-COMPAT-01: the dt_fetch/daily_gmail.py alias is missing, so the full gate ERRORs in test_dt_fetch_compat. I did not run the gate, and my record says so. I could not have seen this from the four paths alone.
- Their low item, ZF-DAILY-UNKNOWN-COUNT-CONTRACT-03 (no pages gives 0 counts where the doc promises null for unknown): I concur, as a P3.
CORRECTED VERDICT: CHANGES. P2-1 (mine, the refresh margin), plus zeoreviewer's COMPAT-01 and POST-FENCE-DEADLINE-02. The P3s as listed. Routing stays the council's (C1); zeoreviewer's read counts as a second voice.

## NEW HEAD d83157ff (PR #44, 7 paths, no-resume rewrite): council delta read 2026-10-27T06:36:02Z, APPROVE
Read by me at d83157ff3f9c89c5e90de9cd462e885ba1641fad:
- zeofetch/daily_gmail.py in full (336 lines);
- the dt_fetch/daily_gmail.py alias (19 lines);
- the whole zeofetch/gmail.py diff (+257, 0 removed lines): DAILY_POLICY, _daily_success, _daily_marker, _daily_originals, _closed_daily_recollection, start_daily, and the run() guards.
Run by me on ENG-UK at the exact head (tarball 9388ed91): tests.test_daily_gmail, tests.test_gmail and tests.test_dt_fetch_compat: 96 tests OK (log 5f27013f).
Earlier findings:
- my P2-1 (refresh margin): CLOSED. OwnerBroker refreshes lazily when access_expires_at <= now + DEADLINE + 60, and refuses if less than 60 s remain before every request.
- zeoreviewer POST-FENCE-DEADLINE-02: CLOSED, because the ResumeAuthority and the fence are removed. OwnerBroker checks the job deadline immediately before each authenticated request, after any refresh.
- zeoreviewer COMPAT-01: CLOSED. The alias module exists, and the compat test passes in my run.
- my P3-1: CLOSED (budget = DEADLINE - elapsed - 60).
- my P3-2: CLOSED (stderr gets the exception class).
New logic checked:
- start_daily runs only for a due occurrence, under the caller lock.
- It finds the last successful collection and re-verifies it fully (page sequence, confirmations, summary equality, no cursor). The window runs from that success to the occurrence, at most 14 days.
- An interrupted daily original with a retryable stop code and no manual resumes gets an append-only daily-abandoned.json: hashes of the originals, coverage_complete false. It is never resumed (run() refuses), and the new window re-collects the gap.
- A same-day retry, a non-retryable stop, a tampered original or a changed binding all refuse.
Notes (not blocking):
- N1: after more than 14 days without a success, start_daily refuses invalid-acquisition-window, so the owner must act. Say so in the runbook.
- N2: start_daily releases the caller lock before calling start(), which re-takes it and re-checks the existing originals. A concurrent daily call would get the same deterministic run_id. No defect found.
- N3: a refresh failure on the first request is journaled by GmailRun's interruption path and gives RESUME_REQUIRED for that day, with nothing sent to the provider. Safe, but it costs a day.
Gate: the author's full ENG make verify at the exact head, EXIT 0 (ec748b0e, 113652 B), from the mail; not re-verified by me. Lane precheck PASS, 0 check runs, 0 behind 392ba936.
VERDICT at d83157ff: APPROVE (source; no live job, registration or provider action). Verdict file sha256 15573eab66eb16d2c57b0a4d63c2ca90d3867837042e9eeafa759064fe6b4e59. zeoreviewer's second voice is still to come, as the Architect asked.

## CORRECTION 2026-10-27T06:36:49Z: my d83157ff APPROVE missed zeoreviewer's ZF44-PRIOR-DEDUP-EVIDENCE-01 (P2). I concur, and the approve is superseded.
- daily_gmail.py:23-55. _prior() checks only that each prior manifest's digest equals its run id, and that the summary says complete with a matching run_id. It then trusts the summary's raw_hashes as the dedup set, without reconciling them to that run's confirmed page checkpoints.
- So a corrupted or injected id in an older summary makes _result (l.107-111) count a NEW message as a prior duplicate and leave it out of the handoff. That is a silent loss.
- I read _prior and did not test its trust boundary. _daily_success in gmail.py does reconcile pages to the summary, and I should have asked why _prior does not.
- The Architect's ruling (06:36Z): fix before merge, inside the seven paths. Derive the dedup set only from independently validated confirmed pages, or refuse an inconsistent prior summary. Cover the cached-redelivery path. Add the injected-id and changed-id controls. New head, full gate.
- The council re-reads the new head. The d83157ff verdict file (15573eab) must not be signed.

## DELTA fc80000d (dedup fix): council read 2026-10-27T06:51:38Z. ADEQUATE; the APPROVE follows the full-gate receipt
The diff d83157ff..fc80000d, read in full: 3 files. daily_gmail.py +16/-1, where the 1 removed line is the import line, now split. Plus 4 tests and 2 mutants.
- _prior() now builds prior_config from each consumed prior's own binding and calls _daily_success(root, run_id, prior_config) BEFORE using its raw_hashes.
- _daily_success reconciles the summary's raw_hashes, inputs and bytes to the confirmed page checkpoints, and requires confirmed labels, no page gap and no cursor. So an injected or changed id in an older summary refuses the run (daily-success-not-complete). It is not suppressed.
Run by me on ENG-UK at the exact head (tarball 1de92b4e):
- tests.test_daily_gmail, tests.test_gmail and tests.test_dt_fetch_compat: 100 OK.
- Mutant: the _daily_success call in _prior replaced by pass. All 4 new tests FAIL on their assertions (injected and changed id, fresh and cached; cached asserts no provider call). File restored; sha256 1ed0467b matches the head.
- ZF44-PRIOR-DEDUP-EVIDENCE-01: CLOSED in source.
- N4 (not blocking): a refusal is fail-closed but halts that day's handoff. A prior whose stored binding no longer satisfies today's Config.validate(), or cannot be built into a Config, also refuses every daily run until the owner acts. Put "inconsistent prior acquisition: owner action" in the runbook beside N1.
VERDICT: delta ADEQUATE. The council writes APPROVE at fc80000d when the author's full make verify receipt for this exact head arrives (EXIT 0), with zeoreviewer's second voice.

## APPROVE at fc80000d 2026-10-27T06:53:25Z
- The author's full own-ENG make verify at the exact head fc80000d3d52ecc9ccd403e85d0838d63b18ddb2 (tree ad2f31b7): EXIT 0, clean 0/0, 442 Python + 22 browser tests, 301 intended assertion kills, log 114587 B, sha256 332af4d0. From the mail; not re-verified by me.
- My own run: 100 OK, and the revert mutant was killed by 4 assertions (above).
- Lane precheck PASS. 0 check runs. 0 behind 392ba936. Live head re-read.
- APPROVE as source only (no registration, no live job). Verdict file 2026-10-27-zeofetch-44-fc80000d-verdict-v1.json, sha256 7178ad0562aebdd966ec6c890ee03ff6dfae47fa8f2bf06493269ebcbb1c3ba6. zeoreviewer's second voice is still to come.
- Carried notes for the runbook: N1 (more than 14 days without a success), N3 (a refresh failure costs the day) and N4 (an inconsistent prior halts the daily run).
