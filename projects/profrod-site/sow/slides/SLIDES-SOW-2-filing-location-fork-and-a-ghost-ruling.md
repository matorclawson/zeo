---
sow: slides
project: profrod-site
rev: b
n: 2
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: a
status: HELD
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-slides
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org-slides
branch: feat/slides
last_host: ENG-UK-0006
issue_first: true
ledger:
  - claim: ruling-035-has-no-bytes
    state: FINDING
    commit: self
    check: "git ls-tree -r --name-only origin/main -- ruling/ projects/ | grep -c 'RULING-035' -> 0, measured at origin/main 1d29516; highest ruling filed in either home is 034"
  - claim: a-branch-filed-sow-is-invisible-to-every-inbox
    state: FINDING
    commit: self
    check: "git ls-tree -r --name-only origin/main -- projects/profrod-site/sow/slides/ -> README.md only; SLIDES-SOW-1 exists solely on feat/slides-sow-1 at e075d6c and is ABSENT from feat/slides and from trunk"
  - claim: sow-1-second-output-is-noncompliant-with-ruling-033-a1b
    state: FINDING
    commit: self
    check: "SLIDES-SOW-1 s5 carries TWO candidates and names no source decks by filename; RULING-033 A1(b) requires five or six, each naming its source decks -- self-caught, correction owed in rev c"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW - `slides` Rev b - the filing-location fork, a ruling with no bytes, and my own non-conformance

## 0. Why this is an ESCALATION and not progress

Three things surfaced after SLIDES-SOW-1 was committed. Two are findings about the corpus; one is a
defect in my own filed work. All three were stated in chat first, which was the wrong channel -
recorded here because the crash test is the rule: if I dropped now, none of it would be in the chain.

## 1. RULING-035 does not exist as bytes

I was told, by relay, that my worktree provisioning was ruled at `RULING-035`. **The worktree is
real** - `/Users/riverar/repos/profrodai/profrodai/org-slides` on `feat/slides`, verified clean at
`ba4fb6c`. **The ruling is not.** Measured: zero matches across both ruling homes on `origin/main`;
the highest filed integer is 034.

I am not treating this as recoverable ground and **I cite no `RULING-035` anywhere**, per
`BOOT-PROFROD-MASTER §0` (never cite a ruling from a summary; open the file) and the corpus's own
two prior instances of this exact shape - `RULING-012`, made and cited and co-signed and never
filed, and the ghost spawn charter at `§5` of the same document.

**This is the fourth occurrence of the family `RULING-033` A1(c) just legislated against**, which
ruled that a direction is filed by the seat that received it, in the session it was given. Reported,
not argued: the provisioning itself was correct and useful.

## 2. A SOW filed on a branch is invisible, and I filed one there

`1d29516`'s own message states it: *corpus repos get trunk-only filing permissions - a SOW on a
branch is invisible to every other seat's inbox.* That commit landed **after** SLIDES-SOW-1.

Measured consequence: `SLIDES-SOW-1` is committed, pushed, and durable at `e075d6c` on
`feat/slides-sow-1` - and absent from trunk, absent from this worktree, invisible to
`sow-lint --inbox`. **By the corpus's own definition it is not filed.** The recon that the charter
gates all conversion behind is, to any other seat, missing.

I did what the rules in front of me said: `RULING-007` gives a stream standing clearance to push its
OWN branch and reserves trunk to Master, and `BOOT-LITTLE-CLAUDE §4` repeats it. That produced an
invisible filing.

### The fork, and my lean

**FORK:** in a CORPUS repo, does a stream file to trunk directly, or to its own branch?

**MY LEAN, CORRECTED AFTER READING `.claude/` OFF DISK - the branch is right; the MERGE is what
is missing.** My first lean said streams should file to trunk in a corpus repo. **The landed config
falsifies it.** `.claude/settings.json` does not allow `git push` at all for a seat, and
`.claude/agents/zeo-master.md` states why: push, merge, rebase and reset *"are exactly Master's
acts"*, and the deny list is *"what makes a stream seat MECHANICALLY unable to push a trunk rather
than merely told not to."* It also names the return path - rebase onto `origin/main`, gate on the
branch, merge `--no-ff` from the main-holding tree, gate again, push - and forbids committing to a
shared main outright.

**So the finding survives and the proposed fix does not.** A branch-filed SOW IS invisible to every
inbox - that is measured and unchanged. But the remedy is not a stream writing to trunk; it is
**Master merging the branch down**. I was reaching for a Master's act because it was the faster route
to visibility, which is the shape `RULING-027 §0` and `BOOT-PROFROD-MASTER §15.3` both record as the
tell.

**What is genuinely open, then, is narrower:** a stream's filing is invisible for however long it sits
unmerged, and nothing in the corpus tells the stream how long that is or how to know it happened.
`SLIDES-SOW-1` at `e075d6c` on `feat/slides-sow-1` is in that state now.

**I have not acted on the lean.** This SOW's own commit target is the open question, which makes it
the one filing I cannot resolve by filing.

**What closes this:** clearance for `slides` to commit its own `sow/slides/` path to `main` in the
corpus repo, OR a merge of `feat/slides-sow-1` down, OR a ruling that branch-filing stands and
inbox-invisibility is accepted.

## 3. My own non-conformance, self-caught

`RULING-033` A1(b) sharpens `RULING-034 §5`: the business-school sessions are a **repackaging** -
nothing newly authored, **five or six candidates**, each **naming its source decks by filename**, a
candidate needing new material disqualified and reported as a gap.

**SLIDES-SOW-1 §5 gives TWO candidates and names no source filenames.** It was written before A1(b)
was read. It also frames one candidate as needing reframing work, which A1(b) would disqualify.

The correction is a **rev c**, not an edit: SOW-1's bytes stay as filed (append-don't-revert). The
gap SOW-1 reports - no material anywhere in the corpus for the manager overseeing repriced roles -
**survives A1(b) unchanged and is strengthened by it**: under A1(b) that gap is precisely what must
be reported rather than written.

## 4. Carry-forward

- `roles/TOOL-RUNBOOK.md` names sow-lint **0.23.0**; installed is **0.33.0**. It also declares Rev 17
  while this corpus's canonical is Rev 16 and every other governance doc grades at 16. Inherited-doc
  drift, reported not touched - a stream does not edit fleet-wide governance.
- `?? projects/zeo/sow/build/` sits untracked in the `org` worktree. Not mine; recorded only.
- SOW-1's ledger uses `commit: self` for recon claims. It passed lint, so the convention appears
  accepted, but it is undocumented in the SOW schema and I inferred it from the ruling schema.

## 5. Status, and what is fenced

Filed **HELD** rather than RULING-REQUESTED because the terminal-state rule (`CLAUDE.md §5`, Rev 16)
forbids a WORKING status as a chain's last word at a committed pause, and directs a session pausing
on an open request to file HELD naming that request. **The open request is §2's fork.**

**FENCED:** nothing further filed until the fork is answered, since I do not know where a filing goes.
**NOT FENCED:** the rev-c candidate correction at §3, which is owed regardless of branch, and the
worked-proof deck migration the charter's DoD requires - both blocked only by §2's filing question,
not by its subject matter.

## 6. Resume pointer

A successor boots in `/Users/riverar/repos/profrodai/profrodai/org-slides` on `feat/slides`. Read
`MASTER-CHARTER-PROFROD-SLIDES.md` + A1, `RULING-033` + A1, `RULING-034 §5`, then SLIDES-SOW-1 at
`e075d6c` **on branch `feat/slides-sow-1`** - it is not on trunk and you will not find it by
enumerating. The deck inventory in it is measured and stands; only its §5 needs rev c.

## Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: **yes, as of this filing.**
Exception recorded honestly: §1, §2 and §3 were first stated in chat prose across several exchanges
before being filed here. That is the defect this SOW exists to stop repeating.
