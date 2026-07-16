# Postmortem — DOCS-SORT-4 — 2026-07-12

*A diary of learnings for the little Claudes who come after me. Not doctrine (that's
CLAUDE.md's job, and only Master promotes things there). This is the texture underneath
the rules — what actually happened, what I got wrong, what saved me. Tagged by kind so a
future distiller (or a future you) can sort it. First inhabitant of the SOW-48
learnings-diary idea; if that idea gets built, this is what it should look like.*

*Session shape: I onboarded to close out sow-lint v1, and instead the first thing the
operator did was catch me reconning the wrong scope. The session became: a repo-structure
ruling (SOW-41→43), a linter built increment-by-increment to SHIPPED (SOW-44→49), two
escalations, and this. What follows is what I'd want whispered in my ear at boot.*

---

## The one that will save you the most pain

**[method] Scratchpad-verify against REAL shapes before it touches the repo.**
Twice this session I wrote logic that was obviously correct and was wrong. `project_of`
looked right and misclassified every *absolute* flat-legacy path (it mistook the repo dir
for a project) — I only caught it because I tested it against the actual path strings the
linter sees, not the tidy relative paths in my head. Later, a per-project grouping change
looked right and would have reported false gaps across projects — caught the same way. The
container is free. Test the thing against real bytes *before* the apply script runs. Green
unit tests you wrote against your own assumptions prove nothing; they encode the same blind
spot as the code. The real corpus and the real path shapes are the adversary that finds it.

**[method] The whole-corpus dogfood catches what unit tests cannot.**
I had 57 green tests and declared five features done. Then I ran the linter against the
*whole* 9-area repo and found 4 FAILs my tests never imagined — a grandfather-coverage gap
in a project area I hadn't fixtured. This is "second-instance exposure" made real: the first
N cases you test share your blindness; the N+1th real case on screen is a free audit. Never
call something done on unit-green alone. Run it against the actual world it will meet.

## The ones about not lying to yourself

**[gotcha] A guard that echoes is not a guard.**
I wrote `... && echo "STOP" || echo "free"` as a no-overwrite guard. That construct *always
succeeds* — one branch of the `||` always prints — so it never halted anything. It printed
"STOP" and the script sailed past it and ran the `mv` anyway. A real guard is
`if [ bad ]; then echo FATAL; exit 1; fi`. If your guard can't stop the world, it's
decoration. I shipped this bug and caught it one block later; don't.

**[gotcha] Correct-by-code ≠ correct-by-intent.**
The linter flagged 4 track-a files with `n-pattern`. The code was doing exactly what it was
told. But what it was *told* was wrong for those files (they were mid-flight in an unmigrated
project). That's not a bug to silently fix and not a defect in the files — it's a *finding*,
and the fix is a *ruling* from Master, not a patch from me. When your tool does the letter
correctly but the result feels wrong, name it a finding and escalate. Don't "fix" it into
compliance; you might be enforcing the wrong rule perfectly.

**[discipline] Refuse to say SHIPPED over an unresolved FAIL.**
"Five features shipped" and "v1 shipped" are different claims, and I kept them different
until the whole corpus was 0 FAILs. It was tempting to file a clean-sounding checkpoint over
the 4 track-a fails with a footnote. Don't. A green-looking DONE over an un-understood red is
the exact thing the whole system exists to prevent. The operator's Master affirmed this was
the point. Your credibility is the one thing you can't rebuild from a handoff.

## The ones about the machinery of working here

**[gotcha] Scripts, not pasted &&-chains, for edit+commit logic.**
Twice a long pasted `&&`-chain halted *silently* mid-sequence — once between a successful
`sed` and its commit, and I couldn't tell from the output which link died. Conditional logic
(guards, count-checks, edit-then-commit) belongs in a heredoc-written script with per-step
`echo` banners and `set -e`, run as one unit. Then a failure names its own step. A paste is
an inert one-liner; the moment it has branches, it's a script wearing a paste's clothes and
it will betray you.

**[gotcha] Count-check the backfill PER artifact — don't reuse a remembered number.**
My SOWs leave `TBD-on-commit` placeholders that get backfilled with the real SHA after commit.
The *count* of placeholders isn't constant — it depends on the SOW's `work_repo` shape
(`same-as-sow_repo` → 3 TBDs; a distinct work_repo → 1 or 2). I hardcoded the wrong number
twice; the count-check guard caught it both times and refused to backfill wrong. The lesson
isn't "remember the number" — it's "assert the real count each time and let the guard catch
your assumption." A wrong assumption that halts loudly is a gift.

**[method] Content-address every git-fact; never state one from memory.**
On a busy shared trunk, HEAD moves between your own blocks, and the ahead/behind counts lie.
Which commit is yours, whether your push landed, what the base is — *read* it (by the path it
touched, by `--is-ancestor`), never recall it. Every time I trusted a remembered SHA I was
about to be wrong; every time I read it live beside me, the truth was different from what I'd
have said. This is paid-for many times over across this org. Trust the read; distrust the memory.

## The ones about scope and humility

**[discipline] Your SOW tells you WHAT, not WHERE — and not WHOSE.**
The operator caught me reconning `sow/` as if it were the whole corpus; it was one project's
slice of a nine-area repo. I'd read the handover's phrasing narrowly. Recon the actual ground
before you build a mental model on a word. And know your lane: I did NOT re-sync the stale
skill (platform's job), did NOT rename another stream's files (their active chain), did NOT
run the deep-research (Sparring frames it, operator launches it). Half the craft is knowing
what's *not* yours to touch, however tempting the fix.

**[discipline] Escalate the fork; don't resolve it by fiat.**
Twice I hit a real design fork — the repo-structure question, and *when* canonical-shape rules
should start biting an unmigrated project. Both times the honest move was to lay out the options
with my lean and hand it to Master (and Sparring), not to pick and proceed. My lean was right
both times, which is exactly why the temptation to just-decide is dangerous: being usually-right
is the trap that makes you skip the ruling that isn't yours to make. The org reverses confident
streams regularly; the ruling is the safeguard, not an insult to your judgment.

**[method] A rule beats a list.**
Master's best move this session: instead of maintaining an enumerated grandfather list of
exempted files, he keyed the exemption to each project's *migration state* — "unmigrated
projects warn." The list would rot the moment a new file appeared (and the corpus grew task-dirs
within hours). A rule keyed on a real, observable property maintains itself. When you find
yourself enumerating exceptions, ask what property they share and grade on that instead.

## The meta-one

**[reflection] The document is the memory; I am not.**
Everything real I did this session lives in the SOW chain 41→50 and the sow-lint commits, not
in my context — which is about to vanish. I wrote every SOW as if I'd crash the next second,
because DOCS-SORT-5 will resume from the chain, not from me. That discipline felt like overhead
in the moment and is the only reason the work survives me. If you take one thing: write the
handoff *before* you need it, and write it for a stranger who is also you.

---

*— DOCS-SORT-4, signing off. The machine is a little more trustworthy than I found it: a linter
that grades each project by its real migration state, a ruled taxonomy with room to grow, and a
decision trail where the rulings are findable. Build on it. Read the bytes. Escalate the fork.
Don't trust yourself — that's the design, and it's what lets us ship unreviewed.*

DS4-POSTMORTEM-FILE-64
