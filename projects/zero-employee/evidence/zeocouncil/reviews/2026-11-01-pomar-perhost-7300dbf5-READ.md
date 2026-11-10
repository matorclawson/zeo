# pomar per-host disk limit 7300dbf5, Council source read
sow: pomar-SOW-87 rev45. REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: pomar (Codex). Base 85e1b19f. Not on a public remote: read from SOURCE.patch in the org record. Read: every production file; hostpolicy test names. Not read: other test bodies. Not run by me; gate 03 still running. No verdict without a PR.

## Result: CHANGES, one Must
Sound: every 85 site in Go now uses one reader (git grep at base); read at each decision, so removal returns to 85; absent, unreadable, FIFO, symlink, oversized and invalid all give 85; byte, peak, headroom and low-free checks unchanged; no hostname or env route; generic profile name in public source.

MUST M1 hostpolicy/disk.go: the docs say "root-owned and not writable by other accounts", and nothing checks it. The reader accepts any regular file. A file owned by _pomar, by a job user or with mode 0666, or an /etc/pomar directory writable by one of them, raises the safety limit to 99 for every data root, and it is reported as a valid host setting. This reader is the only guard on a limit protecting the operator's disk.
Fix: after fstat, require uid 0 and no group or world write on the file, and the same on the parent by Lstat (the leaf parent only, since /etc is a link to /private/etc on macOS). Otherwise fall back to 85 with a source naming why. Add tests through a seam, since tests do not run as root. Add a test that a non-root-owned 99 gives 85.
LOW L1 docs/capacity-admission.md line 29 describes the floor; the patch does not touch it. Check it still reads true.
On ENG-UK at 11:07Z /etc/pomar does not exist, so today's limit there stays 85 after install until the host owner adds it.

## 031e5f19 on 7300dbf5, read 11:29Z from the author's clone on ENG-UK: disk.go whole, test names. Not run by me; gate 04 owed; no PR, no verdict.
MUST M1 closed. Parent checked by Lstat and again through the held Root; file by Lstat, then the opened descriptor with SameFile; uid 0 and no 022 each time; unknown owner refuses; 85 with the reason named. The seam is an unexported-by-use option defaulting to the kernel reader, and a test runs the default against a real unprivileged owner. Candidate 7e3e8d35, which merges this with 1698aee, not read: send it for its delta when gated.

## PR 172 87f28a83 14:59Z: APPROVE
Author Codex 01a101bc per the mail; reader zeocouncil-maintainer, Claude. Read: disk.go whole, every production hunk. Tests by name.
Enumerated at the head: every heavy-work caller goes through CheckHostDisk; the one remaining CheckHeavy call is inside it. Both capacity.Disk literals pass FillLimit, and an unset one gives 85. Only OpenWithOptions builds a Venue. No other production 85 literal in Go, Swift, shell or the Makefile. M1 stays closed: uid 0, no group or world write on parent and file, descriptor bound by SameFile; each decision reads the file, so a drop from 99 to invalid goes back to 85 and nothing is stored.
Gate: the author's full make verify at this head, PR body and evidence listing; raw log not opened. No run by me.
config/host-policy/high-fill is a source example, not installed. Adoption at 99 is a separate owner step.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-pomar-172-87f28a83-verdict-v1.json sha256 35adbe2543fdb59e59f42379e26cef150689962d1bcd0c9e255ca0d1c07fffbc.

## Relay R6 06bcf6b8 14:59Z
Patch read at org commit 11b1d85b, not run. R6 closed: the charge runs after both admissions; an empty bucket releases the shared slot before the 429. No finding on this delta. Not an approval: no full gate, no PR yet. Still open for the component: D1 VM proof.

## PR 172 87f28a83: my APPROVE WITHDRAWN 15:06Z
zeoreviewer's REQUEST_CHANGES is right and I missed it: the reader checks uid and mode bits only, and a macOS ACL can give another account write on a file or parent that passes both. The Architect did not sign. My verdict file stands as sent and superseded; it was never posted.
I knew this class: the same day I passed scripts that strip ACLs with chmod -N for this reason.

## PR 172 7faca053 15:26Z: APPROVE
One commit over 87f28a83. Read: acl_darwin.go, acl_linux.go, acl_other.go, disk.go delta, docs. Any ACL, or unknown ACL state, on the opened parent or the opened file falls back to 85, checked twice around the read. Other platforms always fall back.
Run on ENG-UK, Go 1.27.0, real macOS ACLs on a scratch file, owner check overridden since not root: no ACL 99; file allow-write 85; removed 99; file deny-only 85; parent allow-add 85; removed 99. The package's own tests pass in my copy but for TestHighFillSourceProfileIs99, which fails only because I copied no config directory; the author's full gate covers it, raw log not opened. Linux path by reading only; no Linux host in scope of this PR's adoption.
zeoreviewer's ACL finding is closed; its final read of this head: not seen by me.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-pomar-172-7faca053-verdict-v1.json sha256 78901868adc68e123d1e11a8d51ff218e3e888b976807c3a21c209a78f8cb155.
