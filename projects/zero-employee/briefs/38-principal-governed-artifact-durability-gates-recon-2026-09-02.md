---
genre: principal-disposition
project: zero-employee
scope: "org:governed-artifact-durability; runtime:artifact-publication"
created: 2026-09-02
updated: 2026-09-02
status: SPARRING_REVIEW_REQUESTED
authority: "Operator directive 2026-09-02 to ground the recurring local-only document failure and propose hard gates; this brief grants no implementation lease."
org_ground: a2731d63daf2610a039a79e77ca9bda8783c8218
runtime_ground: ec60ae0250f1253d69e17356f669ee90081ea74c
installed_zeo: 0.12.0
amends: projects/zero-employee/briefs/36-principal-corpus-artifact-durability-rule-2026-09-02.md
external_ground:
  codex_hooks: "https://developers.openai.com/codex/hooks/ (read 2026-09-02)"
---

# Principal recon — governed artifacts must cross a mechanical publication boundary

## Outcome

The rule already exists and the mechanism does not. Brief 36 correctly forbids temporary
paths as deliverables and distinguishes `REMOTE_PRESERVED`, `TARGET_INTEGRATED`, and
`FLEET_VISIBLE`. The fleet nevertheless produced the same defect after that rule landed:
a Principal called two files durable, cited a local commit, and sent work onward while the
commit existed on no trusted remote ref and no pull request.

The remedy is not another reminder in every role. ZEO needs one governed-artifact policy and
one deterministic publication boundary used by every role and runtime:

1. enumerate the actor's governed artifacts before checking any of them;
2. classify each exact path and content digest through local, remote, target, and fleet-visible
   states;
3. refuse a turn from ending while an actor-owned governed artifact is untracked, uncommitted,
   or committed only on that machine;
4. publish through a narrow, idempotent ZEO effect that can preserve an actor's own corpus
   artifacts without granting the actor general Git integration authority;
5. sweep every registered worktree externally so a crash, disabled hook, or dead session does
   not hide stranded state;
6. broaden Git and CI gates from only `sow/` and `ruling/` to the complete governed-artifact
   class; and
7. refuse the words `durable`, `filed`, `delivered`, or `hard bytes` when the evidence proves a
   weaker delivery condition.

The key limitation is explicit: a remote server cannot detect bytes it never received. A CI
workflow alone cannot close this defect. Prevention requires a local session-lifecycle gate;
recovery requires an external supervisor; remote CI validates only the set that crossed the
remote boundary.

## 1. Trigger reproduced from hard bytes

### 1.1 The reported state

Issue #190 comment `5512035664`, created at `2026-09-02T15:28:50Z`, says:

> TASTE-0 is now a durable, verbatim, ungraded Operator record.

It binds that claim to org commit
`81cadedfc386ec214868f706de6e1688ea896779` and names two canonical-looking paths:

- `projects/zero-employee/briefs/ZEO-APP-TASTE-0-OPERATOR-RECORD-2026-09-02.md`
- `projects/zero-employee/sow/zeo-app-experience-frontier/zeo-app-experience-frontier-SOW-03-taste-zero-disposition.md`

The message's own digests reproduce from the local worktree:

```text
361919b2a7bfab7155ae5c74b1422b999cdb9e5606e33e165842cf74f3a4d897  ZEO-APP-TASTE-0-OPERATOR-RECORD-2026-09-02.md
bc3282a15c3fdda6b5a567a7ca3121e41f1be123f84839de8611acf7174e7141  zeo-app-experience-frontier-SOW-03-taste-zero-disposition.md
```

The content exists. The delivery claim does not.

### 1.2 The actual state

The registered worktree is
`/private/tmp/org-zap1-zeo-app-playtest-recon`, branch
`principal/zap1/zeo-app-playtest-recon-20260902`, at the exact local head above. A trusted
remote read returned no ref for that branch. After `git fetch --prune origin`, no remote ref
contained the commit. A GitHub query for every PR state with that exact head branch returned
an empty set.

Therefore both files are:

```text
LOCAL_COMMITTED
remote_reachability: absent
REMOTE_PRESERVED: false
TARGET_INTEGRATED: false
FLEET_VISIBLE: false
```

The issue comment is durable as a message. It is not a byte-preserving substitute for either
file: it carries only a summary and digests, not the full governed artifacts. A digest proves
identity when bytes are available; it cannot reconstruct missing bytes.

### 1.3 This is not one actor's lapse

The same recon found three more live shapes:

- Principal zep4's message-gateway brief is cleanly committed at
  `2cc832e640141ec5df2aad02bfddc6c590b65500` in a registered non-temporary worktree, but its
  branch has no trusted remote ref and no PR. The path being outside `/tmp` changes nothing.
- The shared org checkout contains two untracked zeo-app visual-experience briefs. Their
  digests are `7a2adaaf976cd00da1260d556a8a88a05c8b0394f0820ce37a83c7638c6caf26` and
  `122b0ea80d857a77532bcbb97e3662553f0c7cb34ff12e9b5336adc9aa9dd3aa`.
- An all-worktree status census also found a staged sovereign-agent Principal handover and an
  untracked zeocore Principal briefing in other registered worktrees. They are foreign actor
  state: this seat did not edit, adopt, delete, or publish them.

The recurring signature spans untracked files, staged files, clean local commits, temporary
worktrees, and ordinary worktrees. Path naming and author care do not decide durability.

## 2. What doctrine already gets right

### 2.1 Correct homes already exist

`roles/SEAT-DOCUMENT-HOMES.md` states the correct repository boundary:

> work repos hold work; the org corpus holds governance. If a seat authored it as a seat, it
> lives here.

It assigns Principal briefs to `projects/<project>/briefs/`, Steward documents to
`projects/<project>/strategy/`, and preserves the existing `ruling/`, `sow/`, `design/`, and
`handover/` homes. The defect is not uncertainty about the destination.

### 2.2 The delivery vocabulary is already ruled

Brief 36 correctly separates:

- `REMOTE_PRESERVED`: the exact commit is reachable from a trusted remote ref;
- `TARGET_INTEGRATED`: the artifact bytes are present on the governed target;
- `FLEET_VISIBLE`: canonical readers can discover the integrated bytes.

RULING-391 adds the necessary measurement constraint: remote reachability is orthogonal to
lifecycle, is established only through a pruned or `ls-remote`-backed trusted-remote read, and
fails closed. A stale tracking ref and ahead/behind counts are not proof.

The Sparring findings add two constraints that this packet adopts:

- enumerate the artifacts before verification, because a perfect check on one remembered
  artifact says nothing about the omitted artifact; and
- compare content identity, not path presence or commit counts.

### 2.3 The roles already say records must survive

The Principal boot says decisions exist only when durable. The Master boot requires a fleet
durability audit at session close. The Sparring boot says `FILE IT, DO NOT SAY IT`. The stream
boot requires its own SOW to be committed and pushed at every committed pause.

Those statements establish intent. None currently gives all four seats the same closed
artifact set, state classifier, refusal command, or completion receipt.

## 3. The present mechanisms and their exact blind spots

### 3.1 `zeo hooks stop` is advisory, narrow, current-worktree-only, and fail-open

At runtime head `ec60ae0250f1253d69e17356f669ee90081ea74c`, `run_stop` describes itself as a
“Fail-open Stop hook: session cost + uncommitted SOW/ruling advisory.” It runs `git status
--short` only in the discovered current corpus, filters only SOW/ruling-shaped paths, prints a
warning, and always returns 0.

It does not classify briefs, strategy, design, handover, role, authoring, or doctrine files.
It does not inspect another registered worktree. It does not compare HEAD to trusted remote
refs. It cannot stop a session.

### 3.2 Pre-commit validates only remembered staged classes

`run_pre_commit` obtains the staged file list, lints staged messages, then narrows the set with
`_staged_sow_ruling_files`. If that narrowed list is empty, it returns 0. The tracked
`tools/hooks/pre-commit` is only a thin launcher for this function.

An A/A probe against installed `zeo 0.12.0` created one disposable, frontmatter-bearing file
under `projects/zero-employee/briefs/` and exercised the real commands:

```text
state                                  zeo hooks stop   zeo hooks pre-commit
untracked Principal brief              exit 0           exit 0
staged Principal brief                 n/a              exit 0
```

The probe file was then unstaged and removed. The worktree returned clean. This is behavioral
proof that the current gate accepts the trigger class, not an inference from source alone.

### 3.3 Pre-push and CI repeat the same partial enumeration

`.githooks/pre-push`, `.github/workflows/zeo.yml`, and
`.github/workflows/zeo-sow-ruling-gate.yml` select changed Markdown only when its path matches
`sow/` or `ruling/`. A Principal brief therefore produces the explicit green path “no changed
sow/ or ruling/ files to validate.” The hook also documents `--no-verify` as a deliberate
bypass.

CI can validate an artifact that reached a PR. It has no observation of an untracked file or
a commit that never reached a remote. Enlarging the CI path regex is necessary but cannot
solve the trigger incident by itself.

### 3.4 Runtime-specific instructions drift

Claude and Codex agent definitions repeat different subsets of the durability rule. The Codex
stream definition says to commit its SOW before stopping but omits the push required by the
canonical stream boot. The Codex Sparring definition still recommends
`git branch -r --contains` without the prune/`ls-remote` condition RULING-391 requires.

This is evidence against copying another paragraph into every prompt. A single executable
policy must generate or validate the role-specific instruction surface.

### 3.5 Codex can enforce a Stop decision, but ZEO does not wire it

The official Codex hooks contract, read on 2026-09-02, includes `Stop` and `SessionEnd` events.
A `Stop` command hook can return `decision: "block"` with a reason; Codex then continues the
agent through a new continuation prompt. Project hooks may live in `.codex/hooks.json`, but
non-managed hooks require explicit trust and changed hook bytes require re-review.

This org has `.codex/config.toml` but no `.codex/hooks.json`. It has a Claude-oriented
`tools/hooks/cc-stop.sh`, but the checked-in `.claude/settings.json` has no hook wiring. The
existing stub is therefore not evidence that either active runtime executes the stop check.

The Codex capability means one cross-runtime completion barrier is feasible. Hook trust and
process death mean it still cannot be the only layer.

## 4. Decision proposed for Sparring review

### D1 — one closed governed-artifact policy

Create one versioned policy consumed by the CLI, hooks, CI, roles, and agent definitions. It
defines, at minimum:

```yaml
schema: zeo.governed-artifact-policy/v1
repositories:
  org:
    target_ref: refs/heads/main
    homes:
      - projects/*/briefs/**/*.md
      - projects/*/strategy/**/*.md
      - projects/*/ruling/**/*.md
      - projects/*/sow/**/*.md
      - projects/*/design/**/*.md
      - projects/*/handover/**/*.md
      - ruling/**/*.md
      - roles/**/*.md
      - authoring/**/*.md
      - claude-md/**/*.md
```

The implementation must ground the final set against every existing governance genre and
fixed-name exception; the illustrative paths above are not authority to omit `intake/`,
`learnings/`, or another real genre. Unknown governance-shaped paths fail as `UNCLASSIFIED`,
not silently as ordinary documentation.

Each class declares owner seat, required linter, append-only or fixed-name behavior, governed
target, and whether fleet visibility is required before completion. Path policy has one owner;
downstream surfaces consume it rather than maintain regex copies.

### D2 — one content-addressed artifact declaration

Before an actor reports or publishes, ZEO produces an `ArtifactDeclaration` from observation,
not free-form memory:

```yaml
schema: zeo.artifact-declaration/v1
actor_instance_id: instance_<uuid>
repository_id: repo_<uuid>
worktree_id: worktree_<uuid>
branch_ref: refs/heads/principal/zap1/...
target_ref: refs/heads/main
artifacts:
  - path: projects/zero-employee/briefs/example.md
    sha256: <64 hex>
    class: principal_brief
    state: LOCAL_UNTRACKED
observed_at: <server or supervisor time>
```

The set is enumerated first from Git status, the actor/session mutation journal, and the diff
from the session base. Checks operate on that closed set. A declaration written after checks
cannot retroactively prove that an omitted artifact was checked.

The declaration is a receipt input, not a second corpus and not authority. No file contents,
credentials, `.env` paths, or unrelated worktree changes enter it.

### D3 — deterministic states, never the word “durable” alone

Every declared artifact receives these independent facts:

```text
working_tree: UNTRACKED | UNSTAGED | STAGED | CLEAN
local_commit: absent | <sha> | unknown
remote_reachability: absent | present | unknown
target_identity: absent | exact | divergent | unknown
fleet_visibility: absent | present | unknown
```

Human labels may derive as:

- `LOCAL_ONLY`: any local working state or a commit with remote reachability absent;
- `REMOTE_PRESERVED`: exact commit and digest reachable on a trusted live remote ref;
- `TARGET_INTEGRATED`: exact path and digest present on the target ref;
- `FLEET_VISIBLE`: target-integrated and discoverable through the canonical reader.

`unknown` always refuses a stronger claim. Squash or rebase integration may establish target
identity through canonical path plus byte digest even when commit ancestry is absent; it must
report that separately from ancestry.

### D4 — `zeo artifact status` is the shared read side

Build a read-only command that accepts a path, declaration, commit, or current actor scope and
emits the machine-readable facts above. Its trusted-remote read follows RULING-391: fetch-prune
or `ls-remote`, explicit configured remote, no ambient repository inference.

Two modes remain distinct:

- `--current-actor` may block that actor's completion;
- `--all-worktrees` reports every registered worktree for recovery and never mutates, adopts,
  deletes, or publishes another actor's bytes.

The all-worktree command enumerates worktrees with `git worktree list --porcelain`, uses Git's
common-directory identity rather than pathname convention, and records inaccessible or broken
worktrees as `unknown`. It must not scan the whole host or pretend arbitrary scratch files can
be found.

### D5 — `zeo artifact publish` is a narrow effect, not Git authority

The shortest safe author path is one idempotent command that:

1. derives and displays the closed actor-owned artifact set;
2. validates canonical homes, frontmatter, genre linter, append-only rules, and secret
   exclusions;
3. stages only explicit declared paths;
4. commits only those paths with exact actor/session trailers;
5. pushes only the current non-target session branch to its configured trusted remote;
6. verifies the live remote ref and every declared content digest after push;
7. creates or updates the one session integration request; and
8. emits a `PublicationReceipt` recording the strongest proved condition.

It never pushes `main`, merges, force-pushes, rewrites, deletes a branch, or sweeps in foreign
changes. A crash after commit and before push resumes at `LOCAL_COMMITTED`; a crash after push
and before PR resumes at `REMOTE_PRESERVED`. Re-running does not create duplicate commits or
PRs.

This resolves an existing authority collision. `BOOT-PRINCIPAL` currently forbids Principal
pushes while brief 36 tells every author to push the exact commit. The durable design does not
grant Principal a general `git push` tool. Principal authorizes publication of its own declared
governance artifacts; a deterministic ZEO capability performs only the fenced effect. Master
continues to own integration, and protected-branch review remains unchanged.

Until that effect exists, an explicit Operator authorization may permit the transitional
session-branch publication act. It does not generalize into standing Principal integration
authority.

### D6 — the turn cannot end with actor-owned stranded governance

Wire the same completion evaluator into both supported runtimes:

- Claude Code `Stop`;
- Codex `Stop` through `.codex/hooks.json` or a managed hook source.

When the current actor owns a governed artifact below `REMOTE_PRESERVED`, the hook returns the
runtime's blocking/continuation response and includes the exact paths and observed states. It
does not merely warn. It also checks the latest assistant response: `/tmp` or `/private/tmp`
may appear as a diagnostic worktree, but a `Hard bytes`, `filed`, `durable`, `delivered`, or
completion claim must name repo-relative paths and the matching proved state.

The stop check must use the runtime payload's “already continued” flag to avoid an infinite
loop. If the second pass cannot publish because of authentication, remote outage, ownership,
or a held integration decision, it files or surfaces `BLOCKED` with the exact state; it does
not relabel the bytes durable.

Project hooks that require one-time user trust are not autonomous fleet enforcement. The
production deployment must either install managed hooks through the approved host policy or
make `zeo seat start` verify the exact trusted hook digest before admitting a seat.

### D7 — an external sweep catches sessions that never reach Stop

The standing supervisor runs `zeo artifact status --all-worktrees` on a bounded cadence and
after seat unresponsiveness, process exit, and worktree-retirement requests. It reports:

- governed untracked or modified paths;
- local commits absent from trusted live refs;
- remote-preserved artifacts awaiting target integration; and
- target paths whose bytes diverge from the declared digest.

It creates an incident or recovery task bound to the owning actor/lease when known. Silence
does not transfer ownership. The sweep never auto-pushes foreign bytes and never deletes a
worktree carrying unpreserved content.

This belongs in the existing watchdog/Coordination Controller dependency map, not as a rival
daemon. Lifecycle supervision owns the schedule; artifact status owns the classification.

### D8 — Git and CI validate what crossed their boundary

Expand pre-commit, pre-push, and CI to consume the governed-artifact policy rather than their
current SOW/ruling regexes:

- pre-commit validates every staged governed artifact and rejects a governed file outside its
  canonical home;
- pre-push validates the complete branch delta, append-only rules, and a declaration-to-diff
  set equality;
- PR CI repeats policy and declaration-to-diff checks from clean checkout;
- post-merge certification verifies exact target path plus digest and publishes
  `TARGET_INTEGRATED`/`FLEET_VISIBLE` receipts.

These are server-verifiable integrity gates. They do not claim to detect local-only bytes.
`--no-verify` may bypass a local Git hook, but it cannot mint the completion receipt required
by the Stop gate or pass the server-side declaration check.

### D9 — roles and skills point to the mechanism, not duplicated prose

Add one short `GOVERNED ARTIFACT FINALIZATION` section to Principal, Steward, Master,
Sparring, and stream boots and both Claude/Codex agent surfaces:

```text
Before reporting or stopping, run the governed-artifact finalizer. A temporary path is a
working location, never a deliverable. Report the exact state returned by ZEO. Reading another
actor's worktree grants no authority to publish or remove it.
```

The section points to the single policy and command. Role-specific text states only authority:
what that seat may author, whether it may request publication, and who integrates. Generated
conformance checks reject agent/role definitions that omit or contradict the canonical rule.

## 5. Required acceptance probes

The implementing packet is not accepted without a real temporary-remote mutation battery.
At minimum:

1. An untracked Principal brief makes both Claude and Codex Stop continue with the exact path.
2. The same staged brief remains blocked until it is committed and remotely preserved.
3. A clean local commit with no live trusted ref reports `LOCAL_ONLY`, including after stale
   remote-tracking refs are present.
4. Publishing that commit to the permitted session ref changes only remote reachability and
   reports `REMOTE_PRESERVED`, never target integration.
5. An open PR remains `INTEGRATION_PENDING`.
6. Target ancestry with divergent path bytes refuses exact integration.
7. Squash/rebase target content with the exact digest reports content integration separately
   from commit ancestry.
8. A post-merge exact path and digest becomes `TARGET_INTEGRATED`; the canonical reader must
   find it before `FLEET_VISIBLE` becomes true.
9. The all-worktree sweep detects the known shapes represented by local heads
   `81cadedfc386ec214868f706de6e1688ea896779` and
   `2cc832e640141ec5df2aad02bfddc6c590b65500` without mutating either.
10. A foreign actor's stranded artifact raises a finding but neither blocks an unrelated
    actor's commit nor becomes adopted by the scanner.
11. A Principal brief, strategy document, design, and handover each exercise the same gates as
    a SOW and ruling.
12. A governance-shaped document outside its canonical org home refuses publication.
13. A declaration omitting one changed governed path fails set equality.
14. A declaration naming an unchanged or nonexistent path fails set equality.
15. A `--no-verify` push cannot produce a valid publication-completion receipt.
16. A completion response citing only `/private/tmp/...` as hard bytes is continued with a
    corrective prompt.
17. A temporary worktree path plus repo-relative path, digest, remote ref, and honest
    `REMOTE_PRESERVED` label is accepted.
18. A fixed-name index update is allowed while deletion or in-place rewrite of an append-only
    artifact is refused.
19. A crash between commit and push is detected on the next external sweep.
20. A crash after push and before PR resumes idempotently without a duplicate commit or PR.
21. Remote inspection failure reports `unknown` and cannot satisfy preservation.
22. Secret and ignored-state fixtures prove contents are never logged or placed in a
    declaration.
23. A changed/untrusted project Stop hook is not counted as installed; managed or explicitly
    trusted exact-digest installation is required for seat admission.
24. The current green behavior is retained as an A/A fixture: installed `zeo 0.12.0` accepts a
    staged Principal brief, while the new gate rejects the equivalent unsafe completion.

## 6. Implementation sequence and ownership

This is a zero-employee runtime vertical, with org-corpus integration:

```text
AG0  Sparring reviews D1-D9, especially policy closure and Principal publication authority
AG1  policy manifest + read-only artifact status + A/A fixtures
AG2  runtime-neutral PublicationReceipt and idempotent artifact publish effect
AG3  pre-commit/pre-push/PR/post-merge consumers of the same policy
AG4  Claude Stop + Codex Stop adapters and seat-admission hook verification
AG5  existing watchdog/Coordination Controller consumes all-worktree status
AG6  role, skill, agent-definition resync and conformance gate
AG7  dogfood against the live stranded cases; then separately reconcile their owners
```

Master (zero-employee) owns packetization and implementation after Principal release.
Sparring (zero-employee) owns exact-head adversarial review. This brief authorizes neither.
Paths overlap runtime gateway, hooks, role surfaces, and current coordination/watchdog work;
Master must place them on the consolidated dependency map and issue path leases before AG1.

No implementing stream may “clean up” the live examples as part of the test. Their owning
seats must publish, supersede, or abandon them through an explicit disposition. Detection is
not authority.

## 7. What changes immediately, before implementation

Until AG1-AG7 land:

- no seat reports a governed file as durable from a local commit;
- every report names repo-relative path, exact commit, trusted remote ref or absence, PR state,
  and strongest proved delivery condition;
- `/tmp` and `/private/tmp` are described only as disposable worktree locations;
- every seat runs a manual current-worktree status plus trusted-remote check before a final
  response; and
- Master/Sparring treat a local-only artifact claim as a delivery finding even when the issue
  envelope itself is canonical.

This is an interim discipline, not acceptance of a prose-only fix. AG6 retires duplicated
manual wording only after the same mechanism is proven on both runtimes and under the external
crash sweep.

## 8. Review request

Sparring is asked to falsify:

1. whether the governed-artifact set can be closed without conscripting ordinary product docs;
2. whether a content digest plus target path is sufficient for squash/rebase integration;
3. whether the narrow publication effect preserves the Principal/Master authority boundary;
4. whether Stop continuation plus the external sweep covers every observable failure class;
5. whether actor ownership can be derived without trusting a free-form seat claim; and
6. whether AG1 collides with APP-V0, RIM0, gateway MG-A, or the consolidated coordination
   packet in a way the proposed sequence fails to state.

The standard is not “the warning appears.” The standard is that the unsafe completion cannot
produce a valid receipt, and that a crashed session's bytes become visible to recovery without
the Operator remembering which temporary directory held them.
