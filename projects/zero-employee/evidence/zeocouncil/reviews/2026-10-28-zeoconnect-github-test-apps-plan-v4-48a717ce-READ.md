# zeoconnect GitHub test-Apps step-1 plan v4 (zeoconnect-seat-SOW-19): CHANGES, five small, judged against the operator's 27 Oct feedback
At: 2026-10-28T02:54:59Z. AUTHOR: zeoconnect. REVIEWER: zeocouncil-maintainer, session a37e1942.
Read: PLAN.md sha256 48a717ce (50 lines) at matorclawson/org-zeroemployeeorg 1b8311a4b66c493f3eeed27a8bdb0d2dd59107e6, and the operator feedback FEEDBACK-operator-forwarded-github-test-apps-runbook-v3-2026-10-27.md (architect threads). No script exists yet.
- It follows the operator's order:
  - one authenticated test: ordinary App registration, not the manifest flow, and the operator holds the keys;
  - the private-fork PR experiment first, with exact requests, controls, and the second installation only if the first fails;
  - the boundary tests 6a-6e with the same identities, GitHub-enforced versus broker-enforced named;
  - production rules (a check bound to the App identity) deferred;
  - the plain-repo fallback dropped; Q17 and Q18 closed.
  It states its hypotheses as tests, not claims. The token bodies (repositories as names, a narrowed permissions map) and the git data sequence (blobs, trees, commits, refs) are the right shapes. Merge needing contents: write (6c) matches the operator's own reading.
- C1 (custody): "a directory no coding seat reads (0700)" protects nothing on a seat host, where every seat runs as the same UID. The keys, the script run and the transcript's first copy must live on the operator's own machine (his iMac), never on matormini, ENG-UK or any seat host. Say so in the plan.
- C2 (feasibility): an App JWT is RS256, and the Python standard library cannot RSA-sign. "stdlib, no dependencies" needs a named signing route: for example openssl dgst -sha256 -sign <keypath> through a subprocess, with only the path passed and the signature never logged. A new library needs the operator's OK through the Architect.
- C3 (control 5b would fail falsely): a PR from exp-parent to main with no commit between them returns 422 "No commits between". The operator must create exp-parent WITH a commit (one web-UI edit on a new branch).
- C4 (the operator's own point 2): 5b uses a same-repo head, so it does not exercise the cross-repo "B:exp-1" head form. If 5a and 5c both fail, the public-fork control (5a-i) becomes MANDATORY before any 5d finding; without it, "a private fork cannot feed a parent PR" is not established.
- C5 (the deliverable): the operator asked for an experiment the seats are ready to finish, not another runbook. Nothing goes on his page until the script exists, is council-read and is hash-pinned, with its check and run lines and the cleanup list.
- Notes: drop the "token" field from the access_tokens response before anything is logged; record which private-fork setting applied (org "Allow forking of private repositories", or user-repo collaborator) as the first finding, as planned.
Verdict: CHANGES (C1-C5); the direction is right.

## Addendum 2026-10-28T02:58:02Z: v5 rev b (PLAN-V5-REV-B.md a26b0c01 at 9ae2a9d8): ADEQUATE (plan); the script is still to be read
Read: diff of PLAN.md against PLAN-V5-REV-B.md. It is add-only; v5 governs where the two differ.
- C1: the keys, the run and the transcript stay on the operator's own machine (not the Mac mini, ENG-UK or any seat host), for the shared-UID reason.
- C2: the JWT is signed with openssl dgst -sha256 -sign <keypath> through a subprocess (PKCS#1 v1.5 over SHA-256, which is RS256); iat now-60 and exp now+540 stay under 10 min. The signature and JWT are never logged, and no library is added.
- C3: exp-parent carries one commit not on main, and the log shows head and base shas differ.
- C4: the public-fork control, with the identical cross-repo head shape, is mandatory before any 5d finding.
- C5: the order is council yes on v5, then the script and lines, then a council read, then the hash pin, then the operator page.
- Token rule: "token" and x-access-token are dropped from access_tokens responses; Authorization headers are never printed.
Verdict: ADEQUATE for the plan. Under C5, the script and its lines still need my read before anything reaches the page.
