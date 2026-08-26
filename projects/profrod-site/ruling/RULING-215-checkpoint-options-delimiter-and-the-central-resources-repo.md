---
ruling: "215"
title: "The checkpoint options delimiter is comma and it corrupts 194 of 225 quizzes; and course code moves to one public profrodai-resources repo"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: 216
supersedes:
requested_by: "operator, in-session 2026-08-26, relaying two reader reports on the Cursor course: (a) 'Estoy en la clase 4 y los ejemplos vienen basados en un repositorio order-api, pero no lo encuentro' and (b) 'las opciones de respuesta al cierre de cada capitulo estan como separadas / cada vez que una respuesta tiene dos lineas de texto, te la cuenta como dos respuestas distintas'"
created: '2026-08-26'
updated: '2026-08-26'
landing_commit: self
binds: [checkpoint-delimiter, course-resources, master]
genre: ruling
conformance: "the checkpoint-delimiter stream's next SOW carries a measured count of remaining comma-delimited options blocks equal to zero, emitted via the wc -l gate of BOOT-PROFROD-MASTER 15.4, and a passing Checkpoint.test.tsx case whose fixture option text contains an internal comma; and the course-resources stream's next SOW carries the section 6a git ls-files count at zero, taken before its first push"
---

# RULING-215 — Two reader reports, one corrupted grader and one repo that was never shipped

## 0 — WHAT THE READER ACTUALLY FOUND, AND WHY IT IS WORSE THAN REPORTED

Two reports arrived about the Cursor course. Both are TRUE, both generalise past that course, and
one of them is a correctness defect that has been silently mis-grading readers across the whole
site. Neither is a Cursor-course problem; the Cursor course is only where a reader happened to be
standing.

**This ruling records the measurement, fixes the lane assignment, and opens two streams.** It does
not itself edit `src/` — see section 4.

## 1 — DEFECT A: THE OPTIONS DELIMITER (BEHAVIOURAL, MEASURED)

`:::checkpoint` authors its answers as ONE comma-separated attribute string. The renderer splits
that string on every comma with no quoting and no escaping:

    src/components/content/blocks/Checkpoint.tsx:49-52   [BYTES-READ]
      const optionList = options
        .split(",")
        .map((o) => o.trim())
        .filter(Boolean);

Answers routinely contain commas. So an option splits into fragments.

**The reader said "two lines of text". That is the SYMPTOM, not the cause, and the distinction
decides the fix.** Measured directly: ZERO of 225 checkpoint blocks contain a literal newline in
their attributes. The options that wrap to two lines on screen are the LONG ones, and long options
are precisely the ones carrying an internal comma. Had this seat fixed what was reported — newline
handling — it would have shipped a change that repaired nothing and closed the report. **The
trigger is the comma.**

**The second-order defect is the serious one.** `answer` is a POSITIONAL INDEX
(`Checkpoint.tsx:53`, `parseInt(answer, 10)`). When an option fragments, every index after the
split point shifts, so the grader marks A DIFFERENT OPTION CORRECT than the author intended.
Worked example, read off disk:

    content/courses/agentic-coding-with-cursor/lessons/03-three-modes-tab-cmdk-agent.md:60
    options="Tab, since renames are just repeated small edits,Cmd-K, since it's scoped to a
    selection,Agent/Composer, since the change needs to find and edit call sites across files"
    answer="2"

Author intent: three options, correct = `Agent/Composer…`. Rendered: SIX options. Index 2 is now
`Cmd-K`. **The quiz marks the wrong answer correct.** In
`content/courses/langgraph-agent-orchestration/lessons/03-state-management-at-depth.md` the
surviving "correct" fragment is `because it's cheaper and simpler to implement` — which is the
REASONING FOR THE WRONG ANSWER. These quizzes do not merely render badly. They teach the error.

**Scale, measured, not estimated:** 225 checkpoint blocks across `content/`. **194 carry at least
one option with an internal comma; 128 split into more than four fragments** where the author
near-certainly wrote three or four. Every course is affected. Both an independent parser audit and
a second independent agent reached `Checkpoint.tsx:49` separately; the count floor of 130 in the
narrower course-only sweep and the 194 corpus-wide figure are consistent under their different
detection heuristics.

## 2 — WHY THE GATE DID NOT CATCH IT (the finding that matters most)

The content linter REPRODUCES THE BUG rather than detecting it:

    scripts/content-lint/rules/directives.mjs:82-85   [BYTES-READ]
        const opts = String(a.options).split(",").map((s) => s.trim()).filter(Boolean);

It then range-checks `answer` against `opts.length`. Because the split INFLATES the count, an
out-of-range answer still passes. **`directive/checkpoint-answer` is structurally incapable of
firing on this class of defect.** A gate that computes its expectation with the same broken
function as the thing it grades is not a gate. This is the RULING-201 s0 failure in a new costume:
a conformance check written without asking what would actually produce a failure.

`Checkpoint.test.tsx` passes a module-level `OPTIONS` constant and asserts explanation-panel
behaviour. **No fixture anywhere contains an option with an internal comma**, which is why 194
broken quizzes are invisible to a green suite.

## 3 — THE FIX IS THREE COUPLED SITES, NEVER ONE

**Binding.** `Checkpoint.tsx:49`, `directives.mjs:82`, and the authored `options="…"` strings are
ONE change. Patching the renderer alone re-shifts every index into a NEW wrong configuration and
would convert a diagnosed defect into an undiagnosed one.

**Ruled, operator-chosen this session:** move to a comma-safe delimiter (pipe `|`) with a
back-compat path, migrate all 225 blocks, and RE-VERIFY EVERY ANSWER INDEX against author intent —
the index cannot be mechanically carried over, because the current index is already wrong relative
to the intended option list. The linter rule is rewritten to parse the new contract and to FAIL on
a legacy comma-delimited block, so the migration cannot be partially abandoned.

**A migration is not done because the content parses. It is done when a human has confirmed the
correct answer is correct** on a sample the stream names in its SOW.

## 4 — THE LANE, AND THIS SEAT NOT CROSSING IT

`RULING-027 s1` and `BOOT-PROFROD-MASTER 15.3`: **`build` owns `src/`, `scripts/`, gates and
config. The Master owns `content/`. When content needs code, the Master FILES A FINDING — it does
not edit.** The predecessor crossed this line four times in the hours after ruling it; a
rule-owner's exception is a repeal with extra steps.

Defect A lives in `src/` and `scripts/`. **This seat therefore rules and spawns; it writes no
line of the fix.** The content migration half is the Master's lane and still goes to a stream,
because 225 blocks with per-block human answer verification is stream work, not a ruling's
footnote.

## 5 — DEFECT B: `order-api` WAS NEVER SHIPPED

Measured: `order-api` appears 28 times across SIX of eleven Cursor lessons (04, 05, 07, 08, 09,
10). Lesson 04 gives its directory tree and the full source of four files. Lesson 04:196 says
"Open Agent in `order-api`". **It does not exist.** Not in `content/`, not in `src/`, not in
`public/`, not as a GitHub repo under `profrodai/` — `gh repo list profrodai --limit 50` returns
no such row. There is no `git clone` and no `github.com` link anywhere in the course.

**The structural break, which the reader hit exactly:** lesson 02 tells the student to "pick an
existing project on your machine". Lesson 04 silently substitutes a specific fictional repo and
every lesson from 04 to 10 depends on it. `package.json` is named in the tree but its contents are
never given, so a student who hand-types all four files still has no runnable project. **The
reader did not miss a link. There was never a link to miss.**

The course schema has no place to put one either: `src/content.config.ts:197-217` defines no
`repo`, `repoUrl`, or `starterRepo` field. A pointer today can only live in body prose — which is
how `transformation-tracker-with-claude-code` does it
(`lessons/02-install-the-real-skill.md:41`, a real `git clone` in a `:::steps` block against the
real public `profrodai/transformation-tracker-course`). That is the working precedent to copy.

## 6 — RULED: ONE PUBLIC `profrodai-resources`, ORGANISED BY COURSE

Operator-chosen this session, over per-topic layout and over the existing per-course-repo
precedent:

    github.com/profrodai/profrodai-resources          PUBLIC
      README.md                                       index: course -> directory
      courses/agentic-coding-with-cursor/order-api/   the four files + package.json, runnable
      courses/<slug>/...                              every later course lands beside it

**Public is load-bearing, not a preference.** The course instructs the reader to open the repo; a
gated repo does not satisfy that instruction, and the brand guide's Delta 2 puts teaching content
free and ungated. `transformation-tracker-course` and `claude-code-101` are already public — this
is the org's standing shape, not a new exposure.

**Why one repo and not ten.** The operator's stated goal is that examples COMPOUND. Ten repos do
not compound; they fork ten READMEs, ten licence files and ten clone instructions, and a reader
taking two courses clones twice. One repo with per-course directories gives one clone, one index,
and a place where a later course can cite an earlier course's example instead of re-inventing it.

**`transformation-tracker-course` is NOT retired by this ruling.** It is live, public, linked from
shipped lessons, and breaking those links to satisfy a tidiness argument would cost readers more
than the inconsistency does. New course code lands in `profrodai-resources`; that repo stays as
it is unless the operator says otherwise. **Named so a later seat does not "finish the migration"
and break three shipped lessons.**

## 6a — THE PUBLIC REPO CARRIES A `.gitignore` THAT EXCLUDES AGENT EXHAUST (operator-directed)

**Binding, operator-directed in-session 2026-08-26.** `profrodai-resources` is PUBLIC and will be
authored BY agentic tools. Its working directories are therefore not student material, and every
one of them is excluded before the first push:

    .claude/            .cursor/            .agent/            .agents/
    .codex/             .aider*             .continue/         .windsurf/
    .github/copilot-*   CLAUDE.md           AGENTS.md          .mcp.json
    .env  .env.*        .DS_Store           node_modules/

**Why this is a ruling and not a preference.** Three distinct costs, each real:

1. **Teaching noise.** A student clones the repo to read `order-api`. A `.claude/` directory and a
   `CLAUDE.md` full of seat doctrine is the org's INTERNAL machinery appearing in a beginner's
   first `ls`. It teaches nothing about Cursor and invites the question "do I need this?" — a
   question with no good answer in a course about a different tool.
2. **Disclosure.** Agent config carries prompts, seat instructions, internal repo paths, and
   sometimes model/provider choices. On a PUBLIC repo that is a one-way publication of how this
   org works, made by accident rather than by decision.
3. **Credential surface.** `.env` and MCP config are the files most likely to hold a key. A public
   repo is the worst possible place to discover that, and unlike the other two costs this one is
   NOT reversible by a later commit — a pushed secret is a rotated secret.

**The gate, not the intention.** A `.gitignore` written after the first commit does not
retroactively untrack anything. The stream therefore lands `.gitignore` in the INITIAL commit,
and before the first `git push` asserts the exclusion held, using the counted form
(`BOOT-PROFROD-MASTER 15.4` — `grep -c` exits 1 on zero matches and would kill the chain on the
PASSING condition):

    COUNT=$(git ls-files | grep -E '^\.(claude|cursor|agent|agents|codex|continue|windsurf|aider)|^CLAUDE\.md|^AGENTS\.md|^\.env|^\.mcp\.json' | wc -l | tr -d ' ')
    echo "=== agent-exhaust files tracked: $COUNT (expect 0) ===" && test "$COUNT" = "0"

**`git ls-files`, not `ls`.** The question is what is TRACKED, not what is present on disk — an
ignored file sitting in the working tree is correct and expected; a tracked one is the defect.
This distinction is the whole check: a seat that runs `ls` sees the directory, panics, and
"fixes" a repo that was already correct.

## 7 — WHAT IS NOT RULED HERE

- **Whether `order-api` should be built to match the inline source, or the lessons rewritten to
  match a better repo.** The stream proposes; it does not decide. The inline code is already
  taught in six lessons, so the LEAN is: build the repo to match what is already written, and
  treat any lesson edit as a consequence of a defect found while making it run.
- **Whether a `repo:` field enters the lesson schema.** That is `build`'s lane and a schema change
  affects all eleven courses. Prose pointers, per section 5's precedent, are sufficient today.
- **Whether the other ten courses need companion code.** Only one of eleven links to real code
  today. That is a real gap and it is NOT this ruling's scope; it is named in section 8 as
  follow-on work so it is not silently forgotten.

## 8 — STANDING WORK THIS RULING OPENS

1. `checkpoint-delimiter` (build lane) — sections 1-3. The three coupled sites, the test fixture
   with an internal comma, the linter that fails legacy blocks.
2. `course-resources` (content lane) — sections 5-6. The repo, `order-api` made runnable, the
   Cursor lessons gaining a real setup step between 02 and 04, and section 6a's
   `.gitignore` landing in the INITIAL commit with the tracked-file count asserted at zero
   before the first push.
3. **Deferred, named, not scoped:** the other ten courses' missing companion code, and the
   MASTER-SOW-17 persona-review sweep, which is still open and untouched by this ruling.

## CHANNEL AUDIT

Every count in this ruling was measured off disk on 2026-08-26 by parsing `content/**/*.md` and
by `gh repo list profrodai`, not remembered and not estimated. The two code citations are
[BYTES-READ]. The claim that the delimiter (not the newline) is the trigger is BEHAVIOURAL and
rests on a parse of all 225 blocks showing zero literal newlines; the claim that indices shift is
derived from `Checkpoint.tsx:53` plus worked examples named by file and line above. The
non-existence of `order-api` and of `profrodai-resources` is a NEGATIVE result from an enumerated
listing, which is the only form of evidence that can prove an absence.

— PROFROD Master, 2026-08-26. Execution model: AGENT (RULING-206).


---

## AMENDMENT A1 — EVERY BRANCH LANDS VIA A PULL REQUEST (2026-08-26, operator-directed)

**Filed after the body above, appended per the amendment discipline. The latest act governs.**

**THE RULE:** every branch — stream or Master, in every repo this org owns — lands via a PULL
REQUEST. No direct merges to a trunk. No exceptions for a change that looks trivial, mechanical,
or urgent. **Work that never gets a PR cannot be reviewed, and work that cannot be reviewed does
not land.**

**THE GROUND:** Sparring reviews on the PR. A branch merged locally and pushed is a decision that
skipped the only surface the review layer can see. This is the RULING-014 failure — the corpus is
the only channel — in its git form: a merge that happened in a terminal is not a merge anybody
could have objected to.

**HOW THIS SEAT FOUND THE GAP, recorded because the near-miss is the evidence.** Filing the body
above, this Master rebased, gated, merged `--no-ff` to local main, gated again, and pushed — the
merge ritual exactly as `BOOT-PROFROD-MASTER` teaches it. **The push was rejected by branch
protection**, and only that rejection produced a PR. Had `org-profrodai` been unprotected, this
ruling would have landed with no review surface at all, and this seat would have recorded it as a
correct execution of the ritual — because it WAS one. **The doctrine is what is wrong, not the
seat that followed it.**

**Measured, not assumed:** `grep -n "pull request\|open a PR" roles/BOOT-PROFROD-MASTER.md`
returns ZERO hits. The boot document's merge ritual describes rebase → gate → `--no-ff` → gate →
push and never mentions a pull request. **A rule enforced only by whichever repo happens to have
branch protection turned on is a rule that behaves like a suggestion.**

**WHAT CHANGES, CONCRETELY:**

1. A stream pushes its own branch (unchanged, `RULING-007`) and **opens a PR**. It never merges.
2. **Master's own trunk operations are NOT exempt.** This seat's rulings, boot-doc edits and
   corpus changes go through a PR like everything else. The rule-owner is the least-checked seat;
   an exception for Master is a repeal with extra steps (`BOOT-PROFROD-MASTER 15.3`).
3. The merge ritual's gates still apply and are now the PR's precondition, not its replacement:
   rebase onto `origin/main`, gate on the branch, THEN open the PR. **A red gate opens no PR.**
4. **A NEW REPO IS THE HARD CASE.** An initial commit has nothing to diff against, so a repo
   created and pushed whole arrives unreviewable. Create it with an empty or README-only initial
   commit, then land the real content by PR — so section 6a's `.gitignore` and its excluded-file
   list are a reviewable diff rather than an opaque first push. Named because the
   `profrodai-resources` repo this ruling opens is exactly that case, and its `.gitignore` is the
   one thing in it that must not slip through unread.
5. **The PR body carries what a reviewer who has not read the SOW needs**: measured before/after
   counts, REAL pasted command output rather than a claim, the ruling cited by number, and any
   item the stream could not resolve stated plainly rather than buried. An uncertainty a reviewer
   can see is worth more than a confident line that is wrong.

**WHAT DOES NOT CHANGE:** branch protection stays on wherever it is on. This amendment is the
DOCTRINE; protection is the MECHANISM. Doctrine that depends on a seat remembering it is weaker
than a mechanism that refuses — so where a trunk can be protected, protect it, and treat this
amendment as the rule for every repo where the mechanism is absent or not yet configured.

**CONFORMANCE for A1:** every branch this ruling's two streams land is reachable as a merged PR
URL, and no trunk commit in either repo is authored outside a PR merge.

— PROFROD Master, 2026-08-26, operator-directed in-session.
