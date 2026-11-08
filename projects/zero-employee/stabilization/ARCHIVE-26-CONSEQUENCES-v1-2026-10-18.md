**Created:** 2026-10-18 · **Status:** FINDING · Architect helper, read-only

# The 26 archived private repositories: who authorized them, when they were archived, and what that affects (v1)

**Scope:** the 26 rows containing "Upgrade to GitHub Pro" in `threads/RULES-AUDIT-all-repos-v1-2026-10-17.tsv`, column 1 (VERIFIED: 26 rows, identical to `threads/archive-free-private-v1/repos.txt`).
**Method:** read-only. I read the records under `zeo-evidence/architect/threads/`, the git history of the operator page in `org-ledger` (`records/zeo-ledger`), live `gh api` reads (as matorclawson), `gh search code` over five owners, local clones on matormini, and the seat transcripts on this host. I changed nothing and sent nothing.
**Labels:** VERIFIED = I read it myself, with the source given. INFERENCE = my reasoning from what I read.

## 0. Summary of the timeline

| When (UTC) | What | Source | Label |
|---|---|---|---|
| 10-16 21:18Z (page commit 04f0764ac) | Rename question 7 goes on the operator page: "**Archive?** zeroemployeeorg/org, ai-agency-os, quackverse and the duplicate sovereign-agent; rodriveracom/zeo-app, org and prof-site; zeo-rt's three scratch repositories; sovereignagents/brand. [archive all]". Question 1: "the rename covers only repositories the org's seats or Apps work in; your personal and legacy repositories (old forks, research, client and course work) stay untouched. [yes]" | `org-ledger` `git show 04f0764ac:projects/zero-employee/handover/OPERATOR-TODO.md` lines 172, 178 | VERIFIED |
| 10-17 ~19:30Z | The operator: "let's now carry out the renaming and re-organizing of our repos ...". His "carry out" adopts the Architect's bracketed defaults, including default 7 [archive all]. | `threads/DECISION-repo-renames-go-v2-2026-10-17.md` lines 7-8 | VERIFIED |
| 10-17 19:47Z (page commit b93b5ae9e) | Step S is still OPEN on the operator page: "**S** — 26 private repositories in free-plan orgs can't have any rules: a decision". Suggested answer: "S: archive and move". | `git show b93b5ae9e:.../OPERATOR-TODO.md` lines 33, 67-69 | VERIFIED |
| 10-17 ~20:23Z (file mtime 21:23 BST) | Dry run `zeo-archive-legacy v1`. It treats as a candidate every non-fork repo of rodriveracom, zeroemployeeorg, profrodai and ducktyper-ai that is not on a 45-repo KEEP list. It holds back as ASK any repo with open PRs or pushed in the last 30 days. Nothing is archived. | `threads/repo-new/zeo-archive-legacy-v1.heredoc.txt` | VERIFIED |
| 10-17 ~20:51Z (file mtime 21:51 BST) | Apply paste `zeo-archive-legacy APPLY v1`: "after the operator's decisions on the dry run". It archives EVERY repo not on KEEP, with the push guard cut to 2 days and the open-PR guard removed ("including the old-PR repos"). KEEP adds ffmpeg-zeo, quackvideo, the two zeo-rt ruleset scratch repos, and "three not yet ruled (dreamhuggers-expenses, sovereign-agent-private, demo-repository)". It refuses to run unless gh is signed in as **rodriveracom**. It does NOT exclude the 26 free-plan private repos. | `threads/repo-new/zeo-archive-legacy-apply-v1.heredoc.txt` lines 2-7, 10-11 | VERIFIED |
| 10-17 20:53:46Z to 20:54:11Z | 23 of the 26 are archived (their `updated_at` falls in this window). A non-26 repo, zeroemployeeorg/zeotool (public), shows `updated_at` 20:53:45Z in the same window. | live `gh api repos/<r>` | VERIFIED (updated_at); that it is the archive time is INFERENCE, since an archived repo cannot change further |
| 10-17 21:05:10Z | Architect FYI `msg-architect-20261017T210510Z-0ef149`: "FYI: 146 legacy repos are now archived (read-only); the 52 active ones are unchanged ... The operator archived 146 legacy repos tonight: the old quack-, lp-, brand, course, scratch and personal-history repos, plus zeotool, heist, homework-pub-booking, sovereign-agent-lab, ai-agency-os, quackresearch, zeo-theory-sources, sovereign-agent-live-demo and others." | the received copies in seat transcripts on this host, e.g. `~/.claude/projects/-Volumes-AIPEMedia1-code-zeroemployeeorg-zeoconnect/b4825478-....jsonl`, delivered 21:08Z | VERIFIED |
| 10-17 after 21:40Z (last-updated 22:40 BST) | The rename decision v2 still says: "**Not in this pass:** the 26 private repositories in free-plan orgs (step S, still the operator's decision)". | `threads/DECISION-repo-renames-go-v2-2026-10-17.md` line 30 | VERIFIED |
| 10-18 "16:30Z" | Decision S, verbatim: "S: archive and move. operator here, if we have not worked on them, they are not relevant, we should just archive them, if we need them, we can bring them back". | `threads/stabilization/DECISION-operator-decisions-v3-2026-10-18.md`, addendum at lines 68-72 | VERIFIED |
| 10-18 16:28:50Z | zeroemployeeorg/zeo-rt-ruleset-scratch-20261012 is archived. The v2 packet header says the Architect did it "with its own admin right". | live `updated_at`; `threads/archive-free-private-v2/archive-free-private-v2.sh` lines 3-5 | VERIFIED |
| 10-18 16:33:16Z and 16:33:53Z | ducktyper-ai/demo-repository, then zeroemployeeorg/sovereign-agent-private, are archived. | live `updated_at` | VERIFIED (updated_at); actor UNKNOWN |
| 10-18 "16:47Z" | K1 (the v2 run) reports `changed=0 already=2`: both were already archived when it ran. | `threads/OPERATOR-TODO.md` ("Done today by you") | VERIFIED |

**The audit log is not available.** `gh api orgs/zeroemployeeorg/audit-log` returns 404, and the org plan is `free`. So no actor is VERIFIED for any archive event.

**Timing inconsistency (INFERENCE):** the v1 packet (file mtime 17:24 BST = 16:24Z) already quotes "decision 2026-10-18 16:30Z", and the scratch repo was archived at 16:28:50Z. So the "16:30Z" stamp on decision S is approximate: the operator's words reached the Architect before 16:24Z. The archive of the scratch repo did not precede the decision itself, only its recorded time.

## 1. Authorization for the 23 archived on 2026-10-17

The only operator text on record for the 10-17 archive is: question 7's default "[archive all]", adopted by "carry out" (19:30Z); his remarks after the dry run, as paraphrased in rename v2 line 5 (ffmpeg-zeo and quackvideo kept; "quackresearch is what is today zeocreator"; the two scratch repos kept); and the apply header's unquoted phrase "after the operator's decisions on the dry run". **No record holds his words authorizing an archive of everything not on KEEP, or of the free-plan private repos in particular.** At 19:47Z the operator page still listed S as an open decision. After the run, rename v2 says the 26 were "Not in this pass". No operator page commit falls between 19:47Z and 22:29Z (VERIFIED, `git log` of `OPERATOR-TODO.md`), so the apply paste was never on the filed page. The Architect's own transcript of 10-17 evening is not on this host: no `.jsonl` under `~/.claude/projects` holds `ZEO_ARCHIVE_APPLY` or the operator's dry-run words (VERIFIED by search). So any chat-only authorization could not be read.

| Repo | Archived 10-17 | Authorizing text and file | Label |
|---|---|---|---|
| zeroemployeeorg/ai-agency-os | 20:53:46Z | Q7 "**Archive?** ... ai-agency-os ... [archive all]" (page commit 04f0764ac, line 178), adopted by "carry out" (DECISION-repo-renames-go-v2 lines 7-8, 28). BUT v2 line 28 also says "Each one is checked first: no open PR and no recent push, otherwise it is skipped and reported." ai-agency-os has open PR #1, and the apply removed that check. | AUTHORIZED by the adopted default; the stated precondition was not honoured (VERIFIED) |
| ducktyper-ai/quackresearch | 20:54:05Z | Rename v2 line 5: the operator, after the archive dry run: quackresearch "is what is today zeocreator", so it is archived as superseded. | AUTHORIZED (the operator's words as quoted in the record) |
| ducktyper-ai/quackbuddy | 20:54:11Z | none | UNKNOWN |
| ducktyper-ai/quackdistro | 20:54:07Z | none | UNKNOWN |
| ducktyper-ai/quackimage | 20:54:06Z | none | UNKNOWN |
| ducktyper-ai/quackslides | 20:54:06Z | none | UNKNOWN |
| profrodai/brand | 20:53:58Z | none (Q7 names sovereignagents/brand, which is zeroemployeeorg/brand, not profrodai/brand) | UNKNOWN |
| profrodai/lp-ai-agents | 20:54:03Z | none | UNKNOWN |
| profrodai/lp-foundations | 20:54:00Z | none | UNKNOWN |
| profrodai/lp-gen-ai-ecosystem | 20:54:02Z | none | UNKNOWN |
| profrodai/lp-gen-ai-model-selection-understanding | 20:53:59Z | none | UNKNOWN |
| profrodai/lp-langchain | 20:54:03Z | none | UNKNOWN |
| profrodai/lp-langgraph | 20:54:01Z | none | UNKNOWN |
| profrodai/lp-tokenization | 20:54:01Z | none | UNKNOWN |
| profrodai/taie_foundations_ai_engineering | 20:54:04Z | none | UNKNOWN |
| profrodai/zeo-theory-sources | 20:53:59Z | none (named only after the fact, in the 21:05Z FYI) | UNKNOWN |
| zeroemployeeorg/ai-automation-guild | 20:53:52Z | none | UNKNOWN |
| zeroemployeeorg/ai-engineering-essentials | 20:53:50Z | none | UNKNOWN |
| zeroemployeeorg/brand | 20:53:48Z | Q7 "sovereignagents/brand ... [archive all]". `gh api repos/sovereignagents/brand` resolves to zeroemployeeorg/brand (VERIFIED). | AUTHORIZED by the adopted default, if Q7's "sovereignagents/brand" means this repo (INFERENCE: the mapping v2 line 67 says "GitHub may redirect it to zeroemployeeorg/brand") |
| zeroemployeeorg/customer-data-ai-onboard-playbook | 20:53:54Z | none | UNKNOWN |
| zeroemployeeorg/sa-course-exercises | 20:53:49Z | none | UNKNOWN |
| zeroemployeeorg/social-media-animations | 20:53:51Z | none | UNKNOWN |
| zeroemployeeorg/sovereign-agents | 20:53:52Z | none | UNKNOWN |

**INFERENCE on the 20 UNKNOWN rows:** under the dry run's own rules (30-day cut, open PRs held), each would have printed as an `ARCHIVE` line, not an `ASK` line: none has an open PR and none was pushed after 2026-09-17. The dry run says "send me the whole output, and I give you the apply paste for the ARCHIVE lines only". So the operator, running the apply on his own account, saw them listed. That is implied consent through the paste, not a recorded decision. It also conflicts with the open step S and with question 1's adopted "[yes]": legacy "research, client and course work ... stay untouched". That question was about renaming, so this is tension, not proof.

**The 3 archived 2026-10-18** (demo-repository, sovereign-agent-private, zeo-rt-ruleset-scratch-20261012) are AUTHORIZED by decision S (VERIFIED text above).

## 2. Who archived each one, and when

| Repo | archived | updated_at (≈ archive time) | pushed_at | Actor |
|---|---|---|---|---|
| ducktyper-ai/demo-repository | true | 2026-10-18T16:33:16Z | 2026-09-25T03:35:22Z | UNKNOWN. INFERENCE: an archive-free-private-v1 run on the operator's account at ~16:33Z (repos.txt order: line 1 at :16, line 24 at :53), before K1 (v2) found it `already` |
| ducktyper-ai/quackbuddy | true | 2026-10-17T20:54:11Z | 2025-03-14T10:24:51Z | INFERENCE: rodriveracom via the apply paste |
| ducktyper-ai/quackdistro | true | 2026-10-17T20:54:07Z | 2026-08-17T18:31:01Z | same |
| ducktyper-ai/quackimage | true | 2026-10-17T20:54:06Z | 2026-08-19T19:40:31Z | same |
| ducktyper-ai/quackresearch | true | 2026-10-17T20:54:05Z | 2026-09-25T03:35:24Z | same |
| ducktyper-ai/quackslides | true | 2026-10-17T20:54:06Z | 2026-08-17T18:31:18Z | same |
| profrodai/brand | true | 2026-10-17T20:53:58Z | 2026-08-11T17:46:09Z | same |
| profrodai/lp-ai-agents | true | 2026-10-17T20:54:03Z | 2025-02-25T11:46:21Z | same |
| profrodai/lp-foundations | true | 2026-10-17T20:54:00Z | 2025-03-01T19:33:18Z | same |
| profrodai/lp-gen-ai-ecosystem | true | 2026-10-17T20:54:02Z | 2025-02-25T11:57:59Z | same |
| profrodai/lp-gen-ai-model-selection-understanding | true | 2026-10-17T20:53:59Z | 2025-03-01T21:34:59Z | same |
| profrodai/lp-langchain | true | 2026-10-17T20:54:03Z | 2025-01-20T14:25:50Z | same |
| profrodai/lp-langgraph | true | 2026-10-17T20:54:01Z | 2025-02-27T17:54:08Z | same |
| profrodai/lp-tokenization | true | 2026-10-17T20:54:01Z | 2025-02-25T11:58:48Z | same |
| profrodai/taie_foundations_ai_engineering | true | 2026-10-17T20:54:04Z | 2023-12-22T23:53:55Z | same |
| profrodai/zeo-theory-sources | true | 2026-10-17T20:53:59Z | 2026-08-11T12:31:28Z | same |
| zeroemployeeorg/ai-agency-os | true | 2026-10-17T20:53:46Z | 2026-08-31T03:40:41Z | same |
| zeroemployeeorg/ai-automation-guild | true | 2026-10-17T20:53:52Z | 2026-02-19T23:43:10Z | same |
| zeroemployeeorg/ai-engineering-essentials | true | 2026-10-17T20:53:50Z | 2026-03-15T16:16:22Z | same |
| zeroemployeeorg/brand | true | 2026-10-17T20:53:48Z | 2026-07-10T14:50:53Z | same |
| zeroemployeeorg/customer-data-ai-onboard-playbook | true | 2026-10-17T20:53:54Z | 2025-10-02T14:18:23Z | same |
| zeroemployeeorg/sa-course-exercises | true | 2026-10-17T20:53:49Z | 2026-04-16T01:50:00Z | same |
| zeroemployeeorg/social-media-animations | true | 2026-10-17T20:53:51Z | 2026-02-28T13:20:22Z | same |
| zeroemployeeorg/sovereign-agent-private | true | 2026-10-18T16:33:53Z | 2026-09-25T11:22:25Z | UNKNOWN (see demo-repository) |
| zeroemployeeorg/sovereign-agents | true | 2026-10-17T20:53:52Z | 2026-02-19T23:52:15Z | INFERENCE: rodriveracom via the apply paste |
| zeroemployeeorg/zeo-rt-ruleset-scratch-20261012 | true | 2026-10-18T16:28:50Z | 2026-10-12T16:04:39Z | the Architect (matorclawson), per the v2 packet header (VERIFIED record claim, not audit-verified) |

The archived, updated_at and pushed_at values are VERIFIED (live `gh api repos/<r>`, 2026-10-18 ~17:40Z). The 10-17 actor is INFERENCE from three facts: the apply paste refuses any account but rodriveracom; the FYI says "The operator archived"; and the 20:53-20:54Z window also covers non-26 repos (zeotool). The Architect's `gh-architect-calls.tsv` shows no archive call in either window (VERIFIED for 10-17 20:45-21:00Z).

## 3. Consequences, per repo

**(a) Configs, all 26:** none of the 26 appears in `/usr/local/etc/zeocouncil/config-v1.json` (mtime 10-18 17:49) or in `threads/zeomerger-ducktyper-repos-v2/config-new.json`, by full name or by bare name (VERIFIED, grep count 0 each). No council or merger lane is affected. I did not read the installed zeomerger config.

**(c) Code and CI, all 26:** `gh search code "\"<owner>/<name>\""` and `"\"<name>\""` over rodriveracom, zeroemployeeorg, profrodai, ducktyper-ai and RasaHQ (50 searches, 7 s apart, all exit 0) found NO workflow, submodule, package dependency or docs link in a live product repo (VERIFIED). Every hit is in a historical records snapshot (`rodriveracom/org-zeroemployeeorg` recon/imported inventories from 2026-09-09 to 09-23, `org-ducktyper-ai` SOWs and evidence, `org-profrodai` permission-copy-audit-20261012). One non-records hit, `rodriveracom/dt-animationstudio/packages/voice/src/adapters/asr-speechmatics.ts:97` `appId: "sovereign-agents"`, is a Speechmatics app-id string, not a repo reference (VERIFIED). A local scan of `.gitmodules`, `package.json`, `pyproject.toml`, `go.mod`, `Makefile`, `README.md` and `.github/` in 18 active clones under `/Volumes/AIPEMedia1/code/zeroemployeeorg/` found nothing (VERIFIED). None of the 26 has Pages, a template flag, forks or a homepage (VERIFIED), and no matorclawson fork has one of them as its parent (VERIFIED). **Caveat:** code search covers only default branches and indexed files, and it was inconsistent: the bare `sovereign-agent-private` returned 0 where the full name returned 4. Other hosts (ENG-UK, the operator's iMac) were not scanned.

**(b) Evidence and SOWs under zeo-evidence:** hits are limited to the audit and archive packets themselves (`RULES-AUDIT…tsv`, `archive-free-private-v1/2`, `repo-new/zeo-archive-legacy-apply-v1`, `PR-OVERVIEW.md`, `zeocouncil/reviews/2026-10-17-ALL-REPOS-council-PLAN.md`, `zeocouncil/reviews/2026-10-18-architect-archive-free-private-v1-5a789352-OPS-CHANGES.md`), the rename mappings, `review-scratch` mail of 10-12, and `seat-remotes-v1.paste:55`, which lists the local ai-agency-os clone (VERIFIED). No active SOW in zeo-evidence depends on any of them. **In the org records** (VERIFIED, `org-ledger` `records/zeo-ledger`): `projects/org/sow/private-repo-account-migration-build/MANIFEST-private-repo-account-migration.md` (SOW-1 `status: PROGRESS`, updated 2026-08-22) lists 22 of the 26 as migration targets "not-started", to move to rodriveracom.

| Repo | Live references found | Open work in the repo (VERIFIED, `gh pr list` / `gh issue list --state open`) | Local clone on matormini (VERIFIED) | Successor |
|---|---|---|---|---|
| ducktyper-ai/demo-repository | records only (PR-OVERVIEW, migration manifest row 23) | none | none | none needed: a GitHub sample ("A code repository designed to show the best GitHub has to offer"), 1 commit 2025-04-13; the 09-25 push is the `principal/remove-github-actions-20260925` sweep branch |
| ducktyper-ai/quackbuddy | records only (manifest row 22) | none | none | none recorded |
| ducktyper-ai/quackdistro | records only (manifest row 19; 09-09 recon inventories) | none | `/Volumes/AIPEMedia1/code/ducktyper-ai/quackdistro`, clean, in step with origin | none recorded |
| ducktyper-ai/quackimage | records only (manifest row 21; `org-ducktyper-ai .../diorama-depth-20261010/quack-dependency-inspection.json`) | none | `/Volumes/AIPEMedia1/code/ducktyper-ai/quackimage`, clean | none recorded |
| ducktyper-ai/quackresearch | records only (manifest row 18; `org-ducktyper-ai projects/quackresearch/sow/...`) | none | `/Volumes/AIPEMedia1/code/ducktyper-ai/quackresearch`, clean; also has remote `public` = profrodai/zeocreator; its `stream/zeocore-0-5-upgrade` worktree at `/private/tmp/quackresearch-zeocore-0-5` is prunable; no commit missing from remotes | **zeroemployeeorg/zeocreator** (profrodai/zeocreator redirects there; live, public, pushed 2026-10-18T03:26:59Z). Record: rename v2 line 5. The planned rename to `zeroemployeeorg/dt-creator` has NOT happened: 404 (VERIFIED) |
| ducktyper-ai/quackslides | records only (manifest row 24) | none | `/Volumes/AIPEMedia1/code/ducktyper-ai/quackslides`, clean | none recorded |
| profrodai/brand | records only (manifest row 35; org-profrodai permission-copy-audit) | none | `/Volumes/AIPEMedia1/code/profrodai/brand`: **3 untracked docs** dated 2026-08-30 (profrod-cross-property-conformance-execution-sow-v1.0.md, profrod-property-commercial-constitution-v1.0.md, profrod-website-product-rewrite-spec-v1.0.md) | none recorded; INFERENCE: brand facts now live in the DuckTyper engine and profrod-site |
| profrodai/lp-ai-agents | records only | none | none | none recorded |
| profrodai/lp-foundations | records only | none | none | none recorded |
| profrodai/lp-gen-ai-ecosystem | records only | none | none | none recorded |
| profrodai/lp-gen-ai-model-selection-understanding | records only | none | none | none recorded |
| profrodai/lp-langchain | records only | none | none | none recorded |
| profrodai/lp-langgraph | records only | none | none | none recorded |
| profrodai/lp-tokenization | records only | none | none | none recorded |
| profrodai/taie_foundations_ai_engineering | records only | issues #1-#4 (2023-11; one by outside user yobibyte) | none | none recorded |
| profrodai/zeo-theory-sources | none found by code search | none | none | none recorded |
| zeroemployeeorg/ai-agency-os | records only (Q7, manifest row 5, `review-queue-v1-2026-10-18-summary.md:108`) | **PR #1** by profrod-sparring, 2026-08-31, "Sparring recon: ai-agency-os as candidate zeo-os (conditional adopt, 4 blockers)", now frozen | `/Volumes/AIPEMedia1/code/zeroemployeeorg/ai-agency-os`: **7 uncommitted entries** (M .gitignore, M CLAUDE.md; untracked .claude/, claude-md/, governance/, intake/, tools/; mtimes 2026-08-31); push already DISABLED by seat-remotes | none recorded |
| zeroemployeeorg/ai-automation-guild | records only | none | none | none recorded |
| zeroemployeeorg/ai-engineering-essentials | records only | none | none | none recorded |
| zeroemployeeorg/brand | records only (mapping v2:67 as sovereignagents/brand; council review `2026-10-17-zeo-rt-sow715-cb9f46fe-DESIGN.md:17` used it as the 403 probe) | none | `/Volumes/AIPEMedia1/code/zeroemployeeorg/brand` (origin `sovereignagents/brand`, which redirects here): **1 deleted file (ROD.md) and 12 untracked docs** dated 2026-08-30 (zeroemployee constitution v1.2/v1.3, website spec v1.1/v1.2, migration-launch SOW v1.1/v1.2, editorial-media policy, commercial-experiment memo, amendment ledgers) | none recorded; INFERENCE: rodriveracom/zeo-site (the zeroemployee.org site, being renamed zeroemployee-site) |
| zeroemployeeorg/customer-data-ai-onboard-playbook | records only | none | none | none recorded |
| zeroemployeeorg/sa-course-exercises | records only | issues #1 "pynanoclaw" (2026-04-14), #2 "Sovereign Agent Sow" (2026-04-15) | none | INFERENCE: profrodai/sovereign-agent (+ sovereign-agent-resources) |
| zeroemployeeorg/social-media-animations | records only | none | none | none recorded |
| zeroemployeeorg/sovereign-agent-private | records only (PR-OVERVIEW; manifest row 14; org-729 import "the four held repos ... sovereign-agent-private") | issues #1 "Statement of Work — sovereign-agent v0.3" (2026-04-23), #3 "Handoff brief: aligning the Nebius course, Why Your Agents Fail, and the Sovereign Agent library into a unified intellectual project" (2026-05-09) | none | INFERENCE: **profrodai/sovereign-agent** (public, not archived, pushed 2026-09-29; same `sovereign_agent` package and "executable textbook" purpose). Last real commit 2026-04-24; the 09-25 push is the remove-github-actions PR #4. The council's v1 review asked for confirmation that it "isn't its private twin in use"; no record answers it |
| zeroemployeeorg/sovereign-agents | records only | none | none | none recorded (old org-name repo, created 2026-02-19) |
| zeroemployeeorg/zeo-rt-ruleset-scratch-20261012 | evidence only (zeo-rt 10-12 mail on the 422 visibility blocker; SOW292 scratch) | none | none | not a work repo. Its description reads "retain audit repository". Archiving keeps it readable. Its public twin zeroemployeeorg/zeo-rt-ruleset-public-scratch-20261012 stays unarchived (VERIFIED) |

## 4. BROKEN or AT-RISK items

**BROKEN: none found.** No council or merger config entry, workflow, submodule, package dependency or live docs link points at any of the 26 (VERIFIED within the caveats in §3c).

**AT-RISK:**
1. **Uncommitted brand and governance documents exist only on this disk and can no longer be pushed to their repos.** (VERIFIED for these paths; that no other copy exists is INFERENCE from a `find` at maxdepth 7 under `/Volumes/AIPEMedia1/code` and `/Users/rodbot/code`, which found only these copies.)
   - `/Volumes/AIPEMedia1/code/zeroemployeeorg/brand`: 12 untracked docs + ROD.md deleted (2026-08-30), including `zeroemployee-constitution-v1.3.md` and `zeroemployee-website-spec-v1.2.md`;
   - `/Volumes/AIPEMedia1/code/profrodai/brand`: 3 untracked docs (2026-08-30), including `profrod-property-commercial-constitution-v1.0.md`;
   - `/Volumes/AIPEMedia1/code/zeroemployeeorg/ai-agency-os`: 7 uncommitted entries (2026-08-31), including governance/ and intake/.

   The memory note "AIPEMedia1 full, disk watch" makes this disk a single point of loss.
2. **Open work frozen without a recorded ruling** (VERIFIED from the issue and PR lists):
   - ai-agency-os PR #1 (the sparring recon on zeo-os adoption);
   - sovereign-agent-private issues #1 and #3 (the sovereign-agent v0.3 SOW and the Nebius-course handoff brief);
   - sa-course-exercises issues #1 and #2.

   The council review (P2) asked that sovereign-agent-private's issues be named to the operator. The v2 header says the Architect "tells the operator about sovereign-agent-private's 2 issues". The operator page does not show it (VERIFIED, current `threads/OPERATOR-TODO.md`). Whether he was told is UNKNOWN.
3. **ai-agency-os was archived against its decision's own precondition.** Rename v2 line 28: "no open PR and no recent push, otherwise it is skipped and reported". It had an open PR, and the apply removed that check ("including the old-PR repos") (VERIFIED). This is a process gap, not a breakage.
4. **The 10-17 archive scope exceeded the filed decision** (VERIFIED texts, §1): S was open on the page at 19:47Z, and rename v2 says the 26 were "Not in this pass". Yet the apply paste's KEEP list did not exclude them, and 23 were archived at 20:53Z. Decision S (10-18) covers them after the fact ("if we have not worked on them ... archive them"), but 20 of the 23 have no authorizing text of their own. The record trail is the at-risk item: STABILIZATION-REPORT-02 line 133 still says the 10-17 authority is "being established".
5. **The org records are stale.** `MANIFEST-private-repo-account-migration.md` (SOW-1 PROGRESS, 2026-08-22) still shows 22 of these as "not-started" migration targets, and decision S's "move" half (active private repos to rodriveracom) has no executing record. Whether an archived repo can still be transferred is UNKNOWN here (not tested; read-only).
6. **The actor for demo-repository and sovereign-agent-private (16:33Z) is unrecorded**, and K1's `already=2` hides that an earlier run did the archiving. INFERENCE: the operator ran the v1 line (the one the council returned with CHANGES) at ~16:33Z. If so, v1's flawed `--undo` (it unarchives all 26) is on his machine's history but was not executed. No undo has been run (all 26 read `archived: true` now).
7. **Minor, outside the 26:** zeroemployeeorg/zeocreator was not renamed to dt-creator (404), contrary to rename v2's table. This matters only when citing the quackresearch successor.

## 5. One-line summary
All 26 are archived (23 at 2026-10-17 20:53-20:54Z, 3 on 10-18 at 16:28-16:33Z). Only ai-agency-os, zeroemployeeorg/brand (Q7 "[archive all]") and quackresearch ("is what is today zeocreator") have recorded 10-17 authority; the other 20 are UNKNOWN until decision S on 10-18. Nothing live breaks. The real risks are local-only uncommitted brand and governance documents in three clones, frozen open items in ai-agency-os, sovereign-agent-private and sa-course-exercises, and a record trail that contradicts the 10-17 act.
