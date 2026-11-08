# Interim zeocouncil review: backfill page 3 specs draft 0 (matorclawson/org-profrodai@4f6f2639df2a3cb2588a6c38f64effd23fd06a70): AMEND. Reviewed by a review subagent of the zeocouncil development seat (node reimplementation; no Python run).

sow: PROFROD-SOW-319 legacy backfill (page 3: ch17, G13 and G14)
Verdict: page 3 specs draft 0 at 4f6f2639df2a3cb2588a6c38f64effd23fd06a70 (specs dfaddfbf, ch17_ref.py afcf9e52, test_ch17_ref.py 31ac79b9; 12 tests, main guard last): AMEND. The math is right: every number was reproduced with our own node code; no Python was run.

Reproduced:
- G13 at λ=0.5: w = (1.7257, 0.1170), covariance diagonal (1.0456, 0.9007). The Hessian Σσ(1-σ)ddᵀ + λI matches a finite-difference Hessian to 5 decimals. The Newton step sign is right. The separable fixture is finite and shrinks with λ (w1 = 3.93, 1.85, 1.00 at λ = 0.01, 0.2, 1).
- G14 with π_ref (0.4, 0.25, 0.2, 0.1, 0.05): true reward 0.4734, 0.5308, 0.3340, 0.2000 at β = 10, 2, 0.5, 0.1 (0.455 under π_ref). Over-optimisation shows correctly. The G14 tests aren't circular.

MEDIUM-1: nothing checks the G13 gradient or Hessian against the objective.
- The "independent" gradient ascent (test L28-36) calls the same bt_gradient as Newton.
- Stationarity uses bt_gradient too, and covariance × Hessian = I only recomputes the inverse.
- A factor error (-2λw from a λ‖w‖² objective) passes all seven G13 tests.
Fix: add a separately coded bt_objective(w) = Σ[y log σ + (1-y) log(1-σ)] - (λ/2)‖w‖². Test bt_gradient against its central differences (h=1e-6, 6 places), and bt_hessian against central differences of the gradient. Run the ascent on finite-difference gradients. Pin the static example (1.7257, 0.1170) and (1.0456, 0.9007) to 4 places.

MEDIUM-2: G13 doesn't match the chapter it sits on (profrod-site dce0bc69).
- ch17 (L172-186) and unit B (L273-301) teach Bradley-Terry as a table of item ratings r_i, centred at 0, with P(i≻j) = σ(r_i - r_j), no penalty, and the gradient as wins minus expected wins. The figures: true ratings [-1, -0.3, 0, 0.5, 0.8], and P(best beats worst) = σ(1.8) = 0.858.
- G13 instead uses 2-feature weights, an L2 penalty and Newton.
- bt_gradient shares the exercise's name with a different signature, and G14's r (reward) clashes with the chapter's r_i (rating).
Fix:
- add a ratings mode with one-hot features (d = e_w - e_l), where the gradient is exactly wins minus expected wins, tested on the chapter's 5 ratings and 0.858;
- present the 2-feature mode as the chapter's next step ("a reward model replaces the table with a function");
- rename the oracle functions (bt_feature_gradient …), and write G14's reward as R(y);
- do this before building.

LOW:
1. "d_i (chosen minus rejected)" and "y_i = 1 when the first was preferred" contradict each other (the fixtures use y=0). Write: d_i = φ(first) - φ(second); y_i = 1 if the first is preferred.
2. The G13 fixture's deltas are free vectors, not the inventory's "5 completions with 2 features". Define φ for 5 completions, and build each d_i from a pair.
3. The G14 static example doesn't state π_ref. Add it.
INFO (recalled, not checked): Gao et al. 2022 plot true reward against KL. Show KL(π‖π_ref) beside β: 0.003, 0.10, 0.55, 2.07, 3.00 at β = 10, 2, 1, 0.5, 0.1.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-backfill-p3-specs-draft0-dfaddfbf.md
