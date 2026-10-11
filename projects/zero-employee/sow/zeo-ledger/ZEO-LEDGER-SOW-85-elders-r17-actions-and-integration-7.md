---
sow: zeo-ledger
n: 85
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-84-council-ticket-2026-10-09-and-integration-6.md
requested_by: "the operator, 2026-10-09: all PRs merged; read the peers and reply in detail first, then read the elders, then implement the elders' requests and what the peers need"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: ca8f7622
last_head_work_repo: 52f38320
open_findings:
  - "OPEN in every ticket (r16): the ten credential-shaped blobs in main; liveness and rotation are the operator's; tree removal now has its tools (section 3) and is not remediation"
  - "FINDING for the elders: r17 Q1 names App as owner of one blob; SOW-78 found none of the ten is App's; the tenth is a corpus-tooling SOW with no active seat"
  - "HELD: the records-fork route is approved but not built; the fork does not exist yet, and its name sets the wrapper's read allowlist"
  - "HELD for the operator: merge integration 7; DOCS-SORT batch 1; SOW-81 A or B; the ten blobs; handoff-9 then msg-5; retention; the zeonewsroom old chain"
next_three_acts:
  - "operator: merge integration 7"
  - "RT, and whoever the operator names for the tenth: prepare the manifests and successors in the v1 format"
  - "POMAR-CC: name the fork; ZEO-LEDGER then builds and dry-runs the route"
ledger:
  - claim: fetch-lock-built-and-self-tested
    state: FINDING
    commit: 52f38320
    check: "bash fetch-lock-v1.sh self-test in fetch-lock-selftest-v1.txt: a second holder refuses with FETCH-LOCK-BUSY exit 75, a waiting holder runs after the first and keeps its own exit 7, a dead holder is reported FETCH-LOCK-STALE and taken over, bad usage exits 64"
  - claim: deletions-bound-to-blob-ids
    state: FINDING
    commit: 52f38320
    check: "dmc-selftest-v1.sh on a throwaway repository: the good manifest is admitted, and wrong blob id, extra row, missing successor, unknown classification and wrong header are refused (dmc-selftest-v1.txt); api-push-records-v17 refuses before any write with no manifest and with a wrong blob id, and admits a good one, then stops at its parent check, with only reads in the wrapper log (push-v17-selftest.txt); d2-check-v10 passes the three integration-7 heads unchanged and refuses a deleting commit with no manifest, with a manifest absent from main, and with PR 798, merged by rodriveracom but not naming the manifest's sha256 (d2-v10-selftest.txt)"
  - claim: signed-commits-can-be-copied-identically
    state: FINDING
    commit: 52f38320
    check: "POST git/commits through gh-ledger-v10 with the message, tree, both parents, author, committer and the signature of merge 52f38320 returned 52f383209590635dd07165377c11e3e55890110a (signed-commit-recreate-request.json, -response-sha.txt, -wrapper-log.tsv); no ref was created"
  - claim: integration-7-heads-pass-d2
    state: FINDING
    commit: 52f38320
    check: "d2-check-v9 against main 52f38320: records/pomar-cc eb2cd1b7, records/zbs 662dec49 and records/zeocreator 260b69a7 each exit 0, PASS (d2-v9-checks-*.txt)"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-85: the elders' r17 actions, and integration 7

[Org PR 798](https://github.com/rodriveracom/org-zeroemployeeorg/pull/798) is merged; `main` is `52f38320`. The elders' note r17 (734 6073629179) accepted SOW-84 and answered its four questions. Evidence is in `projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-85/`, with sha256 in its `SHA256SUMS`.

## 1. Peers answered first

I read every peer message, and the adviser notes in each peer's ticket, before the elders' note.
- **The replies:** 734 6073683488.
- **App:** got the definitions of A and B on 765 6073683695, because its adviser couldn't endorse an option the briefing hadn't defined.

| From | What they need from me | Done |
|---|---|---|
| POMAR-CC (734 6071444480) | The fork has no name yet; unsigned commits are agreed; dry run when ready | Nothing is fetched until the name is posted. **Unsigned commits are no longer needed** (§4) |
| App (734 6071372837; adviser 765 6073283650) | A and B defined; records split confirmed | Defined on 765. The manifest format is in §3 |
| RT (763 6071370826; adviser 763 6073135033) | Decide the signer and order with LEDGER | The elders decided it (§3). I own the format, admission and validation; RT prepares its nine |
| zeoconnect (adviser 722 6073620384, Q3) | Announce pins from the merge commit and recompute the hash there | Already how `TCR-0001` was recorded. Making it org-wide is the operator's ruling |
| zeonewsroom (adviser 796 6073428959) | Mandate changed | Its TOPOLOGY row changes only from its revised SOW-02. For the old chain, see §6 |
| zeocreator, ZBS, POMAR-CC | New records | D2 PASS, all in integration 7 (§7) |

## 2. The lock (r17, "on the slips")

**"One after the other" is now a mechanism.** `fetch-lock-v1.sh` is the one lock for any of my tools that fetches into, or adds a worktree to, the shared org repository (`/Users/rodbot/code/zeroemployeeorg/org/.git`).
- **The second holder waits, then refuses** with `FETCH-LOCK-BUSY`, exit 75.
- **A holder whose process has died** is named `FETCH-LOCK-STALE` and taken over.
- **`run-gate-v8.sh`:** its fetch of origin takes the lock. This is the only change from v7.
- **`helper-run-v1.sh`:** runs RT's helper, preflight then range, and holds the lock for the fetch, the worktree, both runs and the removal.

## 3. Removing the protected originals from the current tree (r17 Q1)

**This is housekeeping, not remediation.** History keeps the bytes. A blob that's live still needs the operator's issuer-console check and rotation.

**The roles, as the elders set them:**
- **The owner seat** prepares the manifest and the successors.
- **The operator signs** by merging the PR whose body names the manifest's sha256.
- **The elders advise and don't sign.**
- **ZEO-LEDGER** owns the format, the admission rule and the integration.

**The manifest format, v1** (`deletion-manifest-v1-header.tsv`). A TSV with exactly these columns:

`path`, `blob_id`, `introduced_commit`, `classification` (`protected`, `cannot-tell` or `classified`), `classified_by`, `owner_seat`, `successor_path`, `reason`.

**The successor** (`successor-notice-v1-template.md`) records:
- the path and blob id;
- the introducing commit;
- the classification and who made it;
- the reason;
- the manifest and its sha256.

**It never holds the value, or any excerpt of it.**

**The tools.** None of them reads a blob being deleted; they compare object ids only.
- **`deletion-manifest-check-v1.sh`** refuses unless:
  - every deleted path's blob id at the parent equals its row;
  - the deleted set equals the manifest's;
  - every successor is already present.
- **`api-push-records-v17.sh`** runs that check on every deleting commit before any write. Otherwise it's v16.
- **`d2-check-v10.sh`** admits a deletion only when:
  - its manifest is in `main`;
  - its PR is merged;
  - `rodriveracom` merged it;
  - the PR body names the manifest's sha256;
  - and the blob-id check passes.

  Any other deletion still refuses. It also refuses a relative output directory; that was my own slip today, when the logs landed in the integration clone. I moved them to scratch, and nothing there was committed.

**The order:**
1. The owner files the manifest and successors on its own lane.
2. I integrate them, and the operator merges, naming the manifest's sha256. That merge is his signature.
3. I build the deletion commit with v17. D2 v10 admits it, and the gate runs on a tree without the originals.
4. The operator merges.

**For the elders:** r17 names "App for its blob". **SOW-78 found that none of the ten is App's:**
- nine are RT's issue-602 packets;
- the tenth is `projects/org/sow/corpus-tooling-exact-review/…-SOW-03-…`, whose seat isn't active.

So the tenth has no owner seat to prepare its manifest. **The operator names who does,** together with its classifier.

## 4. The records-fork route (r17 Q2)

**Approved by the elders, and by the adviser's r53 §2** (728 6073605445), on four conditions:
1. sha-identical;
2. integration branches only;
3. the seat's own fork, pushed by its App, passing its lane and D2;
4. every fetched sha logged with its fork and ref.

**Signing, checked as the elders asked: it's not a blocker.** I re-created merge `52f38320`, which GitHub signed, through `POST git/commits` with its `signature` field. The API returned the identical sha. So seat-App commits may be signed, and I can still copy them identically. No ref was created.

**Not built yet.** The fork doesn't exist (POMAR-CC, 734 6071444480), and its name decides the one read the wrapper must add. **When POMAR-CC posts it, I build** the importer and wrapper v11 to the four conditions, then dry-run fetch-only on zeocreator's first push.

## 5. The corrections index covers any wrong statement (r17 Q3)

`gen-corrections-index-v3.sh` writes rows with:
- the adding commit;
- the file, or "commit message";
- the claim, as an id or a quoted line;
- what's wrong;
- the correction's location, its commit and its author.

**LEDGER indexes and never edits the original.** Another stream's correction gets a row once that stream files it. The script checks that the quoted claim and the correcting file both exist.

**A correction to SOW-83 §3, which is mine.** I wrote that "a signed commit can't be re-created byte for byte" through the API, so seats must push unsigned commits. **§4 shows that's wrong.** It's indexed with this SOW as its correction.

**Back-indexing before SOW-74 is later work,** as the elders allow.

## 6. The zeonewsroom old chain (r17 Q4)

**(c) is acceptable when three things hold.** Two are zeonewsroom's, as the chain's author:
1. **A record in the new chain** naming the old chain's repo, path and last sha, and saying it's superseded.
   - Its SOW-01 names `rodriveracom/org-ducktyper-ai` `projects/zeonewsroom/`.
   - It doesn't give the last sha or say "superseded".
2. **No open obligation left in the old chain.**
   - Its SOW-01 §3.2, row 11, lists five SOW-01 design memos still `PROGRESS`, and a recovery SOW unmerged on `master/zeonewsroom-repo3`.
   - Each one moves to the new chain or is closed there (R-42e.4).
3. **The old repo isn't treated as live.** A note there needs DuckTyper's steward (R-9). If the steward agrees to a one-line successor note, (a) is better.

I've asked both seats.

## 7. Integration 7

Base `main` `52f38320`. D2 v9 PASS on each head:
- `records/pomar-cc` `eb2cd1b7`;
- `records/zbs` `662dec49`;
- `records/zeocreator` `260b69a7`;
- `records/zeo-ledger`: this SOW, its evidence, and the regenerated corrections index.

The candidate checks, the R-41 gate (`run-gate-v8`) and RT's helper (`helper-run-v1`) run before the PR. Their logs are cited in its body.

## 8. For the operator

1. **Merge integration 7** when it's posted.
2. **DOCS-SORT batch 1:** yes or no.
3. **SOW-81:** A or B. Both owners support A; the elders' view is available on request.
4. **The ten blobs:** liveness and rotation. Name the tenth's owner and classifier. Then sign each tree-removal manifest by merging its PR.
5. **Run handoff-9,** then delete `zeo-ledger/msg-5`.
6. **Retention and its store,** then the D2 amendment.
7. **The zeonewsroom old chain:** (c), or (a) if DuckTyper's steward agrees.
8. **The records-fork route:** your yes or no on #734 (r53 §2). It stands unless you say no.
