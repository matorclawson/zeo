**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE`

# Bottlenecks across the org, and the strategy (v1)

**Asked by:** the operator, 2026-10-17 about 14:25 UTC: "identify where we have bottlenecks across all our seats and decide what can be the strategy to handle this".
**Method:** what I measured today: seat screens, mail, the PR monitor, ENG-UK readings, the council's queue. A number with no source here is an estimate and is marked as one.

## The bottlenecks, worst first

| # | Where | What I measured | Effect |
|---|---|---|---|
| 1 | **Council review** | One reviewer. Agents stopped at 05:00Z on a usage limit. Now the seat is **stuck on a permission prompt** (an edit to its own config worktree), the same kind of prompt that held it at 01:00. No verdict for more than 1 hour. PRs re-reviewed on head moves with no content change (#35 three times, #45 three times, #151 a pure rebase). | Every merge in the org waits behind it. |
| 2 | **One ready PR per repo, plus serial stacks** | zeoconnect has 5 finished PRs queued behind #151; zeocore has 4 behind #135; zbs has 2 behind #133. | Throughput = repos × 1 / review latency. |
| 3 | **zeo-rt as the hub for everything** | Mints, publishers, venues, admissions and capacity all go through one overloaded seat. zbs cannot push (its Claude session has GIT_ALLOW_PROTOCOL=file) and waits for a publisher. rasa's gates wait on admission. | Many seats are "blocked on runtime". |
| 4 | **Wake and mail delivery** | 5 new Codex seats were not in the wake map and sat idle for hours. My own digest missed 52 messages for about 7 h. pomar (Codex) idle more than 10 h, pomar-cc idle about 15 h, until the operator woke them. | Finished work waits for an ask nobody sees. |
| 5 | **Release and deploy path** | profrod's signed build: 'fresh locked install' times out at 900 s with an unknown cause; owner pomar was idle. ENG-UK data disk 96% full. No Linux ARM64 test venue. No CD yet for the messenger or runtime. DuckTyper's render waits on PR325 and an operator tag. | Nothing ships to production. |
| 6 | **Operator-bound steps** | Step Q (DuckTyper story), the production ZEOconnect key swap (fully approved; lines pending), App installs, the rubric decision, the backup second-copy location. The page filing lags (zeo-ledger has 6 to 11 queued requests). | Each waits on his time, and the page lags behind. |
| 7 | **The Architect as a router** | Seats ask me for facts other seats own (zeo-rt's four requests this afternoon). I hand-build the PR table. | An extra hop on every question. |

## The strategy

### A. Remove the waits today (minutes each)
1. **Council: no permission prompts on its own worktrees.** The operator lets zeocouncil edit inside /Volumes/ZeoWork/zeocouncil/wt-* without asking, as the seats run. Its live config stays protected by its own review and rollout. (Operator: one setting, or answer "2" on its prompt now.)
2. **Seats freeze their head while under review** and send one delta; no more fixes pushed mid-review. (Me, a standing rule, already told to zeocreator.)
3. **The 4 TB drive on ENG-UK today**; zeo-rt moves the heavy work folders there. (Operator plus zeo-rt.)
4. **pomar on the profrod install stall as P0.** Done today: both pomars woken and given the P0.
5. **The wake map PR first** in zeomessenger's queue, so new seats always wake. (zeomessenger; ordered.)

### B. Structural, already chartered (days)
1. **zeo-rt-review**: risk-tiered quorum, content-keyed verdicts, a pool of reviewers with leases and mixed providers. This attacks #1 and #2 together: low-risk records and SOW PRs stop needing the council at all.
2. **Split zeo-rt's hub role**: zeo-rt-ledger takes minting from the one store, zeo-rt-seats takes seat start and repo create, and zeo-rt keeps scheduling and admission. Plus a push route for Claude seats: the runtime's publisher, not an override of the session restriction.
3. **The messenger and runtime on the Hetzner VPS with CD**, so mail and the registry no longer depend on one Mac and one USB drive; the alert watch reports silence outside-in.
4. **A throwaway Linux ARM64 CI VPS** (zeo-rt's proposal), so tests stop competing with ENG-UK's seats.
5. **`zeo prs`** from the runtime, so the PR table and "who waits on what" are a query, not my hand-built list.

### C. Measure it (so this list is never a guess again)
The runtime publishes, per day: queue depth and wait time per review tier, PRs re-reviewed on a head move, seats idle with unread asks, operator steps open and their age, and ENG-UK disk and load. Targets come after the first week of numbers.

## What the operator decides
1. The council's permission setting (A1).
2. Mount the 4 TB drive today (A3).
3. The throwaway CI VPS (B4), which comes to his page as one decision.
