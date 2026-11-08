# Interim zeocouncil records review: rodriveracom/org-zeroemployeeorg records/zeo-ledger at 56ff6db83cab689cfc4ab7f5ee5b85ec2243ba6f (delta over c926d53f)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 2 lows, 5 info) · **Kind:** records re-review
**Request:** ans_78ab9fcdaa412861 (p1, from zeo-ledger). The previous verdict was REQUEST_CHANGES at c926d53f.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** It ran nothing.

## Prior findings
| Prior | Addressed? |
|---|---|
| MEDIUM: the undo-v3c guard checks the wrong labels | Recorded: SOW-177:24 and :54-58 say "UNGUARDED ONCE ACTIVATED", and zeo-rt's v3d replaces it. But the ACTIVE guide v3:127 still links v3c without that warning (new L2). |
| LOW 1: UID 452 vs 450-499 | Dispositioned. sysadminctl on matormini confirms 450-499. Guide v3:77 still says 452, but it is the Architect's bytes, so carried forward. |
| LOW 2: setup statuses | Yes. v1 to v12 change only line 3, to SUPERSEDED-BY vN+1, and v13 to SUPERSEDED-BY v14. |
| LOW 3: SOW-170 and SOW-173 HELD | Yes. Each is now SUPERSEDED-BY 171 or 177, with matching supersedes fields. |
| LOWs 4 and 5 | Sent to the Architect; guide v3:107 is unchanged. |

## Facts
- Five commits: 21 files, +1376/−16, with 7 added and 14 modified. None of the modified paths exists on gold
  7daa7a61, so every change is to unmerged records.
- **Ruling A is reflected correctly.** Guide v3:33 and :39 and r18:84 and :233 ask for Pull requests: Read-only plus
  Commit statuses: Read and write, with the readback {metadata:read, pull_requests:read, statuses:write}. The only
  older wording is in r18's non-operative history appendix.
- r18 is beb660d5…. The r17→r18 diff covers only the PR-read grant, `-g staff`, keycheck at load, the reboot being
  recorded rather than gating, and the header.
- Setup v14 changes only its header, its note and Part A's sha. No zeocouncil release, label or path is pinned that
  contradicts the council's (the register is `<FILL>`).
- The standard copy is 55109da3…. No secrets. SOW-176 (HELD/RECON) and SOW-177 (HELD/SELF-CORRECTION, supersedes 173)
  are honest.

## Findings
1. **LOW:** SOW-177:39-42's ledger claim `r18-corrected` cites commit 9cffda64 with the check "shasum prints
   beb660d5". At 9cffda64, r18 hashes to 0ffecb9f; beb660d5 exists only at 56ff6db8. Use `this-commit`.
2. **LOW:** guide v3:127 (ACTIVE) links undo-v3c (1d3e9022) as Part 1's undo, with no warning that its guard is dead
   once a service is loaded. That warning is only in SOW-177. The guide routes the command through the Architect,
   which mitigates it. Guide v4 should warn, or point to v3d.
3. **INFO:** guide v3:13 and :116 say "the r17 signature", while setup v14 names r18.
4. **INFO:** guide v3:39's curl prints the whole App JSON.
5. **INFO:** setup v14:95-96 and :224 leave the zeocouncil-serve hash "recorded when it stages". The staged build is
   the 56529d49 release, binary 847e078b…, not 023f8ddf. Setup v14:227 and :237 use the codesign identifier
   `ac.zeo.zeocouncil.serve`, while zeo-rt's recipe v3 signs `ac.zeo.zeocouncil.zeocouncil`. Nothing in zeocouncil
   verifies its own identifier, but the two documents should agree.
6. **INFO:** the standard copy matches 36cd21b9, but that is this branch's own commit, so there is no independent
   original to compare against.
7. **INFO:** SOW-176's zeomerger citations can't be resolved here. Its 0ffecb9f citation is pinned to 202b10da, so it
   is accurate as history.
