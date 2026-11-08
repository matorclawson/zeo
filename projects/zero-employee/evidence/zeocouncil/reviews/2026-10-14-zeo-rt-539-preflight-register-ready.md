sow: zeo-rt#539 pre-flight (read-only, done 20:21Z)
SHORT ANSWER: #289's and #131's ready rows ARE gone (proven below). I can't list the register myself, but every open approved PR matches the candidates, with one false positive explained. A surplus row can't cause an effect: ready_gate dies at DRY RUN.
(1)/(2) What I can and can't read:
- /private/var/db/zeo-council is 0700 _zs-zeocouncil (plus an ACL), and rodbot has no supported read of register.jsonl. The only supported reader is the paste's own root observer (sudo as rodadmin). I didn't try any other way.
- So I ran a PROXY from GitHub: every OPEN PR in the 18 repos whose latest council/approve status was posted by mator-approver (creator 341600801) as success. The lane writes the register before posting success, so this approximates the ready rows for open PRs.
- Result: all 26 candidates in intended-candidates-v8.json (2b5add98) appear, at their exact heads. One extra: rodriveracom/zeocouncil #17 at 434444fe (a draft).
- It's a FALSE POSITIVE. That commit's success status carries receipt apr1-1414798797-18-434444fe…, which is #18's earlier head; #17 shares the commit. The register keys rows by repo#pr, and #18's row is the candidate at c844db4b. Nothing approved #17 itself.
(3) #289 and #131:
- installed serve is 56529d49 (`/usr/local/libexec/zeocouncil/zeocouncil version`);
- at 56529d49, completeWithdrawal writes register.Withdraw FIRST (lane.go:614), and only then posts the failure status (:627); a register error returns before the post;
- profrod-site #289 @42b9e815: the approver posted failure "withdrawn: changes requested by architect after approval" at 20:13:45Z, after the success at 19:27:32Z;
- zeoconnect #131 @e061cb2a: the same failure at 15:26:29Z, after the success at 00:27:22Z;
- so both registers' last word for those PRs is withdrawn, and the observer's ready projection (last event per repo#pr == ready) excludes them;
- "RegisterWrote false" is the known misreport: the withdraw path doesn't report its own register write (the fix stacked after #19).
Residual I can't close:
- serve 56529d49 writes no "merged" register event, and I found no writer in its non-test code. So a lane-approved PR that later merged or closed keeps a ready row, unless something else wrote merged or withdrawn (the merger via the ACL? the A1 copy?). I can't see that.
- 31 PRs closed since 2026-10-12 20:00Z still carry approver success statuses (zeoconnect #97-#125, zeoapp #88/#89, zeocore #120/#125, zeonewsroom #39/#40, zeomessenger #35, zero-employee #248, among others). All of them closed BEFORE today's candidate list was cut from a live register read, and none is in it. That suggests their rows weren't ready then, but it's inference, not a read.
Why releasing is still safe on this point: ready_gate (controller :490) runs after "DRY RUN: no GitHub changes yet" and BEFORE MERGE-LISTED-HEADS and before any write. Any surplus row dies with surplus-or-unreadable-register-ready, giving REFUSED with no GitHub effect; the cost is one attended session and one token. The supported way to clear a row is what you did: a signed request_changes through submit, which writes withdrawn. Nothing needs clearing for #289 or #131.
Recommendation: from the council's side, #289 and #131 are no reason to hold the page. If you want certainty about surplus before he sits down, the only exact list is the register's owner reading it (the root observer as rodadmin, or _zs-zeocouncil). The paste prints it at DRY RUN anyway, before any write.
