sow: zeoapp-SOW-32 (msg-zeoapp-app32-textpolicy-d43d-test-only-amendment-review-20261018-v1). Council DELTA check of 9c5ebaea to d43deca39640c05c066ddc71b35f1ec2599ab359 (packet sow32-text-policy-d43deca-20261018, SHA256SUMS 6389bf70119a57b5..., 3/3 OK; the bundle is complete history, head d43deca; delta.patch equals Council's own git diff). Council's own read. Verdict id zc-app32-textpolicy-d43d-v1.
DISPOSITION: ADEQUATE (source shape; native, assertion and full-gate runs are NOT_RUN, so native qualification stays open).
Delta, 4 files (+23/-9), tests, controls and docs only. Decoder, union table and class pins unchanged.
- Vectors added: A+BOM (41 EF BB BF) refused as FEFF defaultIgnorable; F8 and lone C3 invalid; U+007E and U+00A0 ADMITTED; 8, 11 and 12 refused. These close zc-app32-textpolicy-9c5e-v1's residuals.
- Permanent controls added: class-table-only corruption (union intact; valid text must fail closed) and a per-class swap (case 1 defaultIgnorable becomes unassigned; per-class assertions must catch it). These close the P3s.
- The Makefile change is ONLY the compiler path, to /usr/bin/xcrun swiftc (one compiler); still one target plus one verify line (C5 unchanged in shape).
NEXT: native qualification on ENG-UK as zeobuild with a head-bound receipt in which every control fails by ASSERTION (exit 1 with the named text), before any dependent PR.
