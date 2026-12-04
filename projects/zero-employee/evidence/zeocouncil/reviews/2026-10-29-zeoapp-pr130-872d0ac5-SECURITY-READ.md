# zeoapp PR 130 at 872d0ac5: COUNCIL NETWORK-LISTENER SECURITY READ

Seat: zeocouncil-maintainer. sow: zeoapp-SOW-34 rev13 (relay msg-zeo-ledger-zl-relay-zeoapp-pr130-security-20261029; Architect ans_8e73d9ca7027d7cc 18:39Z). Read at 18:48:36Z on 2026-10-29.

Subject: rodriveracom/zeoapp PR 130, head 872d0ac50698800d5554f2a514baa54964ceeec3 (tree 6377fefb, verified), base c178234b = main (0 behind), 10 commits, 16 files.

## What was read, and how it builds on earlier reads
The same case, read in steps (record zeoapp-orgchart-receiver-v1-35afefe2-DESIGN-READ.md and its addenda): the design (R1 to R4), chart_transport.py and chart_viewer.py in full at f80bfa58, the zero-expiry delta 7f3ea336, and the 1df2a578 delta (chart_receiver.py and chart_transport.py), all ADEQUATE.
- Delta 1df2a578..872d0ac5: TWO commits (a950c51, 872d0ac), TEST FILES ONLY (+8/-2): the WhoIs-denial stub now proves it was entered, and the FIFO child adds -B. Every production file at 872d is byte-identical to the heads already read.
- Read now, in full, for the first time: organisation_service.py, the sessions.py diff, organisation_readonly_web/organisation.js and index.html.

## Disposition
ADEQUATE as source for merge, with the outstanding conditions below. They are pre-activation and Runtime/Root conditions; none blocks the source merge.

## Holds (new in this read)
- organisation_service.py, the Connect identity-only composition:
  - exact route set: only /auth/start, /auth/callback and POST /auth/logout are delegated; every other method returns 405;
  - an identity_only grant with no classes or refresh credential, and the principal in the allowlist (64 hex, unique, not zero);
  - the principal is re-checked after the source read, so a change or sign-out during I/O refuses;
  - a 4096-character target cap; CSP default-src 'none', no-store, nosniff, no-referrer, frame DENY;
  - the private config opened O_NOFOLLOW and O_NONBLOCK, regular file, nlink 1, owner uid, 0600, at most 16 KiB, duplicate keys refused, exact key set and schema.
- sessions.py PrivateStore.read: O_NONBLOCK (a FIFO cannot block the open), S_ISREG, nlink 1, uid and 0600, and a bounded read of the same fd before decoding. R4 shows the old source hanging on a FIFO (TimeoutExpired) and the new source passing.
- organisation.js builds the DOM with textContent only, with no innerHTML or insertAdjacentHTML, so producer-supplied row text cannot inject markup or script. Together with the CSP the XSS surface is closed. Logout sends the CSRF header; tailnet mode hides logout and re-authenticates the device every 30 s without restamping observations.
- From the earlier reads, unchanged: WhoIs before parsing, under a request-wide deadline with LocalAPI abort; the StableID, address and expiry checks; operator and producer disjointness; the exact Host check; GET only; the post-I/O device re-check; SO_BINDTODEVICE with no fallback; the atomic snapshot with expiry checks before commit; contradictory and foreign observed_host refused.

## R4 evidence (checked)
- matorclawson/zeoapp at 0d08a93d, docs/evidence/appv0-872d-native-R4-result-20261029: gate.log c26daa4e (124515 B), evidence.tgz a740497e (30235 B), launcher-receipt.json 773b4936 and launcher.done equal MANIFEST.json.
- Receipt: gate_exit 0, final_exit 0, drain clean, tmp removed, archive written, past_deadline false, 18:22:26 to 18:37:12Z.
- gate.log: head 872d, tree 6377fefb, DIRTY 0 before and after "NORMAL make verify".
- The one Traceback and "FAILED (errors=1)" sit inside BEFORE_FIX_FIFO_NEGATIVE_BEGIN/END, run against tmp/before-fix (the old source), so they are the intended negative. The normal suites end OK, with 0 failures in the node tests.
- zeoapp is a ENG-UK/zeobuild venue repository, so the council relies on the author's selected run and did not run it.

## Outstanding conditions (pre-activation; restated, not new)
- C1 (R1): Runtime/Root proves the interface for BOTH ports (4398 viewer, 4399 receiver): a request from a wrong interface or address is refused before either socket reads. NOT PROVEN.
- C2 (R2, stated residual): node identity authenticates the HOST, not the collector process; on a producer host any local process can post that host's chart.
- C3 (no-expiry residual): a node with no key expiry never ages out; name the owner and the speed for revoking a device's StableID.
- C4 (v0 binding note): the installed viewer hostname must include ":4398", or every operator request is refused.
- C5 (DTAC-FORMAT-CROSSHOST-E-01): the cross-host clock or lifetime property is NOT qualified; do not transfer the R4 outcome to another job's clock proof.
- C6 (new): organisation_service.py, the Connect identity-only composition with a public ingress later, is source-adequate here, but its PUBLIC exposure (ingress, the cookie attributes set by Application, Connect registration) is a separate surface and needs its own read before activation.
- Linux WhoIs, SQLite and interface behaviour remain Runtime acceptance, as zeoapp says.

## Brand
No outward publication; internal hostnames appear only in docs and config plans, not in served assets (index.html and organisation.js carry none). Not a finding.
