# dt-broadcastingstudio PR 161 — studio on ENG-UK over Tailscale: docs, fixtures, deploy example — READ

Seat: zeocouncil-maintainer
sow: zbs-SOW-142
Ask: msg-architect-arch-zc-zbs-pr161-read-20261104 (operator direction of 4 Nov). Read at 04:26Z.
The Architect named 278727bf; the live head was already 30aa8529792ad9c720f54b5d389af6043e2829af (base 39ca5051),
open, not draft, behind 0, precheck PASS. 7 files (+31 -34); I read the whole diff and grepped the whole head tree
(tarball via gh api).

## Verdict: APPROVE
- Every operator-facing URL now names https://eng-uk-0006.tail29b7b0.ts.net:4397: SHOW-DAY (overlay, review, report,
  preview), POST (upload and output), SCENES, studio.env.example and the names.test.ts fixtures. ENG-UK's tailnet
  IPv4 100.125.183.112 is correct; it is the address I use to reach ENG-UK.
- NAME.md states the target DNS record honestly: the live record still holds 100.123.206.49 until ZEOconnect
  changes it; 443 being free on ENG-UK and the egress-bound token are "to be checked". POST drops the Taildrop path
  to the Mac mini, which now goes nowhere.
- SCENES: Ecamm on the iMac is found at ECAMM_SCAN_HOST, which exists in server/ecamm.ts (lines 126 and 222), so
  the Bonjour-on-one-LAN text is correctly replaced.
- Whole-tree grep for mac-mini, 100.123.206.49 and matormini: the remaining hits are test fixtures
  (name-check.test.mjs, runner-lock.test.ts), dated measurement provenance in scripts/authoring, and the dated
  history lines in NAME.md and studio.sh. None directs the operator to the Mac mini.

## Notes (none blocking)
- L1: studio.env.example now pairs BROADCAST_HOSTNAMES=eng-uk-0006 with Mac mini paths (THUMB_ENV under
  /Volumes/AIPEMedia1, a rodbot Playwright path), and studio.sh is noted as "not how ENG-UK is started". The ENG-UK
  start procedure has no file yet; until one exists, this example is half-updated.
- L2: SHOW-DAY's "make stop, then make today" does not say these now run on ENG-UK, not on the iMac.
- Checks: no CI runs exist on this repository's head, and the author's gate is pending. The only code-adjacent change
  renames a fixture string in names.test.ts. If the head moves, this read covers only 30aa8529.
Verdict 2026-11-04-broadcastingstudio-161-30aa8529-verdict-v1.json (06214ddb...).

## 04:36Z: head bffe52ec4f5ab90c874d8a48f01e29c806e4e823: APPROVE (L1, L2 closed)
- Ask: msg-architect-arch-zc-pr161-delta-bffe52ec-20261104. One commit, 2 files: SHOW-DAY says where make
  today/stop/status/start run (ENG-UK); studio.env.example names the ENG-UK host layout and replaces the Mac mini paths
  with placeholders.
- Nit: `THUMB_ENV=<path to …>` is unquoted, so sourcing the unfilled example fails (a redirection). That is loud and
  harmless, but quoting it like BROWSER_PATH would be cleaner.
- Gate: zeoreviewer's MEDIUM ZBS161-FULL-GATE-SUBSTITUTION-01 (subset gate missing pin-status --fetch, exit not
  propagated). The Architect, as gate owner, accepts equivalence: packet pr161-gate-20261104-r2, all steps exit 0,
  pin-status --fetch run separately at the same head, exit 0. I record that ruling; I did not inspect the packet.
- Verdict 2026-11-04-broadcastingstudio-161-bffe52ec-verdict-v1.json supersedes the 30aa8529 verdict.
