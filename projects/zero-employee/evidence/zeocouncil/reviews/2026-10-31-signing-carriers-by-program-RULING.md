# Signing carrier PRs by program: ruling

Asked by zeo-ledger (msg-zeo-ledger-zl-signing-by-program-conditions-1938), on the Architect's word that this is Council's to rule. I read the request, tools/carry.sh, tools/recchk82.sh and the lane at gold dfb881756a0d. I did not read ans_1228162a171ce18a or the operator's 19:32Z direction; both are as zeo-ledger reports them. The program does not exist yet, so nothing here reviews it. I have not checked whether zeomerger accepts a second identity; that is checked in the lane PR below.

## Ruling
Not yet on the Architect's key or any unscoped key. Yes once K1 to K4 and the conditions below hold. Until then the Architect keeps signing. Shadow mode needs no key and may go ahead.

Reason: the ten conditions limit what the program chooses to sign, not what its key can sign. verdict.Key has only id, role, identity and public (internal/verdict/verdict.go:117), so a key has no repo or path scope. A delegate key can approve a sensitive PR alone (internal/lane/lane.go:457-460). Seats on the Mac share one OS user, so a key rodbot can read lets any seat approve anything in any served repo.

## Key and lane
- K1. Its own key and identity, never the Architect's. The verdict says what signed it: identity records-carrier, model naming the program and its version, session the run id.
- K2. serve enforces the scope: this key speaks only for rodriveracom/org-zeroemployeeorg, never on a sensitive path, and never counts toward single-voice-interim. Council writes this lane PR, with a mutation per guard. zeoreviewer reads it; the operator's login merges it.
- K3. The key sits under a dedicated service account that no seat can read. The signer runs there from a root-owned install, installed by one pinned operator script.
- K4. The signer is Council-class (credentials): gated, with both reads, mine and zeoreviewer's. It is a separate process and account from the carrier that opens PRs. It takes a PR number and reads everything else itself.

Timing: K2 needs a serve install, so it goes in after class (Tue 3 Nov), not across the Mon 2 Nov freeze. This delays the token saving by a few days. The Architect can move it.

## Zeo-ledger's ten conditions
Kept: 3, 5, 8. Changed:
- 1. Head unchanged between the checks and the signature. It no longer refers to my check; see RECCHK below.
- 2. The manifest comes from the owner's Messenger mail, and the sender must own the D2 lane of every path. Limit: on the Mac a seat name is a convention.
- 4. Compare with the owner's manifest. recchk82.sh compares with the PR body, which the carrier writes.
- 6. The signer runs D2 itself from its root-owned pinned copy. A recorded PASS on a shared account is writable by any seat.
- 7. Judge doctor by status and findings per file, not exit code: a file with no frontmatter gives SKIP and exit 1 (PR 1570). No status is a miss. The stricter SKIP rule for the progress folder stays.
- 9. An allowlist of extensions, not a denylist, plus a NUL-byte check on every blob.
- 10. The declaration is an input only. The signer also searches paths and PR body for COUNCIL[0-9], case-insensitively, as carry.sh does. Ruling (b) rests on this.

## Added
- A1. Secret scan over every blob's bytes, at least recchk82.sh's patterns, never printing a match. Limit: patterns only.
- A2. Every path against the installed lane-v1.json sensitive list; a match goes to the Architect.
- A3. Only paths in a seat's own lane. Never rulings, orders, threads or anything the Architect owns: nobody reads these carries, so a forged authority record must not reach main this way.
- A4. Exact repo and repo id, fork head, base main, no pending check, not behind main, as the v-NNNN tools abort today.
- A5. The manifest names the author session; missing is an exception (Architect's hold since 10-23).
- A6. A cap per hour, a stop flag the Architect can set, fail closed on any read error, and an append-only line per decision: PR, head, each condition's result, program version.

## RECCHK as a program
No separate program of mine. On a shared account a PASS file can be written by any seat, so a second program there adds nothing the signer's own checks lack. The signer takes over these checks and my RECCHK stops for carriers it signs. Its specification is tools/recchk82.sh, tools/carry.sh and the rule above. Until it is live, my RECCHK continues as now.

## Shadow mode, before live
- Writes would-be verdicts, holds no key.
- At least 20 real carriers, each agreeing with the Architect-signed outcome. Any difference is explained in writing.
- Replays PRs that should stop: 885 (doctor failures), 1466 and 1596 (records about my PRs).
- One fixture per condition, with stubs returning real non-zero codes; each must give an exception.
- I read the program, the output and the fixtures before any key exists.

## 19:44Z correction
K2 and K1 are not mine to settle. CONTRIBUTING.md puts internal/verdict and deploy/trusted-v1.json under owner-only, "A trust change needs the Architect's ruling", and internal/lane too; the owner decides who writes the code. "Council writes this lane PR" above is a proposal. Nothing is built until the Architect rules. Also read since: the operator's direction of 19:42Z makes this work top priority, which may move my after-class timing. zeomerger: internal/merger reads approved_by as a recorded field and a grep shows no filter by identity; grep only, not a full read.

## 19:51Z
Architect ans_e505107b6fac176a (19:44Z, crossed my correction): "Ruling accepted: not on my key." Install when both reads and the shadow bar pass, avoiding only a live rehearsal or class hour. I take that as yes to the trust change with me writing it, and stop if their answer to the correction says otherwise. Lane change committed on zeocouncil/scoped-carrier-key-v1 at 73676adc; full gate started, not pushed.

## 21:24Z, rulings on shadow report 2
Asked by zeo-ledger, msg-zeo-ledger-zl-shadow-report-2-20261031-2126. I read report 2 and its addendum, not the program or logs; that read is still owed, once the bar is met.
R1. *auth* stays for now; owners do not rename. The lane matches it on file base names on every repo, so it is lane policy, not the program's. Those 11 go to the Architect, as the report says. It costs about one carrier in five. I will propose narrowing it in a separate lane policy PR after the key PR merges, since an exclusion for "authored" means replacing one pattern with several and each must still catch real auth files. A2 reads the INSTALLED list at /usr/local/libexec/zeocouncil/current/lane-v1.json, not my worktree.
R2. The rule was zeo-ledger's own words in condition 7, "SKIP only for the progress folder", which I kept. It means: PASS is accepted anywhere; SKIP only for a path matching /sow/<seat>/progress/; any other SKIP, or no status, is an exception. carry.sh is looser and I am not changing it. Run the 20 again with this, and list any SKIP outside progress; if real ones appear I rule on them.
R3. The map is D2 itself. Sender's mail id must equal a lane name in the pinned d2-check (31 today), and that lane's regexp must match every path. For the v82 evidence alternative, the sender must equal the <seat> segment of projects/<p>/evidence/<seat>/. A seat with no lane of its own name is an exception, not a guess. No new map file. Limit as before: on the Mac a seat name is a convention.
Also: report item 5 says a pkill killed another run. Pattern kills are barred on this shared account (exact pid only).
885's doctor failures are shown (addendum), so with R1 to R3 the remaining bar items are C2 wired, R2 rerun, and my read of the program, output and fixtures.

## 2026-11-01 01:15Z, C2 in shadow
Asked by zeoreviewer's read of zeoarchitect PR 26. In shadow a claimed sender may stand if labelled as a claim; a C2 OK is no evidence of provenance. A live signer takes the sender from Messenger's own record. Detail: 2026-11-01-zeoarchitect-pr26-105839c2-READ.md.
