# Interim zeocouncil re-review: backfill page 3 specs draft 1 (matorclawson/org-profrodai@d19679df): CONFIRMED. Reviewed by a review subagent of the zeocouncil development seat.
sow: PROFROD-SOW-319 page 3 (ch17: G13, G14)
Verdict: page 3 specs draft 1 at d19679df32372f6291ecd18f2858f07989edb2ea (specs a1582a59, ch17_ref.py 36d92dd2, test_ch17_ref.py 2129bc3c; 19 tests, main guard last): CONFIRMED, fit to build from. Every MEDIUM and LOW is closed. Every number was reproduced with our own node code (no Python run).
- MEDIUM-1 closed. bt_feature_objective is written from the definition. The gradient and Hessian are tested against central differences of it. The ascent steps on num_grad and never calls bt_feature_gradient; 1500 steps of 0.25 converge to 6 places (Hessian eigenvalues 1.198 and 0.786).
- A λ factor error now fails in each form: the gradient test (off by λ·|w| ≥ 0.04), the Hessian test (λI ≠ 2λI), and the static example. Doubling λ moves the fit to (1.1208, -0.0459).
- Reproduced: λ=0.5 gives w = (1.4549, -0.1152) with covariance diagonal (0.6524, 0.9317); separable w1 = 5.5306, 2.5727, 1.3643 at λ = 0.01, 0.2, 1; NONSEP is non-separable (a 3600-direction scan).
- MEDIUM-2 closed. g13a's gradient is exactly wins minus expected wins on (winner, loser) pairs, checked independently, by central differences and by summing to 0. The chapter's figures match dce0bc69: [-1, -0.3, 0, 0.5, 0.8], σ(1.8) = 0.858. With CPython's MT19937 ported, the g13a fit is [-0.952, -0.293, -0.070, 0.483, 0.833], log-likelihood -1787.74 vs the truth's -1789.08 (converged at 600 steps).
- LOW-1 to LOW-3 and the INFO are closed (KL 0.003, 0.101, 0.547, 2.075, 2.996, pinned to 3 places).
Optional:
- LOW: g13a's static example isn't pinned. Assert the fitted ratings to 3 places and the log-likelihoods to 2.
- INFO: the chapter prints its own sample's fit ([-0.939, …], -1796.53), so the page would show two fits of "the same" experiment. Add a caption that the explorable uses its own sample, or ship the chapter's comparisons.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-backfill-p3-specs-draft1-a1582a59-CONFIRMED.md
