---
sow: zeo-rt
project: zero-employee
n: 180
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 179
requested_by: "operator directive 2026-10-11 ProfRod slept; Architect H1-H5 msg-architect-zeo-rt-heartbeat-continue-and-smart-nudge-operator-20261011"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: principal/rt-observed-liveness-20261011
last_host: matormini
last_head_sow_repo: cf603e2881c74cbd032e334eec626f7567145f90
last_head_work_repo: a7b22d8079e5ee11f899f17d53b5cd4bc5a7e818
next_three_acts:
  - "Build and test H1-H4 attention decisions and durable notice reservation in the existing registry and recovery broker"
  - "Submit one exact source head and frozen bundle for Architect review and supported isolated qualification"
  - "Prepare one deployment packet after authenticated observation and delivery bindings are supplied"
ledger:
  - claim: smart-between-turn-attention-design
    state: DESIGN
    check: "none — before-build scope; existing SOW169 policy and new Architect H1-H4; no installation or automatic delivery claimed"
---

# Smart between-turn nudges and wake health

This local staged record precedes source implementation. Frozen canonical PR833 remains unchanged. Operator reported manually waking ProfRod to check mail. Installed matormini wake map includes ProfRod; service logs repeatedly report sqlite exit14 for all five mapped seats, followed by queue submission for ProfRod at wall-clock11:53:44. Architect's independently retained UTC incident reports the blind interval07:25Z–10:51Z. The shared-memory cause is its unproven hypothesis, not RT measurement. Queue submission alone is not read acknowledgement.

H1-H4 augment SOW169's existing approved before-build plan. Implement a pure bounded attention reducer in orgseatregistry, using exact current manifest/session/observer inputs. An observed completed turn with open p0/p1 asks or owner-admitted own PR changes requested arms continue at20 minutes without a turn and stale at the configured second bound. Mail delivery deadlines remain p0 5/15 and p1 30/60 minutes. p2 never arms a nudge or stale stage. An active/unknown turn never permits a delivery directive; expired or incomplete observations are explicit unavailable coverage. A pending overdue decision survives until a fresh between-turn observation. Focus holds p1 to its original end capped90 minutes; no reset of ask age.

A seat's due items batch into one line: N waiting: top-item, priority. Public identifiers only, no mail body, transcript, command or private arguments. Sort by priority, age, stable ID. One nudge per seat per15 minutes except p0. The current seat/session, policy digest, occurrence/item/revision and stage identify durable deduplication. Reopening cannot re-arm a delivered or uncertain original. Busy suppression is independent of priority: p0 bypasses focus/rate limit, not the between-turn boundary. Route UNREACHABLE overrides fresh activity on the chart, yields a separate delivery-health alert, and never restarts/resumes/reseats a provider.

Use standingrecovery's existing admitted-policy transaction and supervisor/execution fences for notice reservation and outcome recording, not a second broker or scheduler. Optional notice-policy digest is pinned inside the existing policy; absence denies notice reservation without changing legacy behavior. Reserve bounded metadata before returning a first-delivery intent. It starts uncertain; a crash or lost acknowledgement cannot cause automatic replay. A queued outcome only proves transport acknowledgement, not reading or work progress. Polling/planning updates neither execution lease nor receiver contact/material-progress clocks. Retained notice metadata has a hard cap and refuses further reservations on exhaustion; no automatic history deletion.

Expose an offline registry attention-plan command for bounded config/observations/history input. Its output is an intent plan, not a delivery receipt or permission to run arbitrary text. Live composition still needs owner-authenticated observations, complete Messenger ask metadata/current session, and supported fenced queue delivery. Recheck resolved/withdrawn asks, own PR ownership/current head, session, turn state and policy immediately before actual delivery. No transcript parsing or private Codex database access belongs in Runtime; Messenger owns supported route discovery and outage reporting.

Tests cover boundary times, p2 silence, completed/active/unknown turns, idle asks and own PR repairs, batch selection, rate limiting/p0 exemption, focus expiry with original ages, resolved items, predecessor observations, route failure overriding WORKING, reopening and same-stage uncertain dedupe, changed-payload conflicts, authority revocation and expired generations, quota refusal, and no lease/contact/progress mutation. Local static formatting and isolated behavioural receipts remain distinct. M1's read-only chart corrections already exist at a7b; ce1 is its ancestor. One new review head contains those plus this increment.

One deployment packet must bind qualified signed source/artifact digests, exact host/account/runtime roots, admitted attention policy, collector/wake-route identities and transport receipts, service arguments, bounded retention, natural-drain installation and rollback preserving old notice/observer histories. These facts are not all available. No executable-looking guessed Operator command or protected host change is offered. H5 requires real automatic wake/read evidence for both hosts, repeated controlled outage recovery; fixtures and queue acknowledgement cannot satisfy it. Messenger W1-W4 and this Runtime mechanism have separate owners. Continue source work now; retain all canonical records for the next allowed integration input.
