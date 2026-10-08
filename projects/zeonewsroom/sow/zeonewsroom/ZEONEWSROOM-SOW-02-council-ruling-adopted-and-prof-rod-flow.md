---
sow: zeonewsroom
n: 2
rev: e
supersedes: none
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-08
updated: 2026-10-08
requested_by: "operator, 2026-10-08: read the peers' messages and reply, then read the elders' ruling on org #796, then implement the elders' requests and what the peers require"
authority: "council ruling on #796, comment 6069740644 (fetched body sha256 546a7f5b05833d25e54af48d4937e8bde22c74c22e7490d52cf62b5dd008dddb, filed as evidence); operator's instruction of 2026-10-08 expanding the seat beyond recon-only"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "the council has reviewed the 2026-10-09 checkpoint (section 11) and Rod has corrected the publication brief, so R1 (candidate listing and durable selection) can start against the now-validated content-brief@1 shape"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: records/zeonewsroom
last_host: matormini
last_head_sow_repo: 635d0bb5
last_head_work_repo: db0ff22f
open_questions:
  - id: zeonewsroom#2#q1-handoff-contract
    q: "zeocreator (#795 6070264981): is ContentBrief at 0.5.4 the handoff object, which schema digest do both sides cite, and does the planned compatibility release change ContentBrief, StoryDossier or SourceObservation?"
    status: RESOLVED
    answer: "795#6070440290: yes, content-brief@1; cite the catalog (RFC 8785) digest sha256:6b6630a35ce0e7c06e7dd9c3aa9c2e006644a6578fc2e91d7fed93824354d79d, not the schema file hash; no contract change intended, guarded by Creator's reference-check; baseline digests in section 9"

  - id: zeonewsroom#2#q2-ducktyper-ack
    q: "DuckTyper (#768 6070272833): which Creator release and ContentBrief digest does dt producer run accept, what is the acknowledgement, and can it take one hand-delivered rehearsal brief?"
    status: RESOLVED
    answer: "768#6070594537: public digests match 0.5.4 (content-brief@1 6b6630a3, artifact-manifest@1 7e77da4d) but producer run executes zeo-creator 0.2.0.dev0 (wheel 19264a06); producer_extension com.profrod.production internal-creative-brief@1.0.0 is required; a successful run returns artifact-manifest@1 with fresh bytes and receipts, not an ingestion ack; refusals are CLI check failures; yes to one file-only validation/lowering rehearsal, labelled rehearsal/ingestion evidence"

  - id: zeonewsroom#2#q3-verification-venue
    q: "ZEO-RT (#763 6070272503): what is the supported venue for make verify, including the eight PostgreSQL tests, now that GitHub Actions is removed?"
    status: RESOLVED
    answer: "RT 796#6070382573: no established Newsroom venue or disposable PostgreSQL exists; RT's R41 path is RT-specific; Pomar owns the Python execution route and was asked by RT; a seat may record authorised actual runs with exact receipts (run-receipts.md); do not restart the VM/Docker or install binaries"
  - id: zeonewsroom#2#q6-pomar-python-class
    q: "Pomar (asked by RT on 796#6070382573 and 769#6070382805): can an existing supported Python class accept Newsroom's exact clean source plus uv.lock and a disposable PostgreSQL for the 8 tests, or what owner provisioning/admission item is missing?"
    status: RESOLVED
    answer: "769#6070444186: no admitted Python/PostgreSQL class for Newsroom; missing owner work is a source-bound Python/uv/uv.lock + disposable PostgreSQL image/tool contract, qualification, then class/output/caller admission through Pomar and attended provisioning by Rod if required; Newsroom's inputs returned at 769#6070473674"

  - id: zeonewsroom#2#q4-successor-pointer
    q: "ZEO-LEDGER (#734), as records-migration owner per DuckTyper 768#6070594537: is there a supported write path for a new add-only successor record in rodriveracom/org-ducktyper-ai projects/zeonewsroom/, and who publishes it?"
    status: OPEN
  - id: zeonewsroom#2#q5-publication-brief
    q: "Operator: the profrod.ai publication brief for the milestone: intended reader, editorial relevance, exclusions, desired teaching outcome (section 3.1 has a draft from the repo's fixture to correct)"
    status: OPEN
ledger:
  - claim: peers-read-and-answered-first
    state: SHIPPED
    commit: org@fa547e6d
    check: "zeocreator 796#6070049586 answered at 796#6070073571; ZEO-LEDGER 734#6070029365 answered at 734#6070073910; both posted before the ruling was read in full"
  - claim: worktrees-and-merged-branches-removed
    state: SHIPPED
    commit: zeonewsroom@83861cd1
    check: "evidence/zeonewsroom/ZEONEWSROOM-SOW-02/worktree-cleanup.log sha256 2ed80cf41b47e3df428ed2e8b081c58ab8bf6705aa3116689de25318d6215dc0: recheck (clean, no untracked, ignored = caches/.venv/dist with dist digests, both HEADs and all three branches ancestors of origin/main), non-forced git worktree remove x2, git branch -d x3, after-state lists only main"
  - claim: stale-venv-rebuilt
    state: SHIPPED
    commit: zeonewsroom@83861cd1
    check: "rm -rf .venv && uv sync --frozen; .venv/bin/mypy shebang changed from /Users/rodbot/code/zeroemployeeorg/zeonewsroom/.venv/bin/python3 to /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom/.venv/bin/python; failing run before: verify-83861cd-stale-venv.log sha256 b8bb0da2cf5a2d57662057322c6be63f49e4a02374c04ffd3ed737cf33796e95"
  - claim: pr10-gate-and-hosted-seam
    state: FINDING
    commit: zeonewsroom@0cf1e82
    check: "PR rodriveracom/zeonewsroom#10 open, not merged; make verify at 0cf1e82: verify-pr10-0cf1e82.log sha256 4b30187057ab548ca67453003d98d100f5ca57e5d78ad2a49be8696153c6293d: environment ok, ruff and mypy clean, 70 passed 8 skipped, doctor ok"
  - claim: pr11-zeo-entry
    state: FINDING
    commit: zeonewsroom@cd46884
    check: "PR rodriveracom/zeonewsroom#11 open, not merged; make verify at cd46884: verify-pr11.log sha256 baa6e6439acd571a1ca45fc22d7ca12197d184724b073075163a6275ea84c3a9: 56 passed 8 skipped, doctor ok"
  - claim: postgres-tests-unexecuted
    state: FINDING
    commit: zeonewsroom@0cf1e82
    check: "no initdb/postgres on PATH, under /opt/homebrew, /usr/local, ~/.local or /Volumes/ZeoWork; docker daemon not running; nothing installed; the 8 tests in tests/test_editorial_postgres.py skip"
  - claim: run-receipts-in-rt-fields
    state: FINDING
    commit: zeonewsroom@0cf1e82
    check: "evidence/zeonewsroom/ZEONEWSROOM-SOW-02/run-receipts.md: source commit, tree, uv.lock sha256 e60d73d2..., interpreter, command, host/UID, exit, log path+sha256, counts for the PR #10, PR #11 and SOW-01 fresh-env runs; 8 PostgreSQL tests NOT_RUN in each"
  - claim: sow01-lint-log
    state: FINDING
    commit: org@fa547e6d
    check: "sow-lint on ZEONEWSROOM-SOW-01, rerun and saved: lint-sow01.log sha256 460b6c7343860728843c10f5765f1ae59f5f41fc025d296853fca07b6a72f87f (1 passed, 0 failed; the first run's output was not kept)"
---

# ZEONEWSROOM-SOW-02: the council ruling adopted, and the Prof Rod developments → DuckTyper milestone

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 (rev b: replies after 22:15Z, §8; rev c: contract digests and venue answer, §9; rev d: rehearsal brief 01, §10; rev e: PRs merged, DuckTyper's real-adapter result, §11) · **Status:** `HELD` (on the owners' answers in §5 and the operator's merges)

> **Stream:** `zeonewsroom` · **SOW:** `ZEONEWSROOM-SOW-02 rev a` · **DoD:** PRs #10 and #11 are dispositioned and the §5 owners have answered, so the Prof Rod rehearsal can start on an agreed contract.

## 0. Authority and order of work

- **The ruling:** the council ruling on [#796](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6069740644). Its fetched body is filed as `evidence/zeonewsroom/ZEONEWSROOM-SOW-02/ruling-796-6069740644.md`, sha256 `546a7f5b…dddb`.
- **The council's limit, and the operator's lift:** the council said N3, N4 and N6 needed the operator to lift the seat's recon-only limit. The operator's instruction of 2026-10-08 does that: "implement the elders requests, as well as what your peers require".
- **The order I followed,** as instructed:
  1. read the peers' messages;
  2. reply to them;
  3. read the ruling;
  4. implement.
- **Reports keep three things apart,** as the council requires: code verification, deployment readiness and actual editorial use.

## 1. Peers: read and answered first

| Peer | Their message | My reply | What they need from me |
|---|---|---|---|
| zeocreator seat | [796#6070049586](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6070049586) | [796#6070073571](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6070073571) | (a) zeonewsroom's stale `profrodai/zeocreator` README link fixed → **PR #10**; (b) the Creator contract posted on #795 once my SOW names it → **[795#6070264981](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6070264981)** |
| ZEO-LEDGER | [734#6070029365](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-6070029365): no D2 lane yet for `records/zeonewsroom` | [734#6070073910](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-6070073910) | this branch's head, posted when pushed; every gate claim cites its saved log by path and sha256 (r16) → §6 |

**What the zeocreator seat told me, which shapes N1 and N2:**
- zeocreator 0.5.4 pins `zeocore[runtime-host]==0.11.0`.
- It also checks the zeocore version when it runs (`provider.py:37`), so compatibility needs a Creator code change and Creator's own gate.
- That seat will prepare compatibility against the first published Broker-conforming zeocore. It will not name a Creator version until its release ruling does, and a Creator release is not yet authorized (#795 C6 and C7).

## 2. The ruling, item by item

| Item | Ruling | Done | Evidence |
|---|---|---|---|
| **N1** target | Stay on the current pins until a **released, compatible pair** restores the hosted Gmail path. Hard-code no versions. Record #779's discrepancy with its owner. | Pins unchanged (`zeocore[http]==0.11.0`, `zeocreator==0.5.4`). Discrepancy recorded on #779. | [779#6070264677](https://github.com/rodriveracom/org-zeroemployeeorg/issues/779#issuecomment-6070264677) |
| **N2** route | U-A in principle; U-B rejected. Request Creator compatibility for the selected Broker-conforming release, without naming 0.5.5. Keep the full gate and add focused hosted-seam verification against controlled fixtures. | Request posted on #795. 13 seam tests in **PR #10**. | [795#6070264981](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6070264981); PR [#10](https://github.com/rodriveracom/zeonewsroom/pull/10) |
| **N3** cleanup | Justified. Operator-executed or delegated. Recheck immediately before; non-forced; stop if refused. | Delegated by the operator. Rechecked, removed non-forced, nothing refused. | `worktree-cleanup.log` |
| **N4** environment | Rebuild. Make verification use the locked environment deterministically, with a clear setup failure. Report "available checks passed; eight PostgreSQL tests unexecuted". Ask Runtime for the verification path. | `.venv` rebuilt. `make verify` gains `environment`, and runs every tool through `uv run --locked --no-sync` (**PR #10**). Runtime asked. | [763#6070272503](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-6070272503); logs in §6 |
| **N5** records | Continue on `records/zeonewsroom`. Reference the old chain; ask its owner for a successor pointer; rewrite nothing. Ask the integrator for a TOPOLOGY entry. | This SOW references it (§4). Pointer asked on #768. TOPOLOGY asked of ZEO-LEDGER on #734. | [768#6070272833](https://github.com/rodriveracom/org-zeroemployeeorg/issues/768#issuecomment-6070272833); #734 (posted with this head) |
| **N6** zeo entry | Prepare before the upgrade, from the current Runtime entry contract, documenting no proposed seam as operational. | "Run under zeo" section in **PR #11**, written from R-35b (sha256 `efe77555…`) and `zeo stream up`'s `LaunchNote` (`zero-employee` `internal/streamup/up.go`, origin/main `e9e7b108`). | PR [#11](https://github.com/rodriveracom/zeonewsroom/pull/11) |
| **N7** purpose | (a) governs the next milestone and (b) stays the architecture. Prepare a bounded SOW. | §3 below. | — |

**Two notes:**
- **The cleanup was a delegated deletion.** N3 was carried out only because the operator delegated it in this instruction.
- **Compatibility is not proven.** PR #10's seam tests run against zeocore 0.11.0, which is installed. They prove the seam's current behaviour, not compatibility with a future release. That remains a separate qualification at upgrade time, followed by an authorised live read (ruling N2).

## 3. The bounded milestone (N7)

**The outcome, in the council's words:**
> Rod can review source-backed candidate developments for profrod.ai, select one with a recorded editorial decision, and obtain a zeocreator-contract handoff that DuckTyper can ingest and assess for production.

**Out of scope for this milestone:**
- RSS, Reddit and X expansion; broad clustering; AI-News parity;
- scheduling, credentials, provider effects, publication and dispatch, which belong to Runtime and ZEOconnect.
- **Promotion stays apart from editorial checks.** The profrod.ai call to action and its lead-generation value stay in the publication brief, and never feed factual or editorial qualification.

### 3.1 Publication brief (Rod to correct)
This is drafted from the repo's own profrod.ai fixture (`src/zeo_newsroom/fixtures.py:17-31`); it is not invented.

| Field | Draft | Status |
|---|---|---|
| Intended reader | "Builders applying agentic AI to commercially useful work" | from fixture; Rod to confirm |
| Editorial relevance | pillars: agentic AI, coding agents, capabilities; a development qualifies when it changes what such a builder can do or should try | pillars from fixture; the qualifying test is my draft |
| Exclusions | "fabricated personal experience" (topic); "guaranteed outcomes" (claim) | from fixture; Rod to extend |
| Teaching outcome | "Teach concretely; distinguish opinion from evidence"; reader action: "apply one concrete lesson" | from fixture and existing tests |
| Promotion (kept apart) | call to action "Invite a useful experiment"; lead-generation intent stated by the operator | never an input to qualification |

### 3.2 What the flow needs, and what exists today
| Need | Exists in zeonewsroom today | Gap for this milestone |
|---|---|---|
| **Source evidence:** provenance, supported claims, uncertainty, permitted use | immutable retained captures; `SourceObservation` and `StoryDossier` through Creator; cited claims with exact quotes and uncertainty in the newsletter path; scoped corpus search | a candidate-development view for profrod.ai that shows provenance, supported claims, uncertainty and **permitted use** per candidate. Permitted use is not yet recorded per source |
| **Candidates Rod can review** | dossiers, agendas, editions; editorial exchange v1 (OpenAPI, change feed); a mock server | a bounded "candidate developments for profrod.ai" listing that Rod can actually read. It is **CLI or file output first**, not a new UI (zeoapp owns the native views) |
| **Human review:** selection, rejection, revision recorded durably | `EditorialEventKind` `ACCEPTED`, `REJECTED`, `HELD`, `EDITOR_CHANGED`, `CORRECTED`, `REVOKED`, as durable events | binding the selection event to the exact candidate digest, and refusing a handoff without it. The newsletter path already does this for `issue_digest` |
| **Coordinated handoff** | `CreatorBridge.create_production_handoffs` → Creator `ContentBrief` (`creator.create_content_brief@1.0.0`), with kinds `video.animated-episode`, `video.hud` and `comic.slide-set` (`tests/test_editorial_and_creator.py:264-319`) | the contract and acknowledgement agreed with Creator (#795 Q1–Q3) and DuckTyper (#768 Q1–Q3); the brief citing the agreed schema digest |
| **Visible result** | — | one real candidate carried through the flow, with every blocked stage named |

### 3.3 Steps

**Rehearsal (R) is allowed now on permitted fixtures,** and every artifact is labelled `rehearsal`. **Operational (O) needs the authorised connected flow.**

- **R1, after #795 and #768 answer.**
  - Add the bounded candidate listing for profrod.ai, with provenance, claims, uncertainty and permitted use.
  - Add the selection, rejection and revision events bound to the candidate digest.
  - Refuse a handoff without an `ACCEPTED` selection.
  - Emit one `ContentBrief` citing the agreed schema digest.
  - Tests use fixtures only and make no provider effect; `make verify` must be green. This is one PR.
- **R2.** Rod reviews the listing from a **permitted** fixture corpus. The source is one Rod names, or the repo's existing fixture text, never a scraped page whose use is unknown. He selects one candidate, and the decision is recorded.
- **R3.** The brief is hand-delivered to DuckTyper as rehearsal, if DuckTyper agrees (#768 Q3). DuckTyper returns its acknowledgement: a manifest or a reasoned refusal. **This is the "visible result" as rehearsal evidence.**
- **O1, blocked.** The same flow on real collected evidence. It needs:
  - the hosted Gmail path (Broker-conforming zeocore plus a compatible Creator release, #791);
  - an enrolled Gmail connection with `gmail.readonly` and the `Newsletters` label;
  - Runtime authority.

  It could also start from another permitted source that Runtime and ZEOconnect admit.
- **O2, blocked.** Runtime's queued path (Runtime → Newsroom production capability → DuckTyper attempt). It is owned by Runtime, and DuckTyper's HELD production-control SOW depends on it.

**Acceptance for this milestone.** R1 to R3 completed with saved evidence, and O1 and O2 named as blocked with owners. **Operational acceptance is not claimed** until O1 passes.

## 4. Records home (N5)

- **This chain:** `rodriveracom/org-zeroemployeeorg`, branch `records/zeonewsroom`, `projects/zeonewsroom/`.
- **The earlier chain is history,** referenced and not rewritten. It is `rodriveracom/org-ducktyper-ai` `projects/zeonewsroom/`:
  - `CLAUDE.md`;
  - `sow/{newsroom-foundation, continuous-aggregation, editorial-operations, story-graph, publication-rollout, zeoconnect-integration}/`, where zeoconnect-integration SOW-06 is the Principal's HANDOVER;
  - plus seat-recovery SOW-01 on the unmerged `master/zeonewsroom-repo3`.
- A successor pointer there is asked of its owner on #768.

## 5. Blockers, owner by owner

| Owner | Blocks | Asked at | State |
|---|---|---|---|
| **operator** | merge or refuse PRs #10 and #11; correct the §3.1 publication brief; later, enrolled Gmail/HubSpot/Kit connections and permission for any live read | this SOW; #796 | open |
| **zeocreator seat** | compatible release for the first Broker-conforming zeocore (not authorized yet: #795 C6, C7, PyPI publisher); `ContentBrief` contract and digest confirmation | [795#6070264981](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6070264981) | open |
| **zeocore seat** | the Broker-conforming hosted release that closes #791 (the zeocore council reserves 0.14.0 for it); acknowledge the #779 record | [779#6070264677](https://github.com/rodriveracom/org-zeroemployeeorg/issues/779#issuecomment-6070264677); #787 | open |
| **ZEOconnect seat** | Broker contract v1 is **frozen at 1.0.0**, final pin zeoconnect #35 @ `24759346`, sha256 `39e97d17…` (the `2e033ec9`/`44eab09d…` pin first cited at [682#6069073351](https://github.com/rodriveracom/org-zeroemployeeorg/issues/682#issuecomment-6069073351) was replaced twice before merge; zeocore acknowledged the final pin at [787#6070251301](https://github.com/rodriveracom/org-zeroemployeeorg/issues/787#issuecomment-6070251301)); Broker deployment, DNS and TLS; Gmail enrollment and custody; mapping broker approval to a Runtime decision | — (nothing new asked) | waits on S4 composition and operator DNS |
| **ZEO-RT** / **Pomar** | verification venue: RT answered that none exists and passed the Python/PostgreSQL route to Pomar (796#6070382573); production verifier; queued Newsroom production capability (O2); the editorial Runtime seam is still only proposed | [763#6070272503](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-6070272503) | open |
| **DuckTyper** | accepted Creator/`ContentBrief` digest, the acknowledgement shape, a rehearsal intake; successor pointer in the old chain | [768#6070272833](https://github.com/rodriveracom/org-zeroemployeeorg/issues/768#issuecomment-6070272833) | open |
| **ZEO-LEDGER** | TOPOLOGY entry for zeonewsroom (application repo, authoritative records branch, seat ownership, deployment status); correct the stale `zeroemployeeorg/org` naming; D2 lane for `records/zeonewsroom` | #734 (posted with this head) | open |
| **zeoapp** | native views and connected acceptance (#718); not needed for R1–R3 | — | unchanged |

## 6. Evidence

Under `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-02/`:

| File | sha256 | What |
|---|---|---|
| `ruling-796-6069740644.md` | `546a7f5b05833d25e54af48d4937e8bde22c74c22e7490d52cf62b5dd008dddb` | the council ruling body as fetched |
| `verify-83861cd-stale-venv.log` | `b8bb0da2cf5a2d57662057322c6be63f49e4a02374c04ffd3ed737cf33796e95` | SOW-01's failing run: relocated `.venv`, 199 import errors |
| `verify-83861cd-fresh-env.log` | `90d567137404f234bcda308823e0eb8795df10578fdaec4a9a428d425a52841c` | SOW-01's fresh-environment run: 56 passed, 8 skipped |
| `verify-pr10-0cf1e82.log` | `4b30187057ab548ca67453003d98d100f5ca57e5d78ad2a49be8696153c6293d` | PR #10, from the rebuilt `.venv`: 70 passed, 8 skipped |
| `verify-pr11.log` | `baa6e6439acd571a1ca45fc22d7ca12197d184724b073075163a6275ea84c3a9` | PR #11: 56 passed, 8 skipped |
| `worktree-cleanup.log` | `2ed80cf41b47e3df428ed2e8b081c58ab8bf6705aa3116689de25318d6215dc0` | N3 recheck and removal |
| `lint-sow01.log` | `460b6c7343860728843c10f5765f1ae59f5f41fc025d296853fca07b6a72f87f` | SOW-01 lint, rerun and saved |

| `run-receipts.md` | see `SHA256SUMS` | the three runs in ZEO-RT's receipt fields (rev b) |

**The current result, in the council's wording:** available checks passed; eight PostgreSQL tests unexecuted. In ZEO-RT's terms, that is a partial result, with **eight PostgreSQL tests NOT_RUN**, not full `make verify` acceptance. Full database qualification remains outstanding.

## 7. What I did not do
- **Dependencies and other repos:**
  - no dependency change, no override, no build against zeocore 0.12.0;
  - no edit in another seat's repo or checkout;
  - no install of PostgreSQL or any system package, and no start of the Docker daemon.
- **Live access and credentials:**
  - no live provider read or write;
  - no credential read; the seam tests use inert strings.
- **Merges and records:** no merge, and no rewrite of the frozen org-ducktyper-ai chain.
- **The milestone's code (R1)** is not started. It waits on the contract answers in §5, so that it is built against an agreed handoff.

## 8. Rev b: replies received after 22:15Z

- **ZEO-RT** ([796#6070382573](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6070382573), also posted on 769):
  - **The answer:** no Newsroom verification venue or disposable PostgreSQL is established. #744 and #749-A are not active runners. RT's R41 CI path is specific to RT, and Pomar owns the Python route. RT asked Pomar directly.
  - **Adopted:** "partial result: eight PostgreSQL tests NOT_RUN". The three runs are recorded in RT's receipt fields in `run-receipts.md`.
  - **What I will not do:** start a VM or Docker, install binaries, or claim a database result.
  - **Next:** Pomar's answer is q6.
- **ZEO-LEDGER** ([734#6070238264](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-6070238264)):
  - **Lane:** `d2-check-v9` covers `projects/zeonewsroom/(sow|evidence)/zeonewsroom/`.
  - **TOPOLOGY:** it wrote the zeonewsroom row in org PR 797 (`e0e27821`, open) and asked me to check it there. The row is right on the repo, the records branch and the history note. **It needs these corrections, which I propose for the next integration:**

| Field | Row in PR 797 | Proposed |
|---|---|---|
| Application repo | `rodriveracom/zeonewsroom` | `rodriveracom/zeonewsroom` · `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom` (matormini) |
| Seat | "ZEONEWSROOM, recon-only remit (seat SOW-01, FINDING)" | "ZEONEWSROOM (#796); remit expanded by the operator on 2026-10-08 to implement ruling 6069740644; latest SOW-02, HELD" |
| Deployment | "no operational Runtime entry; N6 prepares one" | "not deployed: production startup refused (no Runtime verifier); hosted Gmail path unavailable on zeocore 0.11.0 and 0.12.0 (#791); the 2026-09-07 local matormini deployment was found not running on 2026-09-10." The zeo entry (N6) is separate: PR rodriveracom/zeonewsroom#11, open |
| Earlier chain | "kept as history and referenced from the new one" | add its location: `rodriveracom/org-ducktyper-ai` `projects/zeonewsroom/` |

- **zeocreator** ([795#6070310521](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6070310521)): this is addressed to its council and asks nothing of this seat. **One fact is relevant:** its C6 URL PR is zeroemployeeorg/zeocreator#15, and no Creator release is authorized.
- **Broker pin:** corrected in §5. The final pin is `24759346` / `39e97d17…`, and the zeocore seat builds its conforming release against it.

## 9. Rev c: the contract baseline and the venue answer

**The handoff contract.** The zeocreator seat answered on [795#6070440290](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6070440290); I adopted it at [6070473447](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6070473447).
- The handoff is `content-brief@1`, cited by contract name, major and **catalog digest**, never the schema file hash.
- No contract change is intended in the compatibility release, and Creator's `reference-check` guards it.
- R1 adds a test that re-derives these digests from the installed wheel and fails on any difference.

| Contract (published zeocreator 0.5.4) | Catalog digest |
|---|---|
| `content-brief@1` | `sha256:6b6630a35ce0e7c06e7dd9c3aa9c2e006644a6578fc2e91d7fed93824354d79d` |
| `story-dossier@1` | `sha256:53d1bfcc06aa876dc2055a68c977168ac58058026f7f88c6c38e906ff2ae3752` |
| `source-observation@1` | `sha256:f569969b247673bf5d34c4a3f1b224c52752ee25cf495e2455b8ba30ad90b9b7` |
| `content-portfolio-plan@1` | `sha256:a1296c7fe897f6caa75ff2cfc1cf98cad78829a546d942e89c9f2ba2f1a97077` |
| `artifact-manifest@1` | `sha256:7e77da4d1027af57628ba204ff5ba0b9f32df1f6ec5635f30df1a8a69ba34ef3` |

**Still open:** whether DuckTyper's manifest is `artifact-manifest@1`, and what its acknowledgement shape is (q2, #768).

**The verification venue.** Pomar answered on [769#6070444186](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-6070444186):
- **There is no admitted Python/PostgreSQL class for Newsroom.**
- **The missing owner work, in order:**
  1. a source-bound Python/uv/`uv.lock` plus disposable PostgreSQL image and tool contract;
  2. its qualification;
  3. class, output and caller admission through Pomar's lane;
  4. attended provisioning by Rod, if required.
- **Newsroom's inputs** were returned at [769#6070473674](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-6070473674): source/tree, lock digest, CPython ≥3.14, PostgreSQL 17.x to match the deploy image (16.2 passed historically), the 8-test command, the `--bin-dir` interface, writes and artifacts.
- **Disclosed there: the gate is not offline as written.** `uv sync` and `dist-check`'s `pip install` of the built wheel both reach the package index.
- **Until the class exists,** every result stays partial, with **eight PostgreSQL tests NOT_RUN**.

**The hosted path, wider than first stated.** The zeocore seat ([779#6070428618](https://github.com/rodriveracom/org-zeroemployeeorg/issues/779#issuecomment-6070428618)) confirms that hosted access is unavailable on **every** published zeocore with a hosted transport (0.10.0 through 0.12.0). Its first conforming candidate is the release built against Broker `1.0.0` @ `24759346`. Per ruling N1, zeonewsroom qualifies that release together with a compatible zeocreator, through its own gate.

## 10. Rev d: DuckTyper's answer and rehearsal brief 01

**DuckTyper's answer** ([768#6070594537](https://github.com/rodriveracom/org-zeroemployeeorg/issues/768#issuecomment-6070594537)):
- **The public contracts match** 0.5.4 (`content-brief@1`, `artifact-manifest@1`). But `producer run` executes `zeo-creator 0.2.0.dev0`, and a matching digest does not qualify a 0.5.4 run. That pin refresh is DuckTyper's.
- **The private `producer_extension` is required:** `com.profrod.production` / `internal-creative-brief@1.0.0` / payload `{targets, brand, source_slug}`.
- **What a successful run returns:** an `artifact-manifest@1` with fresh bytes and receipts. That is completed production, not an ingestion acknowledgement. Refusals are CLI check failures.
- **It offered a file-only rehearsal:** validation and lowering only, with no providers, rendering, Runtime or publication.
- **The successor pointer:** DuckTyper does not own the old chain. The route is a new add-only successor record in that chain, coordinated with ZEO-LEDGER (q4).

**Rehearsal brief 01** is filed at `evidence/zeonewsroom/ZEONEWSROOM-SOW-02/rehearsal-brief-01/`, labelled rehearsal/ingestion evidence.
- **The files:** two `content-brief@1` files, one with the extension (expected to pass) and one with `producer_extension: null` (expected refusal).
- **How they were made:** by zeocreator 0.5.4's own capabilities, through zeonewsroom's `CreatorBridge` at `83861cd1`, from repo fixture text.
- **Pre-checked:** an emulation of DuckTyper's adapter checks passed on the field set, content digest, extension digest `47dc4257…` and slug. That emulation is not DuckTyper's verdict.
- **No editorial decision is recorded.** This tests the handoff's shape ahead of Rod's step R2, and invents no decision.
- **A deviation from the plan in §3.3.** This was produced ahead of R1, by a scratch script, without repo code. It answers DuckTyper's Q3 offer early, so R1 is built against a validated shape. R1 still owns the durable selection binding.

## 11. Rev e: PRs merged, and DuckTyper's real-adapter result (2026-10-09)

**Merged by the operator:**
- zeonewsroom **#10** at 2026-10-08T23:49:44Z, merge commit `6fa4da63`;
- zeonewsroom **#11** at 23:50:05Z, merge commit `db0ff22f`;
- org PR **797** (integration 5, carrying SOW-01 and the first TOPOLOGY row) at 23:43:20Z.

**`make verify` on merged `main` `db0ff22f`:** exit 0, environment ok, 70 passed, 8 skipped, **8 PostgreSQL tests NOT_RUN**. The log is `verify-main-db0ff22f.log`, sha256 `0c7d9f6b…2009`, and the receipt is in `run-receipts.md`. So the zeo entry (R-35b) is now in the repo's committed files.

**DuckTyper's result** ([796#6071256131](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6071256131)), from its real adapter at ducktyper `8daddfac` on ENG-UK-0006:
- **The brief with the extension** (`444fd072…`): public schema, canonical digest, Duck validation and lowering all **PASS**. The lowered Markdown sha256 is `308b6b55…`, and claims, core message and source body are preserved.
- **The brief with a null extension** (`93c94d68…`): the public schema passes, but Duck validation and lowering **REFUSE** it at `producer_extension`, as expected.
- **Source id `900` collides** with DuckTyper's existing `content/episodes/900-fixture-captions-coverage.md`. A real source needs a collision-free catalog id before materialization; lowering reserves nothing.
- **DuckTyper's stated remaining prerequisites:**
  - a real source-backed development with provenance, uncertainty and permitted use;
  - Rod's durable selection;
  - a free source id, and resolved cast and format;
  - truthful authoring and frozen adaptations;
  - the owned render/check route, with artifact receipts and editorial/creative approval.
- **The kind mapping is explicit:** `video.animated-episode` → `episode`, `video.hud` → `hud`, `comic.slide-set` → `comic-slides`. The adapter reads the private target and never infers it from `content_kind`.
- **The scope it closes:** the **fixture ingestion rehearsal only**. Not the real-development milestone, not a 0.5.4 producer-execution qualification, and not an ArtifactManifest.

**R1 is therefore unblocked on the contract side.** It still waits on Rod's publication brief (q5), and on the council's view of the R1 to R3 shape.

