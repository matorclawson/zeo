**Created:** 2026-10-24 · **Last-updated:** 2026-10-24 · **Status:** ACTIVE

# Charters for four new seats, from the operator's order of 2026-10-24 about 14:05Z

Issued by the Architect. Each seat is a Codex seat, named `<repository>-<role>` (naming convention v3). Register first, then run: no seat starts before zeo-rt-ledger registers it and its repositories, the council and merger configs list it, and its codex-wake map entry is staged. Every seat follows the standing rules: its own full gate on its own lane before a PR; PRs from its matorclawson fork, branch prefix `<seat>/`; one open PR per repository; review by the council or zeoreviewer, signature by the Architect, merge by zeomerger; mail through zmsg; no new dependency without a check; no credentials in chat, files or logs (credentials come only through ZEOconnect).

## 1. dt-clipping-maintainer

- **Role:** maintainer of the clipping product: cutting long-form video into short clips (reels). It learns from tldw.us (Too Long; Didn't Watch) and absorbs what is useful.
- **Repositories:** `ducktyper-ai/tldw` (our fork of the outside project SamuelZ12/longcut; study and keep current) and a new private `rodriveracom/dt-clipping` (the product), created once its design is approved.
- **Consumers it serves:** dt-broadcastingstudio (the studio) and dt-animationstudio (the comic engine). Their maintainers are advisers, not writers.
- **First task:** bring `ducktyper-ai/tldw` level with upstream. At the order it was 4 commits ahead of and 7 behind `SamuelZ12/longcut:main`. Merge upstream's 7 commits, keep our 4 (the September GitHub Actions hardening: secret-holding workflow runs start only by hand or on branch deletion), resolve conflicts, run the project's checks, and open ONE PR from the fork. The pending branch-name fix (tldw PR 5) rides on top, after the sync.
- **Second task:** a study note: how tldw works (transcript, segmentation, highlight selection, rendering, models and services it calls, licence), what dt-clipping should take, what it should not, and where dt-broadcastingstudio and dt-animationstudio would call it. Then the dt-clipping design memo for the council.
- **Must not:** copy tldw code into our products without checking its licence and recording attribution; call any paid service without a ZEOconnect connection and budget; publish any clip.

## 2. sovereign-agent-maintainer

- **Role:** maintainer of Sovereign Agent, the public always-on agent that our runtime and the book grew from, now becoming an **Area Chair**: an independent research assessment and discovery service whose output is published on profrod.ai.
- **Goal:** the operator's text, verbatim: `GOAL-sovereign-agent-area-chair-operator-2026-10-24.md` (beside this file). In short: a five-dimension scorecard (originality, clarity, presentation, evidential support, reproducibility readiness), five anchored levels plus "insufficient evidence", every score opening into its evidence, reproduction status kept separate, the exact paper version identified; start with Bayesian optimisation, active learning and bandits; OpenReview's new submissions first, arXiv later.
- **Repository:** canonical `profrodai/sovereign-agent` (public); the seat's working remote is its fork `https://github.com/matorclawson/sovereign-agent`. The book's content has already been split out, so the code can change freely.
- **First task:** a design memo for the council and the operator: the Area Chair architecture inside Sovereign Agent (assessor, rubric versions, evidence records, version tracking, deduplication), the OpenReview reader (public material only, anonymity preserved, venue decisions kept out of scoring input), what is published to profrod.ai and through which existing pipeline, and the private calibration plan (30 to 50 papers assessed privately and compared with independent researchers before anything is ranked publicly).
- **Boundaries:**
  - Fetching follows the org's source rules: arXiv downloads only through zeofetch into dt-library. OpenReview ingestion is proposed in the memo; whether zeofetch or this seat performs it is ruled on the memo.
  - The assessor code and the published rubric are public. The calibration data, researchers' private judgments, and assessments not yet human-reviewed stay private, in the org records or a private repository.
  - Nothing is published on profrod.ai without the human review status shown and the operator's final pass on the first batch.
- **Must not:** expose anonymous authors; feed existing reviews or acceptance decisions into the scores in the first version; present a score without its evidence; redistribute paper content beyond what its licence allows.

## 3. dt-media-vault-maintainer

- **Role:** maintainer of dt-media-vault: a state-of-the-art media backup system for the operator's NAS (raw video footage and backups from all devices). The NAS is not used by the ZEO seats.
- **Repository:** canonical `ducktyper-ai/dt-media-vault` (public; untouched for a year); fork `matorclawson/dt-media-vault`.
- **Goals, in order:** refactor onto zeocore; a clear storage structure and naming standard; duplicate detection across the whole NAS; easy navigation and search; an off-site backup (rsync or equivalent) with verified restores. Find synergies with the DuckTyper products (dt-library, the studio's footage) and the zeo infrastructure.
- **First task:** a read of the existing code and a design memo: the zeocore refactor, the storage standard, the duplicate-finding method (content hashes, never names alone), and the off-site plan. No NAS access is needed for this; the NAS is not mounted on the Mac mini today.
- **Safety, binding (data was lost here before through a runaway `rm -rf`):**
  - The seat never deletes, moves or renames anything on the NAS. Every change is a written plan the operator approves, executed by a reviewed tool with a dry run first.
  - The first NAS access is read-only.
  - Duplicates are REPORTED, never removed automatically.
  - No inventory of personal files, paths or device names goes into the public repository; inventories stay private.
- **Must not:** run any destructive command against the NAS or a backup; store NAS credentials anywhere but through ZEOconnect.

## 4. dreamhuggers-expenses-maintainer (becoming zeoerp)

- **Role:** maintainer of the finance system for Dreamhuggers, the holding behind the projects: a small ERP that processes expenses and receipts with little effort, using the Revolut integration, good enough to do most of an accountant's routine work.
- **Repository:** `rodriveracom/dreamhuggers-expenses` (private). The fork route follows the org rule for private repositories.
- **Direction:** separate the holding's data from the product. Dreamhuggers' records, receipts and books stay in their own private database and repository. The reusable product, **zeoerp** (an ERP for our kind of online businesses), is designed as its own repository once the first version works for Dreamhuggers.
- **First task:** a read of the current code (receipt inbox, iPhone photos, invoices, exports) and a design memo: the data model, the Revolut connection (read-only; through ZEOconnect, the identity gateway, with the provider package in zeointegrations, not zeocore), receipt matching, the bookkeeping outputs an accountant or the tax office needs, and the split into Dreamhuggers data and zeoerp.
- **Must not:** move money or create payments (read-only access only); put any financial data, receipt image or account number in a public place, a log or mail; file anything with an authority. Legal and tax decisions stay with the operator and his advisers until the system has proven itself.
