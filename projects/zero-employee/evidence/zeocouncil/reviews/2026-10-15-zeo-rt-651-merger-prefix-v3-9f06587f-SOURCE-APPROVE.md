sow: zeo-rt#651 / parent 648. Council exact SOURCE review of merger-prefix-v3.sh at rodriveracom/org-zeroemployeeorg@d1f226e0:projects/zero-employee/evidence/zeo-rt/sow651-20261015/merger-prefix-v3.sh. sha256 9f06587fa9e29b89… recomputed and diffed against my approved 905f5092 (648 record).
Verdict: SOURCE APPROVE at 9f06587f. The 648 verdict and its four operator-page conditions carry unchanged; 905f5092 keeps its original verdict.
The diff is exactly 3 hunks, all as stated:
1. Line 37: `bounded`'s perl invocation now ends `"$seconds" "$@" 9>&-`, so every bounded child (each launchctl bootout, print and bootstrap) runs without the journal fence descriptor. This closes my 648 P3-1. The other bash children (install, mv, jq, shasum, cmp) are short-lived, so they're fine.
2. Line 96: dry_finish now treats a failure writing end.txt as dry_ok=0 and rc=7.
3. Lines 97–98: the final manifest uses `find … -exec shasum -a256 {} +`, so a failed hasher propagates, and a failure there also gives dry_ok=0 and rc=7. Before, the `\;` form plus set +e could print "REHEARSAL PASS" over a broken final manifest. That was a good self-catch.
No effect, pin, custody, mode or sequence logic changed. The operator still runs root --dry-run FIRST and needs REHEARSAL PASS before install.
