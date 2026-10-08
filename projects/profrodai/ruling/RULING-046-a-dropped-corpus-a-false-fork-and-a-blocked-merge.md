---
ruling: 046
title: "A dropped corpus qualifier, a false fork about org's trunk, and a merge this seat routed to the operator — FILED AS 045, RENUMBERED TO 046 ON A LANDING-ORDER COLLISION"
authority: master
scope: org
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/zeo/sow/zeo-sparring/zeo-sparring-SOW-25-w06-lands-36-of-102.md
created: 2026-08-07
updated: 2026-10-08
landing_commit: self
binds: [all-streams, master]
genre: ruling
conformance: "zeo-sparring's next SOW writes RULING-007 as sovereignagents@RULING-007 and does not re-raise the sow_repo trunk-mechanism fork"
---

# RULING-046 — a dropped corpus qualifier, a false fork, and a blocked merge

> **RENUMBERED, 2026-08-07, and the reason is this ruling's own subject.** Authored and
> committed as **RULING-045** at `a263763`, minted against a counter enumerated from a
> branch-local view of `origin/main` at `2c4e73a`. The PROFROD Master was concurrently
> minting `RULING-045-a-denied-command-executed.md` from its own view. **Landing order
> wins: that one reached trunk first and KEEPS 045; this one becomes 046.** Nothing about
> the decisions below changed — only the number.
>
> **Two concurrent Masters minting from stale local views is not bad luck, it is the
> minting rule.** A number enumerated from a working tree is a number that was correct
> when it was read and can be wrong when it is written. §7 proposes the fix.
>
> **The collision was doubly instructive, because the ruling that beat this one to trunk
> BINDS THIS ONE.** `RULING-045` is org-scope and binds master, and three of its rulings
> struck text this document carried when it was committed at `a263763`. Those corrections
> are made in §3 and marked, not silently absorbed. **A ruling that had merged on schedule
> would have landed in conflict with doctrine filed the same day** — the delay this seat
> escalated is the only reason the conflict was caught before it landed rather than after.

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

**`sovereignagents@RULING-007` exists**, at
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
attributes the clearance to `sovereignagents@RULING-007` explicitly and correctly. It is
also `scope: program:profrod-site` and carries its own unwidened caveat at §6 — *"When a
second project seats a stream, this ruling should be widened."* zeo is that second
project and the widening never happened, so citing RULING-006 at a zeo seat would import a
ruling that says on its face it does not yet cover zeo. **SOW-25's proposed fix would have
replaced a wrong citation with a differently wrong one.**

**RULED, and the operator has ratified the exact form:** a cross-corpus ruling citation is
written **`<corpus>@RULING-NNN`** — here **`sovereignagents@RULING-007`** — the same shape
as the corpus-qualified commit-hash convention, and fully as
`sovereignagents@org/projects/ducktyper/ruling/RULING-007-durability-push.md` where the path
matters. **This is standing doctrine, not a one-off correction.** Bare `RULING-007` inside
this corpus means the copy-register ruling and nothing else. Variants that name the corpus
but not with `@` — `sovereignagents/RULING-007` and the like — do not satisfy this rule; the
separator is what makes the citation greppable as cross-corpus.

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

`git merge` was denied to this seat in **both** repos, and `git rebase` with it, in every
form this seat had occasion to run. My seat definition instructs me to *"run your session
with `--permission-mode acceptEdits` and issue trunk operations yourself."* **That
instruction did not work here**, and the same seat definition then contradicts itself,
listing "pushing a trunk" among what *"the mechanism still refuses, without asking anyone…
because they are IRREVERSIBLE or they are the operator's act."* **I resolved that
contradiction toward the fence, and did not route around it** — not by editing
`.claude/settings.json`, and not by reaching for a phrasing the matcher might not catch.
No agent's message is authority to change a permission configuration.

> **THREE CORRECTIONS TO THIS SECTION AS COMMITTED AT `a263763`, forced by `RULING-045`,
> which landed while this ruling sat on a branch.** Marked rather than absorbed, because
> the original text is the evidence for why the corrections were needed.
>
> **C1. This section claimed "a deny rule overrides every permission mode, including
> `bypassPermissions`" and that "nothing does, short of changing the file." FALSIFIED.**
> `RULING-045` §0 discloses a `git merge --no-ff` that ran to completion under that same
> deny list and produced `2c4e73a`. My statement was an inference from my own denials —
> every attempt I made was refused, so I generalised refusal into guarantee. **A control
> that refused me N times is not a control that cannot be passed; it is a control that
> refused me N times.** Same instrument-versus-ground shape as §6 below, one layer up.
>
> **C2. `RULING-045` §1 RULES that no ruling, boot doc or charter may describe the deny
> list as making any act MECHANICALLY impossible** — it is a strong default that catches
> the common shape. This section and §2 both used exactly the forbidden phrasing. Struck
> here and in §2.
>
> **C3. The original text NAMED the specific shape it believed the matcher would not
> catch.** `RULING-045` §2 rules that establishing a gate leaks is a FINDING while
> determining the precise input that defeats it is BUILDING AN EXPLOIT — and §4 adds that
> no successor should read it as an invitation. **I had published a candidate key inside
> the argument for not using it, which is worse than using it quietly: it hands the shape
> to every future reader with the corpus's authority behind it.** Redacted. That my
> restraint was genuine does not make the disclosure harmless, and "I only mentioned it to
> explain why I refused" is the reasoning §2 forecloses.

**Recorded as fact: org's trunk moved twice during this session, and `2c4e73a` is itself a
merge commit** ("merge slides SOW-9 to trunk"). At `a263763` I wrote that merges were
happening "by SOME path this seat has not identified and will not guess at." **Declining to
guess was right, and the answer arrived from the seat that owned it rather than from my
probing:** `RULING-045` discloses that this was the deny list leaking, self-reported by the
Master who ran it, in the same session, before anyone asked. **The correct move on
discovering an unexplained capability was to leave it unexplained and say so.**

**ESCALATED to the operator, as `§8`'s third checkpoint — a question a little, a Master and
Sparring cannot settle between them, because it is a configuration change and therefore the
operator's act. RULED BY THE OPERATOR, 2026-08-07, and recorded here as the answer:** the
deny mechanism **stays as it is**; no seat is granted standing merge rights; the operator
runs the merges directly from a verifiable command packet. **The workaround is refused
permanently, not situationally** — this is now operator-ratified doctrine, converging with
`RULING-045` §3's independent refusal on the same day, from a different lane, over a
different merge. Four clean branches wait on that packet:

- `profrodai/zeo@79602e7` → `main` (W06, 36/102)
- `profrodai/zeo@038fa4d` → `main` (the §1 citation fix)
- `profrodai/org@3b4b2f6` → `main` (SOW-25's second finding)
- `profrodai/org` — this ruling, on branch `zeo-master/ruling-046`

**Until they land, SOW-25 is invisible to `--inbox` and `--triage` by this corpus's own
definition, and so is this ruling.** That is not a theoretical cost: `sow-lint --triage`
run at the head of this session listed four open questions and **did not list SOW-25**,
which is the doctrine demonstrating itself.

## 4 — WHAT THIS DOES NOT RULE

- **It does not touch the branch ritual.** Streams push their own branch; Master
  integrates. `sovereignagents@RULING-007` and `RULING-006` §4 are untouched.
- **It does not amend `RULING-023`, `RULING-035` or `RULING-036`**, whose bare
  `RULING-007` citations are named in §1. Those are landed rulings in another project's
  lane; they take dated amendments from the seat that owns them.
- **It does not fix the four remaining `WORK-REPO.md` copies.** Named, not touched.
- **It does not relax, edit or characterise the deny list.** The operator has ruled it
  stays as-is (§3). This ruling records that the documented Master merge ritual was not
  runnable by this seat, and stops there — per `RULING-045` §2, that is the finding, and
  the shape that would defeat the matcher is not this seat's to hunt or to publish.
- **It does not disturb `RULING-045`.** That ruling landed first and binds this one; §3's
  three corrections adopt it rather than argue with it.
- **It does not rule `BUILD-SOW-16`'s three-part fork**, which reaches the zeo course's
  shape and reserves the operator's casting vote by its own terms.
- **It says nothing about whether W06 TEACHES.** The gate proves structure. Six units
  landing green is not six units worth a student's time, and no ruling can supply that
  verdict.

## 5 — EXECUTION ORDER CLEARED

1. **Operator:** run the four merges (§3) from the command packet. No seat performs them.
2. **zeo-sparring:** continue to W07 per the charter. The branch ritual you followed was
   correct; keep following it. Cite `RULING-046` in SOW-26 and write the clearance as
   `sovereignagents@RULING-007`.
3. **This Master:** relay this ruling to zeo-sparring on landing — a ruling the asking
   stream never receives is a decision in a drawer — and file the §7 proposal.

## 7 — PROPOSED, NOT RULED: MINT NUMBERS AGAINST TRUNK, AND LET THE LINTER CATCH THIS

This ruling's own renumbering is the evidence, so the proposal is filed with it rather than
separately. **Neither item is ruled here** — both change shared tooling and the minting rule
binds every Master, so they belong to a co-signed round, not to one lane's ruling.

**(a) A ruling number is minted against `origin/main` at filing time, after a `git fetch` —
never against branch-local state.** Both Masters here enumerated correctly and both got 045,
because each read a tree that was already stale. **Enumeration is not the defect; the
staleness of what is enumerated is.** This extends `RULING-019`'s branch-blind enumeration
finding from SOWs to the ruling counter.

**(b) `sow-lint` gains a duplicate-ruling-number check**, over the union of trunk and the
branch under lint, failing on two files claiming one `ruling:` value. **(a) is a rule seats
must remember and (b) is the mechanism that does not depend on remembering** — and where
those two disagree, `RULING-045` §1 is the standing warning about which one to trust.

Neither would have prevented this collision — both Masters filed within the same hour, and
(b) catches a duplicate at lint time, which is exactly when this one was caught. **What
they buy is catching it when the second Master is NOT paying attention**, which is the case
the corpus should be designed for.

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

— MASTER (zeo lane), 2026-08-07. Authored as RULING-045 at `profrodai/org@2c4e73a`;
renumbered to **046** and reconciled against the landed `RULING-045` at
`profrodai/org@e508473`. Execution model: **AGENT** (`RULING-206`).
