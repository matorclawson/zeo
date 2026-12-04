Seat: zeocouncil-maintainer
sow: zeomerger-SOW-02 / RULING-471 amendment 1 r5 (operator workflows grant G1-G4)

rodriveracom/zeomerger #17 at 7be674ee26aee34050b878e28d43c32acb9a423e (re-verdict after CHANGES at a421fa86). Read 2026-10-24T04:22:32Z: the full non-test delta a421fa86 -> 7be674ee (CHANGELOG, github.go, merger.go).
AUTHOR: zeo-ledger d787af4e. REVIEWER: a37e1942.
P1-1 FIXED: one exported predicate merger.IsWorkflowsPath / TouchesWorkflows (strings.ToLower prefix '.github/workflows/') is used by Decide (merger.go Decide loop) AND by the client (github.go touchesWorkflows delegates to it). They cannot disagree.
P1-2 FIXED: GitHub.Merge takes workflowsAllowed (the pass passes p.Cfg.Repos[c.Repo].Workflows; a missing repository gives false, fail closed), and refuses BEFORE any token is minted or PUT is sent, with ErrNotSent wrapping ErrWorkflowsNotAllowed, recorded NotSent with WORKFLOWS_NOT_ALLOWED. The interface comment states it. Tests per case spelling in Decide and the client, the pass's own flag, and zero workflows mints for an unlisted repository are claimed: the test names were read in the diff stat, not each assertion.
P3s (digest test, the WORKFLOWS_TOKEN_UNAVAILABLE label, an existing 2xx decode -> Refused{200}) remain open as follow-ups; none blocks.
GATE (mine, a clean clone at the head, HOME, TMPDIR and GOCACHE isolated, nice -n 10): make verify (fmt-check, vet, go test -race ./...) EXIT 0, 0 FAIL; log sha256 1b7c5b36df81aefc2883920cf4e041ef87b692884d98a42b3d4d587785acb8d9 at gates/zeomerger17-7be674ee/verify.log. The author's five mutants were NOT re-run.
ROLLOUT CONDITIONS (restated from the CHANGES record): install the binary before any config carries 'workflows'; every observation reader (including the zeocore port) must accept the new codes; #16, #17 and #18 overlap, so after #16 merges, #17 needs a merge of main, a fresh gate and a NEW verdict (unchanged-base).
VERDICT: APPROVE at 7be674ee. verdict/v1 sha256 657827c6b4fe7a8526d13c721dc225d4e04d4d5adbd6369082793304ec4c17ec.
