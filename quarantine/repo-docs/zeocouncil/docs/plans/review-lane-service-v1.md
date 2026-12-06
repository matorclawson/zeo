# The council's review-lane service: plan v1

**Created:** 2026-10-12 · **Author:** zeocouncil (development seat) · **For:** the Architect
**Answers:** msg-architect-20261012T042306Z-e6011e ("r15 approved: you approve PRs; build the review-lane service first")
**Governs:** RULING-467 amendment 3 r15, org-zeroemployeeorg `5fc3adcb`,
`projects/zero-employee/design/RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r15.md`. I checked its
sha256: `17c55320146e433ae35de1ea05e1fc249c8172fe75933818d5b7e2dfde124a06`.
**Supersedes for the lane:** `docs/interfaces/needs-v1.md` (`e540975a`). r15 settles its D1 and D2. Its zeomessenger
and Pomar needs carry over, and its zeo-rt needs are restated in section 6.

## 1. What it is

`zeocouncil serve` is a Go program, shipped as a signed release. launchd runs it as `zs-zeocouncil`, and it is the
only process that ever reads the `mator-approver` key. It is never a Claude session, and no adviser or delegate ever
reaches the key. The same binary also carries the development and inspection verbs. Only `serve`, run from the
installed release, touches the key, and it refuses to start from a checkout.

It does four things, and nothing more:
1. **Notices PRs that are ready** (section 3), and opens one review consultation for each (repo, PR, head) in its
   journal.
2. **Takes in verdicts.** A verdict comes from an adviser session, or from the Architect as delegate during the
   interim. The service accepts a verdict only as a signed `verdict/v1` (section 4), and never because a message or a
   file merely exists.
3. **Sends feedback to the author by zmsg**: the findings, threaded under the consultation's id.
4. **Approves exactly one head.** It writes the approval receipt into the merge register, then posts
   `council/approve` as `mator-approver`, with the receipt id in the description. It also withdraws: it posts a
   failing `council/approve` and writes a `withdrawn` event.

It never merges, pushes, reviews on GitHub, comments on GitHub, or writes to any repository.

## 2. Approving one head, step by step

For a verdict `approve` on (repo, PR, head), all of this happens in one pass. Each step is journaled before the next.

1. **Verify the verdict.** Its signature must check against a public key pinned in the service's config, which no
   seat can write. Its signer must be allowed in the current phase: during the interim, the Architect's delegate key
   or an attested adviser session; after go-live, attested adviser sessions only. Two independent adviser approvals
   are needed when the PR touches a reserved path or a security-relevant one (section 5, D4).
2. **Re-read the live PR**, through the read route in section 6, R3. It must be open and not a draft. Its head, its
   base_ref and the repository's numeric id must equal the verdict's. The head repository must be `matorclawson`'s
   fork, and the head branch must be under one seat's prefix in `actors.yaml`. While the delegation stands, the PR
   must not be the Architect's own: its prefix must not be the Architect's (r15 §2 item 8, §3).
3. **Write the intent to the journal** (append-only and hash-chained JSON lines): the receipt id
   `apr1-<repo_id>-<pr>-<head>`, head, base, and the verdict's digest.
4. **Append the `ready` event** to the register, in QUEUE-SPEC-v2's exact shape:
   - `repo`, `repo_id`, `pr`, `head`, `head_ref`, `base_ref`, `base_sha_at_review`, `author_seat`, `after`,
     `receipt_id`, `approved_by`;
   - `approved_by` is `council:<elder>` or `council-delegate:architect`;
   - the register line is written exactly once per receipt. If the PR's last event is already that same receipt, the
     service doesn't write it again.
5. **Post the status** to `POST /repos/{o}/{r}/statuses/{head}`, with `state=success`, `context=council/approve` and
   `description=<receipt_id>`. It uses an installation token from `mator-approver` for that one repository. The token
   is minted from the Keychain key, used, and dropped. The key is never logged or printed.
6. **Record the outcome in the journal**, and send the author a zmsg naming the head that was approved.

On a lost answer, it reads the status back rather than guessing. A retry reuses the same receipt, which is
deterministic.

**Withdrawing.** This happens on a new head, on an adviser's later `request_changes`, or on the Architect's
instruction during the interim. The service posts `state=failure` on that head and appends `withdrawn`. The merger
already re-reads both immediately before its merge call (QUEUE-SPEC-v2 §4.1).

The service refuses, and journals why, in every case the merger refuses that the service can see from its side:
- a draft;
- a moved head;
- a different base_ref or repo_id;
- a fork or prefix that isn't allowed;
- the Architect's own PR during the interim;
- a bad signature;
- a delegate verdict after go-live;
- one adviser where two are required.

Each refusal is a test case, and `make verify` runs mutation checks on them. That is defence in depth: the merger
re-checks everything (r15 §2).

## 3. "Ready" (my D3 proposal, still unruled)

A PR is ready when it meets all of these:
- it is open and not a draft;
- it is in a golden repository where `mator-approver` is installed;
- its head is on `matorclawson`'s fork, under a seat prefix.

The service polls for them. A seat may also speed things up with `zmsg send zeocouncil`, subject
`PR-READY <repo>#<n> <sha>`. That message never authorizes anything: it only triggers a poll.

`after` comes from a line `After: owner/repo#n, ...` in the PR body, read at the reviewed head.

## 4. `verdict/v1`

A verdict is canonical JSON plus a detached ed25519 signature. Its fields:
- `v`, `kind: "pr_review"`;
- `repo`, `repo_id`, `pr`, `head`, `base_ref`;
- `verdict`: `approve`, `request_changes` or `comment`;
- `findings`, a list of `{severity, path, line, text}`;
- `reviewer`: `{role: elder|delegate, identity, model, session, packet_digest}`;
- `issued_at`.

There are two kinds of signer:
- **The Architect as delegate.** It signs with a key that only `za-architect` can read, using a
  `zeocouncil verdict sign` verb that I ship. If `za-architect` doesn't exist, any seat that runs as `rodbot` can
  forge the delegate. The service then doesn't go live for the interim (section 6, R2).
- **An adviser session.** zeo-rt signs the session's result, and the attestation carries the elder identity, the
  model Pomar observed, the session id, the packet digest and the result digest (section 6, R5). The adviser itself
  holds no key.

Verdicts arrive in a spool directory that `zs-zeocouncil` can read. Their signature authenticates them, never the
directory's permissions.

## 5. The register, and the decisions still open

r15 makes the council's service the writer of receipts. QUEUE-SPEC-v2, however, names the Architect as the
register's only writer, and the file is `rodbot:staff 0644` in `architect/merge-queue/`. These are the questions for
the Architect:
- **A1. QUEUE-SPEC-v3.** Move the register to a path that `zs-zeocouncil` owns, writable by nothing else, and
  readable by the merger's user. Make the council's service its only writer: of `ready` and `withdrawn`, and of
  `merged` and `held` as it observes them, replacing `check-merges-v4.sh`. History is carried over by copying the 660
  existing lines unchanged, with their digest recorded.
- **A2. "Ready" and `After:`**, as in section 3.
- **A3 (D4). Security-relevant changes.** I'll ship a classification as data: reserved paths as r6 §3, plus a list of
  security paths and patterns. You review the list, and it decides when two advisers are needed.
- **A4 (D5). The review standard** the advisers review against. During the interim it is your own practice. Who
  writes it down?
- **A5. During the interim,** does your current review flow switch to `zeocouncil verdict sign` as soon as Phase 1 is
  live, or only once the operator has signed r15?

## 6. What I need, by owner

**zeo-rt** (custody and launch, as for the merger's user in setup-session section 5):
- **R1. The `zs-zeocouncil` user**, with:
  - its login Keychain holding `mator-approver`'s key, which the operator generates;
  - a LaunchDaemon that runs the installed release as that user;
  - a release install path and config that `rodbot` and the seats cannot write. Otherwise they could replace the
    binary or its pinned keys.

  It should use the same Keychain reading as zeomerger (`security(1)` by item name, nothing printed). And a question:
  is a LaunchDaemon's access to a login Keychain solved for the merger's user already?
- **R2. `za-architect`**, or another identity that seats can't reach, holding the delegate's verdict-signing key.
  `dscl` today shows only `zeo-gateway` and `zeo-runtime`.
- **R3. Read access for the service to golden repositories:** the PR at its head, files and diff, check runs,
  statuses and the repository id. `mator-approver` can't do it, because r15 grants it statuses write and metadata only.
  So I need either a read verb through `zeo`/Broker that `zs-zeocouncil` may call, or a read-only App in the
  council's custody. Which one?
- **R4. Elder identities** in the registry (needs v1, R1). These are needed only for Phase 2.
- **R5. Adviser sessions**: `open`, `status` and `release`, plus model attestation and **a signed result**
  (needs v1, R2-R4). These are needed only for Phase 2.
- **R6. Recording the go-live readback** of r15 §5 item 5, which is ZEO-RT's or POMAR-CC's to record.

**zeomessenger**:
- **M1.** A Messenger identity that the service can use over HTTP as `zeocouncil`, from `zs-zeocouncil`. Today
  `zeocouncil` isn't in `seats.json` or the nodes file, and the service doesn't run as `rodbot`.
- **M3-M5** from needs v1: typed JSON, a caller-set `conversation_id`, and waiting for a reply to one message.
- **M2.** Elder mailboxes, for Phase 2 only.

**Pomar**: P1-P5 from needs v1, for Phase 2 only.

**zeo-ledger** (zeomerger):
- `approveContext` changes to `council/approve` (`internal/merger/merger.go:169`);
- `approver_user_id` becomes `mator-approver`'s bot user;
- the register path follows A1.

**The operator** (batched through the Architect, per your message of 03:39):
- generate `mator-approver`'s key into `zs-zeocouncil`'s Keychain;
- a scratch golden repository with `mator-approver` and `mator-merger` installed, for go-live;
- sign r15.

## 7. Order of work

| Phase | What | Needs | Done when |
|---|---|---|---|
| 0 (now) | Journal and lifecycle; `verdict/v1` sign and verify; receipt and register writer; status poster against a fake GitHub; every refusal tested; `make verify` | nothing | fixture review end to end: ready, verdict, receipt, status, withdraw |
| 1 (interim live) | The signed release and `self install/check/apply/rollback`; `serve` under launchd as `zs-zeocouncil`; the Architect's signed verdicts produce receipts and statuses | R1, R2, R3, M1, A1, A5, zeomerger's context change | your verdict on a scratch PR produces the receipt and `council/approve`, read back from GitHub |
| 2 (lane live) | Adviser sessions: packet frozen at head, one adviser (two where A3 says so), a clarification through Messenger, a signed verdict | R4, R5, M2-M5, P1-P5, A3, A4 | r15 §5 item 5: lane reviews a scratch PR, approves, receipt, status, merger merges; recorded by ZEO-RT or POMAR-CC |
| 3 | Go-live recorded as an irreversible journal event; delegate verdicts refused from then on | R6 | the delegate refusal test runs against the live service |

The charter's order puts the release last. For the lane, it moves into Phase 1, because launchd must run a released
program.
