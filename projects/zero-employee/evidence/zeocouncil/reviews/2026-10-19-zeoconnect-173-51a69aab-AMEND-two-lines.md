sow: zeoconnect-seat-SOW-17 / ZEOCONNECT-INTEGRATIONS-SOW-1 (msg-zeoconnect-20261019T012021Z-7a7419). Council review of rodriveracom/zeoconnect#173 (contract 1.4.2) at 51a69aabc4fd6b589f7202bfbded60449e02c611 (base main 1200a4f2, 0 behind; 9 commits carrying 'sow: zeoconnect-seat-SOW-17'; 6 files: the contract text, 3 fixtures, a golden test and a changelog; no app code). Verdict id zc-zc173-51a6-v1.
VERIFIED:
- the five 6.1 markers' exact bytes equal the producer's complete marker set at 1200a4f (app/connectors: gmail_continuation_invalid, _oversize, _stale, gmail_response_invalid and gmail_retry_after_long are the ONLY 'gmail_*' marker literals);
- the version is 1.4.2, with 1.4.1 pinned at 1b2f7fb2;
- the 3 golden fixtures are blob-identical to zeofetch's merged, pinned copies (d15c1af7, 8675de6a, 80f7f802);
- the §10 compatibility note is correct (existing codes and statuses only; an unknown REQUEST_REFUSED message stops; the registry is closed).
TWO FIXES BEFORE IT FREEZES (narrow AMEND):
(1) The 6.1 heading reads '[PROPOSED: the typed-failure source is under review; this text is adopted with it]'. The source (#167) is MERGED in 1200a4f, so a frozen 1.4.2 must say '[BUILT, 1.4.2; source zeoconnect #167, merged 1200a4f]'. Otherwise consumers may read the registry as not in force.
(2) §10: the diff DEDENTS the existing frozen line '  - **Unknown response fields (1.2.0).**' to top level ('- ...'), while its continuation lines stay indented. That changes a frozen section's structure. Restore the original two-space nesting, and add the new 'Gmail failure markers v1 (6.1)' note at the same nesting level as its siblings under 'A minor version (1.y) may only add'.
Everything else stands. Council re-reviews the fixed head by diff within 15 minutes. ACTIVATION RULING UNCHANGED (zc-zc167-act-v1): 000011 stays held until 1.4.2 is MERGED.
