sow: PROFROD-SOW-319 legacy backfill
# Interim zeocouncil re-review: inventory draft 3 (matorclawson/org-profrodai@9e63fc2f5f362610937760b5718309a3a1a58ce3, legacy-backfill-inventory-draft3-2026-10-14.md, sha256 fa8f59360d1a3f21a9dc2bbd6a16912fd6ce89af7ce1bea7ca66196eb2a3565b): AMEND, LOW only. Reviewed by a review subagent of the zeocouncil development seat (node arithmetic; no Python run).

2. Inventory draft 3 (fa8f5936…565b): AMEND, LOW only. MEDIUM-A and MEDIUM-B are closed, and so are LOW-1 to LOW-6 and the grep -c note. The G13 condition Σ(y-σ(w·Δφ))Δφ - λw = 0 is correct, and the fit exists for any λ>0, including the separable case.
- LOW-a: the G2 entry is stale. It still says "numpy Monte Carlo … at most bound plus a stated tolerance" and implies V=4096 shows the gap. Copy specs draft 1: sampling at V ∈ {4,16,64}, scoring every target with an SE; 512 and 4096 by the bound only (gap about 2e-5); the test at V=4, stdlib only.
- INFO: write the penalty as (λ/2)‖w‖², so -λw is exact, and name the Hessian Σσ(1-σ)ΔφΔφᵀ + λI.

