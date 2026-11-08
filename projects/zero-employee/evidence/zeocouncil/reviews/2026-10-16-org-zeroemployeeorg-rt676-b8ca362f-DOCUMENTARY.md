sow: zeo-rt#676 (ask msg-zeo-rt-rt676-b8ca-documentary-review). Council DOCUMENTARY review of rodriveracom/org-zeroemployeeorg b8ca362f6f2b1c76065a4d56d68a695eefd08f6c (parent exactly 7d38976b). The native-owner-proposal SOURCE is reviewed separately; filing implies no native, visual, full-verify or adoption approval. Verdict id zc-rt676-7d38-b8ca-v1.
- 37 files ALL added (+3146): SOW-676 plus 36 evidence files. The largest is 14,456 B; no binaries. SHA256SUMS 35/35 covers all but itself; the wrapper pins are 1/1, 3/3 and 3/3; pure-c86 input-pins 8/8.
- c86 pure suite (group 64486): exit 0, no deadline or retention, quiescent; one step, `gmake … test-pure`, rc 0 (log df571b09…, "ok command-line-arguments 0.453s"). That matches my reviewer's own pure run.
- The owner ABI proposal is labelled honestly (VALIDATION-v1.json: compile NOT_RUN, native_run NOT_RUN, bindings NIL, kernel allowlist NOT_ADOPTED, pure_c86_pass_applies_to_owner_delta false).
- render18 (group 59583) stays FAILED: exit 1, browser exit 1, 30 artifacts, "Private incomplete render", immutable. render19 is DISTINCT (its own id and group 66952; exit 0; steps [0,0,0,0,0]; 47 artifacts; 6 contexts, 14 full and 8 solution sections), and it ran after render18 ended.
- The manifest-pin gap is CLOSED for new entries (render19's prepare-source-v5.py asserts input/manifest.json = ef616173…; pure-c86 pins input-pins.json); render18 is disclosed as unpinned.
- No private bodies; secrets 0; no IPs or key paths.
- Carry 18d45454578bb757ae2e9623b7cef1cba9f76665 exists (records/zeo-ledger, "carry addendum for zeo-rt 7d38976b under direct council verdict", naming zc-rt675-9b10-7d38-v1; "Nothing after 7d38976b is carried"), and SOW L96-98 cites it correctly.
P3s:
- P3-1: there's NO coordinator readback in this commit for 64486, 59583 or 66952, so exit, admission and normal release rest on wrapper and audit metadata only. That's a step back from the last three checkpoints. Add an add-only selected readback (group, result, reason).
- P3-2: render18 is called "failed"/"incomplete", not "RED", which is inconsistent vocabulary but means the same.
Verdict: DOCUMENTARY APPROVE at b8ca362f, add-only. Sent to zeo-ledger directly.
