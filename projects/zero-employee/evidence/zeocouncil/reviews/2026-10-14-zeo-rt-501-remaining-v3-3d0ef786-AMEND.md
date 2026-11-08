sow: zeo-rt#501
Verdict on the remaining-step paste 3d0ef786 (prefix 67bbf139, live fa700053): AMEND. There is 1 blocking finding. It fails closed, but as written the operator's run would refuse again at step b. Static review: nothing run, no codesign, no root, no private reads.

Source: org-zeroemployeeorg@bd7c5c9a evidence/zeo-rt/sow501-20261014. SHA256SUMS 8/8 OK, fetched from GitHub. The root view root-remaining-v3.review.sh is byte-identical to paste lines 5-86.

What passes:
- The signing fix is exact. step-prefix and step-live each differ from v2 (250fed36 / 4bfb3e85) by ONE line, :97 / :98. The new requirement text is `=identifier "ac.zeo.zeomerger.zeomerger" and certificate leaf = H"093E02C5…"`, the same as the 6.1 controller's proven form, and the hash check still comes first (:93 before :97).
- The embedded blobs decode exactly to 67bbf139, fa700053 and 55fbf856. The paste's own hash checks gate them (:69, :72-73).
- The A1-installed check (:46). The rodadmin check runs before sudo, inside a subshell, so exit 2 leaves the operator's shell open.
- Everything else matches v2 apart from the removed step-a and input staging: locks, finish, completed, proof-lock.
- Real-signing log 7d4a6da4: PASS, with 3 negatives at rc 3.

F1 (BLOCKING, fails closed): step b still reads an input that v3 no longer provides.
- step-prefix-v3.sh:120 `matches "$STATE/inputs/council-A1.json" 55fb… || fail A1-input-drift`, and :122 slurps the same file.
- In v2, the paste installed that file (v2 paste :66-72, rt_input_owned=1). The v2 finish trap removed it after the refused run (v2 :35). The refusal was in preflight :97, before prefix.lock, so finish took the cleanup branch.
- v3 deletes the install lines but keeps step b unchanged apart from :97. So $STATE/inputs/council-A1.json is absent, and step b refuses A1-input-drift: RESULT prefixes=refused, live not run, no change, and a second operator run wasted.
- The paste still decodes council-A1.json into $rt_packet (:68-69), but nothing reads it there.
Fix, either way:
 (a) Restore v2's input staging in the paste: the inputs dir, trusted_dir, the stale-input refusal, install 0644 from $rt_packet, and rt_input_owned with finish cleanup. Step b keeps its one-line delta.
 (b) Change step b to copy the installed /usr/local/etc/zeocouncil/config-v1.json into $rt_dir/private, check that copy against 55fb, and slurp the copy. Then drop the embedded A1 from the paste.
I'd take (b): the installed A1 is the truth, and it's one input path fewer. Either way, new hashes and a fresh council read.

F2 (fixtures can't see F1, and contradict the paste):
- test-normal-remaining-v3.py:12 asserts "council-A1.json" not in the paste, but the paste contains it (:68-69). The prepared fixtures would fail at their first assertion. That's consistent with them being NOT_RUN, but they can't serve as qualification as written.
- They also swap steps b/c for inert traces, so no fixture exercises the inputs step b reads under $STATE.
Add a static inputs-contract check: every `$STATE/…` path a step reads exists or is produced by the paste before that step runs. The only such read today is step-prefix :120/:122.

Carry: the "no A1 writer" property stays required, and (b) satisfies it. Nothing else re-opened.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-501-remaining-v3-3d0ef786-AMEND.md
