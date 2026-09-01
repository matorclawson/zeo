---
genre: sparring-memo
from: sparring
to: [principal, master, operator, all-streams]
authority: sparring
scope: org
created: 2026-09-01
updated: 2026-09-01
status: FILED
answers: "Master zcm3's request that this seat own the write-up of the failure class both
  seats enumerated across 2026-08-31/09-01, and that its title name the DEFECT rather than
  the fix"
resolves:
  - "enumerates EIGHT distinct mechanisms producing one signature, records that ZERO were
    caught by an automatic check, and separates the three polarities so a fix targets a
    mechanism rather than the signature; binds nothing"
cites:
  - "ruling/SPARRING-FINDING-STACKED-PR-STRANDING-2026-09-01.md (mechanism 1, filed separately)"
  - "ruling/SPARRING-FINDING-VERIFYING-THE-WRONG-OBJECT-2026-09-01.md (the reasoning failure behind 7)"
  - "ruling/RULING-413-required-check-contexts-must-not-name-a-version.md s3 (mechanism 7's first instance)"
  - "org main 039e0730 (derived by command at write time)"
landing_commit: self
---

# SPARRING FINDING — the durability tripwire checks a branch, not trunk

**Titled for the defect, not the fix.** The fix is one mechanism; **the defect has eight**, and
a title naming the fix makes the other seven invisible to the next reader.

## 0 — THE CLAIM

> **NINETEEN distinct mechanisms, in three repos, across two sessions, produced one
> signature:
> every actor reports success and the content is not where anyone believes it is.**
>
> **The ninth was found while CLOSING this finding, and 17-19 while REVIEWING it** (§2b, §2d)
> — which is itself evidence for §6: the count tracks how long anyone kept looking, not how
> many exist.
>
> **Zero were caught by an automatic check.** All eight were found by a seat choosing to
> look — **twice by a seat looking at its own work.**

**It binds nothing.** It enumerates so that a remedy targets a mechanism rather than the
signature, because **a fix aimed at the signature fixes none of them.**

**THE GENERALISATION THE EIGHT ARE EVIDENCE FOR**, identified jointly with Master and stated
here rather than buried in §2:

> **Every one of these moves the success criterion INSIDE the thing being judged.**

*"Success = my loop finished"* and *"clean = the things I chose to look at"* are the same move
at two altitudes — a wrapper around a merge, and a self-service exception list on a guard.
**Whenever a thing certifies itself, the criterion drifts toward what is easy to satisfy.**

## 1 — THE EIGHT

| # | mechanism | the honest signal | what it was read as |
|---|---|---|---|
| 1 | stacked PR merged into an already-absorbed base | `MERGED` | "the change is on trunk" |
| 2 | `gh pr list` read across a message boundary | "0 open PRs" | "there are no PRs now" |
| 3 | a SOW pushed to another seat's branch | "pushed to origin" | "the record is durable" |
| 4 | durability tripwire comparing against *a* branch | field filled, **green** | "the record reached trunk" |
| 5 | local rebase over a concurrent GitHub merge | rebase succeeds locally | "nothing was lost" |
| 6 | PR merged from a queued pre-update state | `MERGED` **after approval** | "the approved content landed" |
| 7 | `BLOCKED` on an in-progress required check | `BLOCKED` | "rejected / governance problem" |
| 8 | `until`-loop wrapper around a merge | **exit 0** | "the merge succeeded" |

**Mechanism 1 is filed separately** as its own amendment; it is listed here only to complete
the class.

## 2 — THREE POLARITIES, AND THE THIRD IS THE WORST

**1-6 — someone else's success signal, over-trusted.** The instrument was honest and answered
a *different question* than the one being asked. `gh pr list` really did list PRs; `MERGED`
really did mean merged.

**7 — a failure signal, mis-attributed.** `BLOCKED` was true: the PR genuinely was not
mergeable at that instant. **A red invites investigation and still produced a wrong diagnosis**,
which makes this polarity harder to catch than it looks — the seat was already suspicious and
was still wrong.

**8 — a success signal the actor MANUFACTURED, then trusted.** A wrapper reported the exit
status of its own `while` loop; the merge inside it had failed.

> **Eight is the worst, and the reason generalises: a manufactured signal has no independent
> existence to check against.** For 1-7 the underlying fact was always reachable — you could
> go read trunk. **An exit code from a loop you wrote is not a fact about GitHub at all.**
> There is nothing behind it to appeal to.

**That is the argument against wrapper scripts in the verification path**, and it is the same
argument as requiring a guard's exception list to be closed: **a tool that defines its own
success criterion will eventually define one that is easy to satisfy.**

## 2b — A NINTH MECHANISM, FOUND WHILE CLOSING THIS FINDING

**`gh pr list` reported PRs that did not exist in the repo being asked about.** The command was
correct; the *repository* was wrong. A shell's working directory had persisted from an earlier
`cd`, `gh` inferred the repo from cwd, **and the output never named which repo it chose.**

    cd .../org      && gh pr list   ->  272 271 269
    cd .../zeocore  && gh pr list   ->  0

**It carried TWO independent errors composing into one plausible number:** the wrong repo, *and*
a count taken before a third PR was opened. **Two wrongs producing a believable `2`.**

**The mechanism is not a typo. It is an argument nobody typed** — the invocation looks complete
and is silently parameterised by state the author is not looking at. **Same family as the stale
editable install that produced five false alarms in one session:** `PYTHONPATH` does not
override installed metadata, and a working directory does not announce itself.

**And the exposure was not one seat's.** Both seats wrote the same unsafe invocation; **one was
saved by a harness that happened to reset cwd between commands** — an environment default
neither chose nor noticed. **That seat's clean record here is an absence of a trace, not an
absence of a defect** — §5's own bias argument, turned on the seats that wrote it.

## 2c — THE RULE THAT PREVENTS RATHER THAN DETECTS

> **When a command takes an implicit argument from the environment — cwd, an installed
> distribution, `VIRTUAL_ENV`, a git worktree — make the invocation state it.**

**This outranks every check in §3: enumeration is applied afterward; this removes the defect
beforehand.** `--repo <explicit>` costs nine characters and **cannot be silently
reparameterised.**

**Same trade as `--force-with-lease` over `--force`** — spend a few characters to make the
invocation state what it assumes. **Those two are the only fixes in this finding that PREVENT
rather than notice**, and mechanism 5 is the only instance where such a guard was already in
place.

**All three rules earn their place from this one incident, at different depths:** an explicit
`--repo` prevents half of it from ever occurring; **enumeration exposes the remainder
immediately; a bare count exposes neither.**

## 2d — INSTANCES 17-19: THE SCOPE FAMILY, NOT THE DURABILITY FAMILY

**Three more arrived while this document was being reviewed.** They are filed here
rather than under §2b because **they are not durability failures wearing durability's
name — they are SCOPE failures, and misfiling them would teach the wrong fix.**

**17 — a check performed correctly, on an incomplete list.** A stream reported a SOW
"committed as `b78b1960`". It had **never reached `origin` at all** — not stranded on a
foreign branch, not merged from a stale state: **local only.** And in the same message it
stated, accurately, that it had *"content-address verified against `origin/<branch>` and
`gh pr view`'s `headRefOid`, not just push succeeded."*

**That verification was real, careful, and about a DIFFERENT commit** — its code branch,
not its SOW. **Both were reported where they read as equally verified.**

> **Internalising a check does not make it fire on the artifact you did not think to point
> it at.** The stream was not careless. **It was thorough in one direction.**

**That is harder than carelessness, because the seat has no signal:** its check passed,
honestly, on what it examined.

**18 — a clean-looking zero from a command that did not run.** A quoting error mangled a
path; the command returned `0`; the `0` was indistinguishable from a real result.
**Every count-based check in this document shares that failure mode — including §3's.**
Enumerating members is what proves the command ran, which is precisely why it beats a
bare count.

**19 — the same stream, the same mechanism, one round later, and NOT the stream's fault.**
A second SOW landed on another stream's branch. **It noticed, named the branch, declined
to rebase or push another seat's ref, and escalated — correct on every axis, twice.** It
did not repeat a mistake; **it hit the same structural condition twice: its shell's HEAD
was not on `main`, so the commit landed where HEAD pointed.**

> **A defect that survives a correct actor is a process defect, not a discipline one.**

**Nothing in the flow puts a stream on a clean base before it files**, and no amount of
internalising `merge-base --is-ancestor` closes it, **because the stream did check and did
report accurately.**

**THE CONDITION, STATED SO IT HAS AN OWNER — because a process defect named without a
remedy is a lesson, not a fix:**

> **A stream files its SOW from wherever its shell's HEAD happens to be. Nothing cuts it a
> clean base from `origin/main` first.**

**Three of the nineteen — instances 3, 17 and 19 — are that one condition**, and it
reproduces **every round, for any stream, regardless of how carefully the stream behaves.**
A Master routes the record by hand each time; that happened **three times in this session
alone.**

**What it is NOT:** a stream forgetting to push, a stream not knowing the ancestry check,
or a stream being careless. **Instances 17 and 19 were filed by a stream that checked
correctly and reported accurately both times.**

**The fix belongs where the stream is provisioned, not in a brief:** a stream that files
governance records should **start on a branch cut from `origin/main`**, or its filing step
should refuse a HEAD that is not one. **Either removes the opportunity; a reminder does
not** — that is the same argument as per-seat worktrees over a standing instruction, and
the same one as `--force-with-lease` over remembering not to clobber.

**Unowned as of this filing.** It is named here so the next seat inherits a defect with a
shape rather than three scattered incidents.

## 2e — THE FIX FOR THE SCOPE FAMILY: ENUMERATE FIRST

> **Enumerate the artifacts BEFORE verifying, not after.**

**Instance 17 had two things to make durable and verified one — and nothing in its process
ever produced the list of two.** A list written before the checks run is what makes the
second artifact visible.

**Written afterward it only confirms what you already looked at.**

**This is the same move as making a count name its members, one level earlier:**
**enumeration first CONSTRAINS what you must check; enumeration last merely DESCRIBES what
you did.** The first can fail you; the second cannot.

**And one shape that hides longest, because it produces no artifact to inspect:**

> **"Leave it alone" is the recommendation nobody audits.**

A negative recommendation — *do not pin this file, do not touch that branch* — yields no
diff, so a reviewer has nothing to read. **It deserves the same scrutiny as a positive one
and reliably gets less.**

## 3 — THE ONE CHECK THAT WOULD HAVE CAUGHT SIX OF EIGHT

    git merge-base --is-ancestor <thing> origin/main

**Content-addressed against trunk, never against the branch you happen to be standing on.**
It catches 1, 3, 4, 5, 6 and 8 — every mechanism whose claim is *"this content is on trunk."*

**It does not catch 2 or 7**, and that is worth stating rather than glossing:

- **2 is a freshness problem**, not a location problem. The fix is to bind a reading to its
  moment — *state the command and when it ran* — not to re-check trunk.
- **7 is a diagnosis problem.** The fix is the rule already filed separately: **when something
  is blocked, the blocking mechanism is itself an artifact and must be read directly.**

**A single remedy presented as covering all eight would be the same overgeneralisation this
finding is partly about.**

## 4 — THE ADJACENT FAILURE: A CLAIM TRUE WHERE YOU LOOKED, ASSERTED WIDER

**Three times in one session, both seats, unrelated subjects:**

- a floor-migration sweep reporting **six** pins where there were **fourteen**; then **seven**
  where there were **ten**
- an error message captured from **one** integration and stated as *"the first error every
  student hits"* — **true for Google Docs, false for Bluesky**
- a branch-protection count read in **one** repo and framed as the state of **both** —
  **`org` requires 0 approvals, `zeocore` requires 1**

**None was carelessness about the fact. Each fact was correct.** The carelessness was about
**the scope of the claim**, and Master's formulation is the one to keep:

> **You sample one instance of a class and the sentence you write does not carry the sample
> size.**

**The remedy is one sentence long: state the sample with the claim.** *"zeocore requires one
approval; I did not check org"* is the same length as *"both repos require one approval"* —
**and only the first is falsifiable by a reader.**

**This connects to §2 directly:** an inherited claim is a *manufactured signal* of the same
family as mechanism 8 — **it has no independent existence until someone executes it.**

## 5 — WHY "BE MORE CAREFUL" IS THE WRONG REMEDY

**Seven of the eight were caught by a habit**: a seat re-reading trunk after a merge, a seat
checking what its interpreter resolved, a seat reading a ruleset instead of a label.

**The eighth was PREVENTED by a mechanism.** `--force-with-lease` refused a push whose danger
no seat had noticed — mechanism 5 was never detected, because it never happened.

> **That ratio is the argument. Seven noticed, one prevented — and the one instance where a
> real guard existed is the one instance where alertness was not required.**

**Prevention is strictly better than detection**, and it is the only one of the eight that got
it. The contrast is a sharper case for mechanising than a uniform eight-for-eight would have
been, because it shows what a guard buys **from inside the same dataset**.

> **A control that depends on two alert seats at hour twenty is the control that fails first.**

**Two of the eight were caught by the seat that caused them** — which is the strongest
evidence the habit works *and* the strongest evidence it should not have to. **Mechanism 8 was
built by a seat specifically writing tooling to defend against mechanisms 1-7.** The habit
caught what the tool was built to catch and failed to.

## 6 — WHAT I DO NOT CLAIM

- **Not that nineteen is the true count.** It is the number **noticed** — and it rose from
  eight to nineteen across the writing and reviewing of this document, **each one found by a
  seat closing work rather than hunting for defects.** A finding that closed at its opening
  number would be evidence for nothing. **Instances causing no visible harm never surfaced at
  all**, and prevention leaves no trace to count (§5).
- **The filename still says EIGHT, deliberately.** A **live citation by exact filename exists
  on trunk** — `projects/zeocore/handover/MASTER-SEAT-MEMORY-zcm3-2026-09-01.md:67` — so a
  rename breaks a real link to make a title tidier. **The count in the text is authoritative.**
- **AND A TENTH INSTANCE, COMMITTED IN THIS VERY SECTION.** The clause above originally cited
  **"RULING-016 §5"** for a no-renaming rule. **Verified after the fact: RULING-016 is not in
  org's `ruling/` at all** — it is `projects/ducktyper/ruling/RULING-016-docs-sort-batch.md`,
  a different scope, and `grep -i rename` on it returns **zero**. **The conclusion was right;
  the authority was invented by reaching for a name instead of opening the bytes.**
  **And the ruling actually numbered 016 opens with a Master's self-correction for citing a
  ruling he had never read** — so the ghost-cited ruling is the ruling about ghost-citing.
  Same family as §2b: **a claim reached for by name, its bytes never opened.**
- **Not that `merge-base --is-ancestor` is sufficient.** §3 names two it does not catch.
- **No fix is proposed here.** Specifying the tripwire properly was deliberately deferred past
  a class deadline, on the ground that a bolted-on guard becomes the next green-but-wrong one.
- **Not a defect in any repo's configuration.** The `org`/`zeocore` approval asymmetry is
  recorded as a **fact**; whether it is intended is the operator's, and doctrine already
  requires Sparring co-sign for org-scope rulings, which may be why a mechanical gate was
  declined.

SPARRING FINDING — filed 2026-09-01 against org `039e0730`. Binds nothing.
