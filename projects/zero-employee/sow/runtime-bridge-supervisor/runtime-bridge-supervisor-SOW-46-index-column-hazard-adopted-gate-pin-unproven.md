---
sow: runtime-bridge-supervisor
rev: at
n: 46
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 6926b1b6
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 45
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master (PID 93826): a new hazard paid live by another seat -- git diff --cached --name-only looks clean even when a co-actor's changes are already staged inside a path this stream legitimately owns and names explicitly, because name-only reports the PATH, not the INDEX CONTENT. git status --short's own FIRST column (the index) must be checked per-path before every git add; a mark there this stream did not put is a STOP, never a git checkout --. Also: the isolation stream's gate-repair pin is delivered at ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4, delivered to be proven not as proven, the hook has not executed; this package's standing remains CI-55's own package-level acceptance at 22b62bd, full Go gate still unreached."
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 8758fad6
last_head_work_repo: 22b62bd
open_questions:
  - id: q39-index-column-check-adopted-retroactive-audit-clean
    status: RESOLVED
    text: "Adopted going forward: git status --short -- <path> immediately before every git add <path>, reading the FIRST column specifically (the index against HEAD) as distinct from the second (worktree against index) -- name-only diff after staging reports WHICH PATHS are staged, never WHOSE CONTENT is in them, and cannot by itself detect a co-actor's already-staged edit inside a path this stream also owns. Retroactively reviewed this stream's own git status output at every commit this session (visible in this stream's own transcript, not re-run against a since-moved trunk): every internal/authorization/*.go file this stream staged showed a BLANK first column (worktree-only modification, e.g. ' M path') immediately before this stream's own git add, in every commit from work_repo de76a0e through 22b62bd. The one file that ever showed a non-blank first column on its own (src/zero_employee/relay.py, 'M ' -- already staged by another actor) was correctly identified and excluded from every commit by explicit pathspec, never added, never committed. No retroactive incident found. The stop-and-recover procedure (park as a patch via git diff, restore the INDEX blob rather than HEAD via git cat-file/git checkout-index against the staged blob specifically, verify the restore source equals the index blob by digest before overwriting, never git checkout -- on a path with foreign staged content) is adopted as standing procedure, not yet exercised because the FIRST-column check has not yet found a live case in this stream's own work."
  - id: q34-authentication-overclaim-audited-and-removed
    status: RESOLVED
    text: "Unchanged."
  - id: q33-production-issuer-for-operator-device-event-undecided
    status: OPEN
    text: "Unchanged. Ruled; sequencing is Master's."
  - id: q37-expected-record-id-collapse-deferred
    status: RESOLVED
    text: "Unchanged from SOW-44 -- not actionable, deferred pending a genuine forcing function."
  - id: q38-ci57-go-gate-unreached-resume-pointer-corrected
    status: RESOLVED
    text: "Unchanged from SOW-45, sharpened: the isolation stream's own gate-repair pin (ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4) now exists but is EXPLICITLY delivered to be proven, not as proven -- the hook has not executed against it. This package's standing is still exactly CI-55's package-level acceptance at 22b62bd; the full Go gate has still not reached this code under any pin, old or new."
ledger:
  - claim: index-column-hazard-adopted-no-retroactive-incident
    state: FINDING
    commit: "none -- a procedural adoption and a retroactive self-audit, not a code landing"
    check: "none -- the audit is a manual review of this stream's own git status output already printed earlier in this session's own transcript at each commit point, re-read here rather than re-run (the trunk has moved past every historical state since, so re-running git status against it now would not reproduce the moment being audited). Each authorization package commit's pre-add status line is cited above by its leading-column value."
  - claim: gate-repair-pin-delivered-unproven-recorded
    state: FINDING
    commit: "none -- a pin delivered by another stream, not this stream's own landing"
    check: "none -- Master's own citation (ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4, delivered to be proven not as proven, hook not yet executed) is the record. This package's own standing is unchanged from SOW-45: CI-55 package-level acceptance at 22b62bd, full Go gate unreached."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# runtime-bridge-supervisor SOW-46 — index-column hazard adopted; gate pin delivered unproven

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 46`, supersedes `n: 45`.
No `.go` file touched this rev. Adopts a new commit-safety procedure fleet-wide-learned
from another seat's live incident, audits this stream's own history against it, and
records the isolation stream's gate-repair pin as delivered but not yet proven.

## 1 — The hazard, understood precisely

`git diff --cached --name-only` reports which **paths** are staged. It does not, and
cannot, report **whose content** is staged inside a path this stream also legitimately
edited and named explicitly in its own `git add`. If a co-actor's edit was already staged
in a file before this stream ran `git add <path>` on that same file, the co-actor's content
rides along, invisibly, under this stream's own subsequent `git commit -- <path>` and its
own message -- because the pathspec correctly matches, the name-only diff correctly shows
the path, and neither check inspects whose bytes are actually in the index.

**The corrected procedure, adopted now:** `git status --short -- <path>` immediately before
every `git add <path>`, reading the **first column** specifically -- that column is the
index against `HEAD`; the second is the worktree against the index. A non-blank first
column on a path this stream has not yet staged this session is a **STOP**: someone else
put something there. **Never `git checkout -- <path>` in that case** (it would destroy
their staged work, and the seat guard correctly refuses it anyway). The recovery this
stream will use if it ever finds this: park its own uncommitted diff as a patch
(`git diff > /tmp/parked.patch`), restore the **index blob**, not `HEAD` (`git
cat-file`/`git checkout-index` against the specific staged blob a co-actor put there,
never a blind `git reset`/`git checkout` that could instead restore `HEAD`'s older
content and destroy the co-actor's newer staged edit just as surely as deleting it
outright), **verify the restored bytes equal the index blob by digest before overwriting
anything**, then re-apply the parked patch on top and re-stage only this stream's own hunks.

## 2 — Retroactive audit of this stream's own history: no incident found

Reviewed this session's own `git status --short` output, printed in full before every
`git add` this stream ran against `internal/authorization/*.go`, from the package's first
commit (`de76a0e`) through the most recent (`22b62bd`). In every case, this stream's own
target files showed a **blank first column** (e.g. `` M internal/authorization/controller.go``
-- worktree-modified only, nothing staged by anyone else) immediately before this stream's
own `git add`. The one file that consistently showed a **non-blank** first column on its
own (`src/zero_employee/relay.py`, `M ` -- already staged by a different actor, a known
hazard named separately and earlier this session) was correctly identified by that exact
signal and excluded from every commit via explicit pathspec -- never added, never
committed under this stream's message. **No retroactive incident found.** The recovery
procedure in section 1 is adopted as standing practice; it has not yet been exercised
because the check it depends on has not yet found a live case in this stream's own work.

## 3 — Gate-repair pin: delivered, not proven

The isolation stream's own gate-repair pin now exists at
`ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4` -- **delivered to be proven, not as proven**;
the hook has not executed against it. This package's own standing is unchanged from
`SOW-45`: **CI-55's package-level acceptance at `22b62bd`, and nothing more.** The full Go
gate has still not reached this code under either the old frozen head or this new pin.

## 4 — Resume pointer

Hold. No source change this rev. `q33`/`q34`/`q37` unchanged from `SOW-44`/`45`. The next
fact this stream should read forward is the hook's own execution against
`ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4` reaching `internal/authorization`, not the pin's
mere existence. No push attempted, per RULING-007 -- commit locally, Master publishes.
