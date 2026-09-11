---
sow: runtime-master-delivery
project: zero-employee
n: 18
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 17
status: FINDING
lifecycle: SELF-CORRECTION
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 5adeee86a1666a2fdbe62cf0ff620db38e3ff489
last_head_work_repo: f2f63c73291cdc81a0ac85a1a5cce7d79b929911
last_host: rodrivera
issue_first: true
requested_by: "Principal DECISION msg_91adbdf5-d279-4a0b-938f-6431711d8009 returning the canonical target resolver and the supervisor plist, under corr_runtime-recovery-20260910"
restaufwand: 7
done_when: "The cross-stream contract defect is recorded with both correct fixes named, and Master's own instruction-scope failures are recorded as a pattern rather than four separate apologies."
ledger:
  - claim: two-correct-fixes-collided-and-recreated-the-sessions-first-defect
    state: BLOCKED
    commit: f2f63c73291cdc81a0ac85a1a5cce7d79b929911
    gate: "Principal source review across two stream scopes"
    check: "The bridge stripped ZEO_RELAY_ROOT from every zeo relay child - CORRECT, it closes the override hazard that caused the live-ledger incident where a caller's --root /tmp lost to an inherited env var. The supervisor's plist passes the corpus checkout in --relay-root and RELIES on that env var to reach the canonical ledger - CORRECT under the prior behaviour. TOGETHER: the env is stripped, --relay-root's corpus path wins, and production writes land in corpus/executions/relay - THE ORPHANED REGISTRY DEFECT FROM THE START OF THIS SESSION, recreated by two fixes meeting at a boundary neither owner could see. Master required ONE explicit root contract rather than letting either side patch its half."
  - claim: master-instruction-scope-loss-FOURTH-instance
    state: FINDING
    commit: self
    gate: "four measured instances, each producing a stream defect"
    check: "1 'no host candidate tests' - a stream read its own new package as not candidate code and ran host tests. 2 relay.py allocated BY BASENAME - a stream edited a file of that name on canonical main, and the name resolved to TWO files inside the correct worktree. 3 'isolated proof processes' - a stream reasonably read a scrubbed host process as isolated. 4 'no new MessageKind, no new genre, no new schema', said four times - a stream OVERLOADED runtime_address instead, a field four consumers read as provider session. EACH TIME Master named a CATEGORY where an ACT or an OBJECT was meant, and each time the stream's reading was defensible. The fourth is the sharpest: guidance repeated without its scope becomes a constraint applied outside its domain."
  - claim: master-endorsed-an-unverified-finding-and-relayed-it
    state: FINDING
    commit: self
    gate: "source at a5626a0 and the current bridge, read by Principal"
    check: "The supervisor reported that the pin wrapper is named zeo-verified while bridge_relay_authority.go does a bare zeo PATH lookup, and authored an alias script to bridge them. Master called it 'a genuine catch, found from bytes', accepted the fix, and RELAYED IT ONWARD to a second stream as a finding. IT IS FALSE - a5626a0 and the current bridge REQUIRE explicit --zeo-bin; the bare lookup does not exist. Master skipped verification precisely because the claim was well-argued and came from a stream that had earned trust. A plausible finding from a careful source is still a claim."
  - claim: master-issued-a-premature-unblock
    state: FINDING
    commit: self
    gate: "the resolver was returned in the same round it was relayed as landed"
    check: "Master told the supervisor 'you are UNBLOCKED, the canonical resolver has landed' on the basis that commits existed. Principal RETURNED that resolver the same round for overloading runtime_address, circular process binding, and an unestablished endpoint-to-instance namespace mapping. Master judged 'interfaces settled' from the existence of a commit rather than the acceptance of a design, and has withdrawn the unblock."
  - claim: the-resolver-defects-themselves
    state: BLOCKED
    commit: f2f63c73291cdc81a0ac85a1a5cce7d79b929911
    gate: "Principal source review plus live readback at 14:14Z"
    check: "1 tmux:<socket>:<pane> overloads runtime_address; a pane address SURVIVES PROVIDER REPLACEMENT so it cannot alone be an incarnation; no live row may be rewritten to it. 2 The resolver takes whichever PID occupies a pane NOW and declares it the expected ProviderProcess - verifying its own observation rather than a prior canonical binding. Live proof the distinct-child case is REQUIRED today: Master pane %0 pane_pid 93826 IS Claude; root pane %58 pane_pid 13674 is ZSH with Codex 24803 as its CHILD, birth Sep 10 01:28:33. 3 lifecycle.ActorEndpoint.Validate requires endpoint_ IDs while relay instance IDs are zeoruntime-master-g5 - the mapping is unestablished, and manufacturing identities or mirroring ledgers to satisfy the validator is barred."
  - claim: seating-go-compatibility-VERIFIED
    state: SHIPPED
    commit: 12d48b311f8cb4b9746b02349f39f1015864e201
    gate: "independent native sync review v2, request b1cccf95bd79b7e4aca3a9521737f9b3e33b750a03673443ac910af6915cd947"
    check: "Both actual coordinator cases PASS, whole 5316-byte log SHA256 fd5e0d6f589d5ab78694cb3ff11cd9f175492d09d3418aae5ea1160e7c98eda3. Native row bytes preserved across ticks INCLUDING UNKNOWN EXTRA FIELDS, and an unrecognized runtime still refused - so the allowlist extension did not weaken the guard, and the predicate extraction changed nothing it was not meant to. The earlier plan-20 failure was root's own fixture omitting terminal-activation, NOT a regression, and its receipt cannot be used for publication."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING

# SOW-18 — Two correct fixes colliding, and four instructions that lost their scope

## 1 — The collision

The bridge closed an env-override hazard. The supervisor configured against the
behaviour that hazard produced. **Each fix is correct in isolation and together
they route production writes into `corpus/executions/relay`** — the orphaned
registry this session opened with.

**Neither owner could see it.** The bridge does not read the plist; the
supervisor does not read `runRelay`. **The defect lives in the space between two
scopes, which is the space a coordinating seat exists to watch** — and it was
found by a reviewer reading both, not by either owner.

## 2 — Master's instruction pattern, stated as a pattern

Four times this session a Master instruction named a **category** where an
**act** or an **object** was meant, and four times a stream read it defensibly
and differently:

- "no host candidate tests" → a stream's own new package is not "candidate code"
- `relay.py` **by basename** → the name resolved in four checkouts, and twice
  inside the correct one
- "isolated proof processes" → a scrubbed host process is isolated
- **"no new schema", said four times → overload an existing field instead**

**The fourth is the one to learn from: guidance repeated without its scope
becomes a constraint applied outside its domain.** Four repetitions made
"don't add" load-bearing while "message kinds" fell away, and a stream steered
toward reusing a field that four consumers interpret.

**The corrective is the same in every case: enumerate the permitted and
forbidden ACTS, and name OBJECTS by absolute path or full identity.**

## 3 — And a trust failure

Master accepted a stream's finding **because it was well-argued and came from a
stream that had earned trust**, called it bytes-verified, and relayed it to a
second stream. It was false. **Earned trust is exactly the condition under which
verification gets skipped**, which makes a careful stream's claims the ones most
worth checking, not least.

## 4 — Discipline ledger

- **The live readback settled a design question that argument could not.** Root's
  pane census showed `%0`'s `pane_pid` IS the provider while `%58`'s is a shell
  whose child is — so a resolver assuming either shape is wrong on a live seat
  today. **Two measurements ended a debate about a hypothetical.**
- **A pane address survives provider replacement.** That single sentence is why
  it cannot carry incarnation, and it is the kind of fact that reads as obvious
  after someone states it and was not stated for three rounds.
