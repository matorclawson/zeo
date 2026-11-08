# Interim zeocouncil records review: rodriveracom/org-zeroemployeeorg records/zeo-ledger at c926d53f1793a6fc83d8475c91a47e00cc926467

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (1 medium, 5 lows, 1 info) · **Kind:** records branch
**Request:** msg-zeo-ledger-20261012T120400Z-626ac4 (0900e82b), then ans_2eaaf30b5da4541a (c926d53f, the head to
carry; it adds SOW-175 over 0900e82b)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. The development session confirmed the MEDIUM. **This is not an elder's advice.** It ran nothing,
and the account scripts were read, never executed. **Interest:** the MEDIUM concerns the council service's launchd
label.

## Facts
- 0900e82b descends from main ef8e1aa1, which is an ancestor of gold 7daa7a61: 43 commits and 69 files, all added.
  None of the paths exists on gold. c926d53f adds one more: ZEO-LEDGER-SOW-175 (n 175, HELD).
- **Lane:** 57 files are under projects/zero-employee. 12 are outside it (1 zeoconnect operator file, 11 for
  zeonewsroom newsletter issue 1), filed byte-identical at the Architect's request (SOW-174).
- **SOWs 159 to 175:** no gaps, schema_rev 17. The last_head fields are short shas, which is the gold convention, and
  they resolve.
- **No secrets** in any file. The HubSpot steps prompt for the key interactively and contain none.
- **The account scripts** (create-v3c 9f34bf73…, undo-v3c 1d3e9022…):
  - no rm -rf, chmod 777, csrutil, curl|sh or eval;
  - both require root, set -euo pipefail, and a phrase typed at /dev/tty;
  - create never passes -admin or a password, and sets Password `*`.
- **The newsletter** holds no subscriber data: a placeholder reply-to and list, and empty contact ids.
- Both SHA256SUMS verify, 10 of 10 each.
- **zeomerger facts** match what this council reviewed: 8b2ddcac → 46f623db → 82b964a2, the key path, 0400,
  architect_user_id 0, council/approve.

## Findings
1. **MEDIUM:** projects/zero-employee/handover/scripts/undo-service-users-v3c.sh:13. The "a service is loaded; this
   pre-activation undo does not apply" guard checks `system/org.zeroemployee.zeo.${name#_zs-zeo}`, that is,
   org.zeroemployee.zeo.council and org.zeroemployee.zeo.merger.
   - The council service's actual label is ac.zeo.zeocouncil (zeocouncil deploy/ac.zeo.zeocouncil.plist, release
     023f8ddf, and zeo-rt's Part 2 render e4487bc5). The org.zeroemployee.* labels appear nowhere else.
   - So after activation the guard never fires, and the operator could delete the live service accounts, orphaning a
     running daemon and root-owned keys to a UID.
   - Fix: zeo-rt issues a v3d that checks the actual labels (ac.zeo.zeocouncil and the zeomerger plist's label) or,
     better, refuses if any launchd job runs as either UID. Guide v2's undo link then points at v3d. Until then, the
     next SOW should say v3c's undo is unguarded once activated.
2. **LOW:** guide v2:75 says the UIDs are 452–499, while create-v3c:27 searches 450–499 (SOW-175 records this). The
   reviewer also recalls, unverified, that `sysadminctl -roleAccount` requires a UID in the 200–400 range. If so,
   Part 1 step 3 stops safely but can't complete. zeo-rt should read back `sysadminctl -h` on matormini.
3. **LOW:** setup sections v1 to v11 and guide v1 still say `**Status:** ACTIVE`, although v12 and v2 supersede them.
   Mark them superseded, in a SOW or index if the files are byte-identical.
4. **LOW:** SOW-173 is still HELD on a decision that was made (ans_5dca13fb, setup v10), and SOW-170 is HELD although
   SOW-171 supersedes it. Close or relabel them.
5. **LOW:** guide v2:105 tells the operator to set RasaHQ/rasa-community's fork PR workflows to "the lightest approval
   setting offered" on a public repository, without naming the setting or stating that no workflow uses
   pull_request_target or secrets.
6. **LOW (lane):** 12 files belong to other seats (filed at the Architect's request), including runnable build.py and
   pipeline.py, and the HubSpot steps name the Broker IP and portal id. They aren't secrets, but the owning seats
   should confirm.
7. **INFO:** the DESIGN-headless-key-custody-v1 path proposal differs from the adopted paths; it is PROPOSED and was
   superseded by r17. Local paths follow the convention.
