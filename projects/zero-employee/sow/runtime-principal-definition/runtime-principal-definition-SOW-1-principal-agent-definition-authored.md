---
sow: runtime-principal-definition
n: 1
schema_rev: 17
project: zero-employee
genre: sow
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 0
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5, operator request routed by Principal msg_bc96e9cb-de39-4719-b4d6-5358e664ca10 and msg_035f0887-8cf4-464b-8f75-b5f3668312be (corr_runtime-recovery-20260910); definition-and-preparation-only Principal seat, launch explicitly not authorized"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: d3ba9010621990d9a24dd5db65c6ea95286102c8
last_head_work_repo: d3ba9010621990d9a24dd5db65c6ea95286102c8
issue_first: true
ledger:
  - claim: zeo-principal-house-form-definition-authored
    state: SHIPPED
    commit: d3ba9010621990d9a24dd5db65c6ea95286102c8
    check: "grep -c '^---$' .claude/agents/zeo-principal.md → 2 (valid frontmatter fence); grep -n '^name: zeo-principal' .claude/agents/zeo-principal.md → hit; grep -n 'by itself seat a Principal or grant Principal authority' .claude/agents/zeo-principal.md → hit, line 37 (no-implicit-authority-transfer wording present; note the sentence wraps across lines 36-37, so the check greps the un-wrapped half, not the leading 'does not'); grep -c '^## RUN BYPASSED' .claude/agents/zeo-principal.md → 0 (rev-1 defect removed, confirmed absent post-correction); grep -n 'gh pr create\\|gh api' .claude/agents/zeo-principal.md → EMPTY (the two policy-denial examples Master flagged as bad illustrations are gone, only the git-push authorized-action example remains); grep -c '^disallowedTools: Agent$' .claude/agents/zeo-principal.md .claude/agents/zeo-sparring.md → 1 each (same house tools-scoping shape as the one existing seat that restricts tools)"
    gate: "none — definitional/documentation file, no code executes; structural and textual verification only, per this ledger's own check"
  - claim: runtime-support-gaps-enumerated-with-file-line-citations
    state: FINDING
    commit: d3ba9010621990d9a24dd5db65c6ea95286102c8
    check: "grep -n 'SeatKind = Literal' /Users/rodbot/code/zeroemployeeorg/zero-employee/src/zero_employee/schemas/relay.py → line 10, value is [\"master\", \"sparring\", \"stream\"], no \"principal\"; grep -n 'unknown seat type' /Users/rodbot/code/zeroemployeeorg/zero-employee/src/zero_employee/relay.py → line 48, normalize_seat_type's reject path, called from both register() (line 189) and resolve() (line 272); grep -n 'canonicalSeats' /Users/rodbot/code/zeroemployeeorg/zero-employee/internal/organization/organization.go → line 23 includes \"principal\" — GAP 2, corrected mid-session per Master's read (the native runtime is operative now; the unverified part is Principal provisioning/discovery through it specifically, not whether the runtime runs at all — see body §2 point 5 and §3)"
    gate: "none — recon finding, not a code change; each citation is independently re-greppable at the paths and lines given; the pane-count/accepted-build detail Master supplied could not be independently re-verified by this stream (git refused against the zero-employee worktree, see body §3) and is recorded as Master's authority, not this stream's own measurement"
  - claim: principal-seating-note-authored
    state: SHIPPED
    commit: d3ba9010621990d9a24dd5db65c6ea95286102c8
    check: "grep -n 'does not authorize a seating' roles/PRINCIPAL-CLAUDE-CODE-DEFINITION-SEATING-NOTE-2026-09-10-Rev2.md → hit; grep -c '^## [0-9] — ' roles/PRINCIPAL-CLAUDE-CODE-DEFINITION-SEATING-NOTE-2026-09-10-Rev2.md → 6 (all six numbered sections present); grep -n 'SUPERSEDED-BY' roles/PRINCIPAL-CLAUDE-CODE-DEFINITION-SEATING-NOTE-2026-09-10.md → hit (original left as a forward-pointing stub, not deleted, not silently rewritten); diff <(grep -oE 'PRINCIPAL-SEAT-(MEMORY|HANDOVER)' roles/BOOT-PRINCIPAL.md | sort -u) <(grep -oE 'PRINCIPAL-SEAT-(MEMORY|HANDOVER)' roles/PRINCIPAL-CLAUDE-CODE-DEFINITION-SEATING-NOTE-2026-09-10-Rev2.md | sort -u) → Rev2 names BOTH families where BOOT-PRINCIPAL.md names only one (GAP 4's own evidence)"
    gate: "none — documentation file; check asserts content structure and the specific GAP-4 discrepancy, not mere file existence"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

# runtime-principal-definition SOW-1 — the Principal seat, defined and prepared, not launched

## 0 — Stream identity handshake

**Stream:** `runtime-principal-definition` · **SOW:** this file, rev 1 (chain
genesis — `sow-lint --locate runtime-principal-definition` found no existing
chain dir before this filing) · **DoD:** `.claude/agents/zeo-principal.md`
exists, matches the house form of the five files already in `.claude/agents/`,
carries no wording that implies loading it confers Principal authority, and
this stream's runtime-support findings are recorded separately from the
definition itself, not smuggled into it as though already solved.

## 1 — Boot, location, and what I found already in flight

Boot Block 1 confirmed this worktree (`master-zeoruntime-repo1`) is a real git
worktree of `rodriveracom/org-zeroemployeeorg` (its `.git` file points at
`/Users/rodbot/code/zeroemployeeorg/org/.git/worktrees/master-zeoruntime-repo1`),
branch `master/zeoruntime-repo1`, clean except one unrelated untracked file
from a peer stream (`runtime-master-delivery`, not touched). `sow-lint
--inbox runtime-principal-definition` returned zero open questions and zero
answered-by-ruling rows (expected — the stream did not exist before this
session) and a long roster of fleet-wide `binds:` rulings that predate this
stream and were not individually re-litigated here; the handful directly
load-bearing for this scope are cited by number below and in the definition
file itself (RULING-292, RULING-371, RULING-361, RULING-431, RULING-435,
RULING-206).

`.claude/agents/` held exactly the five files named in the spawn brief
(`zeo-master.md`, `zeo-sparring.md`, `zeo-stream.md`,
`zeo-archaeology-master.md`, `zeo-fact-finder.md`); `zeo-principal.md` was
genuinely absent, confirmed by `ls` before writing anything (Master's own
BOOT-MASTER discipline: "ls the directory and read the output" before citing
a filename). `roles/BOOT-PRINCIPAL.md` (6,329 bytes — matches the spawn
brief's stated size exactly, byte-identical between this worktree and the
canonical `/Users/rodbot/code/zeroemployeeorg/org` checkout) and
`roles/PRINCIPAL-SEATING-KIT.md` (4,273 bytes) were both read to EOF before
drafting.

## 2 — What was authored, and a self-correction round before the first commit

**`.claude/agents/zeo-principal.md`** — frontmatter (`name`, `description`,
`model: opus`, `tools: Read, Grep, Glob, Bash, Write, Edit`,
`disallowedTools: Agent`) plus a prose body matching the shape of the other
five: an identity line, a FIRST ACT line, `@`-imports of the governing docs,
and role-specific doctrine bullets. Tool scoping mirrors `zeo-sparring.md`
rather than the unrestricted Master/Stream shape: Principal, like Sparring,
never executes, merges, pushes, or spawns work (`disallowedTools: Agent`
makes the last of those mechanical, not just prose).

**A first draft was reviewed by Master before anything was committed, and
rejected on four bounded points plus a fact correction — recorded here rather
than silently overwritten, per the append-don't-revert spirit even though
nothing had landed yet:**

1. It carried an inherited "RUN BYPASSED" permission-configuration section
   copied from the boot-doc house style. Wrong on principle (a role-authority
   document must not prescribe or appear to authorize a permission mode) and
   wrong on the facts (it claimed `bypassPermissions`; Master's own session
   was running in auto mode). **Removed entirely**, not edited down.
2. It framed the seat as permanently inert ("never invoke with the intent of
   acting as one"), over-correcting the no-implicit-authority-transfer
   requirement into a definition that could never do the job it exists for.
   **Corrected to inert-until-seated**: the binding acts with real authority
   once an explicit Operator-started handover and ResumeReceipt have actually
   happened; "currently Codex" is now stated as an observation about today's
   binding, not a rule confining a future one to that provider — session,
   provider identity, and authority are kept as three separate facts.
3. Its FIRST ACT told a binding to scan `projects/<project>/handover/` for
   whichever file sorts latest by filename date. **Replaced**: orientation
   comes from the packet actually handed to the binding — its manifest,
   cutoff receipt, and any successor pointer it names — never from a
   directory scan, because a filename date proves neither authority nor
   project/chain membership.
4. Its refusal guidance said a denied action should be answered by "a
   differently-shaped invocation of the same command that reaches the same
   fact" — which reads as license to route around a real denial precisely
   because it does not distinguish a syntax problem from an actual denial of
   effect. **Replaced** with three explicit categories (unsupported syntax →
   use the supported form of the SAME authorized action; an actual denial →
   never reformulate it, capture the exact text, escalate; transient
   unavailability → mark pending, retry the original action unchanged).
5. **Fact correction, not a wording fix:** the draft called the Go native
   coordinator/actor system "not yet operative," reasoning from
   `docs/rulings/go-organizational-coordinator.md`'s Python-migration
   language. Master corrected this: the Go build is accepted and running now
   — managed project plans, the Master seat, and this fleet's Claude panes
   all run on it. GAP 2 below is restated accordingly: the gap is not
   whether the native runtime runs, but whether it currently provisions and
   makes discoverable a Principal binding specifically, which this
   definition-only stream did not verify against the live instance (see §3).

`.claude/agents/zeo-principal.md` is a fixed-name index file under CLAUDE.md
§5's own exception (tools locate seats by path), so the correction was made
**in place** with a dated revision-header HTML comment recording what changed
and why — not a rename — matching the same rule this file follows for
`CLAUDE.md`, `README`, and the authoring skills.

**The scope-of-authority wording that survived and matters most**, verbatim
from the corrected file's opening section: *"Loading, reading, or spawning it
does not by itself seat a Principal or grant Principal authority. Authority
comes from the Operator, through an explicit handover... Once that handover
has actually happened, the resulting binding **does** act with Principal
authority — that is the point of seating one."* The authority table
(*"Operator > (facts: Sparring's verified bytes; judgment: Principal's
decision) > Master execution"*) and the "what you never do" list remain
reproduced from `BOOT-PRINCIPAL.md` unedited, not paraphrased, so nothing
drifts from the source of truth by rewording.

**`roles/PRINCIPAL-CLAUDE-CODE-DEFINITION-SEATING-NOTE-2026-09-10-Rev2.md`** —
the bounded seating/handoff instructions the spawn brief asked for, under a
new name per the naming doctrine (§5). States plainly what the definition
file is and is not, restates the unchanged six-step seating procedure from
`PRINCIPAL-SEATING-KIT.md` for clarity, summarizes (without duplicating in
full) the runtime-support gaps below, and records this session's ownership
boundary against the concurrent peer streams. It carries "Rev2" in its own
name because a second Master correction round landed on it too (below) — the
first-authored note (no suffix) had already been read in full by Principal
before that correction, so per §5 it is a NEW file with a `supersedes:`
pointer, not an in-place edit; the original filename now holds a short
`SUPERSEDED-BY` stub pointing here, and the original's exact bytes are
preserved independently of this repo (Principal recovered them from this
session's transcript: manifest at
`/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/principal-draft-review-v1/manifest.json`,
sha256 `b9e27483da40b23bfebf0fa222c9b77b026702b2f9867f16f0083cc00bd732cc`).
`.claude/agents/zeo-principal.md`, by contrast, is the §5 fixed-name-index
EXCEPTION (tools locate a seat definition by path) and was corrected IN PLACE
with a dated revision-header HTML comment instead — the same source doctrine
producing two different, correct outcomes for two different kinds of file.

**A second correction round, also before any commit landed**, fixed three
more points once Principal read the corrected files in full:

1. The revision header on `.claude/agents/zeo-principal.md` claimed rev 1 was
   "preserved in this file's git history" — false; the file was untracked at
   every point up to this commit, so no such history exists. **Corrected** to
   cite the archive above (manifest path + sha256) instead of inventing
   provenance the record does not support.
2. The seating note's correction had been applied in place — but the note
   had already been consumed (read in full) before the fix, so it needed the
   ordinary-document treatment under §5 (new name, `supersedes:` pointer),
   not the fixed-name-index exception that only applies to the seat
   definition. **Corrected**: split into the `-Rev2.md` file above plus a
   `SUPERSEDED-BY` stub at the original name.
3. The `git push` vs. `git push origin <branch>` example in the definition's
   category-1 refusal guidance was joined by two others — `gh pr create`
   carrying a disallowed `--repo`, and `gh api user` vs. `gh api
   repos/<owner>/<repo>`. Master corrected this: both of the added examples
   are actually POLICY denials (an option disallowed by an allowlist, a scope
   restriction), not syntax problems, and using them to illustrate "unsupported
   syntax" quietly re-blurs the category-1/category-2 line the paragraph
   exists to keep sharp. **Corrected**: both removed; only the `git push`
   case remains, reworded from "fixing a syntax error" to "using the
   supported form of an authorized action," with an explicit sentence naming
   what the category does NOT cover (an option, scope, or the action itself
   being refused).

## 3 — Runtime support gaps (named separately, per the hard limit — not solved, not smuggled into the definition as already supported)

**GAP 1 — no `principal` SeatKind in the live relay (confirmed, file:line).**
In the `zero-employee` repo (`rodriveracom/zero-employee`, a sibling repo to
this one, reached read-only at `/Users/rodbot/code/zeroemployeeorg/zero-employee`):
`src/zero_employee/schemas/relay.py:10` types
`SeatKind = Literal["master", "sparring", "stream"]`. `src/zero_employee/relay.py:44-48`'s
`normalize_seat_type` raises `RelayError(f"unknown seat type {raw!r} (use
master, sparring, or stream)")` for anything else, including `"principal"` —
called from both `register()` (`relay.py:189`) and `resolve()`
(`relay.py:271-272`). This is stronger than the spawn brief's own framing: it
is not only that `resolve --seat principal` fails, a Principal cannot even be
*registered* into the instance registry in the first place. No other seat has
a mechanical way to discover an active Principal binding today.

**GAP 2 — CORRECTED by Master, and restated here rather than silently fixed.**
My first pass read `docs/rulings/go-organizational-coordinator.md`'s
Python-migration language ("this ruling does not change Python 0.10.0
behavior... Python's foreground-only semantics remain in force until a
separate ruling changes them") and `cmd/zeo/main.go`'s dispatch table having
no `"relay"` case, and concluded the whole Go native coordinator/actor system
was "not yet operative." **That conclusion was wrong and Master corrected
it**: the Go build is accepted and running now — it already runs this
fleet's managed project plans, the Master seat, and this session's own Claude
panes. I could not independently re-verify the specific accepted commit or
pane count Master cited: this stream's own seat profile refuses `git`
commands aimed at the `zero-employee` worktree (`zeo:
seatprofile.action_directory_unassigned` on `git -C
/Users/.../zero-employee log ...`, reproduced live this session, distinct
from the `tool_arguments_refused` class in §4 below), and a plain-text search
of this corpus's reachable docs for the specific terms Master used turned up
nothing — so that specific fact is recorded on Master's authority, labeled as
such, not as something this stream confirmed on its own bytes. What I DID
verify independently and it stands unchanged: `internal/organization/organization.go:23`'s
`canonicalSeats` map includes `"principal"` (`map[string]bool{"operator":
true, "principal": true, "master": true, "sparring": true}`), a fourth seat
`"steward"` appears in `cmd/zeo/terminal_test.go:37`, and
`internal/lifecycle/admission_effect.go:133`, `admission_test.go`, and
`supervision_test.go` model real Principal admission and supervision with
passing unit tests. **The corrected, narrower gap**: whether that now-running
surface currently PROVISIONS a Principal binding end-to-end and makes it
DISCOVERABLE the way it already does for Master, as opposed to the type being
merely declared and exercised in tests, is unverified by this stream and is
the actual next question — answerable only by a direct check against the
live running instance (exact CLI verb, exact build/store version, exact
observed output), which this definition-only stream did not attempt and does
not have standing to attempt unprompted.

**GAP 3 — no console/grant-profile allocation found for Principal.** I
searched this corpus's reachable docs (`CONTEXT.md`, `docs/`, the ruling
directory) for a Principal-specific analogue to Master/Sparring's
`--permission-mode` posture and the `.claude/settings.json` deny list, and
found none. Whether Principal needs a distinct grant profile at all — given
it runs off a different provider (Codex) with no shared session — is
unresolved and named rather than guessed.

**GAP 4 — `BOOT-PRINCIPAL.md`'s own boot-sequence glob may already be
stale.** Its step 1 names `projects/<project>/handover/PRINCIPAL-SEAT-MEMORY-*.md`
(latest date). The live directory,
`projects/zero-employee/handover/`, also holds
`PRINCIPAL-SEAT-HANDOVER-zep4-2026-09-05.md` (a later date, a different
filename family the glob would not match) and three still-later dated
subdirectories (`principal-zap1-20260906`, `principal-zep5-20260907-runtime-terminal-identity`,
`principal-zap3-20260907`). A binding that trusted only the stated glob would
miss the most recent orientation material. This is not mine to fix —
`roles/BOOT-PRINCIPAL.md` is a read-only source for this stream under
RULING-431's ownership discipline — so it is named here and in the definition
file for its owner, and the definition file's own FIRST ACT instruction
widens the search on purpose rather than repeating the possibly-stale glob.

## 4 — Provider/tool safeguards: three categories, corrected from two

The spawn brief's framing ("a refusal is a diagnostic, not a wall," one
argv-away policy wall vs. one transient-availability failure) was itself
corrected by Master mid-session: collapsing "unsupported syntax" and "an
actual denial of effect" into one category invites exactly the
"find-a-differently-shaped-invocation" reasoning §2 point 4 names as a
laundering pattern. The shipped definition now teaches three categories
instead: (1) unsupported CLI syntax on an otherwise-authorized action — fix
the spelling, not the action; (2) an actual denial of the action itself —
capture the exact text, never reformulate, escalate through Checkpoint 2/3;
(3) transient availability failure — mark pending, retry the same action
unchanged. This session independently produced live evidence for the
existence of category-1-shaped AND category-2-shaped refusals (without
citing either as license to "find another way in," which is exactly what
Master's correction forbids): in this stream's own worktree, `git remote -v`,
`git status -sb`, `git branch --contains`, and `git merge-base ...` were
refused with `zeo: seatprofile.tool_arguments_refused` while `git log
--oneline A..B`, `git rev-parse <ref>`, and `git status --short` ran cleanly;
separately, `git` commands aimed at the sibling `zero-employee` worktree were
refused with the distinct `zeo: seatprofile.action_directory_unassigned`
(§3's GAP 2 correction). Both are reported here as observed facts about this
seat's environment, not as an endorsement of "just try a different shape" —
the corrected definition deliberately does not say that.

## 5 — What I deliberately left out

- **No wording anywhere that names a specific provider, account, or seat as a
  substitute route when Principal-related actions are refused, and — after
  Master's correction in §2 point 4 — no wording that even generalizes
  "find a differently-shaped invocation" as the answer to a real denial.**
  The corrected definition keeps the three categories in §4 strictly
  separate: fix the spelling of an authorized action, or escalate a real
  denial, or wait out a transient failure — never "try another door."
- **No default answer to GAP 1–3.** I named what would close each gap without
  picking or building the fix — that decision crosses Master's and Sparring's
  lane (a shared-contract change to `SeatKind`, a promotion of an
  in-development Go surface to operative, a new grant profile) and none of it
  is "definition and preparation."
- **No edit to `roles/BOOT-PRINCIPAL.md` or `roles/PRINCIPAL-SEATING-KIT.md`**,
  even to fix GAP 4 in the source directly — both are named read-only sources
  under this stream's ownership boundary; I recorded the drift instead of
  correcting someone else's file.
- **No attempt to seat, register, or heartbeat anything as `principal`** —
  not against the Python relay (which would fail per GAP 1 anyway) and not
  against the Go native path (out of scope: I did not modify or invoke
  `zero-employee` code at all, read-only recon only, and it lives on a
  different worktree, `master-zeoruntime-repo2`, than this stream's own).
- **A `binds:` acknowledgment limited to the load-bearing subset.** The
  fleet inbox surfaced dozens of standing rulings that bind every stream by
  default; re-litigating all of them here would not have served this bounded
  scope, so only the ones this SOW's own content actually turns on are cited
  by number in the prose (RULING-206, RULING-292, RULING-361, RULING-371,
  RULING-431, RULING-435).

## 6 — Ownership and peer-scope discipline

This stream's `work_repo` is the same as its `sow_repo`
(`rodriveracom/org-zeroemployeeorg`, this worktree) — `.claude/agents/` and
`roles/` both live here. The ownership language in the spawn brief naming
`internal/`, `cmd/`, `scripts/`, and a `Makefile` as DO-NOT-EDIT paths refers
to the sibling `rodriveracom/zero-employee` repo (confirmed: it has all four,
this repo has none of them at its root) where the peer streams
`runtime-fleet-ci`, `runtime-native-worker`, and `runtime-seat-replacement`
operate on a different worktree (`master-zeoruntime-repo2`) under
RULING-431's file-ownership boundary. Those paths are vacuously respected
here because they do not exist in this stream's `work_repo` — noted rather
than silently assumed. No executable code was added or modified by this
session; RULING-435's host-execution boundary (read to EOF) is not
implicated. `git diff --cached --name-only` was read before committing (see
below) and contained only this stream's own four files (the definition, the
Rev2 note, the superseded-original stub, and this SOW).

## 7 — Done_when / restaufwand

`restaufwand: 0` — nothing is owed by this stream against its own chartered
scope (definition + preparation + named gaps). The four gaps are owed by
Master/Sparring/Operator, not by a future revision of this chain; if the
Operator later directs a specific gap closed, that is new, separately
requested work with its own SOW, not a continuation of this one.
`done_when`: `.claude/agents/zeo-principal.md`,
`roles/PRINCIPAL-CLAUDE-CODE-DEFINITION-SEATING-NOTE-2026-09-10-Rev2.md`, and
the `SUPERSEDED-BY` stub at the original note's name all exist, pass
`sow-lint` on this SOW, and are committed by explicit pathspec with
`git diff --cached --name-only` containing only this stream's four files —
all true as of this commit.
