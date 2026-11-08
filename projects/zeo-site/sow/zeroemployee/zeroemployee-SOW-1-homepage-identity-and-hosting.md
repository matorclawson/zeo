---
sow: zeroemployee
project: zeo-site
rev: a
n: 1
schema_rev: 17
incarnation: ba9218e6
created: 2026-10-12
updated: 2026-10-12
requested_by: "operator directive 2026-10-12"
status: HELD
lifecycle: DECISION-RECORD
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployee
work_repo: rodriveracom/zeo-site
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeo-site-zeroemployee-homepage
branch: zeroemployee/records-20261012
last_host: Mac-mini.local
last_head_sow_repo: 12545c7d645fc03d18e50ebdf6e7a63714aac076
last_head_work_repo: 0747cdc1768f55e5a3ab0750c3ba9677aad69906
issue_first: true
restaufwand: 4
next_three_acts:
  - "Read council verdict for rodriveracom/zeo-site PR 1 at 0747cdc1768f55e5a3ab0750c3ba9677aad69906; revise only on an explicit review finding."
  - "Read zeo-ledger D2 result for this exact records head; let Ledger carry approved records in the single records super PR."
  - "Read Architect hosting-owner disposition; prepare reviewed URL inventory and hosting handoff before any authorized fresh deployment."
ledger:
  - claim: homepage-disabled-at-vercel-public-observation
    state: FINDING
    commit: 12545c7d645fc03d18e50ebdf6e7a63714aac076
    check: "curl -sS -D - https://zeroemployee.org/ and https://www.zeroemployee.org/ return HTTP 402 with x-vercel-error DEPLOYMENT_DISABLED; recorded response files and SHA256SUMS."
  - claim: minimal-identity-static-candidate-verified-not-deployed
    state: FINDING
    commit: rodriveracom/zeo-site@0747cdc1768f55e5a3ab0750c3ba9677aad69906
    check: "make verify; node scripts/site.mjs build --json; local HTTP checks return 200 with correct MIME for five files and 404 for missing/legacy/source paths."
  - claim: public-evidence-does-not-identify-vendor-account-or-specific-disablement-cause
    state: FINDING
    commit: 12545c7d645fc03d18e50ebdf6e7a63714aac076
    check: "none — the public Vercel error identifies deployment disablement, not an owning account, invoice, plan event or manual pause; account inspection is an operator checkpoint through Architect."
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** HELD

# Minimum correct homepage; hosting and publication held

The operator appointed Codex seat zeroemployee as the producer for zeroemployee.org / rodriveracom/zeo-site and asked it to read every Messenger item, starting with ProfRod's HTTP 402 report. All nine messages then present were read and actionable p1 items answered; later p2 messages were read without replies. The Architect's new commission is authoritative: leave the retired deployment disabled, prepare the correct minimum homepage, deliver a fork-to-gold PR to council, and keep builds host-independent. All operator asks go to Architect. No credentials, production deployment, DNS, merge or gold push occurred.

## Public availability and identity findings

Anonymous GETs at both origins return 402 with server Vercel and x-vercel-error DEPLOYMENT_DISABLED; /robots.txt at both origins returned the same provider error. TLS and provider routing work. Authority is DigiCert DNS (ns20–ns25 digicertdns.com/net); apex A is 216.198.79.1; www CNAME is de48ee31b21655e3.vercel-dns-017.com. Public evidence does not distinguish an unpaid invoice, exceeded limits, a plan downgrade or a manual pause. Vercel's official error page recommends usage/plan/notification checks. Do not state an unpaid bill as fact or pay before diagnosing.

No usable homepage content is served at the tested paths today. Source main was clean at 63ae4da, still the retired brand in title/author/OG/footer and sovereignagents.co canonicals. Source-to-deployment identity remains unknown, as in projects/zeo-site/ruling/MASTER-RECOVERY-NOTE-zeosite-master-2026-09-10.md and the September 5 provider-access amendment. This distinguishes source observations from live-content claims.

ProfRod received the verified https://github.com/zeroemployeeorg fallback (HTTP 200). Its p2 follow-up explicitly says the latest ProfRod merged/live references have not implemented that fallback; this SOW does not claim otherwise. https://profrod.ai and the public project destinations are reachable. rodrivera.com separately returns 402, so the founder masthead uses the public GitHub profile, not that unavailable domain.

## Decisions and candidate delivered

Architect decision is preserved in evidence/zeroemployee/homepage-20261012-v1/architect-commission.txt (Messenger ans_6180a58c32972072). Do not restore the old deployment. Build the minimum correct identity from brand migration SOW v1.2: approved hero, discipline definition, verbatim labor position and approved ProfRod bridge; link to existing public projects and mastheads. No performance/audience/autonomy claim, commercial promise, invented laboratory statistic, book-reader route, diagnostic or disconnected signup is introduced.

Code branch: matorclawson/zeo-site zeroemployee/minimal-homepage-20261012. PR: https://github.com/rodriveracom/zeo-site/pull/1. Exact head: 0747cdc1768f55e5a3ab0750c3ba9677aad69906. Gold remains untouched at this filing. The active publication is static HTML/CSS/SVG and crawler files; Node copies a five-file allowlist. Existing source/content and dependency graph remain preserved. Archived application is not active and its old framework gate is deliberately replaced with the publication gate for these five static files. This scope choice is explicit for council review.

Builds/checks ran only under /Volumes/ZeoWork/zeroemployee/zeo-site/. No node_modules install occurred on AIPEMedia1. Source worktree and the producer's own corpus clone are repositories on AIPEMedia1. This adopts Architect's superseding disk policy: no obsolete cleanup was performed; no owned build/cache data needed migration.

## Verification and its limits

make verify passes with syntax check, canonical/identity/link contracts, clean-build inventory and byte parity. Five negative controls refuse wrong canonical, missing fragment, retired brand, wrong sitemap and contaminated output. Four CLI malformed-argument controls exit 2 with JSON refusal. Doctor and machine catalogue pass. Python HTMLParser checked nesting; local static HTTP serving returned 200 with correct MIME for all five outputs and 404 for /missing, /courses and /src/main.tsx. Owned server stopped. Committed pre-push hook ran make verify on the actual fork push.

No browser visual review has been performed: browser tooling and a local Chrome/Chromium executable were unavailable. No live readiness, redirects, social-card rendering or public restoration is claimed. Council/visual review is still needed. Local serving checks do not certify Vercel deployment behaviour.

Evidence: projects/zeo-site/evidence/zeroemployee/homepage-20261012-v1/, with SHA256SUMS, recorded provider responses/DNS, machine verification/build results, exact source head, PR state and commission/reporting-home messages. Transitory build and PR-body files are removed after recording; evidence is definitive in Git.

## Agentic experience audit against the pinned standard

Standard source: projects/zero-employee/design/STANDARD-agentic-experience-v1-2026-10-12.md at 36cd21b9ebaf781f4956b05c5bc2bcb7360210d2. The audit concerns the active static site's producer commands; production authority remains a declared human checkpoint.

| Rule | Previous active tooling | Candidate | Evidence |
|---|---|---|---|
| 1 No prompts | partly: deploy-prod read prompt | meets | scripts/site.mjs commands are noninteractive; deploy commands removed |
| 2 JSON reports | missing | meets | help/doctor/build/verify --json, zeo-site.<command>/v1 |
| 3 Stable exits | missing catalogue | meets | help JSON: 0 success, 1 invalid content, 2 invalid arguments, 3 I/O/prerequisite |
| 4 Machine catalogue | missing | meets | node scripts/site.mjs help --json |
| 5 Wait rather than poll | partly: external/manual deployment | meets for active build | build and verify are synchronous and return their result; no background work |
| 6 Doctor with next steps | partly: missing install only warned | meets | doctor JSON checks Node/source and supplies next steps |
| 7 Actionable errors | partly: hidden CLI errors/fallback messages | meets | named content/I/O failure and next action in site.mjs |
| 8 Idempotent/resumable | partly: destructive clean install | meets for active build | repeated allowlisted build succeeds; contaminated/symlink output refuses |
| 9 Root AGENTS | missing | meets | AGENTS.md with five commands and production/credentials boundaries |
| 10 One gate + push hook | partly: make verify but no committed hook | meets for active static scope | make verify and executable .githooks/pre-push, exercised on fork push |

Hook installation is explicit for each owner's clone; committed presence does not install it in every external checkout. No hosted CI spending is introduced merely for uniformity. Full archived React typechecks/content gates are not claimed as run.

## Discipline ledger

The first SOW commit-check refused missing project: zeo-site. That required field was added before filing; no failing SOW was committed. Earlier local CLI review also caught an unknown-option parsing gap before the source commit; malformed-command controls now refuse with exit 2. Neither a failed check nor a subsequent correction is counted as production readiness.

## Remaining four units and resume pointer

1. Council source review, including visual/content review, and authorized merge of PR 1. This seat never merges.
2. Ledger D2 and council records approval; Ledger carries this add-only head in the single records super PR. Reporting lane was explicitly assigned by ans_c0b2b1e1d563af14. No independently opened org PR.
3. Architect obtains the Vercel owner account/team and exact disablement diagnosis, then operator authorizes a fresh correct deployment or alternate host; record source/deployment provenance and apex/www 301 path/query-preserving redirect. No account is truthfully identifiable from public reads. The existing retired deployment is not a rollback target.
4. Inventory and disposition of citable/externally linked legacy URLs before production switch, followed by clean live smoke checks. docs/HOSTING.md forbids blanket SPA fallback or silently treating this minimum page as authorization to erase older artifacts.

RULING-007 durability uses own fork branch only. RULING-461 records-one-home is satisfied by Ledger's assigned lane; RULING-421 freeze-then-ask is satisfied by sending exact immutable heads. No unreviewed rebase or amendment after dispatch. The previous read-only commission ended when Architect explicitly commissioned the candidate.

All decisions/ruling-requests this session are filed in the SOW chain: yes. Mid-flow restoration options are superseded by Architect's leave-disabled/fresh-identity decision; the remaining operator question is the account/diagnosis and subsequent fresh deployment, routed to Architect.
