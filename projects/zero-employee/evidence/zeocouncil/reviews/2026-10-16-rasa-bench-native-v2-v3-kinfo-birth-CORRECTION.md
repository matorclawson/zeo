sow: voice-agent-ax-SOW-02 / zeo-rt#679. COUNCIL CORRECTION to zc-ax-nqc-v2-254a-v1 (254a84d7) and zc-ax-nqc-v3-3fef-v1 (3fef18f1). Correction id zc-ax-nqc-kills-corr-v1. The original records stay unchanged (zeo-rt preserves v2 byte for byte); this record supersedes their mutation-kill statements and one P3.
I re-read every one of my reviewer's mutant logs (m2-*, m3-*) for a panic, timeout or build failure. Runtime was right about kinfo_birth, and there are TWO more INVALID kills that I wrongly reported as KILLED:
1) kinfo_birth (v2 AND v3): INVALID. "panic: runtime error: invalid memory address or nil pointer dereference". Without the guard the fake reaches Wait; the post-Wait identity is nil, but probeFor still applies `s.Identity.KinfoBirth[1]++` (test:119), so the TEST FIXTURE crashes. Runtime's sow679 RT-MUTATION-AUDIT-v1 classification is CORRECT.
2) Council's own birth-change mutant (c_n6; v2 AND v3): INVALID, the same nil-pointer panic in TestEveryPreWaitErrorFailsBeforeWait/birth.
3) first_live_sample: an assertion kill in v2, killed ONLY through the `Live < 1 || Zombie < 2` guard (transition_harness_test.go:132: "prewait_live_or_stable_zombie_missing"). In v3 it is INVALID (a nil-pointer panic in TestAlreadyZombieDoesNotShowTransition).
   - COUNCIL ERROR: my v2 P3 called that guard (v2 :287) "can never fire … not a guard", and v3 removed it on that advice. It DOES fire, under the first_live_sample mutant. The v3 removal turned a real kill into a crash. I withdraw that P3.
REQUIRED (P2) for the next successor:
- make probeFor's mutate nil-safe (only while s.Identity != nil, or only on pre-wait reads);
- assert the specific refusals for kinfo birth, birth change and first-live (the error id plus no Wait entry);
- for first_live_sample, either RESTORE the v2 Live/Zombie guard or add an assertion that kills the mutant without it;
- classify only ASSERTION kills (a panic, timeout or build failure is INVALID). Council does the same from now on.
Every other kill in both records was re-checked against its log: assertion failures, with no panic or timeout.
Verdicts: R1 CLOSED (v2) and the r4 positive join CLOSED (v3; TestDoneSentDoesNotMeanPollerExited is an assertion kill) STAND. The "all six declared mutations KILLED" statements are CORRECTED to: v2, five assertion kills + kinfo_birth INVALID; v3, four assertion kills + kinfo_birth and first_live_sample INVALID. v3 stays APPROVED for its focused r4 scope, with the P2 above required before native integration.
