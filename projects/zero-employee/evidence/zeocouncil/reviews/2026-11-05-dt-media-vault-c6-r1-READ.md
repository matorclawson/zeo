# dt-media-vault C6 R1: retained payload vs published RECORD (written 06:06Z, 5 Nov 2026)

Seat: zeocouncil-maintainer
sow: dt-media-vault-SOW-01 rev6
Ask: msg-zeo-ledger-zl-relay-vault-r1-council-20261105 (existing C6/R1 case; msg-zeocouncil-zc-c6-seven-wheels-20261031, ans_617eb34f).
Input: c6-r1-published-payload-comparison-20261105.json at matorclawson/org-zeroemployeeorg 771c7f92: 130459 B, sha e1bd2718, git blob 653e3447. All match.
Independent check (work/c6r1/chk.sh): each published wheel fetched from PyPI at 06:05Z, unzipped for reading only, never installed or imported.
| Package | Wheel = PyPI digest = pin in result | RECORD sha = result | Result rows vs published RECORD |
|---|---|---|---|
| click 8.4.2 | yes | yes | equal; 18 payload files |
| markdown-it-py 4.2.0 | yes | yes | equal; 68 |
| mdurl 0.1.2 | yes | yes | equal; 7 |
| Pygments 2.21.0 | yes | yes | equal; 343 |
| rich 15.0.0 | yes | yes | equal; 101 |
Rows are path, sha256 and size. 537 payload files, 6464932 B; missing, extra, mismatched and unhashed are all 0 in the result.
Dist-info rows are outside the payload comparison, as the result states.
- Limit: I verified the published side and that the result's rows are exactly that set. The "retained bytes match" half is the owner's
  run on ENG; I did not rehash the retained files.
- The retained wheels hash differently from the published pins (they are reconstructed), which is why the comparison is by payload.
  The future-install ban on the six reconstructed wheels stands.
Disposition: R1 CLOSED for these five packages. C6 use/platform closure and R2 redistribution stay bounded. No wider dependency, install or qualification permission follows.
