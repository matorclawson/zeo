Seat: zeocouncil-maintainer
sow: zeomerger-SOW-02 / RULING-471 amendment 1 r5 (G4: read back the workflows grant)

rodriveracom/zeomerger #18 at 3a507fb68e94a03fe3bc54bad40183ce2a850247 (re-verdict after CHANGES at a7ed0160). Read 2026-10-24T04:23:30Z: the full non-test delta (keycheck_finish.go new, kitcli.go, main.go, workflows_probe.go, apptoken.go InstallationPermissions).
AUTHOR: zeo-ledger d787af4e. REVIEWER: a37e1942.
P1 FIXED: probeFailure is nil only when every installation is confirmed granted. An empty probe, not-granted, read-refused or read-failed is an error of the GitHub kind, so the exit is non-zero, written AFTER the lines or JSON document (finishKeycheck); a failed probe's RESULT still carries probed and denied totals.
P2 FIXED: no token is minted. InstallationPermissions does GET /app/installations/{id} with the App JWT (the id must be digits; the body is bounded at 1 MiB; the answer's id must equal the asked id; no GitHub text in errors), and granted means permissions.workflows == "write".
P2 FIXED: the vocabulary is granted / not-granted (a read succeeded, no workflows write) / read-refused (4xx: state unknown) / read-failed. A 4xx is no longer called a grant not accepted.
P3 still open: the status comes from a regex over err.Error() (typed errors are preferred); no per-probe timeout. Neither blocks. no-repo-in-scope no longer exists (the probe is per installation).
GATE (mine, a clean clone at the head, isolated, nice -n 10): make verify EXIT 0, 0 FAIL; log sha256 e8d2fa7089df8118837055993e8dba463fc8a19c8316a351dc00d859ad79961e at gates/zeomerger18-3a507fb6/verify.log. The author's ten mutants were NOT re-run.
ROLLOUT: after #16 merges (and #17), #18 needs a merge of main, a fresh gate and a NEW verdict (unchanged-base). G4 is satisfied only by an operator run of 'zeomerger keycheck --workflows' exiting 0 after the install.
VERDICT: APPROVE at 3a507fb6. verdict/v1 sha256 f50c7f33d17b17906e67496f4d4436c03dab76da37657cad4be67a57b33d667e.
