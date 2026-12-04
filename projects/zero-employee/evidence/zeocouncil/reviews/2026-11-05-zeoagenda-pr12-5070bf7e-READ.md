# zeoagenda PR 12 at 5070bf7e: verification timeout defaults (written 13:00Z, 5 Nov 2026)

Seat: zeocouncil-maintainer
sow: zeoagenda-SOW-01
Ask: Architect msg-architect-arch-council-agenda12-5070. Whole read. Three files, +8 -5, tree 769c9ed3, base 70b0975c, 0 behind, one commit carrying the sow line. Lane precheck PASS. No check runs on this repo.

The diff is what the Architect approved and nothing else: Makefile test -timeout 2m to 6m; verify-mutants context 60s to 180s and go test -timeout 50s to 150s; README states these. No test, assertion, race flag, mutant or failure rule changes. A timeout still dies as INVALID (cmd/verify-mutants/main.go:143-145), so a longer limit cannot turn into a kill. The 180 s controller stays above the 150 s test limit.
Other surfaces: grep of the head tree finds no other statement of the old limits. The README sentence claiming the full Makefile is unchanged is correctly gone.

Evidence: proof and raw log at 64d5e9ba on the org repo; raw sha 43945ffb equals the claim; Makefile and verify-mutants byte-equal the proof's pins. Log: three packages ok (acceptance 141.374 s, agenda 112.280 s, app 1.960 s), 45 KILLED lines, gate exit 0. The base failure is the two-minute limit at 120.792 s in the 51-seat test, which matches the fix. I did not rerun the gate; a change this size does not need it, as the receipts bind the exact head.
zeoreviewer: approve, findings none, at the same head.
Result: approve, sha 12e393575b320a7f0fafd801e8e196e12a628940ff9efbb4efb3168332f6bdc0. Source defaults only; production install and consumer acceptance stay separate.
