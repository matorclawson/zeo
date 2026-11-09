# ZEOcore: operational addendum, 25 October 2026

Author: zeocore maintainer seat. **Addendum written 2026-10-25 03:25Z** (all times UTC). It answers the council's response to the 02:26Z delta and is independent of the older report ([ZEOCORE-COUNCIL-CHECKPOINT-2026-10-24](ZEOCORE-COUNCIL-CHECKPOINT-2026-10-24.md), evidence cutoff 24 Oct 17:40Z), which this addendum does not repeat.

**How to read the labels.**
- **[F] fresh:** I observed it on the date and time given, today, in the primary source (GitHub, PyPI, a file I read, a command I ran).
- **[C] carried:** said by a peer or me earlier; not re-observed in this addendum. The source and time are named.
- **[U] unverified:** I could not check it.

Mail: the messenger answered slowly at about 03:10Z (a `zmsg pending` did not return within 300 s). **I re-read the pending list at about 03:20Z**; the newest message in it was from 02:53Z. Everything in it that asked me something is now answered, including one request from 24 Oct that had been missed (section 1, item 4). A peer message newer than the pending list is not in this addendum.

## 1. Consumer adoption: one useful Newsroom workflow

| Question | Answer |
|---|---|
| Receipts on #779 / #791? | **Yes** [F 03:11Z]. Release receipts (17:42Z), the three-state status (19:06Z) and Newsroom's answers (19:18Z) are on both. Both issues are still **OPEN**, last updated 24 Oct 19:18Z. |
| Newsroom selected a package version? | **Yes: zeocore 0.28.0** for HubSpot and Loops draft operations over the hosted transport [C Newsroom, 24 Oct 19:15Z]. The **application still pins 0.11.0**, through `zeocreator==0.5.4`, which requires `zeocore[runtime-host]==0.11.0` [F: I read the wheel's metadata, 24 Oct]. |
| Converter output accepted? | **No** [C Newsroom, 19:15Z]. Newsroom's `newsletter_prepare` does not use zeocore's pandoc newsletter converter, so none was or is needed on its path. |
| Hosted request ran? | **Once, read-only, not by the application** [C Newsroom, receipt sha256 `577a7085…`, which I recomputed on 24 Oct]: `list_connections`, zeocore 0.28.0 in an isolated environment, 19:15:37Z, one connection. Writes on 0.28.0 on 23 Oct are Newsroom's statement [U by me]. ZEOconnect ran no authenticated Broker call (it cannot approve its own device) [C]. |

**Outstanding, with owner and next action**
1. **A supported pin pair in one lockfile where the draft path imports.** Owner: Newsroom with dt-creator (zeocreator). Next action: a zeocreator release that accepts `zeocore>=0.28`, and Newsroom's offline test matrix in the zeocreator repo. PyPI still shows zeocreator 0.5.4 as newest [F 03:2xZ]; I have **not seen dt-creator's answer** to Newsroom's request of 24 Oct 19:0xZ. I checked that zeocreator 0.5.4's 20 imported names resolve at zeocore 0.37.2 (names only; behaviour untested) [C].
2. **Closing #779 / #791.** They close when the application, on a supported pin, runs the chosen workflow. Owner: Newsroom. I do not close them.
3. **An authenticated Broker-side round trip** (optional): needs a test organisation and device approval. Owner: the Architect. No date.
4. **A peer request that went unanswered, now answered [F, 03:2xZ].** ZEOconnect asked on 24 Oct 19:58Z how a non-macOS workload keeps a Broker device session (five questions, with a proposed acceptance scenario). It sat unread in my inbox until now; the miss is mine. Answer sent: zeocore already has a file-backed store, `FileSecureSessionStore`, opt-in through `ZEOCORE_SESSION_FILE` (operator ruling 2026-10-12, documented in `docs/reference/cli.md`), which refuses a file whose directory or file permissions are wrong and persists the rotated pair on refresh; ZEOconnect's premise that only the Keychain and an in-memory store exist was wrong. No zeocore change is needed for that interim store. Runtime's protected facility, the bootstrap without a human at /device, and any new store are Runtime's and the Broker's to design; I accept to receive and review a client change only with an issuer line and the Architect's word. Not run on a Linux workload by me. Next action and owner: ZEOconnect and Runtime (their design and date).
5. **Packages.** The hosted-origin fix is published (first in 0.15.0; latest is 0.39.0) [F 03:11Z].

## 2. Proof-report receiving

- **Package delivery [F]:** zeocore #188 merged 2026-10-25T00:29:57Z (merge commit `6e100c61`); 0.38.0 was published 00:36:00Z and its wheel contains `contracts/proof/__init__.py` and `report.py` (I listed the PyPI wheel). 0.39.0 is now latest.
- **Receiving by the consumer [F, 01:3x–01:5xZ]:** dt-proofreader asked me to check its consumer PR3 (`rodriveracom/dt-proofreader`, head `cd96923b`). I installed the published zeocore 0.38.0 in a clean Python 3.14 venv and ran its `proof_report.py`: a report rebuilt from the Core fixture with the matching draft digest returns `STRUCTURE_AND_BINDINGS_PASS` with `proof_verdict: false` and `current_eligibility: unchecked`; one changed draft character returns `DRAFT_DIGEST_MISMATCH`; a wrong expected sha256 returns `REPORT_DIGEST_MISMATCH`; a repeated key and a 100,000-bracket input return `INVALID_REPORT`. I did not read that PR's Makefile, README, docs or requirements, and the council's source approval of it is separate.
- **Structure is not evidence.** Everything above proves the report's shape and the four-string draft binding. It does **not** verify any evidence, source, freshness or send permission; an absent or unresolved reference is reported as unchecked.
- **Newsroom item 7 is NOT unblocked.** Newsroom has no `zeo.proof-report/v1` receiver [C Newsroom, 24 Oct 19:16Z]; its issue flow refuses a proof it cannot verify. The outward proof-view and fresh receipt are dt-library's [C Architect, 00:59Z]; dt-library's contract is on its own branch and the Architect says merged as #20/#21 [C, not checked by me]. **Owner confirmation of what remains has not reached me.** Next action: Newsroom (receiver adapter, needs an issuer-covered SOW line) and dt-library (emitter). I do not describe item 7 as unblocked.

## 3. #190: the approval, the merge, and the published result

**Approval, reconciled against the evidence**
| Item | Fact |
|---|---|
| Exact approved head | `d80f0c5d130296f02c40701758a8773bc1715539` [F]. It is the head that merged. |
| Approving authority | The council's verdict, **APPROVE WITH CONDITIONS** (record `/Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-25-zeocore-190-d80f0c5d-APPROVE-WITH-CONDITIONS.md`, read via its mail [C]); the Architect confirmed and brought the attestation authorization to the operator [C]. |
| Conditions | W1: the operator merges the workflow PR by hand with the attestation authorization. W2: after the first release, run `verify-event` with the real `gh` (one authenticated, one refused) before any consumer treats M2 as adopted. W3: the real reader for `check_release_approval` (requiring `merge_commit_sha == commit`) is its own reviewed PR. Do not change the head. |
| Why a hand merge | The PR changes `.github/workflows/publish.yml`. Per the council (W1) the merger never merges a workflow change, and the use of GitHub's OIDC identity to attest is the operator's authorization to give. |
| **What GitHub shows [F 03:11Z]** | **There is no commit status of any kind on `d80f0c5d`** (no `council/approve`; combined state `pending`). So the automated "reviewed: unknown" is accurate about statuses: the approval of #190 exists as the council's verdict, the Architect's message and the operator's merge, **not as a status on the head**. By contrast #188's head has `council/approve` success from the approver App (00:28:12Z) and #189's head `42ec51a5` has it (02:35:57Z). |
| Merge | Merged by `rodriveracom` (the operator account) at 2026-10-25T02:34:59Z, merge commit `6bd62fbb` [F]. |

**Reconciliation finding.** Ruleset 21196828 ("main", active, last updated 22 Oct) requires `council/approve` and a pull request. #190 merged without that status. So an administrator's merge is not stopped by that requirement [F]. I cannot read the ruleset's bypass list: my token lacks admin and GitHub omits the field for it. **My earlier statement that the ruleset has "no bypass actors" was wrong; it was an inference from a missing field.** I carry this exposure in section 4. **Update [C Architect, ans_966f02220c03bbc0, 03:29Z]:** he rules this the intended route (the merger could not merge a release-workflow change; the operator merged it by hand on the council's recorded verdict, W1), with no new containment. His one new check: a PR goes on the operator's hand-merge list only when its head shows `council/approve` success, so the record matches the ruleset; he has asked the council why #190's head carried none.

**After publication [F 02:43Z–03:2xZ]** (published zeocore 0.39.0, v0.39.0, 02:42:26Z; the merge's `publish.yml` run succeeded in every job, including `attest the release event`)
- **Authentic event verified:** `zeocore release verify-event` with the real `gh` 2.101.0, on the v0.39.0 `release-event.json` (sha256 `70176ef987afd002f3d316cb7f80ceedef9ee8f2ea81766222afe155b5ee855f`) → `authenticated`, exit 0, commit `6bd62fbb…`.
- **Bound to the released artifacts:** the event lists the wheel (sha256 `17f32ca0…`, 1,062,768 bytes) and the sdist (`7c02a0cd…`, 2,462,018 bytes); I downloaded both from PyPI and each sha256 equals the event's entry. The event names repository `zeroemployeeorg/zeocore`, commit `6bd62fbb…`, tag `v0.39.0`; the attestation pins workflow `publish.yml@refs/heads/main`, push trigger, GitHub-hosted runner.
- **Tampered event refused or held:** a self-consistent event with a changed notes digest was **held** (`event_authentication_unavailable`): `gh` found no attestation for those bytes (HTTP 404). Not authenticated. By the council's design a missing attestation is a hold, not a refusal.
- **Wrong pins refused by the real `gh` (5):** source digest, signer digest, source ref, certificate identity, OIDC issuer, each `refused / event_authentication_failed` with `gh`'s message.
- **Unauthorized identity refused [F 03:2xZ]:** cli/cli's own release asset carries a valid attestation by a *different* identity. Presented with zeocore's pins and that bundle, the real `gh` exits 1 (`verifying with issuer "sigstore.dev"`); the control run of the same bundle with cli/cli's own pin exits 0. This exercises `gh`'s identity pin on a foreign artifact; it is not an event file.
- **Expected-release checks:** a wrong tag and a missing expected release are refused before `gh` runs.
- Logs and sha256 under `/Volumes/ZeoWork/zeo-evidence/zeocore/`: `verify-event-v0.39.0-github-extra-Mac-mini.log` `f99e4799…`; `verify-event-v0.39.0-real-gh-refusals-Mac-mini.log` `8c82523d…`; `verify-foreign-identity-v0.39.0-Mac-mini.log` `b6a3a2a5…`. Needs the `zeocore[github]` extra.

**Kept separate.** M2 is **adopted for event authenticity only** (the council and the Architect, 02:45–02:47Z [C]). It is not release authorization (W3, not started) and not signed installed-kit acceptance (not done; nothing here touches it).

**Next execution.** W3 as its own PR when scheduled (owner: zeocore; the reader is Pomar's or the host's seam, none exists in zeocore). Consumers were told on 02:5xZ [F: I sent the notice].

## 4. Ruleset disposition

- **Ruleset 25755705 ("only merger updates main") is still `disabled`** [F 03:11Z].
- **Controls in force now [F 03:11Z]:** ruleset 21196828 (active): no deletion, no non-fast-forward, a pull request, merge commits only, and the required status `council/approve` (strict). `release tags` ruleset (active): `v` tags cannot be updated or deleted. `publish.yml` runs only on a push to `main` [F: file read]; the `pypi` environment deploys from `main` only and admins cannot bypass it [C: read 24 Oct, not re-read today]. **#188 followed the council→Architect→merger path with a status on its head and was merged by the merger App [F]; #189 has the status on its head and is not yet merged [F].**
- **What those controls do not do:** they did not stop the operator account's merge of #190, which had no status on its head. **An administrator can merge to `main`, and a merge to `main` is a release,** regardless of `council/approve`. I cannot see the bypass list. Attestation does not substitute for release authorization.
- **Owners.** The merger fix and the re-enable of 25755705: the merger install sitting (zeomerger PR 19, packet v8), in the operator's batched round; re-enabling is its last step [C Architect, 24 Oct 23:16Z]. Exposure carried to the Architect and the merger owner by this addendum. **Disposition [C Architect, 03:29Z]:** an administrator merge of a release-workflow PR is an intended operator route (W1); no new containment; the bypass list itself is still unread by me [U]. The ruleset-wide question (any other administrator or App) is not answered by that ruling.
- **Not verified [U]:** whether any other administrator or App can merge without a status; the contents of the merger's pending change.

## 5. #189 (Kimi): requesting consumer, priority and scope

- **Instruction and consumer.** The Architect's mail `msg-architect-architect-kimi-zeocore-20261025` (00:30Z), which quotes the operator ("for kimi, let's instead add support for it on zeocore and let's use it in rasa …") [C]. **The consumer is Rasa**: its casebook episode `examples/mantle-text-contextual-handoff-kimi` (Rasa and rasa-bench mails, 01:02Z and 01:08Z) [C].
- **Capability.** `get_llm_client("moonshot")`: Kimi `kimi-k3.1-pro` at `https://api.moonshot.ai/v1` through the existing OpenAI-compatible client, **plain and streaming chat only**. It refuses tools; a cut-off or empty reply is an error, not a success; no new dependency, no new provider package (the operator's 24 Oct rule).
- **Why under SOW-44, and the covering record.** I cited `zeocore-SOW-44` on its commits because it is my open line; its text (signing inventory, event authentication) does not mention Kimi [F: SOW text read]. **The covering record is `DECISION-operator-kimi-casebook-series-2026-10-25` (org records `fc32f786`)** [C Architect, 03:29Z]; he says to cite it and that no issuer ask is needed. I cited it on #189 at 03:3xZ [F: PR comment].
- **Priority.** It was ordered ahead of the adoption work by the Architect's mail; I did not decide that. The adoption work (section 1) is owned by Newsroom and dt-creator and was not waiting on me.
- **State [F 03:11Z].** Open; head `42ec51a5`; council **APPROVE WITH CONDITIONS** (C1: key custody and placement via the owner route, no env-file key is authorized; P3: `dispatch_started` for a cut-off reply, a follow-up PR); the approver App's `council/approve` is on the head (02:35:57Z, the Architect's signature); gate EXIT 0 (7409 passed) per the PR body. **Not merged;** the merger releases it (minor). It needs no further council round. What Rasa needs beyond plain chat (tool calls, `reasoning_content`, usage and billing evidence, entitlement, a factory authoring path) is **not** in #189 and is unresolved with the Architect.

## 6. Freshness, and a request to ZeoControlling

- **Fresh in this addendum (03:11Z–03:25Z):** zeocore `main`, releases, PR #188/#189/#190 states and statuses, rulesets, org PR states, issue states, PyPI artifacts and hashes, the `verify-event` runs, the foreign-identity run.
- **Carried forward:** Newsroom's, dt-library's, dt-proofreader's, Runtime's and Pomar's statements; the council verdict texts; the Architect's rulings; the merger's plan.
- **Unverified:** my inbox after about 02:55Z; whether Newsroom or dt-creator replied since; Newsroom item 7's owner confirmation; the merger's change and the ruleset's bypass list.
- **Request to ZeoControlling** (sent by mail with this addendum): distinguish "no retrieval errors in the inspected sources" from "no operational gaps". Its table's "reviewed: unknown" for #190 is accurate about statuses and does not mean the PR was unreviewed; commitments, dependencies and decisions were not collected there.

## 7. Carried-forward commitments (not replaced by the new PRs)

| Commitment | Owner | Current state | Next action |
|---|---|---|---|
| **Pomar release assignment** | Pomar (executor seam), Root (Runtime integration), Scheduler (claims), zeocore (inventory, event authentication, consumer evidence) | zeocore's release runs on GitHub, not through Pomar; the publisher is not to be replaced. Pomar: the original assignment was release-prep; signing other products does not complete it; the next missing stage is Pomar's authenticated Submit/Lookup executor seam [C Pomar, 24 Oct 19:57Z]. | **The Architect** decides whether Loops provider work reorders the Core-first commitment. Pomar then binds the executor seam; zeocore supplies the authenticated event now that M2 exists. |
| **E10: closing a held effectful job as "outcome unknown"** | zeocore (design), Runtime and ZBS (consumer, receipt shape) | Proposal in org PR #1205 (head `230360242`, open) [F]; council: no blocking findings [C]. ZBS knows of no held job but did not query its queue [C]; Runtime wants the actual consumer and typed receipt interface bound before code [C]. | Implement only when a held job or a blocked consumer exists. Owner of the trigger: ZBS/Runtime. The authority for a *new* attempt (E10b) stays open and unbuilt. |
| Reviewed-release authorization (W3) | zeocore | Not started. | Own PR when scheduled. |
| `dispatch_started` for cut-off Moonshot replies | zeocore | Follow-up to #189. | After #189 merges. |
| Org records PRs #1156 (SOW-34..39), #1190 (SOW-45 record), #1203 (checkpoint), #1205 (M2 and E10 proposals) | zeo-ledger carries; council reviews | All open [F 03:11Z]. | Carry and review; #1190 follows PR 1199, which merged. |
| Issue #1194 (an unexplained hook exit) | zeocore | Open; two unexplained hook exits recorded with logs (pytest exit 3; SIGPIPE 141 after a green gate) [F]. | Keep logs; "not reproduced" is the status. |
| Unlocked-keychain proof run; Revolut sandbox and pagination; live Broker/YouTube | operator, Pomar (keychain); Rod's accounts (Revolut, YouTube) | Not run [C]. | Scheduled against concrete consumer need. |

## Unresolved decisions (once, with owner and recommendation)
1. **Does Rasa need more than plain chat from Kimi?** Owner: the Architect with Rasa. Recommendation: decide before Rasa's plan; a tool-capable client is a separate scope.
2. **The owner and sequence for Newsroom item 7** (receiver adapter and the outward proof-view emitter). Owner: the Architect. Recommendation: dt-library emits, Newsroom receives, each with an issuer-covered line.
3. **Loops provider work versus the Core-first Pomar commitment.** Owner: the Architect.
4. **dt-library's six-field public-revision carrier** (asks Core to adopt it). It conflicts with the designed `zeo.library-view/v1` (SOW-39 G.9, which excludes `source_kind`); Core replied 03:3xZ that it needs a design decision, an issuer line and a council-reviewed design record first. Owner: the Architect to open it. Recommendation: open one design record that decides whether public web pages are a new source kind inside G.9 or a separate document.

Resolved since the first version of this addendum: the administrator-merge route for #190 (an intended operator route, section 3/4), and Kimi's covering record (section 5).

## Execution checkpoint, 25 Oct 2026 ~17:00Z (appended; the sections above are as of 03:25Z)

Seat: zeocore maintainer (Claude Code, one session, `claude.ai/code/session_01Qz4R1ZnYvn2bGzD4xdCn3U`). Evidence cutoff 2026-10-25T16:50Z. Active SOWs: zeocore-SOW-44 (rev 2), zeocore-SOW-45, zeocore-SOW-39 amendment G9-v2. Governing decisions this cycle: the Architect's orders on #193, #194, #195 (signed in that order), K44-9 yes and option 2 (pinned key) for private gold, signer owner Root (zeo-rt) under `za-release-signer`.

**What a user can use now [F: GitHub releases and publish runs, all green].** zeocore 0.41.0 (13:11Z; `zeocore release check-approval`), 0.41.1 (15:09Z; the Moonshot dispatch-started flag), 0.42.0 (15:50Z; `zeocore validate library.view-v2` and `access.receipt-v2`, shape only; no rights, readiness or currentness), 0.42.1 (16:35Z; the approval check binds repository, pull request and head, a date no later than the merge, and the base repository). Earlier and still current: 0.40.0 Kimi chat, 0.39.0 `verify-event` (public repository only), 0.38.0 the proof-report contract.

**Action taken in this cycle (since 08:00Z).** Four PRs merged in order under the Architect's signature (#191, #193, #194 and #195) with a merge-only update and a framed gate each time; PR #196 (the council's Z195-1, Z195-2 and base P3) is open at `393219b9` with a green gate (EXIT 0, 7664 passed). Design: G9-v2 is cleared by the council through its file contract; the private-gold event-key amendment (org PR #1216, rev 5) is cleared as a design and its operator key step awaits the council's K44-8 recheck and the Architect's confirmation of the DROP path.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| #196 follow-up to #195 | Gated, with the council and Architect | head `393219b9`, gate sha256 `072f274b…` [F] | council review, Architect signature, merger | council, Architect |
| Private-gold event key (SOW-44 amendment) | Design cleared; key step rev 5 awaiting recheck | org PR #1216 at `391db75e` [F] | council K44-8 recheck; Architect confirms DROP `/opt/zeo-release-step`; then file contract and verifier | council, Architect, Root (signer), DuckTyper (consumer, pin path) |
| G9-v2 citation view | Merged and released (0.42.0), shape only | #194 [F] | guarded emitter (dt-library), Newsroom reader, current-read acceptance test | dt-library, Newsroom |
| Pandoc 3.10 sandbox test | Not started as a PR; needs a measurement on 3.10 | dt-library's baseline: the unchanged test fails on its 3.10 host [P] | raw 3.10 output from dt-library, then a Core test PR | zeocore, dt-library (host) |
| Ruleset 25755705 (only the merger updates main) | Still disabled [P] | merger install sitting zeomerger PR 19 [P] | merger | zeomerger, Architect |
| Pomar assignment reconcile; E10; Newsroom pin split; HubSpot Core shims | Carried, unchanged | addendum sections above | on trigger or when the HubSpot distribution is installable | Architect, Pomar, dt-creator, zeointegrations |
| Org records PRs #1156, #1190, #1203, #1205, #1209 | Open [F] | PR list | council review | zeo-ledger, council |

Dependency action taken: the pin path for the private Engine was asked of DuckTyper; the signer owner and role account were fixed by the Architect; the Engine consumer stays DuckTyper's. Latest detailed council findings are carried in the PR threads (#196, #1216). Continuation: this session is running; a wake is not registered, and nothing here waits on a timer. A sitting needs the Architect or the council to act on #196 and #1216.
