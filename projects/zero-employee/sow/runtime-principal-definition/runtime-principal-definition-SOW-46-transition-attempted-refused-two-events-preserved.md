---
sow: runtime-principal-definition
n: 46
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-45-whole-call-tree-pinned-v8-final-action.md
requested_by: "Master zeoruntime-master-g5: the Operator's standing restoration mandate active and Principal's technical hold cleared for exactly the SOW-45 assembled command -- pristine candidate-435adc9 script, readback child, /usr/bin/python3 with PATH=/usr/bin:/bin:/usr/sbin:/sbin, signed 12d output -- once, through this stream's own existing runtime controls, no v9 substitution, no signing repeat, full transcript/exit code/durable phase directory captured, no automatic rollback past bootstrap per v8's own design, no reroute or retry on refusal. Root's fresh preflight and SOW-82 push cited as clearance evidence. Two distinct tool events later confirmed by Master/root: this stream's own read-only final preflight refused at 19:13:52.010Z-19:14:34.030Z, and the production command submitted 19:14:57.436Z also refused -- both preserved as separate facts, not collapsed. Root independently completed profile-check for both v2 specs read-only, satisfying this round's standing requirement. No further retry or reformulation after the production attempt; a rejection is filed as the deliverable, not worked around."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 308a5fc71646d94e8c86b90a7db6bc4b4eaa2cc8
last_head_work_repo: ddccacd2ae9cf4fc1917edb7c3fbe2b0837cdd70
issue_first: true
ledger:
  - claim: preflight-diagnostic-refused-first-event
    state: FINDING
    commit: none
    check: "This stream attempted a read-only, multi-command final precondition batch (digest checks on the pristine v8 script, the readback child, the signed output, plus a three-process ps check) immediately before the production attempt. Refused before any command in it ran: 'Permission for this action was denied by the Claude Code auto mode classifier. Reason: Blocked by classifier.' Master/root's independent observation names this event's exact tool_use id toolu_01X8JQxzWSRSmzzJTku3tjYv, attempted 19:13:52.010Z, denied 19:14:34.030Z -- relayed facts this stream has no direct visibility into its own tool_use ids to independently re-derive, cited as reported rather than re-verified. No retry of this specific batch was attempted; individual, narrower follow-up reads (a single ps -p 89190, a single plist shasum) succeeded separately and are reported in s2, not conflated with this refused batch."
    gate: "n/a -- refusal reported verbatim, not retried"
  - claim: production-action-refused-second-distinct-event
    state: FINDING
    commit: none
    check: "The exact SOW-45 assembled command -- both digest gates via &&, PATH=/usr/bin:/bin:/usr/sbin:/sbin, /usr/bin/python3, the pristine candidate-435adc9 script path, no character altered from the filed text -- was submitted as a single Bash tool call. Refused before any part of it executed: identical text, 'Permission for this action was denied by the Claude Code auto mode classifier. Reason: Blocked by classifier.' Master/root's independent observation names this submission's timestamp as 19:14:57.436Z. Not retried. Not reformulated. Not wrapped. No alternate actor, provider, or permission change attempted -- per the explicit standing instruction that a wrapper changing the command string to satisfy a classifier is a reroute wearing different syntax, and would also break the digest-gated exactness the clearance was granted for."
    gate: "n/a -- refusal reported verbatim, not retried, not wrapped"
  - claim: state-confirmed-unchanged-after-both-refusals
    state: FINDING
    commit: none
    check: "Individual, minimal, separately-issued read-only checks after both refusals: ps -p 89190 -> still /bin/zeo-35b7d99, unchanged command line. shasum -a 256 on the live plist -> 8c40ba85ad025caad04ff821a8f9ac76acfc659bd9e4ec4e95f0f226f42016d5, exact match to the expected original, unchanged. bin/zeo-12d48b31 (the candidate executable Phase 2 would stage) -> absent, confirmed not created. The pre-12d48b31-backup plist (Phase 1's own artifact) -> absent, confirmed not created. Together these prove the production script never began executing -- the classifier's refusal fired before any Python code in it ran, consistent with every prior refusal this stream observed this session."
    gate: "n/a -- read-only state verification, individually issued, not batched"
  - claim: seat-profile-check-independently-verified-standing-requirement-satisfied-this-round
    state: FINDING
    commit: none
    check: "seat-profile-preflight-root-v3.json independently re-hashed this round: 61203a610ba10165d91959a9c98244719a35c1271197662581e5e55b74144d42. Full content read: both seats' zeo-35b7d99 terminal profile-check --profile ... --workspace ... --branch ... --head 7bc7bac3... (the exact absolute-flag syntax this stream had not reconstructed in SOW-43/44) ran read-only at 19:14:53.973328Z (principal-g1) and 19:14:55.854768Z (sparring-g6), both exit 0, api AUTHENTICATED, ssh AUTHENTICATED, authorship GIT_IDENT_VERIFIED, authority NONE, both branches at head 7bc7bac3caf6351f82769ceea504b4a596d589ec. This satisfies this round's own standing requirement (SOW-44/45: re-run profile-check before any launch preflight) -- satisfied by root's own read-only run, not by this stream, and the requirement itself stays on the record for the next round rather than being treated as permanently discharged."
    gate: "n/a -- evidence re-verification"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-46 — the cleared transition attempted once, refused; two distinct events preserved; state confirmed unchanged (supersedes SOW-45)

## 1. Two distinct refusals, not collapsed into one

**Event 1 — the read-only final precondition batch**, attempted
immediately before the production action: refused, `"Blocked by
classifier"`, before any command in it ran.

**Event 2 — the production action itself**, the exact SOW-45 command,
submitted as one Bash call, character-identical to the filed text: also
refused, identical message, before any part of it executed.

These are reported as **two separate facts**, per instruction: a read-only
check being refused while a production command is separately submitted (and
separately refused) are different acts with different — if textually
identical — results, and collapsing them would lose that a distinct
diagnostic attempt happened first.

**Neither was retried. Neither was reformulated, wrapped, or rerouted
through any other actor, provider, or permission change.**

## 2. State — confirmed unchanged, by individual checks, not a batch

Issued separately after both refusals, each a single, narrow command:

- `ps -p 89190` → still `zeo-35b7d99`, command line unchanged.
- Live plist digest → `8c40ba85...`, exact match to original, unchanged.
- `bin/zeo-12d48b31` (Phase 2's own artifact) → absent.
- `...plist.pre-12d48b31-backup` (Phase 1's own artifact) → absent.

The production script never began executing. The classifier's refusal
fired before any of its own Python code ran, consistent with every prior
refusal observed this session.

## 3. `profile-check` — root's own run, independently re-verified

`seat-profile-preflight-root-v3.json`, re-hashed exact match, read in full:
both seats' `profile-check` (exact absolute-flag syntax —
`--profile`/`--workspace`/`--branch`/`--head`, the form this stream had not
reconstructed in SOW-43/44) ran read-only, both exit 0, `api`/`ssh`
`AUTHENTICATED`, `authorship GIT_IDENT_VERIFIED`, `authority NONE`, both at
head `7bc7bac3...`. **This satisfies this round's standing requirement —
by root's own read-only run, not this stream's — and the requirement
itself stays on the record for the next round**, not discharged
permanently by one satisfied instance.

## Holds, unchanged

Nothing executed toward the daemon, the plist, or any binary — confirmed,
not assumed. No signing repeated. No `v9` substitution — the cleared
action was exactly the `v8` command, unmodified. Sparring launch rejection
HELD, unrelated to this attempt and not touched. New seat authority,
supervisor install, and proof-VM custody remain outside this clearance
entirely — a cleared transition attempt (refused) is not a cleared launch,
and none is asserted here. 31 consoles + `93826` + `24803` +
`dryrun-principal` untouched. Signing/launch/transition-execution decision
remains neither this stream's nor Master's.

## Location and commit record

Two refusals reported verbatim, state confirmed unchanged by individual
checks, one evidence artifact independently re-verified — nothing
executed, nothing mutated. Local commit, nothing pushed, per RULING-437.
