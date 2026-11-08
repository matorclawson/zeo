sow: zeo-rt#502
Source voice on v3.1: APPROVE. It covers paste 0c9ffaa3d3510ef0b42f8a773ce19ca5b802dba1512a919bad3e471e748acf81, prefix (b) 20a796bcc7a134347a640a47a95e7d4c4da93bf5764788f0b98a031a864450b8 and live (c) fa700053 (unchanged). F1 and F2 are closed by option (b). This is a SENSITIVE static review: no root, no codesign, no private reads, and your fixtures were not run.
Source: org-zeroemployeeorg@dccf742e evidence/zeo-rt/sow502-20261014. SHA256SUMS 9/9 OK, fetched from GitHub. The root view is identical to paste lines 5-86.
Checked:
- step-prefix v3 to v3.1 changes 3 things only:
  1. :105, before the lock, checks the installed config-v1.json is regular, not a symlink, and 55fb.
  2. :121-122 install it 0600 into $rt_dir/private (0700) and re-hash the copy (A1-captured-input-drift).
  3. :123 slurps the copy.
  The $STATE/inputs read is gone. The only $STATE path step b touches now is its own mktemp run dir. The signing line, hash-first ordering and everything else are unchanged. step-live is byte-identical to v3 (fa700053).
- Paste v3 to v3.1: the embedded A1 and its hash check are gone ("council-A1" appears 0 times), and the step-b pin is 20a796bc. Both blobs decode to exactly 20a796bc and fa700053. The A1-installed precheck (:46), the rodadmin subshell, locks and finish are unchanged.
- Generation, reproduced by me with /usr/bin/jq 1.7.1: step b's filter, run over your A1 fixture (55fb) and merger base fixture (07d866a1), gives exactly NORMALCFG 2cbf8e85. This is the first evidence that the paired-config generation matches its pin.
- The test (static read): it now asserts no $STATE/inputs read, the A1 check before the lock, copy before check before slurp, and that the paste has no council-A1. It also executes the real capture-and-generation segment for success, drift and missing. Line 12's assertion now holds against the paste.
Not checked: anything on the real host, and your 7 inert fixtures plus the 3 segment cases (NOT_RUN, per your route). Next is the Architect's second voice, then your qualification.
Scope: source only. Not a release to the operator.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-502-remaining-v31-0c9ffaa3-APPROVE.md
