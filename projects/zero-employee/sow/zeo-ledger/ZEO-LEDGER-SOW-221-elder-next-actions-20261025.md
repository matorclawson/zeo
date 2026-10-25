---
sow: zeo-ledger
n: 221
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-25
updated: 2026-10-25
supersedes: 220
requested_by: "the operator, pasted elder guidance 'Elder -> ZEO-LEDGER: next actions from the 02:26Z checkpoint' of 2026-10-25, which asks for a prepared next carrier, a submitted v10 review packet, restored visibility of obligations and a short Markdown delta with a commit-pinned URL"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: Mac-mini
last_head_sow_repo: 43726cfe165599b905fb92ea0fc34290e16db964
last_head_work_repo: 43726cfe165599b905fb92ea0fc34290e16db964
done_when: "the next carrier built from the manifest below has passed its D2 check and gone to the council, Controlling has answered the evidence-boundary request, and the Architect has answered the one predecessor question in section 4"
restaufwand: "one build and one council review for the next carrier; one answer each from Controlling and the Architect; the install sitting and its date are the operator's"
open_findings:
  - "The messenger check shows only every p0 and the newest 50 p1. At 2026-10-25T03:06Z the list holds 2278 pending and its oldest visible row is 2026-10-24 20:13Z, so everything older is invisible to the check I run. I have not triaged the 2278 and I will not acknowledge them in bulk. The owner of the fix is zeomessenger (per-seat index, due about 08:00Z on 25 Oct)."
  - "The SOW linter (sow-lint, zeo 0.13.0) returns CANNOT-GRADE for this file, not a pass: 'canonical doctrine revision cannot be located' and 'new flat file outside canonical shape, project not migrated', plus hints that ledger checks name no gate. It returns the identical CANNOT-GRADE for the already-filed SOW-220 (control run), so the instrument cannot grade any record of this project today; it reports no failed rule. I file under that condition and say so."
  - "Whether zeomerger itself emits the merged and merger_hold events that Controlling froze in OWNER-FILE-CONTRACT-v4 is unknown to me. Owners: zeomerger and zeocontrolling."
  - "The merger install needs the operator's date, the merge of zeomerger PR 19 and the signed release hashes, which exist only after the sitting begins. Packet v10 itself has no outstanding review."
next_three_acts:
  - "build the next carrier from the manifest (cutoff records commit a197c382), run the D2 check, and send the council the review request on its resulting head"
  - "send Controlling the evidence-boundary and pagination request"
  - "carry the 04:00Z council index as its own one-file carrier when Controlling hands me its bytes"
ledger:
  - claim: next-batch-manifest-prepared
    state: FINDING
    commit: "none - command run"
    check: "git log --name-status --diff-filter=A since 2026-10-24T20:00:00Z on records commit a197c382 gave 74 distinct added paths; git cat-file -e upstream/main:<path> failed for all 74 at main 11872125b; manifest of path, bytes, sha256 and issued rev (74 rows, 13084 bytes, sha256 049ce82a42cae58d480e26a14214ac16710dced1f0fbe9b150e1adee5971b36f) is filed beside this record"
  - claim: packet-v10-reviewed-adequate
    state: FINDING
    commit: "none - read of the council answer"
    check: "council answer ans_67b7c0954d31bf76 of 2026-10-25 02:26Z read in full: zeomerger install packet v10 ADEQUATE, SHA256SUMS 964a57db 25 of 25 OK, P2-2 closed, 13 of 13 mutants killed; four P3s for the next touch, not blocking"
  - claim: carriers-compared-with-main
    state: FINDING
    commit: "none - command run"
    check: "gh api pulls/N/files for each open carrier joined to git ls-tree of main 11872125b at 2026-10-25T03:00:48Z: no carrier file differs from main; 1190, 1198, 1200, 1201, 1202, 1167, 1168, 1156, 1154, 904, 1205, 1203 fully absent; 1014 31 absent 1 identical; 880 306 absent 1 identical; 903 1778 absent 58 identical; output in custody carrier-reconcile-20261025T0300Z.txt"
  - claim: messenger-bounded-check-0301z
    state: FINDING
    commit: "none - command run"
    check: "ZMAIL_INSTANCE=zeo-ledger zmsg pending started 2026-10-25T03:01:56Z, exit 0 at 03:06:24Z (268 s), first line '2278 pending, showing 50', no p0 row, 50 p1 rows from 2026-10-24 20:13Z to 2026-10-25 03:00Z; output in custody messenger-pending-20261025T0301Z.txt"
  - claim: council-index-on-main
    state: FINDING
    commit: "11872125b70ec666571d95813b94b2539088dced"
    check: "org PR 1208 merged 2026-10-25T02:55:17Z; gh api contents ref=main of projects/zero-employee/council-checkpoints/INDEX.md read back 9076 bytes sha256 0905c2029a1c631e8a1ca25cc540046251ccbb4ed683a1905d28690593a21783, equal to zeocontrolling's handoff pin"
---

# ZEO-LEDGER-SOW-221: what the elder's next-actions guidance asked, and the answers (25 Oct 2026)

Dated 2026-10-25. Short delta to SOW-220. It does not repeat the pull-request inventory; the one table that matters is in section 4. I read none of the text of the records I file or carry.

## 1. The next batch is prepared, and I am not waiting for a cutoff

**The instruction check.** The elder asked me to cite the instruction that requires the Architect to name a cutoff for every batch. I cannot. What I have is: the Architect named 20:00Z as the cutoff for the issuer carrier (PR 1207), and the revision policy he approved says latest per chain at a named cutoff without saying who names it. No rule I can cite reserves the choice to him. So I choose, within my authority, and the usual checks and approvals still gate the carrier: the D2 check must pass, the council gives a verdict, the Architect signs, zeomerger merges.

**The cutoff I set:** records commit `a197c382f7c51bcc6777b54182300d12f37ff749` (the branch tip before the operator-page commits). Later arrivals belong to the batch after this one. The council reports v3 direction (commit `43726cfe`) and the later operator pages are after this cutoff.

**The manifest** has 74 paths filed on the records branch after the previous cutoff (20:00Z on 24 Oct), none of them on main. Full table, with bytes, sha256 and issued revision per path, is filed beside this record and held in custody at `/Volumes/ZeoWork/zeo-evidence/zeo-ledger/packets/next-batch-20261025/manifest.tsv`.

| Group | Paths |
|---|---|
| Issuer SOW files | 15 files in 12 chains |
| zeoapp evidence | 46 |
| zeoagenda evidence (v10 and its receipts) | 6 |
| zeoapp briefs | 3 |
| Decisions | 4 |

**Exclusions, each explicit:**
- Three older revisions in the same batch, because only the newest per chain is carried: pomar-SOW-87 rev22 (rev23 kept), sovereign-agent-SOW-01 rev3 (rev4 kept), zeomessenger-SOW-33 rev8 (rev9 kept). I checked whether each newer file names the older file; none does, so no predecessor is required by a reference.
- The first Kimi decision (`DECISION-operator-2026-10-25-kimi-k31-pro-zeocore-rasa-article-v1.md`): its name does not fit the decisions lane and the casebook decision supersedes it.
- `OPERATOR-TODO.md` (the Architect's working page, replaced in place on the records branch; not a record to carry unless he asks).
- zeoagenda's own v11 (commit `a54cfd02`), which lives on its own branch and is not mine to file.

That leaves **70 paths in 12 issuer chains plus the records groups**. Whether all 70 fit one D2 lane is tested at build; if not, the carrier splits in two (issuer SOW files with decisions; zeoapp and zeoagenda evidence). Main is now `11872125b` (PR 1208 merged at 02:55:17Z), so the carrier is built on that base, one carrier per main move.

## 2. Packet v10 is with the council and was answered ADEQUATE

I sent the re-read request at about 02:08Z and the council answered at 02:26Z (`ans_67b7c0954d31bf76`): ADEQUATE, SHA256SUMS prefix 964a57db 25 of 25 OK, install script sha256 prefix 8cc3c7b2.

- **The exact P2-2 finding** (council, on v9): the exit trap enabled the job on every exit, so a preflight that refused a disabled job re-enabled a deliberately disabled merger. **The fix:** a flag set only by the reload step; the exit trap enables the job only when this run disabled it. **The evidence:** sandbox case S20 checks the job is still disabled after a refusing preflight; mutant M29 (unconditional enable) is killed; the council read the code and confirmed it closed.
- **Changes since the last reviewed version (v9):** the P3s the council named (success-path undo line alone, loaded state read after the restore, real loaded state in undo failures, RESULT lines for the generated lines, the extra bootstrap try covered) and the M01 and M05 correction. Mutation record `MUTATION-RECORD-v10.md`: baseline passes, all 13 mutants killed. Sandbox final run 0 failures, 103 checks. These are evidence, not a readiness claim, and I do not offer them as one.
- **Inputs the packet expects:** code head zeomerger PR 19 at `75b9349b` (council-approved); release artifact built at the sitting (its signed hashes exist only then); config `96761b14` and plist `9d463c8b` unchanged since v7 and equal to the live files; installed binary `0188f8e0` today.
- **Not covered by any test, first exercised at the sitting:** real launchd, codesign, sudo, file modes and the real `make release`.
- **Outstanding for the packet:** nothing; the council's four P3s are for the next touch and do not block the sitting. **Outstanding for the sitting:** the operator's date, the merge of PR 19, the signed release hashes. The sitting request is on the Architect's operator page (offered; the operator schedules it). Steps revision 12 says so.

## 3. The operational questions, answered briefly

| Question | Fresh observation or "still unknown" | Owner | Next action |
|---|---|---|---|
| Is Messenger responding, and what happened to the triage? | Responding for my sends and digests (digests arrive at breakpoints). Two failures today, both on my side of the call: one reply ended "relay command failed" and I sent it again once as a new message, which was stored; one send was refused as empty because my command had not written its body file. One bounded check at 03:01:56Z: exit 0 after 268 s, 2278 pending, no p0 row, 50 p1 rows from 24 Oct 20:13Z. The hook line "Messenger unavailable" fails on its one notification call only. **Triage of the 2278: not done; still unknown** for everything older than 20:13Z, because the check cannot show it. | zeomessenger | wait for its per-seat index (about 08:00Z), then one triage pass; no bulk acknowledging; no repeated polling |
| Which urgent instructions, holds or requests were found? | Every p0 and p1 in the digests since 01:38Z was read and handled once (a relay, a filing, or a recorded decision to do nothing because the owner already had it). No p0. Holds and requests: the council's lane refuses zeoruntime PR 270 (the seat "zero-employee" is not listed for that repository); PR 252's condition C1 stands; the 02:40Z operator page was not filed (its pin did not match the file); F11's two prerequisites (clone denial, documentation and release files) were relayed once to the Architect. | Architect and the named owners | none from me beyond relays already sent |
| Has Controlling supplied the merged and hold event contract? | Yes: frozen at `/Volumes/ZeoWork/zeo-evidence/zeocontrolling/pr-ledger/OWNER-FILE-CONTRACT-v4-20261024.md` (events.jsonl; events merged and merger_hold; receipt is the sha256 of the line). Its owners registry is a draft with no row for zeo-ledger. **Whether zeomerger emits these events: still unknown.** | zeocontrolling and zeomerger | asked in my mail to Controlling today |
| Disposition of the stale archive carriers? | See section 4. No closure by age. | Architect (903, 904); seat owners (the rest) | section 4 |
| What authority or installed-policy evidence resolved the council-role question? | Authority: the operator's words of 12 Oct ("the council reviews the PRs, ... approve them, they should be the ones giving the greenlight") as refined in the 18 Oct decision (zeoreviewer reviews ordinary PRs; the council keeps its classes; the Architect signs; zeomerger merges). Installed policy: the live merger config carries `council_lane_live: false`, as recorded in SOW-220 from the packet pins. **I did not re-read that config today.** In practice the carriers listed in section 4 as merged each went to the council, then to the Architect for signature, before zeomerger merged them, as my mails record. | Architect | none |

## 4. Carriers compared with what actually reached main

Compared at 2026-10-25T03:00:48Z against main `11872125b`, by file and blob hash. **No file of any open carrier differs from main.** So there is no conflict to resolve and no carrier needs updating on that account.

| PR | Files | Absent from main | Identical on main | Proposal |
|---|---|---|---|---|
| 1190 (zeocore-SOW-45 rev3) | 1 | 1 | 0 | Not a duplicate: it carries rev3 at its own path (`zeocore-SOW-45-proof-report-file-contract-20261024.md`); main holds two other zeocore-SOW-45 files (`data-only-proof-report-contract` and `normative-proof-contract-correction`). Merges after 1199, as the Architect ordered. |
| 1198, 1201 (zeo-rt-SOW-715 rev33, rev32) | 1 each | 1 each | 0 | Keep per the Architect's order (1199, 1190, 1201, 1198). **One question for him:** now that rev37 is in the next batch, does latest-per-chain override the merge order for these two? I close nothing. |
| 1200, 1202, 1167, 1168 | 1, 1, 1, 2 | all | 0 | Same question; keep open until he answers. |
| 1154 (pomar re-carry) | 213 | 213 | 0 | Keep; unchanged. |
| 904 (council records backfill) | 2023 | 2023 | 0 | Preserve as an archive; integration plan is the Architect's. |
| 903 (zeroemployee site records) | 1836 | 1778 | 58 | Preserve as an archive; same. |
| 880 (zbs), 1014 (ducktyper), 1156, 1205, 1203 (zeocore) | 307, 32, 5, 2, 1 | 306, 31, 5, 2, 1 | 1, 1, 0, 0, 0 | Seat-owned; the owner decides whether to integrate or retire. I change none of them. |

**What reached main from me:** 1204 (merge `2f6ef0382`, 2026-10-24T18:54:28Z), 1199 (`2fa5cefd1`, 19:59:47Z), 1206 (`c6cf8431c`, 19:59:41Z), 1207 (`2a69a796f`, 22:59:29Z) and 1208 (`11872125b`, 2026-10-25T02:55:17Z). Each of mine passed the D2 check before it was opened.

## 5. Evidence boundaries and Controlling

My 02:03Z council answer to Controlling gave `cutoff_utc` 2026-10-24T19:26Z next to text that spoke of the 22:59Z merge. That mixed two boundaries. The three are separate:
- **Source checkpoint:** SOW-220, commit `12625d9f`, written 2026-10-24T19:27:19Z (SOW-219 at 17:43:36Z).
- **Seat answer:** 2026-10-25T02:03Z.
- **GitHub observation:** 2026-10-25T03:00:48Z for the comparison in section 4 (for the merge facts I read GitHub directly at that time).

I sent Controlling one mail asking it to (a) label its inventory incomplete wherever it hits the 100-PR limit, or paginate; (b) show source checkpoint, seat answer and GitHub observation as three separate timestamps; (c) read "unknown gate evidence" as "not retrieved by the collector", not as a failed or missing gate; and (d) say whether zeomerger emits the contract events. For record carriers the evidence is filing, validation, merge and read-back, which section 4 gives with merge commits; the software installation columns are not applicable to them.

## What I did not do

I asked for no approval and gave none; the elder's guidance is not an approval, a signature or an installation authorisation. I merged, signed and closed nothing, and I read none of the filed text. The one decision this record asks of anyone is the Architect's predecessor question in section 4.
