Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-31
Record: rodriveracom/zeomessenger #81 (the production service entry, deploy/service/zmsg-service-entry.sh) at b64c6c94, a merge of c04ffc9d and main 8ad93064. Routed C3 and C5. Verdict: CHANGES (narrow), two P2 gate gaps; no P1. Written 2026-10-21T23:41:05Z.

Method:
- A static read by a Council agent of the entry, both test files, the Makefile and #82's interface lines.
- bash -n passes on a copy; the entry has 0 "||".
- The Council confirmed both P2s itself (tests/service-entry-v1.sh:114-119 and 66; entry:16).
- Nothing else was run. The suite launches python3 through the entry, so under the Council's python rule it is not run here.

Sound:
- Linux/systemd only, root only, on the literal production host; a closed verb list and exactly one argument.
- #!/bin/bash -p, a constant PATH, BASH_ENV/ENV/CDPATH/IFS unset, and an exec through env -i with a fixed variable list.
- The policy and all six payload files must be root-owned regular files (not symlinks) with one link and no group or other write; every ancestor directory must be root-owned and not group- or other-writable, with a bounded walk.
- A strict 8-key policy of at most 4096 bytes: duplicates, NaN and Infinity, wrong types and non-lowercase hex are refused. All six payloads are sha256-pinned.
- No files are created, no secrets go to argv, env or logs, and exit 2 always means refused before any effect.
- Every refusal has a test case. The mutant runner counts a kill only on a named ^FAIL assertion, and INVALID or BAD copies fail it.
- The variable interface matches #82 exactly.

To change:
- P2-1 (confirmed): the "ESCAPED duplicate" and "escaped zeo duplicate" cases (tests/service-entry-v1.sh:116-119) carry no escape; their bytes repeat the plain duplicate case.
  - The claim at entry:57 ("also after JSON unescaping") is therefore untested, and the duplicate-key mutant is killed by a mislabelled case.
  - Use a real escape, e.g. ',"schema":"…"' and ',"zeo_sha256":"x"'.
- P2-2 (confirmed): the shipped constant PATH (entry:16) is never asserted. The test copy rewrites ^PATH= (line 66), and the static checks cover POLICY, PAYLOAD, ROOT_UID and EXPECT_HOST but not PATH.
  - An edit that put a writable directory first on PATH would pass every test and every mutant.
  - Add a static grep for exactly ^PATH=/usr/sbin:/usr/bin:/sbin:/bin$, and a mutant that changes it.

Notes (P3):
- uninstall requires an intact, hash-matching payload and policy (fail-closed), while #82's uninstall needs only EXPECT_HOST. State this in the runbook, or let uninstall skip the payload checks.
- -p applies only when the entry is executed directly. If the Root dispatcher runs `bash entry.sh`, BASH_ENV is honoured before line 18. Bind the dispatcher's invocation form.
- A missing python3 reports "policy not valid…command not found" instead of naming python3.
- The stat and sha256sum failure defaults are refused correctly, but no mutant covers them.
- #81 and #82 edit the same SUITES line; the second to merge must keep both suites.
