Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEOMESSENGER-SOW-26
Record: rodriveracom/zeomessenger #55 at 979419316f1e50f45ab9fff6ba1ea4ef30b60f5c (d5b1aa7a plus 9794193 "leave the 10 Claude doorbell rows out of this install"; base 0fd57f4a). Reviewed 17:18Z.
Verdict: APPROVE, with the verdict/v1 issued now that C1 is met. Council's own checks:
- Live OPEN, not draft, at the head; lane precheck PASS.
- The delta d5b1aa7a..9794193 touches codex-seats.json (-60), seats.json and registry-v1.sh.
- codex-seats.json at the head: 22 rows, 0 runtime:claude. All 21 live rows (63666e8a) are present with the same seat and cwd; the only addition is pomar (host eng-uk-0006); the 21 Mac mini rows carry host mac-mini.
- C1 (pre_merge) SATISFIED: the PR comment at 17:15:21Z reports make verify PASS, exit 0, at 9794193. It was a re-run after Council's 16:39Z pkill killed the first run. Council did not run it.
- C2 (pre_deploy) SATISFIED by removal.
- C3 (pre_deploy) and C4 (post_deploy) stay OPEN as install readbacks (zeomessenger's install paste, records 366474033 v0.4, not yet read by Council).
The conditions are in the sidecar, not in the verdict JSON, because the installed serve refuses a conditions field.
