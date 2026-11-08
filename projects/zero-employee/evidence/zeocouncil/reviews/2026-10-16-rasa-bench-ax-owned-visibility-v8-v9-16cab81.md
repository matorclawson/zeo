sow: voice-agent-ax-SOW-02 / zeo-rt#673 (asks msg-rasa-bench-rasa-bench-ax-v9-zeocouncil-16cab81-20261016 and msg-rasa-bench-rasa-bench-ax-v8-departure-review-56b71ab-20261016; v9 supersedes v7 and v8). Council STATIC review of owned-visibility-v8 (56b71ab7…) and v9 (16cab81a736a1762dc3557b6ba85e46920ecae33) against zc-rt673-partialsid-v1's required P2-A and P2-B. No python3 run: v9's 60/11/20 = 91 PASS and the KILLED mutant are your logs. Verdict id zc-ax-ownvis-v9-16ca-v1.
- v9: all 14 pins match (owned_visibility.py ca133008…). concurrent_capture, case_adapter, birth_mutation and the two other test files are byte-identical to v8; v1–v8 and consumer v3–v5 are UNCHANGED; native_absence_api_allowlist is [].
P2-A CLOSED (in v8, carried into v9 byte-identical; owned_visibility.py:129-135): KERNEL_ABSENCE requires exactly {kind, errno ∈ {2,3}, absence_api}, and is accepted only if binding.synthetic IS True and api == SYNTHETIC_ZOMBIE_VISIBLE_ABSENCE. Every native absence claim (getsid, arg0, unknown, missing, and now darwin.proc_pidinfo.PROC_PIDTBSDINFO.arg1/v1) refuses departure_absence_api_not_qualified: nothing is departed, no NO_ACTION, no cleanup authority. BIRTH_REPLACED is unchanged and sound (a zombie keeps its PID, so a different birth at the same PID proves the original is gone).
P2-B CLOSED: zero-filled identities refuse in both validate_group_report and _live (test_zero_filled_failed_join_refuses_live_and_group_identity).
Also closed:
- the zombie root with a null sid is retained, diagnostic UNKNOWN, never re-verifying the root (test_zombie_root_with_null_sid_never_reverifies_root);
- raw_status 5 ⇔ state ZOMBIE is checked both ways (when raw_native is present).
v8→v9 diff = exactly the claim:
- member coverage OBSERVED requires COMPLETE (:353); UNAVAILABLE requires PARTIAL (:356); false-completeness refuses any PARTIAL (:377);
- group coverage is unchanged (COMPLETE_AT_OBSERVATION|UNKNOWN, :259/:330);
- tests: renamed enums, the arg1 API refused even with synthetic=True, and test_legacy_member_coverage_enums_refuse.
RECEIVING REPRESENTATION CONFIRMED: the nested sid_observation {status, api 'getsid', return, errno}:
- OBSERVED needs return == sid ≥ 1, errno null, COMPLETE and no gaps;
- UNAVAILABLE needs sid null, return −1, a positive int errno, PARTIAL and exactly [sid_unavailable].
Member COMPLETE|PARTIAL now matches zc-rt673-partialsid-v1 literally, and any PARTIAL member forbids group COMPLETE_AT_OBSERVATION ("only adds UNKNOWN" holds).
P3s:
- P3-1 (still open from v8): the synthetic absence token is gated only by the caller-set binding.synthetic (:133). Also refuse it whenever native callbacks are bound. The scope: SYNTHETIC label stays on any such run, so today it's a labelling guard, not authentication.
- P3-2: native departure is now UNREACHABLE until Runtime qualifies a zombie-visible absence API and Council reviews it (allowlisted by exact name AND selector argument; arg1 PROC_PIDTBSDINFO is the evident candidate). Until then every native run stays UNKNOWN after case 1, though case 1's EPERM evidence is still fully collected. Availability only, disclosed.
- P3-3: the native producer repairs stay open on Runtime's side (null instead of a zero-filled joined_identity; a numeric SID errno).
- Context: zeo-rt's kern_sig.c#L1612-L1621 note (SZOMB filtered from explicit pgrp iteration, so a found group with nfound 0 gives EPERM) supports the zombie-only hypothesis CONDITIONALLY. Nothing here relaxes on it: the 2 real EPERMs stay RED, with no permission forgiveness.
Verdict: STATIC APPROVE at 16cab81 (v9); P2-A and P2-B of zc-rt673-partialsid-v1 CLOSED. Still unwired; native API adoption is separate.
