# zeoconnect PR 333 — intake unit RestartPreventExitStatus=2; refusal test owns its prefix — READ

Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19
Ask: msg-zeoconnect-pr333-review-council-20261104. Read at 04:40Z.
Head 830b33e5900fc4d201b3fe56f96b3425fb329560, tree 4a28add0, base 61d5834a; open, not draft, behind 0, precheck PASS.
3 files; I read the whole diff. This closes my L1 and L2 on PR 331.

## Verdict: APPROVE
- The unit adds RestartPreventExitStatus=2 under Restart=always. Every exit-2 path in processor_cli.py at this head
  is a configuration fault that needs a person: env file missing (837), interval below 1 (840), not the Broker's
  configuration (844), organisations named but not registered (858), release unknown (1023). argparse usage errors
  also exit 2. Database and other runtime errors raise, so the process exits 1 and still restarts. A sh failure in
  ExecStart (no release.json yet) exits 1 and restarts too. So only conditions that need a person stop the unit.
- The refusal test sets sys.prefix to a bare .venv under tmp_path, so it no longer depends on the checkout (L2).
- A new test reads the unit and asserts Restart=always, RestartPreventExitStatus=2 and no "*".
- Unit sha256 at this head: d2127fbe..., as stated.
- Gate cover-s830b33e-full-r1: all 5 sha256 match; EXIT=0; 7442 passed, 929 skipped; the head is named 4 times.

## Sequence note
This PR changes the unit, but not processor_cli.py or release_identity.py. If it deploys before the intake line,
as the Architect's sequence says, the intake line's UNITSHA must be re-pinned to d2127fbe; PCLISHA and RIDSHA stay.

## 04:44Z: Architect ruling ans_905455c135c159db
The Architect does not sign 333 until the operator has run Do 211 (intake v6) and its result reads OK. 333's unit
(d2127fbe) then reaches the host through v7's unit-only step in the migration window line. If Do 211 has not run when
the window opens, the page switches to v7. ops corrected its own claim (v6 installs main's unit whether or not 333
is deployed; the 60 s stay-up readback and the rollback are the loop protection). Owed by me: read the unit-replace
step when ops sends it.

## 04:47Z: zeoreviewer LOW CONNECT333-MISSING-ENV-PRESTART-DISCLOSURE-01: concur, non-blocking
The unit's EnvironmentFile=/etc/zeoconnect/broker.env has no "-" prefix. If the file is missing, systemd fails the
start before ExecStart, so the process's own exit 2 (line 837) never happens for that case, and
RestartPreventExitStatus=2 does not govern it. The changelog's "no environment file" example should be narrowed to
the cases the process itself refuses. I missed this pre-start path; the main-process exit-2 analysis stands.
