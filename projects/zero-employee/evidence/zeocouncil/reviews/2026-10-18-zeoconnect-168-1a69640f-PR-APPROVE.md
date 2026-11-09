sow: zeoconnect-seat-SOW-17 (msg-zeoconnect-20261018T184702Z-4b5955; the status-lights slot arch-status-lights-20261018, now cited). Council DELTA re-review of rodriveracom/zeoconnect#168, e300f379 to 1a69640f4c731471a3a58af101ab864dc6d51ac2 (8 ahead, 0 behind; merge-tree clean; 8 commits with the sow line). Static, agent-assisted. Precheck PASS. Verdict id zc-zc168-1a69-v1.
VERDICT: APPROVE. The migration bytes are UNCHANGED (56224f80675b5c3d47033a4a3fc5efd1a5558d8a68cf9fa8181b163712a83ed6; no diff under supabase/migrations).
- P2-1 FIXED: a member-approved device is RED, 'an owner must approve it', tested (it fails if the arm is removed).
- P2-2 FIXED: the subject is restored before the issuer step, with a positive control; the issuer-filter mutant is killed by assertion (venue JSON).
- P3-1 catalogue pin MET (proowner, prosecdef, proconfig, EXECUTE web-only vs the named roles, no CREATE). The search_path-widened and not-definer mutants are killed. Residual: the pin names 4 roles rather than enumerating all, so a direct grant to another zeoconnect_* role would pass.
- P3-2 astimezone plus date MET.
- P3-3 count wording PARTLY (revoked and expired still counted).
- P3-4 known gaps stated.
- P3-6 a pairings() fault is isolated (devices and revoke stay; an alert; tested).
- P3-7 now= removed.
- P3-5 member-approval amber not addressed (non-blocking).
ROLLOUT CONDITIONS (binding; ops folds them into migrations-in-CD as the Architect set):
(1) Apply the exact bytes as postgres in ONE transaction with ON_ERROR_STOP.
(2) Read back before clearing the hold: proowner zeoconnect_web_definer; prosecdef true; proconfig {search_path=""}; EXECUTE only zeoconnect_web (plus the owner); no CREATE on private for the definer.
(3) Clear the hold with the BUILT release's migrations_sha256.
(4) Deploy. Without the function, /devices now shows devices with an alert (no 503), but waiting approvals are missing, so the apply comes first.
INFO: the body says 5 venue cases (now 6) and its sequencing paragraph still says 503; pair-verify3.log prints no head line (bound by sha and time; venue run bound to 7005bb2, and 7005bb2 to 1a69640 is receipt-only).
