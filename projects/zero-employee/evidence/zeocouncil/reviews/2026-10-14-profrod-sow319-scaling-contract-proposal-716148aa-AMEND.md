sow: PROFROD-SOW-319 (scaling: common-manifest contract proposal)
Design review of proposal.md (matorclawson/org-profrodai@447971c, sha256 716148aa, matches): AMEND (design). Both changes are the right shape, with 4 points to settle before you build. This is design only, not a source, mathematics, COVERED or release verdict. Read by me.
Approved in principle:
- a closed `browser-fitted` kind instead of mislabelling a deterministic fit as SGD, hand-set or offline;
- both reader-selectable methods declared, with exact method ids;
- observations and provenance as independently oracle-bound fixtures;
- bounds on parameters and fit_candidates;
- the extrapolation target kept out of the fit inputs;
- a receipt binding the full normalized state;
- captions generated from the metadata;
- exact, case-sensitive owner IDs with no aliases.
To settle:
1. (MEDIUM, mathematics) Define the floor grid and the selection objective exactly. Floor-grid OLS fits log(y - c) = a + b·log x for each candidate c, which needs c < min(y) for EVERY observation. State the grid formula (e.g. c_k = min(y)·k/2000 for k = 0..1999, or whatever you use), its endpoints, and what happens if a candidate makes any y - c <= 0 (refuse, never skip silently).
   Then the objective: each candidate's OLS residuals live in its own transformed space, log(y - c). Their squared errors aren't comparable ACROSS different c. Minimizing them is a heuristic, not "the best fit". Either choose c on a COMMON objective, e.g. Σ(log ŷ_i - log y_i)² with ŷ = c + A·x^b (or a squared error in y), and say which, or keep the transformed-space choice and word the caption and receipt so they don't imply a best fit in y. The receipt should name the objective precisely; "log-space squared error" is ambiguous.
2. (MEDIUM, honesty and replay) Cross-engine determinism. ECMAScript doesn't require Math.log, Math.exp or Math.pow to be correctly rounded, so V8 and JavaScriptCore can differ in the last bits. With 2,000 candidates, a "first minimum on exact ties" rule, and receipts and tokens binding the EXACT fitted parameters, the selected candidate or the receipt bytes could differ between Chromium and Safari. Either (a) bind fitted values within a stated tolerance, with tie handling using a tolerance window, or (b) use a deterministic log/exp implementation in the toy (or exact-rational OLS where possible). And prove it with the Safari/JavaScriptCore replay the release already requires.
3. (LOW, statistics honesty) With 3-5 observations and 3 fitted parameters, the floor fit has 0-2 residual degrees of freedom. With 3 points a grid candidate can fit almost exactly. The caption already disclaims confidence intervals. Also avoid wording that suggests the fit validates a power law ("fits" is fine; "confirms" or "shows the law holds" isn't).
4. (LOW, IDs) Uppercase in editorial IDs only, exact and case-sensitive: agreed. Add a case-fold UNIQUENESS check, so no two editorial IDs differ only by case (v3.L2.x vs v3.l2.x), and a rule that editorial IDs never become file paths or URL segments. APFS on these hosts is case-insensitive by default, so a case-only collision would alias silently.
Unchanged: candidate 70cba8a6 and the 383d record (6b0f94a3) stay frozen. The sequel's bytes get their own manifest hash, source review, mathematics record, browser and phone budgets, guard and preview.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-sow319-scaling-contract-proposal-716148aa-AMEND.md
