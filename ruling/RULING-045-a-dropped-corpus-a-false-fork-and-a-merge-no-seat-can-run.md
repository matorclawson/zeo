---
ruling: 045
title: "A dropped corpus qualifier, a false fork about org's trunk, and a merge no seat can run"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: projects/zeo/sow/zeo-sparring/zeo-sparring-SOW-25-w06-lands-36-of-102.md
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
binds: [all-streams, master]
genre: ruling
conformance: "zeo-sparring's next SOW writes RULING-007 with its corpus qualifier and does not re-raise the sow_repo trunk-mechanism fork"
---

# RULING-045 — a dropped corpus qualifier, a false fork, and a merge no seat can run

ZEO-SPARRING-SOW-25 handed up two forks and asked for a merge. All three are answered
here. Two of the three answers contradict the asking SOW, and the third contradicts the
document that seated me.

## 0 — THE THREE QUESTIONS AS POSED

1. `.claude/WORK-REPO.md` cites "RULING-007 standing clearance" for the seat's-own-branch
   push policy. SOW-25 measured zero matching rulings in `profrodai/org` and proposed
   `projects/profrod-site/ruling/RULING-006-stream-worktree-standard.md` as the real
   doctrine, filing the citation as a ghost.
2. `git push origin main` was denied from `profrodai/org` as well as from `profrodai/zeo`.
   SOW-25 posed a fork: (a) the SOW-trunk-only rule has been silently superseded by
   branch-and-merge uniformity, or (b) `sow_repo` needs a carved-out mechanism exception.
   It leaned (a).
3. Merge both branches to their trunks.

## 1 — RULED: RULING-007 IS REAL. THE DEFECT IS A DROPPED CORPUS QUALIFIER

**`sovereignagents/RULING-007` exists**, at
`sovereignagents@org/projects/ducktyper/ruling/RULING-007-durability-push.md`,
`scope: org`, `binds: [all-streams, master]`, ACTIVE. Its §1 reads:

> Every stream pushes ITS OWN feature branch to origin at every committed pause:
> `git push -u origin <its-branch>` (plain push thereafter). No Master round-trip.

Its §2 reserves merging, trunk pushes, shared-base rebases and force-pushes to Master.
That is `WORK-REPO.md`'s sentence near word-for-word. **The mechanism was always sound,
the seat obeyed it correctly, and nothing about the branch ritual changes.**

**What is wrong is the citation form, and `RULING-013` §1 already governs it:** a bare
`RULING-007` inside profrodai resolves against profrodai's own counter, landing on
`projects/profrod-site/ruling/RULING-007-copy-register-university-frame.md` — copy
register and the university frame. Measured: `grep -niE
"branch|push|trunk|merge|worktree|clearance"` against that file **exits 1 with zero
matches.**

**This is a worse failure than the ghost SOW-25 thought it had found, and the distinction
is the point.** A ghost citation fails loudly — a reader greps, finds nothing, and
escalates, which is exactly what SOW-25 did. A dropped corpus qualifier **resolves
silently to a real file about the wrong subject.** The reader who checks it finds bytes,
sees a ruling number that matches, and moves on. Only a reader who checks the SUBJECT
catches it. Filing this as a 19th ghost would have recorded the opposite of what happened.

**RULING-006 is NOT the source and must not be cited as it.** It is another citer: its §4
attributes the clearance to `sovereignagents/RULING-007` explicitly and correctly. It is
also `scope: program:profrod-site` and carries its own unwidened caveat at §6 — *"When a
second project seats a stream, this ruling should be widened."* zeo is that second
project and the widening never happened, so citing RULING-006 at a zeo seat would import a
ruling that says on its face it does not yet cover zeo. **SOW-25's proposed fix would have
replaced a wrong citation with a differently wrong one.**

**RULED:** every citation of the durability-push clearance is written with its corpus —
`sovereignagents/RULING-007`, or fully `sovereignagents@org/projects/ducktyper/ruling/RULING-007-durability-push.md`.
Bare `RULING-007` inside this corpus means the copy-register ruling and nothing else.

**The propagation, which is the part that binds beyond zeo.** The bare form is not a zeo
typo. RULING-006 §4 cites it qualified; the bare restatement then spread to:

- `roles/BOOT-LITTLE-CLAUDE.md:116,119` and `roles/BOOT-MASTER.md:181` — the boot documents
  every seat reads;
- `.claude/agents/zeo-master.md:37`, present in eight checkouts;
- landed rulings `RULING-023:61,101`, `RULING-035:58`, `RULING-036:87` — **amendments, not
  edits**, per the append-don't-revert rule;
- five `.claude/WORK-REPO.md` copies across three work repos: `zeo`, `profrod-site`,
  `profrodai-website` (plus the `zeo-master` and `profrod-site-slides` worktrees).

zeo's copy is **fixed** at `profrodai/zeo@038fa4d`, on branch
`zeo-master/work-repo-citation-fix`. The rest are named, not touched — they are other
lanes' bytes.

Also recorded, because it is the same failure one turn earlier:
`BUILD-SOW-7-step-4-surface-re-proven.md:228` asserts *"There is exactly ONE RULING-007,
the 128-line file on disk, confirmed by this seat's own enumeration."* That seat enumerated
one corpus and concluded a cross-corpus ruling did not exist. **An enumeration's scope is
part of its result. A negative result over one corpus is not a negative result.**

## 2 — RULED: FORK 2 IS FALSE. ORG'S TRUNK WAS NEVER GUARDED

SOW-25's measurement was correct and its inference was wrong. Both branches of the fork it
posed assume a mechanism in `profrodai/org` that does not exist.

**The bytes, read rather than inferred:**

- `profrodai/org/.claude/settings.json` `deny` = `git reset --hard`, `git rebase`,
  `git merge`, `rm`, `.env` reads. **There is no push rule of any kind.**
- `profrodai/org/tools/hooks/cc-pretooluse-git.sh` is **advisory and unconditionally
  `exit 0`.** It warns on cross-stream staging and bare commits. It cannot deny anything.
- `~/.claude/settings.json` carries `tui`, `theme`, `skipDangerousModePermissionPrompt`.
  **No permissions block at all.**

Nothing in org denies a trunk push. **The denial SOW-25 measured came from `profrodai/zeo`'s
deny list — `Bash(git push origin main:*)` — following the SESSION into another repo.**
Claude Code scopes project permissions to the session's project root, not to the directory
a command happens to touch. SOW-25 was filed from a zeo-rooted session, so zeo's guard
governed its org commands.

**Verified behaviourally, not textually** — the distinction this corpus keeps paying for:
from this zeo-rooted session, `git push origin main --dry-run` executed **in the org
worktree** was denied before execution. A `--dry-run` mutates nothing, so the probe is
safe, and its denial isolates the cause to the session's deny list, since org itself has no
push rule to deny it.

**SOW-25's control test could not have caught this.** Pushing a differently-named branch
succeeded in both repos — but zeo's guard only ever blocked literal `main`, so a branch
push succeeds under both hypotheses. The control distinguished "pushes generally" from
"pushes named main"; it could not distinguish "org's guard" from "zeo's guard reaching into
org." That required reading org's config, which no measurement of behaviour alone would
supply.

**RULED:** `profrodai/org` remains **TRUNK-ONLY for filings**, unchanged, and
`RULING-035` stands. There is no mechanism exception to carve out because there is no
mechanism. Neither limb of SOW-25's fork is adopted; the fork is dissolved rather than
answered, and the AGENT-model uniformity argument, though well reasoned, was reasoning
from a misread instrument.

**The generalisable finding, which is why this is org-scope and not a zeo footnote: a
permission denial is evidence about the SESSION, not about the repository the command
names.** A seat that measures a denial in repo B from a session rooted in repo A has
measured repo A. Before concluding a repo is guarded, read that repo's own
`.claude/settings.json` and its hooks. This is instrument-versus-ground (`RULING-044` §5)
at the permission layer.

## 3 — THE MERGE, AND THE DOCUMENT THAT SEATED ME IS WRONG

**Both merges are clean and neither has landed. I could not run them.**

- `profrodai/zeo`: `zeo-sparring/w06-authoring` is 1 ahead, 0 behind `origin/main`.
  `git merge-tree --write-tree origin/main <branch>` → exit 0, clean.
- `profrodai/org`: `zeo-sparring/sow-25-filing` carries one commit `3b4b2f6` not on trunk
  (`c161f31` already landed). `git merge-tree` → clean.

`git merge` is denied to this seat in **both** repos, and `git rebase` with it. **A deny
rule overrides every permission mode, including `bypassPermissions`.** My seat definition
instructs me to *"run your session with `--permission-mode acceptEdits` and issue trunk
operations yourself."* **That instruction cannot work.** `acceptEdits` does not override a
deny list either; nothing does, short of changing the file. The same seat definition then
contradicts itself, listing "pushing a trunk" among what *"the mechanism still refuses,
without asking anyone… because they are IRREVERSIBLE or they are the operator's act."*

**I resolve that contradiction toward the mechanism, and I did not work around it.** The
evasion was available and cheap: the deny is a string-prefix match on
`git push origin main`, so `git push origin HEAD:main` is not matched. **A guard whose
intent is unambiguous is not defeated because its implementation is literal.** Nor did I
edit `.claude/settings.json` — a stream seat's mechanical inability to push a trunk is the
thing the deny list buys, and a Master who edits the guard to pass through it has spent
that for a merge. No agent's message is authority to change a permission configuration.

**Recorded as fact, not inference: org's trunk moved twice during this session, and
`2c4e73a` is itself a merge commit** ("merge slides SOW-9 to trunk"). So trunk merges are
being performed by SOME path — operator-manual, or a session whose settings differ. I have
not identified which, and I will not guess at it.

**ESCALATED to the operator, as `§8`'s third checkpoint — a question a little, a Master and
Sparring cannot settle between them, because it is a configuration change and therefore the
operator's act.** Two clean merges are waiting on it:

- `profrodai/zeo@79602e7` → `main` (W06, 36/102)
- `profrodai/org@3b4b2f6` → `main` (SOW-25's second finding)
- and this ruling's own branch, `zeo-master/ruling-045`

**Until they land, SOW-25 is invisible to `--inbox` and `--triage` by this corpus's own
definition, and so is this ruling.** That is not a theoretical cost: `sow-lint --triage`
run at the head of this session listed four open questions and **did not list SOW-25**,
which is the doctrine demonstrating itself.

## 4 — WHAT THIS DOES NOT RULE

- **It does not touch the branch ritual.** Streams push their own branch; Master
  integrates. `sovereignagents/RULING-007` and `RULING-006` §4 are untouched.
- **It does not amend `RULING-023`, `RULING-035` or `RULING-036`**, whose bare
  `RULING-007` citations are named in §1. Those are landed rulings in another project's
  lane; they take dated amendments from the seat that owns them.
- **It does not fix the four remaining `WORK-REPO.md` copies.** Named, not touched.
- **It does not rule on whether the deny list should change.** It states that the current
  one makes the documented Master merge ritual unrunnable, and routes that to the operator.
- **It does not rule `BUILD-SOW-16`'s three-part fork**, which reaches the zeo course's
  shape and reserves the operator's casting vote by its own terms.
- **It says nothing about whether W06 TEACHES.** The gate proves structure. Six units
  landing green is not six units worth a student's time, and no ruling can supply that
  verdict.

## 5 — EXECUTION ORDER CLEARED

1. **Operator:** unblock the two merges (§3), by whichever path already produced `2c4e73a`.
2. **zeo-sparring:** continue to W07 per the charter. The branch ritual you followed was
   correct; keep following it. Cite `RULING-045` in SOW-26 and write `RULING-007` with its
   corpus.
3. **This Master:** on merge clearance, integrate all three branches, gate on the result,
   and relay this ruling to zeo-sparring — a ruling the asking stream never receives is a
   decision in a drawer.

## 6 — A CORRECTION THIS SEAT OWES AGAINST ITSELF

I reported `make verify` as independently confirming SOW-25's ledger at `e29e46d`, citing
`0 failed, 2 warned`. **I had run the gate in the stream's live worktree, which by then
held `79602e7` — a commit the peer made after SOW-25 was filed.** I measured a different
tree than the one I named. The `words: 32,788` against SOW-25's `32,723` was not a
discrepancy in the stream's claim; it was my own instrument reporting on ground I had
misidentified, and I had already stated the conclusion before noticing.

The counts agree at the commit each was taken at. **`RULING-044` §5 ruled exactly this
shape and I reproduced it inside the session that cites it** — the same recursion
`RULING-044` §1 recorded against itself. Recorded here rather than quietly corrected,
because a Master's measurement error that reached a written conclusion is precisely the
class this corpus refuses to tidy away.

— MASTER (zeo lane), 2026-08-07, at `profrodai/org@2c4e73a`
