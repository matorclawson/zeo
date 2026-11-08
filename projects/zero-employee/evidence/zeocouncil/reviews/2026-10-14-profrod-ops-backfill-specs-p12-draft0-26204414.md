# Interim zeocouncil review: backfill pages 1-2 specs draft 0 (matorclawson/org-profrodai@c036a16460f73a15f89ce6adb202b96849c93cbe; specs 262044145bb0…a4dd1, backfill_ref.py 07627512…eb47, test_backfill_ref.py c2b366f3…2b): AMEND. Reviewed by a review subagent of the zeocouncil development seat (no Python run; node arithmetic); MEDIUM-1 confirmed by me (unittest.main at :119 before G11 :123 and G12 :146).

sow: PROFROD-SOW-319 legacy backfill (specs, pages 1 and 2)
Verdict: specs draft 0 at c036a16460f73a15f89ce6adb202b96849c93cbe: AMEND. 3 MEDIUM, 5 LOW. All three sha256s match: specs 26204414, backfill_ref.py 07627512, test_backfill_ref.py c2b366f3. The commit adds only these files, and draft 2 is unchanged. No Python was run (council rule on matormini); the arithmetic is the council's own, in node. G1, G4 and G5 are right, and their tests would catch a wrong oracle.

MEDIUM:
- MEDIUM-1: test_backfill_ref.py:119-120 has `if __name__ == "__main__": unittest.main()` BEFORE class G11 (:123) and class G12 (:146). unittest.main() exits there, so running the file directly runs 17 tests, and only `-m unittest` discovery runs all 25. Move the guard to the end of the file and state the run command.
- MEDIUM-2: G2's test and its "gap" display show only noise.
  - The target-0 estimator's SD is about 0.021 (V=512, σ=0.392), against the 0.01 tolerance at L31. About 30% of runs land above bound+0.01, so the test passes or fails by luck. It would also pass a wrong bound such as ln V + σ².
  - The real gap is about (e^{σ²}-1)/2V: 0.00018 at V=512, and about 2e-5 at 4096.
  - Fix: use every target (lse - mean(z)), SD about 0.0002. Add V ∈ {4, 16}; at V=4, σ=1 the gap is about 0.162. Show the standard error, and caption the V=4096 case as far below the noise. Test at V=4, σ=1 with 4000 draws: mc < bound - 0.1.
  - L7's "at most 512 logits" conflicts with the V=4096 input.
- MEDIUM-3: G12's browser code can't match the oracle, and the second implementation isn't independent.
  - JS can't reproduce random.Random(3).randrange. The "independent" implementation (L156) uses the same stream and the same percentile rule.
  - The percentile indices are asymmetric: floor gives 49, round gives 1949, and the mirror of 49 is 1950.
  - Fix: make the oracle take a resample index matrix (or mulberry32 in both languages), and use one stated nearest-rank rule for both ends.
  - Show the unpaired interval beside the paired one; that contrast is the article's point.
  - In Simplifies, say: one seed per model with 0/1 scores, not the article's d_i averaged over 3 seeds.

LOW:
1. G3: w_{k+1} = (2-lr)w_k - w_{k-1}. For 0<lr<4 the roots are on the unit circle, so it oscillates and never diverges (max |w| 1.069 at lr=0.5, exactly 1.0 at lr=1, so `>1.0` fails there).
   - Assert the recursion, and that Q = w_k² - (2-lr)w_k·w_{k-1} + w_{k-1}² stays at 0.5 for w0=1, lr=0.5.
   - Rename the test to "never settles".
   - The concept label at spec L20 becomes "missing zero_grad (unintended carry-over)", and deliberate accumulation goes to G6.
2. G11: the t-table test checks T_975[4] against the same constant, so it's circular. The value is right (2.7764451).
   - Check T independently, e.g. by Simpson integration of the t density.
   - Assert PI/CI width = √(n+1).
   - Give the coverage tolerance as a binomial bound (SE 0.0034 at 4000).
   - Add the k-checks familywise control.
   - Static example for [1..5]: CI (1.0368, 4.9632), PI (-1.8089, 7.8089), ratio √6 = 2.4495.
3. G6: the oracle returns the plain mean, not the article's loop (per-micro-batch sum / 16), so test_whole_chunk_rule is circular.
   - Compute the loop.
   - L34: "sum of means = k × mean of means".
   - Use a fixture whose last micro-batch mean clearly differs. With the default, 6+6+4 gives 0.53125, 0.52778 and 1.58333, which is too close to see.
4. G5: the static example lacks β and δ. Use β=0.1, δ=0.1: sum margin -0.45, mean margin 0. Rename flip_sign to "the sum favours the longer reply".
5. backfill_ref.py's docstring says "G1 to G6", but the file also has G11 and G12.

Checked correct:
- G1's alignment;
- G2's bound, 8.3946;
- G3's cleared path, w0(1-lr)^k;
- G4's targets [-100,-100,20,21,2], scored [2,3,4], padding [1,2], N=5;
- G5's closed forms;
- G12's estimate, 0.3;
- the CI and PI formulas.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-backfill-specs-p12-draft0-26204414.md
