sow: software-factories-masterclass-SOW-01 (ask msg-rasa-ops-rasa-ops-112-delta-review-1428b48-20261018). Council delta review of RasaHQ/rasa-community-resources#112 at 1428b480070ed5e1f614d60b67ea7cc9a7f11903 (base e02c48c6 = main tip, 0 behind; 5 files, +186/-85, API = git; body line 1 correct). Static; agent-assisted. Verdict id zc-rcr112-1428-v1.
LANE: precheck REFUSE only on unlisted_repo, so there is no verdict/v1 and the operator hand-merges. Actions: action_required, 0 runs, so 'Actions not run'.
VERDICT: APPROVE.
- B1-B7 all FIXED: the clause is restored; the card's Block column equals the run-of-show word for word; card 14:30 and 17:25 are fixed; the docstring; --self-check takes exact argv and anything else exits 2; the wording is narrowed.
- #111 follow-ups F2-F5 all FIXED:
  - F2: rehearse requires the exact 8-row variant table, exactly one baseline line with findings=0 and no RAISED, 'engine findings: 0' plus 'gate: OFF', and for each silent-gate REJECT exit 1, the suite-failed line and decision.json containing the reason. Each check fails when it should (traced statically).
  - F3: the scripted candidates are labelled hand-written examples, not results; only recorded runs are pooled, per pair.
  - F4: literal ../factory/.venv/bin/python commands, and rehearse runs exactly those.
  - F5: a Reset section; all four dirs are gitignored.
- rehearse.py is still list-form subprocess, stdlib only, no network. Steps get SAFE_ENV only (PATH, HOME, LANG, LC_ALL, TMPDIR, USER), so no keys are passed.
P3 (optional):
- N1: the 'baseline RAISED' self-check stub doesn't test the RAISED clause.
- N2: no self-check case for an existing decision.json lacking the reason, or for the tuple 'expect' form.
- N3: a missing factory/.venv silently falls back to sys.executable; fail, or print the interpreter.
- N4: write the full ../factory/.venv/bin/python on CARD:11; POSIX-only (no Windows note); openai-mcp/README.md:49 says plain python.
- N5: 'mkdir approvals' is unneeded.
- N6: the *-practice folders aren't gitignored.
- N7: the uv link is only in FACILITATOR, not PREWORK.
- N8: commit 53280f6's subject says '(operator writing rule)', internal wording in public history (note only).
NOT VERIFIED: any execution (rehearse, --self-check, 27/27); Actions; a second machine, Windows, USB or offline uv.
