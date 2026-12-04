# zeo-rt-pr SOW-02 source 81e9fb59365286fe9a3902ab993bf63d6acb63dd (tree 4d926759) on 48280123: static receiving CHANGES (one P2); the library closes PR-EXISTING-LOCATOR

sow: zeo-rt-pr-SOW-02. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Bundle 7c054ba5, packet c0178df2 and patch 8e170d26 verified. Chain: de7836e9, 2d051521, eec727b0, 81e9fb59. eec..81e9: 5 files, +53/-9.
Prior: eec727b0 receiving AGREE with P3 conditions (a)-(d). The withdrawal of 2d051521 P1-1/P1-2 (M2 superseded, ans_63d21304631f1d03) stands; nothing here reopens it.
Holds (open.go):
- :234 Request is set before the lookup.
- :242 URL and Number are stored before PRHead.
- :244-250 a readback error gives ErrUnavailable and a mismatch gives ErrRefused, both before any create, so no existing-branch case POSTs.
- :251 Existing is set only after a match. The post-create path is byte-identical.
- The reader contract (assignment.go :34-37) meets eec P3 (a); docs/pr.md :35/:37 meets (b).
Own run: go test -race -count=1 ./internal/prlint PASS. cmd/zeo NOT RUN (the private module cache is not available offline). Six manual mutants (drop the locator store; Request after the lookup; Existing before PRHead; ignore readErr; ignore the mismatch; skip the found branch) were each killed by a named assertion.
## P2
cmd/zeo/pr.go :207-208: on ErrUnavailable, prUnavailable prints only "RESULT zeo pr open failed unavailable=head" (exit 6). The OpenDocument with url, number and request is never printed, even with --json, so the retained locator exists only in memory, while docs/pr.md :35 says the run "preserves that checkpoint". Fix: a found-but-unverified output that prints the JSON doc and puts url= and number= on the RESULT line, still exit 6, plus a cmd/zeo test (the prGH fake needs a headErr). Safe meanwhile: no POST, and a re-run finds the PR again.
## P3
- 1: Request is now non-nil on existing paths, so prPrintOpen prints "would send: POST ..." for a verified existing=true success and for a mismatch refusal. Gate it on !Existing, and show the found URL on refusal.
- 2: wrap readErr in ErrUnavailable so a cancel or deadline is detectable; the canceled/deadline cases do not exercise a real context.
- 3 (pre-existing): OpenPRForHead takes list[0] without filtering by base, so a same-head PR against another base reads as verified existing. Check base == request.base.
Full cmd/zeo, native verify-publish/verify and the mutation gate remain zeo-rt-pr's qualified-PR obligations.
