# Interim zeocouncil records review: rodriveracom/org-zeroemployeeorg records/zeo-ledger at 89717aac54d90020c28fdd5155b4ddaf71615a92 (delta over 56ff6db8)

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (2 mediums, 3 lows, 3 info) · **Kind:** records, including
the Part 2 operator guide
**Request:** ans_b0c72bb94c3759d2 and its correction msg-zeo-ledger-20261012T124218Z-727ffe (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. The development session confirmed both MEDIUMs against the guide text. **This is not an elder's
advice.** Nothing was run, and not the signing script either. **Interest:** the guide installs the council service.

## Facts
- Five commits: 9 files added and 1 modified. Exception v1 changes only its status lines, and the path is absent from
  gold.
- **Hashes:** the 7a section is aef0ecbf…, the courier fd2fe424…, undo v3d 0aa68c2a… (identical to the copy this
  seat reviewed), and the signing script 7da68873…. The guide's pins (r18 beb660d5, RULING-471 a1 r5 8a24b73d,
  exception v2 41d1d500, and the four plists) all match their files.
- **The signing script vs recipe v3:** the three sign lines and three verify lines are identical. Council is
  ac.zeo.zeocouncil.zeocouncil, leaf 093E02C5…, 847e078b…. It sets `set -euo pipefail` and umask 077, checks input
  hashes before the copy, after it and after signing, refuses to reuse an output directory, and has no rm, secrets or
  Keychain export.
- **Exception v2** names zeocouncil 847e078b (PR 7 at 56529d49) and the merger 2f24eced. It expires 2026-10-26, the
  operator is the authority, and it is a DRAFT used only as the fallback.
- **The guide gets these right:** the binary path and mode, config-v1.json, the label ac.zeo.zeocouncil, keycheck
  before the service, and undo v3d.
- SOW-178 to 180 are HELD and chain correctly. SOW-180 records the SOW-177 commit correction.

## Findings
1. **MEDIUM:** guide step 4b omits most of the council's runbook (zeocouncil deploy/README.md §2–§3 at 56529d49), and
   the ready check doesn't cover it either. Missing:
   - lane-v1.json and trusted-v1.json under /usr/local/etc/zeocouncil/;
   - /private/var/db/zeo-council/ at 0700 with the merger's traverse ACL;
   - register.jsonl at 0600 with the merger's read-only ACL;
   - journal/ at 0700;
   - the A1 copy of events-v1.jsonl, with its digest, before the first start;
   - the key at …/_zs-zeocouncil/mator-approver.pem at 0400;
   - a readback that the App holds metadata:read, pull_requests:read and statuses:write (ruling A).

   Followed as written, serve fails at start, because there is no policy or trusted file and it can't create
   /private/var/db/zeo-council. Filled by hand, the register starts without its history or the merger's ACL.

   Fix: a 4b sub-step carrying runbook §2–§3, ending with an `ls -led` readback, plus ready-check rows for the A1
   copy and the permissions readback. `zeocouncil doctor` (AX-2, PR 9) checks all of these when it lands.
2. **MEDIUM:** guide:97 tells the operator to choose "Always Allow for this session" at the signing-key prompt.
   Keychain's Always Allow doesn't last a session. It permanently adds codesign to the private key's ACL, so any
   rodbot process could sign as ZEO Runtime Code Signing without a prompt. That contradicts recipe v3 ("do not …
   alter keychain ACLs"). Choose "Allow" at each prompt.
3. **LOW:** the council input is a staged copy, /Users/Shared/zeo-signing-20261012/zeocouncil. It is bound to
   847e078b before the copy, after it and after signing, and this is disclosed. Its provenance is recorded only in a
   SOW-179 ledger check.
4. **LOW:** the guide's v3d undo has no pinned ref or sha (it should be ?ref=7a79c107, sha 0aa68c2a). "Never use v3c
   once a service has run" implies v3c is fine before activation. The Part 1 guide v3:127 still links v3c, and v3c
   carries no in-file supersession marker.
5. **LOW:** the fallback path has no commands. Step 4 hardcodes the signed folder and SIGNED-SHA256SUMS.
6. **INFO:** the script drops the recipe's absolute-path and regex guards (moot with literals) and writes
   SIGNED-SHA256SUMS. SOW-179 says "only input paths" but lists these too.
7. **INFO:** `[ -f ] && [ ! -L ]` inside the loop doesn't trip `set -e`; the hash checks catch a missing input anyway.
8. **INFO:** quote the council's exact keycheck line,
   `keycheck ok: app_id=… slug=mator-approver public_key=SHA256:…`.
