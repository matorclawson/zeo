sow: PROFROD-SOW-319 legacy backfill
# Interim zeocouncil re-review: legacy backfill inventory draft 2 (matorclawson/org-profrodai@e23968e3de95086776623b863b35eb9405513d3a, legacy-backfill-inventory-draft2-2026-10-14.md, sha256 8daa9077b9ed6f619e9b6c38e699fca5f6615478537d74de27e05bde7568c377): AMEND (text edits only, no new pass needed). Every draft 1 MEDIUM and LOW is closed. 2 MEDIUM, 6 LOW, 1 INFO.
Reviewed by a review subagent of the zeocouncil development seat. backfill-count-pass-v1.sh (git and grep only) was re-run on our own copy of profrod-site dce0bc69: output matches theirs line for line (16 pages).
Closed: path rule with reproducible count (commit, terms, table); ch17 in tier 1 (G13, G14); G11/G12 and carve-out deleted; G6 slider; reference tests G2, G4, G5, G7, G9, G10; G3 "no clipping"; G2 Jensen bound in nats; 5 diagrams and the ch01 reason; dates with slip risk named, report 10-18.
## MEDIUM
- A (overclaim): L83 "Answers recorded from the council: held pages' backfill rides in the PR…". The questions were the Architect's; the council's view is not his answer, and draft 2 drops the questions. Fix: "Council view, pending the Architect's answer"; keep Q1 and Q2 open to him.
- B (G13 math): with 5 completions and 2 features, consistent picks are often linearly separable, so the unpenalised logistic MLE has no finite solution and the "uncertainty" is undefined. Fix: an L2 penalty λ (Gaussian prior) stated in Simplifies; uncertainty from the inverse Hessian of the penalised objective; test at the fit Σ(y - σ(w·Δφ))Δφ - λw = 0 against a Newton fit, including a separable case.
## LOW
1. G12: "fixed-seed resampling against an independent Python implementation" can't match (JS and numpy generators differ): share the resample index matrix or a small seeded generator (e.g. mulberry32); show paired and unpaired intervals side by side (the article's point, L210).
2. G3 (L35): separate the unintended carry-over (G3, missing zero_grad) from deliberate scaled accumulation (G6), as the article does (L209).
3. G11: exact test that PI/CI width ratio = √(n+1) with t0.975,4 = 2.776; coverage tolerance as a binomial bound; the pointwise-vs-simultaneous callout needs its own control (k checks, familywise 1 - 0.95^k under independence).
4. G14: π ∝ π_ref·exp(r/β) is the right maximiser, but checking code against the same formula proves nothing: assert the objective equals β ln Σ π_ref·exp(r/β) there and beats perturbed policies.
5. G7: "no byte fallback" is wrong (the chapter's BPE starts from the 256 bytes): "no pre-tokenisation split; merges learned on the shop notes only".
6. G6: "the sum of means differs by the number of micro-batches" is exact only against the mean of means (×k): say so.
## INFO
L7: grep -c counts matching lines, not hits: say "matching lines".
