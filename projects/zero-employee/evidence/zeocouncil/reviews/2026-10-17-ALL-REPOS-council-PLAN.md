sow: ZEOCOUNCIL-SOW-002 (ask msg-architect-20261017T165026Z-cc5d42). Council PLAN to bring every repository except RasaHQ under the Council lane, built on the Architect's audit /Volumes/ZeoWork/zeo-evidence/architect/threads/RULES-AUDIT-all-repos-v1-2026-10-17.tsv (sha256 a27f71cf…04d3, verified; 82 repos: 26 standard, 56 not) plus Council's own read-only reads at ~17:0xZ (visibility, last push, repo id, default branch, and whether a matorclawson fork exists). Plan id zc-allrepos-plan-v1.

0. WHAT THE LANE NEEDS BEFORE A REPO CAN TAKE THE CHECK (the order that avoids freezing merges). For each repo, in this order:
 (a) a matorclawson FORK of it exists (the lane requires every PR from the fork_owner matorclawson; only zeroemployeeorg/zeocore-examples, rodriveracom/dreamhuggers-expenses, ducktyper-assets and zeoproofreader have one among the 56);
 (b) the mator-approver App (5289508) is INSTALLED on the repo (org or user Settings → GitHub Apps → mator-approver → Repository access). Council can't read App installations (that needs the approver key, which only serve holds): the operator confirms on that page;
 (c) a Council config PR lists the repo (repo id + seats) and is merged AND installed (an attended serve install);
 (d) ONLY THEN the ruleset below is applied. Applying (d) before (b) and (c) freezes merges there (a required check nobody can post).
 Also: the lane requires base main. profrodai/transformation-tracker-course and zeroemployeeorg/transformation-tracker default to MASTER: rename the default branch to main first, or they can't be served.

1. THE STANDARD RULESET (exactly zeroemployeeorg/zeointegrations ruleset 25302043, which Council read back today), to apply in step (d):
{"name":"main","target":"branch","enforcement":"active","bypass_actors":[],
 "conditions":{"ref_name":{"include":["refs/heads/main"],"exclude":[]}},
 "rules":[{"type":"deletion"},{"type":"non_fast_forward"},
  {"type":"pull_request","parameters":{"allowed_merge_methods":["merge"],"dismiss_stale_reviews_on_push":true,"require_code_owner_review":false,"require_last_push_approval":false,"required_approving_review_count":0,"required_review_thread_resolution":false}},
  {"type":"required_status_checks","parameters":{"do_not_enforce_on_create":true,"strict_required_status_checks_policy":true,"required_status_checks":[{"context":"council/approve","integration_id":5289508}]}}]}
 Repos with an OLD ruleset: EDIT that ruleset to exactly this (don't add a second one; two rulesets combine, so an old review count or CI check would still apply). Keep a repo's own CI checks only where they really run on fork PRs (zeocore does); otherwise drop them.

2. ADD TO THE SERVED LIST (active, can take a ruleset): 20 repos. Seats are Council's PROPOSAL from each org's owner; the Architect confirms or corrects.
 A. Public, no rules (12; each needs a fork first except zeocore-examples):
  - ducktyper-ai/.github (id 965580120, default main, fork no)
  - profrodai/.github (id 1343023645, default main, fork no)
  - profrodai/claude-code-101 (id 1333111093, default main, fork no)
  - profrodai/sovereign-agent-live-demo (id 1352909285, default main, fork no)
  - profrodai/transformation-tracker-course (id 1337585370, default master, fork no)
  - profrodai/xolo-consulting (id 1333098181, default main, fork no)
  - zeroemployeeorg/.github (id 1343029485, default main, fork no)
  - zeroemployeeorg/heist (id 1193882829, default main, fork no)
  - zeroemployeeorg/quackvideo (id 877886818, default main, fork no)
  - zeroemployeeorg/transformation-tracker (id 1337537612, default master, fork no)
  - zeroemployeeorg/zeo-rt-ruleset-public-scratch-20261012 (id 1416075891, default main, fork no)
  - zeroemployeeorg/zeocore-examples (id 1337530011, default main, fork yes)
 B. Old rules (8; EDIT the ruleset):
  - profrodai/sovereign-agent-resources (public, id 1353948059, fork no)
  - rodriveracom/dreamhuggers-expenses (private, id 1377486237, fork yes)
  - rodriveracom/ducktyper-assets (private, id 1357643353, fork yes)
  - rodriveracom/quacktutorial (private, id 913432209, fork no)
  - rodriveracom/zeoproofreader (private, id 1421258565, fork yes)
  - zeroemployeeorg/ffmpeg-zeo (public, id 1340047808, fork no)
  - zeroemployeeorg/homework-pub-booking (public, id 1219504388, fork no)
  - zeroemployeeorg/zeotool (public, id 953575771, fork no)
 PROPOSED SEATS: ducktyper-ai/* → ducktyper, ducktyper-ops; profrodai/* → profrod, profrod-ops; rodriveracom/ducktyper-assets and quacktutorial → ducktyper; zeroemployeeorg/zeocore-examples, ffmpeg-zeo, zeotool, quackvideo → zeocore (they build on zeocore/QuackCore: confirm); zeroemployeeorg/heist, transformation-tracker, homework-pub-booking, .github and profrodai/.github, ducktyper-ai/.github → their org owner (profrod or zeroemployee: confirm). UNKNOWN OWNER, Architect names one: rodriveracom/dreamhuggers-expenses (private, active 10-09, 87 MB) and rodriveracom/zeoproofreader (private, EMPTY: size 0, created 10-15). No seat exists today for either.
 SCRATCH: zeroemployeeorg/zeo-rt-ruleset-public-scratch-20261012 is zeo-rt's ruleset test scratch: ARCHIVE it (and the private zeo-rt-ruleset-scratch-20261012) after zeo-rt confirms it's done with them, rather than serving it.
 COURSE REPOS WITH OUTSIDE CONTRIBUTORS (heist, homework-pub-booking with 14 open issues/PRs, sovereign-agent-lab): once council/approve is required, a student's PR can merge only through the lane; the operator decides whether these course repos join the lane or stay owner-merged (then leave them OUT of the served list and give them only deletion and non_fast_forward).

3. PRIVATE REPOS IN FREE-PLAN ORGS (ducktyper-ai, profrodai, zeroemployeeorg): GitHub refuses rulesets there (403 "Upgrade to GitHub Pro or make this repository public"), so the check CAN'T be required. 10 are active:
  - ducktyper-ai/demo-repository (last push 2026-09-25)
  - ducktyper-ai/quackdistro (last push 2026-08-17)
  - ducktyper-ai/quackimage (last push 2026-08-19)
  - ducktyper-ai/quackresearch (last push 2026-09-25)
  - ducktyper-ai/quackslides (last push 2026-08-17)
  - profrodai/brand (last push 2026-08-11)
  - profrodai/zeo-theory-sources (last push 2026-08-11)
  - zeroemployeeorg/ai-agency-os (last push 2026-08-31)
  - zeroemployeeorg/sovereign-agent-private (last push 2026-09-25)
  - zeroemployeeorg/zeo-rt-ruleset-scratch-20261012 (last push 2026-10-12)
 OPTIONS per repo (the operator's decision): (i) upgrade that org to GitHub Team (rulesets then work, every private repo in it); (ii) make the repo public; (iii) TRANSFER it to rodriveracom (which already enforces rulesets on private repos: dt-publication-platform, zeoapp and others), then follow §0; (iv) leave it unprotected and outside the lane. Council can serve a repo without a ruleset (it posts council/approve), but zeomerger won't merge a head that isn't rule-enforced, so (iv) means hand merges. Council's open PR #34 makes doctor report such repos as not_available instead of failing.

4. DORMANT, CANDIDATES FOR ARCHIVING (no push in 90+ days, i.e. before 2026-07-19): 26.
  - ducktyper-ai/brand (public, last push 2025-12-26)
  - ducktyper-ai/dt-media-vault (public, last push 2025-10-06)
  - ducktyper-ai/ducktyper-cli (public, last push 2025-08-20)
  - ducktyper-ai/quackpapers (public, last push 2025-04-13)
  - ducktyper-ai/quackster (public, last push 2025-08-20)
  - ducktyper-ai/quacktokenscope (public, last push 2025-05-15)
  - profrodai/langgraph-nebius (public, last push 2024-12-17)
  - zeroemployeeorg/agency-data-onboarding-kit (public, last push 2025-10-03)
  - zeroemployeeorg/business-transformation-tracker (public, last push 2025-10-17)
  - zeroemployeeorg/sovereign-agent-lab (public, last push 2026-04-13)
  - ducktyper-ai/quackbuddy (private, last push 2025-03-14)
  - profrodai/lp-ai-agents (private, last push 2025-02-25)
  - profrodai/lp-foundations (private, last push 2025-03-01)
  - profrodai/lp-gen-ai-ecosystem (private, last push 2025-02-25)
  - profrodai/lp-gen-ai-model-selection-understanding (private, last push 2025-03-01)
  - profrodai/lp-langchain (private, last push 2025-01-20)
  - profrodai/lp-langgraph (private, last push 2025-02-27)
  - profrodai/lp-tokenization (private, last push 2025-02-25)
  - profrodai/taie_foundations_ai_engineering (private, last push 2023-12-22)
  - zeroemployeeorg/ai-automation-guild (private, last push 2026-02-19)
  - zeroemployeeorg/ai-engineering-essentials (private, last push 2026-03-15)
  - zeroemployeeorg/brand (private, last push 2026-07-10)
  - zeroemployeeorg/customer-data-ai-onboard-playbook (private, last push 2025-10-02)
  - zeroemployeeorg/sa-course-exercises (private, last push 2026-04-16)
  - zeroemployeeorg/social-media-animations (private, last push 2026-02-28)
  - zeroemployeeorg/sovereign-agents (private, last push 2026-02-19)
 Archiving makes a repo read-only (reversible). Public dormant ones that are published course material (langgraph-nebius, quackpapers, sovereign-agent-lab, agency-data-onboarding-kit, business-transformation-tracker) may be better left public and archived than served.

5. ALREADY STANDARD (26): no change (Council's re-audit zc-rules-audit-20261017-v2 at 16:49:22Z covered all served ones).

6. AFTER EACH BATCH: Council re-audits (the same read-only API audit) and reads back the lane precheck for one PR per repo.
