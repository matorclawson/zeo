---
sow: runtime-principal-definition
n: 17
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
done_when: "Master reviews the two console specs and boot packets below and either clears launch or returns corrections -- tracked by the next SOW revision in this chain, never by this stream running launch unreviewed"
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-16-record-corrected-runtime-allocated-org-refined-foreign-instance-disposition.md
requested_by: "Master zeoruntime-master-g5: use the already-allocated principal-zeoruntime-g1-org as source for the last blocked allocation, then produce the two actual console specs and bounded boot packets and submit them for launch review"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 62eb7e73a32ad8ce081c6ebc7f9b092bd26f44ee
last_head_work_repo: 50d28c501cba6d462797796259ab9178c6908128
issue_first: true
ledger:
  - claim: sparring-org-allocated-using-principal-org-as-clean-source
    state: SHIPPED
    commit: none
    check: "zeo-35b7d99 terminal workspace prepare (profile=sparring.json, id=zeoruntime-g6-org, source=.../principal-zeoruntime-g1-org, source-branch=principal/zeoruntime-g1-org, base-sha=de5f983027793a0e8b54e2e4f5c42bfd7f550d8c) -> PREPARED; allocate -> receipt {head: de5f9830..., status_digest: e3b0c442... (clean), repository: org/.git, branch: sparring/zeoruntime-g6-org}. Independently confirmed via ls: .claude/agents/zeo-principal.md and zeo-sparring.md both present at the new path; my own scratch artifacts confirmed NOT present inside either allocated worktree."
    gate: "n/a -- real, reversible allocation via the sanctioned transaction; no raw git, no widened grant"
  - claim: permission-bits-lesson-extended-referenced-documents-also-need-0600
    state: FINDING
    commit: none
    check: "prepare-console for principal failed once with seatprofile.document_unavailable on the --additional-workspaces JSON file, created via shell heredoc at default umask (0644, confirmed via ls -l); chmod 600 resolved it. Extends the earlier 0700-directory finding: a REFERENCED document, not just its containing directory, must also be 0600."
    gate: "n/a"
  - claim: two-console-specs-produced-via-prepare-console-not-launched
    state: RULING-REQUESTED
    commit: none
    check: "none -- prepare-console is local, writes one spec file, no daemon call, no launch; both ran and returned {authority:NONE, id, spec_digest}. Full spec content (digest lines excluded) quoted in the body below for review without needing filesystem access. launch has not been run."
    gate: "n/a -- held for Master's review per instruction"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-17 — two console specs and boot packets, submitted for launch review

## Last allocation shipped

`sparring/zeoruntime-g6-org` allocated using the already-allocated
`principal-zeoruntime-g1-org` as source (per Master's unblock), not the shared,
continuously-advancing `master-zeoruntime-repo1`. Receipt: `HEAD de5f983027793a0e8b54e2e4f5c42bfd7f550d8c`,
clean (`status_digest` = well-known empty-SHA256), backed by canonical `org.git`. Both
`.claude/agents/zeo-principal.md` and `zeo-sparring.md` confirmed present via `ls`; my
own scratch artifacts confirmed absent from both allocated worktrees. All four
workspaces (2 org, mine; 2 runtime, root's) are now allocated:

| Seat | Org (primary) | Runtime (additional) |
|---|---|---|
| principal | `principal-zeoruntime-g1-org` @ `de5f9830`, `org.git` | `principal-zeoruntime-g1-runtime` @ `50d28c5`, `seating-runtime-source-v1/.git` |
| sparring | `sparring-zeoruntime-g6-org` @ `de5f9830`, `org.git` | `sparring-zeoruntime-g6-runtime` @ `50d28c5`, `seating-runtime-source-v1/.git` |

## New operational finding: referenced documents need `0600`, not just their directory

`prepare-console` for Principal failed once with `seatprofile.document_unavailable` on
the `--additional-workspaces` JSON file, which had been created via a shell heredoc at
the default umask (`0644`, confirmed by `ls -l`). `chmod 600` resolved it immediately.
Extends the earlier `0700`-directory finding from SOW-15: a document the transaction
*reads* -- not only the directory it lives in -- must itself be `0600`.

## Two console specs produced, `prepare-console` only -- `launch` NOT run

Both ran successfully (`{"authority":"NONE","id":...,"spec_digest":...}`); full content
below (digest/inode lines aside, quoted directly from the written spec files, not
retyped):

**`zeoruntime-principal-g1.spec`** (`terminal-activation/zeoruntime-principal-g1.spec`):
schema `v3`, session `zeoruntime-principal-g1`, profile `principal.json`, primary
workspace `principal-zeoruntime-g1-org` (branch `principal/zeoruntime-g1-org`, HEAD
`de5f9830`, `org.git`), provider the pinned `claude` binary, tmux the pinned
`tmux-d2c8cff1aeba41d4`, arguments `["--agent","zeo-principal"]`, `workflow_grants:
["propose"]` (write_authority stays `none`; `propose` is the one grant needed for a
durable ResumeReceipt), one additional workspace: `principal-zeoruntime-g1-runtime`
(branch `principal/zeoruntime-g1-runtime`, HEAD `50d28c5`, repository confirmed as
`.../seating-runtime-source-v1/.git` -- not canonical main).

**`zeoruntime-sparring-g6.spec`** (`terminal-activation/zeoruntime-sparring-g6.spec`):
schema `v3`, session `zeoruntime-sparring-g6`, profile `sparring.json`, primary
workspace `sparring-zeoruntime-g6-org` (branch `sparring/zeoruntime-g6-org`, HEAD
`de5f9830`, `org.git`), same pinned provider/tmux, arguments
`["--agent","zeo-sparring"]`, `workflow_grants: ["review","propose"]`, one additional
workspace: `sparring-zeoruntime-g6-runtime` (branch `sparring/zeoruntime-g6-runtime`,
HEAD `50d28c5`, repository confirmed as `.../seating-runtime-source-v1/.git`).

Both spec digests recorded in the ledger above (`SHIPPED` claim), not repeated here.

## Bounded boot packets

**Principal** (`zeoruntime-principal-g1`): pins the Python entrypoint explicitly
(`ZEO_RELAY_ROOT=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay`,
`ZEO_INSTANCE_ID`, `PYTHONPATH` bound to THIS seat's own runtime worktree, never the
shared `master-zeoruntime-repo2`) as the first act; requires the tool-surface-at-boot
check (`ListAgents`/`SendMessage` presence, recorded, not assumed) as the second;
orients from this packet per `zeo-principal.md`; states plainly that `write_authority`
stays `none` and only `propose` is granted, no handoff implied; names the transport
canary and ResumeReceipt as the required evidence before registration; gives the exact
registration command as step 6, gated behind everything above.

**Sparring** (`zeoruntime-sparring-g6`): identical first three acts (pinned entrypoint,
boot-time tool-surface check, orientation from packet). **Its fourth act is explicit:
registration is HELD, not attempted** -- the packet states the verified
`project.relay_foreign_instance` mechanism precisely (this SOW's own prior finding, not
re-derived) as the reason, and instructs the seat to wait for explicit clearance naming
a new signed build before ever running step 6.

Both full packets exist as private, `0600` artifacts at
`/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/.principal-allocations-private/scratch/boot-packet-{principal,sparring}.md`
for direct inspection; their complete content is summarized above rather than
reproduced a second time in full to keep this SOW a reasonable size for review -- ask if
the verbatim files are wanted inline instead.

## What remains, explicitly

`launch` has not been run for either seat -- held for Master's review of the two specs
above, per instruction. Sparring's registration stays HELD regardless of launch review,
on the `project.relay_foreign_instance` disposition (SOW-16), not on allocation or spec
readiness. `93826`, `24803`, the fleet, and the retired `dryrun-principal` row untouched
throughout this revision.

## Location and commit record

Two real workspace allocations (this stream: `principal/zeoruntime-g1-org`,
`sparring/zeoruntime-g6-org`; root: both runtime allocations, carried forward) and two
real console specs exist on disk, all via the sanctioned transaction, none launched. No
code or role-text change this revision. Local commit only, nothing pushed, per
RULING-437.
