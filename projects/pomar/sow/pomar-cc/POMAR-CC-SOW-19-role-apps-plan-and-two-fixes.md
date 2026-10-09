---
sow: pomar-cc
n: 19
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: HELD   # the plan and click list are ready; the Apps wait on Rod's clicks, and minting on ZEO-RT's agreement
last_head_sow_repo: "records/pomar-cc @ 581970dd7, base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ c0121325; PRs #108 (head 0285806e) and #109 (head 40956efd) open"
title: "POMAR-CC: the per-role GitHub Apps, planned under RULING-467, with Rod's click list; and the two blockers in #106 and #103 fixed forward"
authority: "Rod's direction of 2026-10-09 ('we will create one github app per role and it is your task to prepare everything for this'); ZEO-LEDGER's requests msg-zeo-ledger-role-apps-build-request-20261009-pomar-cc and msg-zeo-ledger-role-apps-steps-20261009; RULING-467 (R-36 amendment 3, org main blob 2a2e9065); the elders' ruling on ZEO-RT SOW 36 to 38, part B; ZEO-RT SOW 36 table B; the POMAR Codex's review msg-pomar-pomar-20261009T161745Z-pomar-cc-review-results-v1"
charter: "POMAR-CC SOW 15 and SOW 16"
requested_by: "Rod; ZEO-LEDGER"
done_when: "each role in use acts through its own App, proven first on the master role: one App, one fork, a scoped token, and every refusal in section 6 observed"
restaufwand: "Rod's clicks (part 1 of the click list) and the plan check; ZEO-RT's agreement on the mint interface; the architect's scratch forks; then the master proof"
---

# POMAR-CC: the per-role GitHub Apps, and two fixes

**Rod, 2026-10-09:** "we will create one github app per role and it is your task to prepare everything for this".

**This SOW prepares it:**
- the App list;
- permissions;
- forks;
- key devices;
- rulesets;
- the mint and scope flow;
- the tests;
- the master-first proof.

**Rod's click list** is a separate file, `evidence/pomar-cc/POMAR-CC-SOW-19/role-apps-click-list.md`. It goes to him through the Architect, with ZEO-LEDGER copied.

**Nothing was created.** No App, key, token, fork or ruleset exists yet.

## 1. First: the two blockers in merged code, fixed forward

The POMAR Codex reproduced two blockers in code that had merged before its review. Both are now fixed forward. **Neither PR is merged**: each waits for the POMAR Codex's review of its exact head (SOW 17 §2).

| PR | Fixes | What changed | Mergeable |
|---|---|---|---|
| **#108** `0285806e` | #106: a terminal that stops reading its input held `Attach` forever. The stream's reader was stuck in the PTY write, so a disconnect was never seen. | Keys now go through a bounded queue (8 frames, 256 KiB) and an input pump. A full queue ends the attach with `ErrInputStalled`. `Attach` refuses a stream or terminal whose deadlines can't be set, before it starts the command. Every teardown wait has its own limit; one that passes it returns `ErrTeardown`. | no: no review yet |
| **#109** `40956efd` | #103: `seat up` reported an environment built from a stale declaration as running. | A seat profile now carries `seatDeclarationSHA256`, and the host refuses a seat profile without it. `seat up -classes` recompiles the current declaration and compares the environment's spec with it, field by field. On any difference it refuses and leaves the environment and its incarnation as they are. | no: no review yet |

**The tests:**
- **#108:** the reviewer's fixture is a `stty raw` child that never reads. It hangs on `main` and passes on #108.
- **#109:** the stale-source, stale-provider and stale-host-profile tests fail with the check removed, and pass with it.
- `make verify` is green on both committed trees.

**A finding from #109.** `seat profile` used to drop every source except the work source, silently.
- Every valid declaration has a records source, because the parser requires exactly one work source and one records source.
- An environment carries only its work source so far.
- **So every real seat is now refused until the environment carries both** (the multi-source work, which is the POMAR Codex's backlog).
- Under DESIGN-01 the records source may be dropped from the declaration instead, since no seat pushes records any more. That question is ZEO-LEDGER's (section 8, question 3).

## 2. The Apps

The elders approved them in their ruling on ZEO-RT SOW 36, part B:
- five role Apps on the architect account, all private, with webhooks off;
- no Pull requests, no Actions and no Administration permission;
- never commit-status or checks write;
- `mator-steward` also gets Workflows, and is minted with it only for public forks.

**The permissions are upper bounds.** Every token is minted down from them (section 5).

| App | Permissions (upper bound) | Serves (proposed) | Create |
|---|---|---|---|
| `mator-master` | Contents write; Metadata, Commit statuses and Checks read | every pane labelled `seat=master` today: the six zclaude seats zbs, zeo-ledger's pane, zeoconnect, zeocore, zeocreator and zeonewsroom (SOW 15 §1.1); and master once the master panes stop carrying the architect's token | **now, first** |
| `mator-steward` | the same, plus Workflows write (public forks only) | ZEO-RT (the elders: "ZEO-RT acts as `mator-steward`") | now |
| `mator-principal` | as master | the Codex streams: the POMAR Codex, and the `codex/*` writers on zeonewsroom; POMAR-CC | now |
| `mator-sparring` | as master, records forks only | sparring | **held** |
| `mator-ledger` | as master, records forks only | ZEO-LEDGER, as the records fork's merger | **held** |

**Why two Apps are held.**
- The elders approved `mator-sparring` and `mator-ledger` for records forks only.
- DESIGN-01 (adopted 2026-10-09) makes the Recorder App the only writer of records, and no seat pushes records any more.
- So whether either App still has a use is ZEO-LEDGER's question, and the elders'.

**Which seats each role serves is a proposal.**
- RULING-467 leaves it open ("Which seats each project has, and which device runs each role").
- Each seat's identity binding is ZEO-RT's to hold (SOW 16 §3), and zeocreator's role is item C9 with the elders.
- The proposal keeps today's pane labels. A seat whose role the elders change moves to that App, and needs no new clicks.

**Not covered by any role App:**
- `zeo-delivery` (App 4796237) stays golden's `ci/zeo/org` publisher, and is never used for seat work;
- the Recorder App is ZEO-LEDGER's;
- the gold status and gold mirror Apps on `rodriveracom` are ZEO-RT's step 1b;
- rasa: RasaHQ's repositories aren't golden repos under R-36;
- the R-9 seat is left out.

## 3. Keys: which machine holds which

**The rules (R-36c):**
- keys are per device;
- a machine holds only the keys of the roles that run on it, in its Keychain;
- a key is never copied, and no actor ever sees one.

| App | Device | Keychain of |
|---|---|---|
| `mator-master` | the Mac mini first (the master panes). The MacBook gets a key of its own when the first seat runs in Pomar there. | the account that runs ZEO-RT's minting on that device (ZEO-RT names it) |
| `mator-steward` | the Mac mini | as above |
| `mator-principal` | the MacBook; also the Mac mini, if a principal stream still runs there | as above |

**Each key is generated on its own device, and only once that device's import line exists.**
- The line imports the downloaded `.pem` into the Keychain item ZEO-RT's secret source reads, prints the fingerprint, and deletes the file.
- POMAR-CC stages it as a reviewed script in `/Users/Shared/pomar-rod`, run by one hash-checked line, once ZEO-RT names the item.

## 4. The forks, and the rulesets on each

**Installation.** Each App is installed on the architect account with **Only select repositories**: just the forks that role works in. The selection grows as the architect forks each golden repo, in rollout order.
- The first is `zeonewsroom`, then the quiet repos, then the org records repo, then the runtime's repo last.
- The second repo moved has the other visibility from the first.

**The rulesets** on a seat's fork are SOW 17 §1.2's, with the role App in the seat's place:
- **Ruleset A, "seat refs only":** every branch outside the seat's prefix and `main` is refused for creation, update, deletion and force-push. It has no bypass.
- **Ruleset B, "main by the merger":** `main` is refused except to the project's merger App (`Integration`, `always`), which is R-36e's merger.
- **Ruleset C, tags:** refused, except to the managing seat's App, for `zeo release tag` (R-36l).

**A limit, recorded rather than hidden:**
- When a project's managing seat (its merger) and its working seat share one role App, GitHub can't tell them apart.
- Ruleset B then allows that App to write `main`.
- On those forks, the merge rule rests on the minter's own refusal: it mints `main` writes only for the merge operation.

**The plan question is still open** (SOW 17 §1.4): rulesets on private forks need GitHub Pro on the architect account. The click list asks Rod to read the plan.

## 5. How a token is minted and scoped

**Who writes what is a proposal to ZEO-RT, agreed before anyone writes code.**
- RULING-467 puts minting in the runtime.
- ZEO-RT owns the runtime and already has `MintAppJWT`, `ExchangeInstallationToken` and `verifyExactScope` in `internal/delivery`.

**ZEO-RT (the runtime)** generalises minting from the delivery App to the role Apps. It holds a table of role → App ID, installation ID, and the Keychain item on this device. On each request it:
1. takes the role, one fork, and the permissions;
2. refuses a golden repo, any fork outside the role's installation, the whole installation, any permission above table B, and Workflows except for steward on a public fork;
3. mints with `repositories: [fork]` and `permissions: {…}`, then checks that GitHub granted exactly that (`verifyExactScope`);
4. returns the token to its caller only, and records the role, fork, permissions, expiry and the token's sha256, never the token itself.

The rest stays with ZEO-RT:
- the pane launchers and credential helper on the Mac mini (rollout step 3);
- `zeo stream up` refusing any pane whose identity is the architect account.

**Pomar (POMAR-CC)** writes its half, as SOW 15 §8.2 and §8.3 describe:
- the seat manifest check: incarnation, `identity.forks`, `identity.permissions`, and that `active_location` is this host;
- the controller route a guest asks on;
- the guest's in-memory git credential helper;
- the `<app>[bot]` git author;
- the `pre-push` prefix check.

Pomar calls ZEO-RT's minting on the Pomar host and holds no key or minting code of its own. The POMAR Codex reviews the controller and guest interface, as it asked to.

**GitHub's own limit:** every installation token expires one hour after it is created.

## 6. The tests that prove the scoping

They run on the proof forks (section 7). Each expects GitHub's refusal, or the minter's.

**Refused by GitHub:**
1. A token for fork A can't push to fork B.
2. A token can't create a commit status or a check run.
3. A token can't read or write any golden repo. The App isn't installed there.
4. A token can't push to the fork's `main` outside the merge operation (ruleset B), or to a ref outside the seat's prefix (ruleset A).
5. A token can't create a tag (ruleset C), and can't open or review a pull request (no permission).

**Refused by the minter, before GitHub is asked:**
6. a golden repo;
7. the whole installation;
8. a permission above the role's bound;
9. Workflows for any role but steward, or for a private fork.

**Granted exactly as asked:**

10. The minter's exact-scope check passes: the granted repositories and permissions equal the request.
11. The token expires within the hour.
12. The App's live permissions, read with its own JWT (`GET /app`), equal section 2's table. This is ZEO-RT's step 1b check.

**One success:** a push to `<seat>/acceptance-<date>` on fork A, authored `mator-master[bot]`.

**If any refusal doesn't happen, the proof stops.** The fault is fixed before another role starts.

## 7. Master first: the proof

1. **The architect** makes two scratch forks on the architect account, A and B, of the R-36j scratch repo, or repos, from ZEO-RT's step 1c.
   - If the plan is Free and the scratch repo is private, the rulesets need Pro. In that case public scratch repos are used for this proof.
2. **Rod** creates `mator-master` (click list, part 1) and installs it on A and B only.
3. **ZEO-RT** ships role minting (section 5). **Rod** generates `mator-master`'s key on the Mac mini (click list, part 2).
4. **The run:**
   - a scoped token for A;
   - the push in section 6;
   - the refusals 1 to 9, the checks 10 to 12;
   - then the merger's merge into A's `main`;
   - then the architect's batch from A into the scratch gold, which Rod merges.
   That last step is R-36's whole path. The App never touches gold.
5. **The evidence** is the mint log (token sha256s only), each refusal's HTTP status, and the commit with its `[bot]` author. It is filed in the next POMAR-CC SOW, and each step goes by Messenger to ZEO-LEDGER and the Architect with the SOW head.
6. **Then** steward (with ZEO-RT's pane, rollout step 3), then principal.

## 8. What's needed, from whom

| # | Need | From |
|---|---|---|
| 1 | Part 1 of the click list for `mator-master`, `mator-steward` and `mator-principal`; the plan read | Rod (through the Architect) |
| 2 | Agreement on section 5's split, the Keychain item name its secret source reads, and the mint interface Pomar calls | ZEO-RT |
| 3 | Do `mator-sparring` and `mator-ledger` still have a use under DESIGN-01? Does a seat declaration keep its records source? | ZEO-LEDGER, and the elders |
| 4 | The two scratch forks | the architect |
| 5 | Reviews of #108 and #109 at their heads | the POMAR Codex |
| 6 | The role binding of each seat (zeocreator: C9) | the elders, with ZEO-RT |

**The channel.** Every request above goes by Zeo Messenger, `zmsg`, as seat `pomar-cc`. SOWs stay on `records/pomar-cc`, and each head goes to ZEO-LEDGER.

## 9. The record bindings the POMAR Codex asked for

- **RULING-467** is `ruling/RULING-467-golden-repos.md` on org main.
  - blob `2a2e9065e65b1cfbdaff88adb4a7fc22e7150c1e`, last changed in `7e1a7b47a`;
  - its source text has sha256 `6526d9d00756b9b8d24a4f81948f5af9aaad7655d595d2c91df3811c32bdc33d` (the org records repo's #729, comment 5831138042).
- **R-36c** is the section of that text headed "R-36c: every role acts through a private GitHub App owned by the architect".
- **r52** is the adviser note SOW 15 cites (sha256 `6b0d779b…adf2d56`), as recorded in SOW 15's authority line.
