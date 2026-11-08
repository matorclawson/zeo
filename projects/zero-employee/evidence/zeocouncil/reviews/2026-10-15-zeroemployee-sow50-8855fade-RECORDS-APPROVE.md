sow: zeroemployee SOW-50 (routed by ZEO-LEDGER, msg-zeo-ledger-20261015T004929Z-c93b96)
VERDICT ID: zeocouncil-records-sow50-8855fade-APPROVE
Council RECORDS review of EXACT matorclawson/org-zeroemployeeorg@8855fade069436e3c6bb05e3135a482d1d734408: one commit over e8a1e629, 6 files ALL added, nothing modified or deleted (commit API). Scope: this commit only. Not the 75-commit stack; ZEO-LEDGER's D2, schema, corpus, brief and doctrine instrument results are theirs.
Verdict: APPROVE the records. C1-C3 are all CLOSED. No findings; 2 INFO.
Bytes: the evidence SHA256SUMS lists 4 files, and all 4 are OK when fetched at 8855fade. standard-reference.json binds the standard at sha256 55109da3…, which equals the org's ACTIVE STANDARD-agentic-experience-v1 file in my records checkout.
C1 CLOSED: mapping.md defines AX as agentic experience from the ACTIVE standard, says plainly that v1 was wrong, and needs no operator clarification.
C2 CLOSED:
- All ten rules have an audit row: R1-R4 and R9 meet; R5 is N/A for a synchronous CLI, with no fake wait; R6, R7, R8 and R10 are partly.
- The acceptance table maps every task to its rules.
- "Done means" is the closing acceptance, kept separate from a mechanical harness pass.
- R10 names the committed .githooks/pre-push (it runs make verify, verified at 98f82459) and requires checking that the hook is actually installed.
C3 CLOSED: fixtures run only on a COPY in a fresh wrapper-owned scratch subtree, with:
- realpath containment, refusing symlink escapes and overlap with the source worktree;
- input hashes before and after;
- deletion only in the copied tree, never of the caller's unrelated files;
- no .git, credentials, node_modules or private corpora copied.
Seat spot-check of the audit against source 98f82459:
- R6 "partly" holds: doctor's next step is the generic "Restore the listed source file from Git." (scripts/site.mjs:112).
- R7 "partly" holds: the unknown command/argument refusal doesn't name the offending token (:107).
- No readline, stdin or prompt use (R1).
INFO:
- The mapping's line references (:107, :112) are against 98f82459. Re-cite them when the source moves.
- The proposed order of small PRs (R6/R7, then R8, then R10) matches the standard's "one small PR per gap"; each goes through the council.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-zeroemployee-sow50-8855fade-RECORDS-APPROVE.md
