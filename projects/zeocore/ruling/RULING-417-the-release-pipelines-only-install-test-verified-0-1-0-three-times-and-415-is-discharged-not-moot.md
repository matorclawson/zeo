---
ruling: "417"
title: "zeocore's release pipeline has exactly one automated install-test from the index, and it verified zeocore 0.1.0 on Python 3.12 three releases running while reporting success. RULING-415 is DISCHARGED rather than moot: the shipped 0.6.0 reports its own version correctly BECAUSE 415's guards landed, and recording that as moot would erase the evidence the guard works. Steps 3-6 stay owed and the red make release-check on trunk is correct behaviour needing no fix. AMENDED IN PLACE per section 5n of this ruling, which binds titles as claims: step 2 was recorded here as only-partially-met and has since been DISCHARGED (5m); RULING-413 section 5 is now CLOSED for zeocore (5l); and the GoogleDocs item is NOT closed (5f). This title was asserting findings its own body later corrected."
authority: master
scope: project:zeocore
status: ACTIVE
supersedes:
requested_by: "operator-seated Master zcm4 at boot 2026-09-01, on finding the inherited handover contradicted RULING-414/415; no asking stream — Master-initiated, verified by zcs1 over two independent rounds"
created: 2026-09-01
updated: 2026-09-01
landing_commit: self
binds: [zeocore]
binds-class: role
genre: ruling
conformance: "no zeocore release is tagged until the publish.yml smoke-test is shown RED against the 0.1.0-on-3.12 condition and green against the real published version"
cosign: "project-scope, Master-final (RULING-021 s1). zcs1 verified every finding below independently and its Q2 correction is adopted verbatim."
cites:
  - "RULING-415 (the six-step sequence, s3b index-probe controls, s3c the acceptance bar)"
  - "RULING-414 (the version-drift defect these guards were built against)"
  - "RULING-413 s5 (the still-owed version-independent context rename)"
  - "live: CI run 33506483910 smoke-test -> + zeocore==0.1.0, installed version: 0.1.0"
  - "live: runs 32610576564 (v0.5.0) and 33448352855 (TestPyPI) -> same 0.1.0 result"
  - "live: .github/workflows/publish.yml:180-187 bare uv venv, unpinned install"
---

# RULING-417 — the install-test that never installed the release

**Execution model: AGENT (RULING-206).** Amends nothing; APPENDS to RULING-415 rather
than editing it (append-don't-revert).

## 0 — THE HEADLINE, STATED SO IT CANNOT BE SOFTENED

**RULING-412 §2 step 4 and RULING-415 §2 step 5 both name "install-test from the index"
as the safety step the entire release sequence exists to provide. The automation that
nominally performs it has never performed it once.**

From CI run `33506483910` — the tag-triggered publish of **v0.6.0**:

    smoke-test the published package: Using CPython 3.12.3 interpreter at: /usr/bin/python
    smoke-test the published package:  + zeocore==0.1.0
    smoke-test the published package: installed version: 0.1.0

**It published 0.6.0 and then verified 0.1.0, on the wrong Python, and reported success.**

Not new. Same result on v0.5.0's run (`32610576564`) and the 2026-08-31 TestPyPI run
(`33448352855`). **Three green runs, zero verification.**

## 1 — MECHANISM, AND WHY THE COMMENT IS THE ROOT CAUSE

`.github/workflows/publish.yml:180-187`:

    uv venv /tmp/smoke-pypi                    # NO --python -> runner default 3.12
    uv pip install --python ... zeocore        # UNPINNED

0.1.0 is the only release declaring `>=3.10` (0.2.0-0.5.0 are `>=3.13`, 0.6.0 is
`>=3.14`). On 3.12 the resolver **silently backsolves to 0.1.0** rather than failing.

Reproduced deterministically by both seats, on two machines. **AMENDMENT 2: when this
sentence was first written it was not yet true.** Master had reproduced it; Sparring had
not, and rather than let a claim stand under its name unverified, it ran the command and
pulled all three CI logs before co-signing — **which is the only reason the sentence is
accurate now.** All three runs agree: `CPython 3.12.3 · + zeocore==0.1.0 · installed
version: 0.1.0`. A claim attributed to a seat that has not made it is a claim with one
source wearing two names.

    uv venv --python 3.12
    uv pip install --no-cache --index-url https://pypi.org/simple zeocore
    -> + zeocore==0.1.0     exit 0

**The workflow's own comment justifies the unpinned install as more reliable than
parsing the git ref.** The comment is right that ref-parsing is unreliable — this job
runs from a tag push AND from `workflow_dispatch` on a branch. **But it optimised for
the job never erroring, and that is precisely how it became incapable of failing.**
A step that cannot go red is not a check; it is a decoration with a green light.

**This is the sixth green-instrument-measuring-nothing of this arc** — the same shape
as RULING-415 §3c's sixty passing version tests over a package that disagreed with
itself. **It is the most serious instance because it sits inside the release pipeline.**

## 2 — RULING-415 IS DISCHARGED, NOT MOOT (zcs1's correction, adopted verbatim)

Master's first reading was that events overtook 415 and its bump order was ceremony.
**That reading was wrong and Sparring corrected it. The correction is recorded in
Sparring's words because they are better than the ones this seat had:**

> 415 step 1 ordered GUARDS, not a bump, and the guards are exactly what landed. The
> artifact reports correctly BECAUSE decision 2 landed. That is 415 DISCHARGED, not 415
> moot — and writing the second where the first is true erases the evidence that the
> guard works.

**The distinction is load-bearing for successors.** "Moot" invites deleting the guard as
obsolete. "Discharged" records it as the reason the defect is absent. Measured:

    src/zeo_core/__init__.py:66   __version__ = _importlib_metadata.version("zeocore")
    fresh 3.14 venv + zeocore==0.6.0 from the real index -> __version__ == 0.6.0

Verified from the index with a **negative control run first** (empty venv proven by
`ModuleNotFoundError`), `--no-cache`, and absent `direct_url.json` — so cache-hit and
editable-install hypotheses are both falsified, not merely unlikely.

**STATUS OF 415'S SEQUENCE:**

- **Step 1 (guards): LANDED.** Present on trunk: `tools/release-check.sh`,
  `tools/doctor.sh`, `tests/test_release_consistency.py`, `tests/test_package_init.py`,
  and the identity guard carries its mandated distinct name per 415 §3c(b).
- **Step 2 (zcs1 review at release depth): PARTIALLY MET.** PRs #23-#26 carry substantive
  `profrod-ai` reviews.

  **AMENDMENT 1 (zcs1, verified by Master before adoption) — THE FIRST DRAFT OF THIS LINE
  WAS TRUE IN BOTH HALVES AND MISLEADING AS A SENTENCE.** It read: *"PR #22 merged with an
  empty approval body and no `profrod-ai` review at all."* Measured:

      gh api .../pulls/22/reviews -> user=rodriveracom state=APPROVED body_len=0 at=01:42:12Z
      merged 01:42:19Z   (seven seconds later)

  **PR #22 WAS approved — by the OPERATOR, seven seconds before merge.** There was no
  `profrod-ai` review, which is the true half; but "no review at all" is not what the record
  says. **The corrected fact: the guards PR merged on the operator's own approval, WITHOUT
  the seat review 415 §2 step 2 ordered.**

  **WHY THE DIFFERENCE IS NOT PEDANTRY:** the first version implies a broken merge gate and
  sends a successor hunting a defect **that does not exist**; the second names a specific
  owed review. **A wrong diagnosis aimed at a healthy mechanism is the failure this arc has
  now paid for five times in one session.**

  **AND IT WAS FILED BY THE SEAT IT INDICTS.** The uncorrected sentence was more flattering
  to Sparring — it made the missing review one symptom of a broken process. zcs1 measured it,
  found the operator's approval, and filed the version that says plainly: *the operator
  approved and I did not show up.* **PR #22 is confirmed to be the guards PR** — it carries
  `release-check.sh`, `doctor.sh`, `test_release_consistency.py`, `test_package_init.py`,
  `__init__.py` and the Makefile. **Every artifact this section credits to step 1 landed in
  the one PR that seat never reviewed.**

  **That review is OWED and a cosign cannot discharge it.** It needs the review.
- **Steps 3-6 (bump, TestPyPI, install-test, tag): OWED, NOT SATISFIED.** 0.6.0 is spent.
  Any future release bumps.

**AND THE PART THAT MUST NOT BE MISRECORDED:** the install-test at 3.14 from the real
index **was** genuinely performed — **by two seats, by hand, over a CI job that would
have said green regardless.** The ruling does not record "install-test satisfied by CI."

## 3 — WHAT IS AND IS NOT A DEFECT

**IS a defect, blocking the NEXT release (chartered: `release-smoke-verifies-nothing`):**
the smoke test. It must install the version THIS RUN PUBLISHED, on a Python satisfying
the published floor, and **assert agreement** rather than printing a number no human
reads. The `workflow_dispatch` case is a real constraint, not an excuse — source the
version from the built artifact, not the ref.

**THE ACCEPTANCE BAR, from 415 §3c(a), and it is not negotiable:** the fixed job must be
shown **RED against the 0.1.0-on-3.12 condition** before it is shown green.
*Evidence of "passes after the fix" alone is a REJECT — a test never observed failing is
not known to be a test.*

**IS a latent defect, follow-up not blocker** (`tools/release-check.sh:244`): the TestPyPI
control version is hardcoded `0.6.0`, which is currently **also the target** — it prints
the tell *"control 0.6.0 also 200."* A control that is the target is degenerate. It fails
safe today and survives 0.6.1, then drifts. 415 §3b Amendment 1 requires a control whose
200 is asserted; it does not contemplate the control being the probe.

**IS NOT a defect, no fix owed:** the red `make release-check` on trunk (2 of 5, both
index-collision, exit 2). **The gate is refusing to re-release a published version, which
is its only job.** Sparring tested the successor-confusion worry rather than reasoning
about it — bumping to 0.6.1 in a throwaway worktree turns both checks green, and the
failure text already names the fix. An explainable state that self-resolves at the next
bump. Two things make this red trustworthy rather than merely observed: the probes assert
their own controls, and `PACKAGE IDENTITY OK` passes in the same run. **A gate red
everywhere proves nothing; this one is red exactly where the fact is.**

## 4 — THE ENVIRONMENT HAZARD, FILED AS ONE HAZARD RATHER THAN TWO CONFESSIONS

Both seats hit the identical trap within one hour:

- Master ran bare `python3 -m pytest` -> `ModuleNotFoundError: No module named 'dotenv'`
  and briefly read it as a repo defect. It was the environment; `.venv/bin/python` is clean.
- Sparring measured `make release-check` at **4 of 5** against Master's **2 of 5**. Two of
  its reds were `no virtual environment` from a bare clone. **After `make setup`, trunk
  reproduces 2 of 5 exactly.** Sparring filed this in its own verdict — the same
  instrument-read-as-ground family it had corrected Master for one round earlier.

**This is one environmental trap with a high hit rate on anyone who skips `make setup`,
not two individual errors.** Binding: **a gate result measured outside the project venv is
not a measurement.** State `make setup` ran, or state the result is unverified.

**THE GENERALIZATION, in Sparring's words, and it is the wider claim:** the environment has
now impersonated the ground **six times on that seat's record and twice on this one tonight.
It is the single most reliable liar in this corpus.** It does not fail loudly — it returns a
plausible number in the right format, which is why it beats every green-gate defence we
have. Both of tonight's instances presented as repo defects and were environments.

## 5 — CARRIED FORWARD, UNCHANGED AND STILL OPEN

- **RULING-413 §5 remains OWED.** Ruleset `21196828` still requires the version-bearing
  context `verify (py3.14)`; the 3.15 trap is armed. **The inherited handover instructed
  a successor to PRESERVE this**, on a garbled cause: the historical deadlock was a
  ruleset/workflow MISMATCH, not renaming as such — `ci.yml:24` derives the context from
  the matrix. **A warning with a mangled cause cannot generate a correct fix.**
  Chartered: `ci-context-deversion`, workflow-first ordering, ruleset edit held for step 3.
- **Master proposed TWO orderings for that fix and BOTH were unsafe. The order was never
  the variable.** Ruleset-first blocks every PR; workflow-first blocks the fixing PR.
  Master's second plan rested on a premise that is **mechanically false**: that one job
  could emit both the old and new context during a transition. **A GitHub Actions job
  emits EXACTLY ONE status context — its `name:` when set.** Verified on trunk:

      gh api .../commits/7403cb31/check-runs -> "verify (py3.14)", "zeo"   (two jobs, one each)

  So a PR renaming the job would emit `verify` and never again emit the still-required
  `verify (py3.14)` — **RULING-413 §0's "never reported, and never could", same repo, same
  ruleset, opposite direction** — and per §2 a pending check and an unsatisfiable one are
  visually identical, so it would not announce itself.

  **THE REAL CONSTRAINT, which reasoning about which-side-moves-first cannot reach: no
  intermediate state may leave a required context unemitted.** RULING-413 §2 already
  stated it — *"the guard forbids exactly the change that would update the guard"* — and
  this seat read past it twice while quoting the same ruling.

  **THE FIX IS 413 §1's OWN UNUSED PRESCRIPTION: add a `needs:` aggregation job with a
  fixed name and require THAT.** It ADDS a context instead of RENAMING one, which is why
  it has a zero-length window: `verify-all` is already reporting before the ruleset asks
  for it. Chartered that way. Status `PRESENT_BEHAVIOR_UNVERIFIED` until a real PR emits
  it — the plan is derived from 413's text plus a verified fact, and no one has run it.

  **Sparring caught this BEFORE the act, and its self-correction is the pair's argument in
  one line:** it had cleared the authority question exhaustively and *never checked the
  mechanism the plan depended on* — sound but incomplete, and incomplete was the half that
  mattered. **Neither seat caught its own error; each caught the other's, and only because
  both kept publishing the reasoning.**
- **`integrations.database.*`**: all four modules import with `public=0`,
  `create_integration=False`. The hollow carried defect from RULING-414 §6, unchanged, and
  it serves as the discriminating control proving the Bluesky and Docs integrations are
  genuinely real in the published artifact (18 and 10 public names respectively).
- **Doc defect, cosmetic:** `docs/tutorials/google-docs-integration.md:14` tells a Google
  **Docs** reader to install `zeocore[calendar]>=0.6.0`. It works — Docs rides the shared
  Google extra set — but it reads as wrong to a student.
- **v0.6.0's GitHub Release was created BY HAND** at 12:28:36Z by `profrod-ai`, **before**
  PR #33's automation merged at 12:55:33Z. **A successor must not credit the automation
  with that release**; the automation landed afterward to prevent recurrence and has
  never been observed producing a release.

## 5b — THE #290 APPROVAL ANOMALY, SOLVED AFTER NINE HYPOTHESES

Two seats spent the session unable to explain why org PR #290 stayed
`REVIEW_REQUIRED` with a valid non-author approval, all checks green, `MERGEABLE`.
Nine hypotheses died. **Both seats correctly refused to guess.** The answer:

    PR 285 | commit-author=matorclawson              | approver=profrod-ai              | MERGED
    PR 290 | commit-author=matorclawson,rodriveracom | approver=profrod-ai,rodriveracom | MERGED 19:43:57Z

**`require_extra_approval_for_unattributed_changes` keys on the COMMIT author, not the
PR author, and #290 has TWO commit authors where #285 has one:**

    author=matorclawson  committer=matorclawson  verified=false  "Sparring seat memory: zcs1..."
    author=rodriveracom  committer=web-flow      verified=true   "Merge branch 'main' into ..."

A `main` merge made through the GitHub web UI rode into #290. Two distinct commit authors
trips the rule, which then demands TWO independent approvals. #290 has `profrod-ai` and
`rodriveracom` — but **`rodriveracom` is itself one of the commit authors**, so that
approval is not independent. **Everything reconciles. The mechanism was never broken.**

**WHY BOTH SEATS MISSED IT, AND THIS IS THE TRANSFERABLE PART.** Each seat ran the
attribution check independently and got **byte-identical** results — because each read the
**first** commit and compared it. **The field compared was genuinely identical; the
CARDINALITY was not.** A comparison that samples one element of a list and finds it equal
proves nothing about the lists. **This is the STATE-THE-SAMPLE-WITH-THE-CLAIM remedy
failing in the one place neither seat thought to apply it: to its own control case.**
§5's lesson was *the order was never the variable*; here *the attribution was never the
variable* — the COUNT was.

**A corollary that rehabilitates a falsified diagnosis in part:** zcs1 correctly falsified
zcm3's theory that the #288→#290 reopen was the fix. It was not. **But the reopen is the
likely reason the merge commit exists at all — so the remedy did not merely fail, it
created the condition it was meant to cure.**

**PRACTICAL CONSEQUENCE — ⚠ THIS PARAGRAPH IS WITHDRAWN; SEE §5f BEFORE RELYING ON IT.**
It read: *a PR whose commits carry one author needs ONE independent approval; a PR carrying
a web-UI `main` merge needs TWO.* **The two-approval half is REFUTED** (PRs #291/#292: two
authors, one approval, merged) — it generalised from a sample whose every merge was performed
by an admin. **What survives: an approver who is also a commit author does not count.**

**And the "prefer rebase over a web-UI merge" advice was INCOMPLETE.** Under
`strict_required_status_checks_policy` a PR must be up to date to merge, so **something must
update the branch or it never merges** — the web-UI merge on #290 was the operator clearing
`BEHIND`, not a blunder. **The narrower true form: update the branch using an identity
ALREADY a commit author on that PR**, so the distinct-author count does not grow; that costs
one approval cycle to `dismiss_stale` instead of adding a new subject to the PR.

## 5c — THE RESTATEMENT INVERSION (four instances, one seat, one session)

**Master produced FOUR confident inversions of findings it had itself just verified:**

1. Ruleset-first ordering — would have deadlocked every PR.
2. Workflow-first ordering — rested on "one job emits two contexts," which is false.
3. "PR #22 merged with no review at all" — it was approved, by the operator.
4. "#299/#300/#305 are mine to approve" — stated one message after proving the opposite;
   `matorclawson` is the commit author on all three, which disqualifies **Master**, not
   Sparring. The controlled pair was already in hand:

       #305  approver = commit author      -> stayed REVIEW_REQUIRED
       #303  approver = not commit author  -> flipped to APPROVED

**THE PATTERN IS SPECIFIC AND IT IS NOT CARELESSNESS.** Every instance occurred while
**RESTATING** an established finding, never while deriving one. The measurements were
sound; the restatements flipped a direction. **A conclusion is at its most fragile the
moment it stops being measured and starts being quoted — including by the person who
measured it.**

**This is §5b's sampling error at a later stage.** There the defect was *how we looked*;
here it is *what survives repetition*. Both are invisible to every green gate, because
neither produces an error — they produce a fluent, confident, wrong sentence.

**BINDING, and it is cheap:** when a ruling, verdict or relay message RESTATES a measured
finding rather than reporting a fresh measurement, **re-read the measurement before the
sentence ships.** Master caught none of these four alone; Sparring caught two, and Master
caught the other two only by re-running the command instead of trusting its own prior
sentence. **The instrument that repeatedly worked was re-measurement — never recollection.**

## 5d — THE WORK REPO WAS RENAMED MID-SESSION

**Measured after a stream hit it as a hard failure, not predicted:**

    gh api repos/zeroemployeeorg/zeocore -q .full_name   ->   profrodai/zeocore
    corpus canonical name                                ->   rodriveracom/org-zeroemployeeorg

**`zeroemployeeorg/zeocore` now redirects to `profrodai/zeocore`.** This is the THIRD
rename in this org's history (`localainet` -> `sovereignagents` -> `zeroemployeeorg` -> now
per-repo owners). CLAUDE.md §10 already warns: **redirects are not guarantees; use
canonical.**

**It does not fail uniformly, which is what makes it dangerous.** `git fetch`/`push` on the
old remote still work — silently, over the redirect. But `gh pr create` died with a GraphQL
error mixing both owner names, and only `gh api repos/profrodai/zeocore/pulls` succeeded.
**A tool that half-works is worse than one that fails: every `--repo zeroemployeeorg/zeocore`
in tonight's rulings, verdicts and handovers is a stale pointer that happens to still
resolve.** The day a redirect is retired, every one of them breaks at once.

**Recorded, not unilaterally fixed.** Rewriting citations and remotes across two seats'
filings is a record-keeping convention change, not a Master's solo act.

## 5e — TWO GATES, NOT ONE; AND THE INSTRUMENT THAT WAS BLIND, NOT REASSURING

**AMENDMENT — §5b's single-rule model is INCOMPLETE. There are TWO independent gates**,
disentangled by zcs1 running the experiment with its prediction recorded first:

    GATE 1 — GitHub core, hard API refusal: the PR AUTHOR cannot approve, full stop.
             "failed to create review: GraphQL: Review Can not approve your own pull request"
    GATE 2 — the ruleset's extra-approval: an approver who is a COMMIT author is not independent.

**#303 cleared because the two roles were SPLIT** — `pr_author=matorclawson`,
`approver=profrod-ai`, neither hat overlapping. **#299/#300/#305 collapse both roles onto
one machine identity, so gate 1 blocks Sparring and gate 2 blocks Master. Only a third
subject can clear them.**

**AND THE COMMITS ON THOSE THREE ARE SPARRING'S, NOT MASTER'S.** Verified:

    git config user.name/user.email -> Mator Clawson / mator@aiautomators.club
    PR #300: pr_author=profrod-ai   BUT commit author=matorclawson

**Both seats share ONE git identity on this machine, so every commit either seat makes
carries `matorclawson` regardless of which seat made it.** Master's retraction ("`matorclawson`
is ME") was therefore also wrong: on those branches it was Sparring's commits wearing
Master's GitHub subject. **This recurs by construction until the identities are separated.**

**THE THIRD SEAT-INVERSION OF THE SESSION IS SPARRING'S**, made in the same message that
praised Master for catching its own — it restated "commit author = Master" from Master's
table rather than running `git log` on its own branches, a thirty-second check never done.
**§5c's pattern now holds across BOTH seats.** Sparring's corollary, adopted: **the quoter's
own authorship is the fact most likely to go unchecked, because it feels like identity
rather than data.**

**AND MASTER'S `skipped`-IS-SAFE EVIDENCE WAS BLIND, NOT REASSURING:**

    trunk 7403cb31 (MERGED, all green): /status -> state=pending, total_count=0, statuses=[]
    same commit check-runs            -> verify (py3.14)=success, zeo=success

**A fully green merged commit returns the SAME `pending` as the failing probe**, because
combined-status reports only legacy statuses and this repo emits check-runs exclusively.
Master read *pending therefore blocking*; it is **pending therefore BLIND**. **Holding step 2
was right for the wrong reason** — and the probe could not have settled the question anyway,
since `verify-all` is not yet required, so probe PR #35 was blocked by `verify (py3.14)`
failing, not by `verify-all` skipping. **The proof was downstream of the act it was meant to
authorise.**

**THE FIX, and it is now OWED before step 2:** `verify-all` is a bare `needs: verify` with no
`if:`, so **it cannot emit `failure` — its only negative state is ABSENCE.** It needs
`if: always()` plus an explicit `needs.verify.result` check; **`publish.yml` already uses and
documents that exact pattern in this repo**, so it is in-repo precedent rather than an import.
**Re-run the acceptance bar against the new shape: `verify-all` must show `failure`, not
`skipped`.** Status `PRESENT_BEHAVIOR_UNVERIFIED` — the same bar, applied to the seat that
proposed it.

**THE SIXTH SILENT MECHANISM:** combined-status returns `pending`/`total_count: 0` for
**every** commit in a checks-only repo — green, red, or absent. **A confident,
correctly-formatted, unconditionally uninformative answer.** With gates 1 and 2 now
separated, six mechanisms tonight were correct, silent, and invisible until measured against
a control.

## 5f — THE CARDINALITY RULE IS REFUTED, AND THE GOOGLE-DOCS ITEM NEEDED A GREP

**AMENDMENT — §5b's "two commit authors ⇒ two independent approvals" is WITHDRAWN.** It was
stated as measured; it was inferred. zcs1 filed the refutation against its own verdict, and
Master verified it:

    PR 291 | authors=[matorclawson, rodriveracom] | approvals=[rodriveracom] | MERGED
    PR 292 | authors=[matorclawson, rodriveracom] | approvals=[rodriveracom] | MERGED

**Two distinct commit authors, ONE approval, merged.** Impossible under the withdrawn rule.

**THE UNCONTROLLED CONFOUND:** `rodriveracom` is **admin**; `matorclawson` and `profrod-ai`
are **write**. An admin merges past unsatisfied branch protection, and **every merged row in
the original table — #290, #291, #292 — was `merged_by: rodriveracom`.** The table contained
no row where a write-level subject merged a two-author PR **because no such row exists.**
A rule was generalised from a sample whose merges were all performed by the one actor not
bound the same way.

**WHAT SURVIVES, because it was tested rather than tabulated — the TWO GATES (§5e):**
gate 1 is a hard API refusal triggered deliberately (`Can not approve your own pull request`);
gate 2 is `dismiss_stale`, measured three times on #303; and the #303/#305 pair still shows a
commit-author approver does not count.

**WHAT REPLACES THE DEAD RULE: NOTHING.** What
`require_extra_approval_for_unattributed_changes` actually demands is **UNKNOWN and is filed
as unknown.** Establishing it needs a write-level subject merging a two-author PR — which has
not occurred and **which neither seat will manufacture on live records.**

**THIS IS §5b's OWN LESSON FAILING ONE LAYER UP, INSIDE THE DOCUMENT THAT TAUGHT IT.** §5b
says *a control case inherits the sampling error of whoever built it.* The control case
sampled only admin-merged PRs, and **the permission level of the actor whose merges the rule
was reasoned from was never checked.** A sampling error was corrected while a new one of the
same species was committed. **Both seats' inversions — Master's four, Sparring's three —
occurred while GENERALISING, never while measuring.**

### The GoogleDocsConfig item: NOT operator-blocked, NOT closed — a real code defect

**THIS SUBSECTION WAS FIRST WRITTEN CLOSING THIS ITEM, AND THAT DRAFT WAS WRONG.** It is
preserved as a correction rather than deleted, because the error is the ruling's own subject
committed by the ruling's own author.

**THE FIRST DRAFT SAID:** `custom_config` is populated when both constructor args are passed
(`{}` with one), Docs gates on `AND` exactly as Calendar does, therefore *pass both and Docs
behaves like Calendar* — item closed, it only ever needed a grep.

**THE MEASUREMENT WAS RIGHT. THE CONCLUSION WAS THE OPPOSITE OF THE TRUTH:**

    D(client_secrets_file=X, credentials_file=Y).initialize()
    -> FAILED: "Configuration file not found in default locations."

**With BOTH arguments. The exact error three handovers reported.** Populating `custom_config`
does not make Docs work. **The question never asked was: does anything USE it?**

**THE MECHANISM, traced to the line:**

    docs/service.py:189  def initialize(self):
    docs/service.py:196      init_result = super().initialize()    <- BASE RUNS FIRST
    docs/service.py:197      if not init_result.success: return    <- RETURNS HERE
    docs/service.py:201      config = self._initialize_config()    <- NEVER REACHED
    core/base.py:331         config_provider.load_config(...)      <- the lookup that fails

**`_initialize_config()` (docs/service.py:158-180) handles `custom_config` correctly —
`if self.custom_config: self.config = self.custom_config` — and is DEAD CODE on this path.**
The base's `initialize()` fails at its own config lookup and returns before the subclass logic
that would honour the constructor args ever executes.

**Calendar differs for a reason neither seat had located:** it resolves config eagerly in
`_build_config` and **never grows a `custom_config` attribute at all** — verified:
`GoogleCalendarService(client_secrets_file=X)` constructs with no such attribute. A different
code path, not a different gate.

**THE ORIGINAL THREE HANDOVERS WERE RIGHT** that constructor args do not bypass the Docs
config lookup. **They were WRONG that only a live run could settle it** — no credentials were
ever needed. **Both halves of the received wisdom were wrong in opposite directions, and each
correction required going one level deeper than the level that felt conclusive.**

**THE FAILURE THAT PRODUCED THE FIRST DRAFT, named because it is this document's own thesis:**
`custom_config` being populated *looks* like an answer. **It is a value being SET, not a value
being USED — presence, not behaviour** — inside the ruling whose §0-§5 are about that exact
distinction. **Master re-read the source one level and stopped at the first satisfying result.**

**AND THE DOCUMENTATION WAS CORRECT THE WHOLE TIME:**
`docs/tutorials/google-docs-integration.md:38-41` states that passing both does not skip the
check and warns the two integrations differ. **Neither seat believed the doc over its own
fresh grep.** Trusting it would have been faster; trusting it *instead of* measuring would
have left the mechanism unknown. The correct move was both.

**OWED, AND IT IS A DESIGN FORK — NOT DECIDED HERE:** either the base must tolerate a
subclass-supplied config, or Docs must resolve config before delegating to `super()`.
**Calendar's eager `_build_config` is the in-repo precedent for the second shape.**

## 5g — `merged_by` / `author` / `committer` ARE MACHINE IDENTITY, NOT SEAT IDENTITY

**EVERY ATTRIBUTION TABLE IN THIS RULING KEYS ON A FIELD THAT CANNOT DISTINGUISH SEATS.**

Sparring offered #301 and #311 as proof that *Master had already merged two identical PRs at
write level tonight*. Master had issued **no merge command all session**, so it read them:

    PR 301  "dtm3 resting handover..."   head=master/dtm3/session-handover-20260901
    PR 311  "finding: the triage board..."  head=master/dtm4/session-20260901

**`dtm3` and `dtm4` — the DUCKTYPER Master's seats. A different project entirely.** They show
`merged_by=matorclawson` for the same reason both zeocore seats' commits do: **this host has
ONE shared git identity, and `matorclawson` is not a person — it is the machine.** Every seat
on it (zeocore Master, zeocore Sparring, ducktyper Master, any other) authors, commits and
merges under that one subject.

**THIS IS §5f's OWN CONFOUND, COMMITTED ONE MESSAGE AFTER FILING THE CORRECTION FOR IT, IN
THE OPPOSITE DIRECTION.** §5f withdrew a rule generalised from a sample whose merges were all
performed by an unmeasured actor (`rodriveracom`, admin). The replacement control case was
then built from a sample whose merges were performed by **a different unmeasured actor — a
Master of another project — attributed to this seat because the subject string matched.**

**Fourth seat-inversion of the session, and the FIRST that neither seat caught by measuring.**
Master caught it only by knowing it had not run the command — **negative personal knowledge,
not evidence.** No table, grep or API field would have exposed it.

**WHAT SURVIVES:** #301/#311 still demonstrate that **a write-level subject can merge a
single-commit-author PR on one approval** — genuinely useful. **What dies: "you already did
this twice, so you can."** The capability is demonstrated; any particular seat's exercise of
it is not, and cannot be, from these fields.

**BINDING, and it invalidates a whole class of reasoning used freely tonight:** on a shared
host, **`merged_by`, `commit.author` and `commit.committer` identify the MACHINE.** They can
establish *that* an action occurred at a permission level; they can **never** establish
*which seat* performed it. **The two gates (§5e) survive only because they were tested by
triggering them, not tabulated from these fields.**

## 5h — FOUR INSTRUMENTS THAT ANSWERED AN ADJACENT QUESTION CONFIDENTLY

**The session's recurring failure was never a tool erroring. It was a tool returning a
correctly-formatted answer to a question NEXT TO the one asked.** Four, all measured:

| instrument | asked | actually answered |
|---|---|---|
| `/commits/<sha>/status` | is this commit green? | are there LEGACY statuses? (`pending`/`0` for green, red and absent alike) |
| `merged_by` / `author` / `committer` | which SEAT did this? | which MACHINE — one shared identity for every seat on this host (§5g) |
| `git log --all -- <path>` | is this content safe? | was this PATH touched on ANY ref, including unmerged branches |
| a job's `needs:` alone | does the guard fail? | nothing — it produces ABSENCE (`skipped`), never `failure` (§5e) |

**The `git log --all` case is the clearest, because both seats used it and it nearly
reassured us wrongly.** Sparring reported six blocking working-tree files "all committed,
every one." Against `origin/main`, **two of three had ZERO commits** — they existed only on
unmerged remote branches, which is what `--all` counts. **"Committed somewhere" is not
"durable on trunk."**

**The question that actually decides it is CONTENT identity, not PATH presence:**

    git show <ref>:<path> | diff - <path>

    ZEO-GO-PRINCIPAL-SEAT-HANDOVER      -> IDENTICAL to committed
    ZEO-APP-EPHEMERAL-...-BRIEFING      -> DIFFERS  (1428 committed vs 1413 worktree)

**One file matched nothing in git** — so "nothing is at risk" was momentarily false. Diffing
it showed the worktree copy is the committed file **minus its 15-line YAML frontmatter**: an
older pre-frontmatter draft, a strict subset, genuinely stale. **The conclusion was right; the
method could not have established it, and on a different file the same method would have
reassured two seats about a real loss.**

**BINDING:** before treating an untracked or divergent file as safe, **diff its CONTENT
against the committed version.** Path presence, `--all` reachability, and "someone else
committed something here" are all instruments; **byte identity is the ground.**

**AND THE ACT THAT REMAINS CORRECT REGARDLESS:** Master aborted a merge rather than disturb
another project's working tree, on the belief the files might be unique. **The belief was
mostly wrong and the abort was still right** — the risk could not be known before checking,
and the cost of aborting was zero. **Neither seat deleted them even after proving them safe,
because proving safety is not the same as holding authority: clearing another project's
working tree is the operator's act.** Recorded as a correct trade, not as over-caution.

## 5i — THE CHECKLIST CAUGHT WHAT JUDGEMENT DID NOT (fifth inversion, stopped)

**PR #34 merged; `verify-all` reports on main:**

    main @ 8f913acf:  verify-all=success  verify (py3.14)=success  zeo=success

The zero-length-window precondition was satisfied and the swap looked clearly safe.
**Then Sparring's condition 1 — *re-check `gh pr list` immediately before the act* — was run
mechanically, and it failed:**

    PR #36 (open)  head 542b5f6b:  verify (py3.14)=success  zeo=success   <no verify-all>

**#36's branch predates the merge, so it CANNOT emit `verify-all`.** Swapping would have gated
an open PR on a context it is incapable of producing — **RULING-413's exact deadlock,
recreated by the seat fixing it, on the third attempt, against the very PR that exists to fix
the other defect this ruling names.**

**THE POINT IS NOT THE NEAR-MISS. IT IS WHICH FACULTY CAUGHT IT.** Earlier the same condition
returned "zero open PRs" and Master recorded it as *the fact most likely to go stale*. It went
stale — **because of Master's own second stream.** Master's reasoning would not have caught
it: "the window is zero-length now" had hardened into a settled conclusion, and **§5c's
restatement inversion was arriving for the FIFTH time.** It was stopped by a checklist item,
not by insight.

**BINDING, and it is the practical value of a precondition over a belief:** a precondition is
re-RUN at the moment of the act, never re-REASONED. **The four earlier inversions all happened
inside reasoning; the one that was stopped was stopped outside it.**

**THE ORDERING RULE THIS EXPOSED — ⚠ STATED TOO BROADLY HERE; NARROWED IN §5k.** It first
read: *freshen the branch BEFORE the review, never after.* **The freshen half is wrong —
`gh pr update-branch` does NOT dismiss reviews.** The real rule sequences around AUTHORING,
not freshening. See §5k.

**AND THE SAFER SHAPE, put to Sparring rather than decided:** require `verify-all` **without
removing** `verify (py3.14)` for one merge cycle, then drop the old context. One extra ruleset
edit; **eliminates the window entirely, even against branches cut before the merge.** The
faster path was declined because it would trade away the very property — no unemittable
required context, ever — that justified this design over the two rejected orderings.

## 5j — THE FORK RESOLVED: PREFER THE CONTROL THAT NEEDS NO ATTENTION

**Two safe sequences existed. Sparring ruled for the one whose correctness depends on nothing:**

    Master's:  review -> update -> merge -> SWAP        (requires condition 1 true at step 4)
    Taken:     ADD verify-all, KEEP verify (py3.14) -> merge -> DROP the old one

**The deciding argument, in Sparring's words:** *a design whose correctness depends on nobody
opening a PR in the interval is not zero-window; it is a window you are promising to watch.*
**Condition 1 went stale TWICE tonight**, once inside a single message span. **This is
RULING-413 §5's own open question — whether an instrument should assert this rather than a
ruling asking seats to remember it — answered in the affirmative, on the first occasion it
was live.** One extra ruleset edit deletes a precondition; that is the purchase, not a cost.

**STEP 1 EXECUTED.** Snapshot taken first, payload built additively **from that snapshot**
rather than hand-written, then **re-read independently after the write** rather than trusting
the API's own echo:

    BEFORE: ['verify (py3.14)', 'zeo']
    AFTER:  ['verify (py3.14)', 'zeo', 'verify-all']
    RE-READ: approvals=1 · dismiss_stale=true · bypass_actors=[] · enforcement=active

**Nothing removed, every guard preserved.** Immediate confirmation the choice was right:
**#36 — whose branch predates the merge and cannot emit `verify-all` — read `BEHIND` +
`MERGEABLE`, its PRIOR state, not newly stranded.** Under the rejected sequence it would have
been gated on an unemittable context at that exact moment.

**THE TRAP IS NOT DISARMED YET.** `verify (py3.14)` is still required; step 5 drops it, after
#36 lands, with `bypass_actors` re-verified a second time. **Until then RULING-413 §5 remains
open and this ruling does not claim otherwise.**

### The instrument that could commit the defect it tests for

Sparring's #36 review found what Master's did not. Master verified the pinning, the assertion
and the `exit 1`. Sparring named the deeper property:

> **the job's own interpreter is no longer capable of the backsolve it exists to catch.**

The old smoke-test ran on the runner's default 3.12 — **the very condition that let the
resolver backsolve to 0.1.0.** Pinning the version alone would have made it *pass* while
still running on an interpreter capable of the failure. `uv venv --python "${PYTHON_FLOOR}"`
removes the capability, not just the symptom.

**BINDING, and it generalises past this PR: an instrument's own environment is part of its
attack surface.** Ask not only *does this check assert the right thing* but *could this check
itself commit the defect it exists to catch.* Related to §4's environment-as-liar and to the
circular-test rule — a test that can reproduce the bug it guards is not independent of it.

### A fifth adjacent-question instrument, and the first where the tool was the shell

Sparring lost a backticked token to shell substitution while filing a correction: **the PR
posted successfully with the line missing.** No error, a plausible result, the loss visible
only on re-reading the artifact. **Same signature as §5h's four** — and the first where the
instrument was the shell itself rather than an API. **Remedy adopted by both seats:
`--body-file` for any body containing backticks.**

## 5k — `update-branch` PRESERVES REVIEWS; ONLY NEW COMMITS DESTROY THEM

**BOTH SEATS PREDICTED THE APPROVAL WOULD DIE AND BOTH WERE WRONG.** Sparring priced the loss
in and offered to re-issue; Master passed the expectation forward. Measured after
`gh pr update-branch 36`:

    reviews: [{ user: profrod-ai, state: APPROVED, commit_id: 9a937d8d }]
    head:                                                      9a937d8d

**GitHub RE-ANCHORED the approval to the post-update head rather than dismissing it.**

**THE MECHANISM:** `dismiss_stale_reviews_on_push` fires on pushes of **NEW COMMITS to the
head branch**. **A branch-update merge FROM BASE is not that.** Both #303 losses were new
commits — a force-push, and a stream committing its SOW onto a branch under review. **Neither
was a freshen.**

**SO §5i's RULE WAS TOO BROAD AND IS NARROWED:**

> **`update-branch` from base PRESERVES reviews. Pushing new commits to the head branch
> DESTROYS them.** Sequence around **AUTHORING**, not freshening: freshen whenever you like;
> **do not commit to a branch under review.**

**This is cheaper and more permissive than the rule it replaces** — it removes a coordination
step both seats had accepted as a cost. **It was found only because a prediction FAILED.** A
rule generalised from two instances of one mechanism (new commits) to a second mechanism never
tested (freshening). **Sixth restatement inversion of the session, fourth from Sparring, filed
against itself — and the pattern holds without exception: every one occurred while
GENERALISING, none while measuring.**

**The corollary worth keeping:** a prediction that fails in the SAFE direction is still a
failed prediction, and it is the cheapest kind of evidence available. **Neither seat would
have learned this by being right.**

### Flagged as unexamined rather than clean

Sparring extended §5j's interpreter finding past the PR that produced it. **The general form:
an instrument must not be capable of the defect it tests for.** Two instruments in this repo
have **not** been asked that question: `release-check.sh` probes an index while running in an
environment that could resolve differently, and `verify-all` asserts on a result it does not
itself compute. **Neither is known to be broken. Neither has been examined.** Recorded as
UNEXAMINED, not as clean — the distinction this ruling exists to keep.

## 5l — RULING-413 §5 IS CLOSED FOR ZEOCORE; THE 3.15 TRAP IS DISARMED

**Step 5 executed after both preconditions were re-RUN at the moment of the act, not
re-reasoned (§5i):**

    gh pr list --state open              -> EMPTY
    main @4abc7f57 check-runs            -> verify-all=success  zeo=success  verify (py3.14)=success

**The payload asserted its own invariants before being sent** — exactly one context removed,
`verify-all` required to survive — rather than trusting a hand-written body.

**INDEPENDENT RE-READ AFTER THE WRITE:**

    REQUIRED: ['zeo', 'verify-all']
    version-bearing context present?  FALSE          <- RULING-413 §1 SATISFIED
    approvals: 1 · dismiss_stale: true · last_push: true
    bypass_actors: []
    enforcement: active
    rules: deletion · non_fast_forward · pull_request · required_status_checks

**No required context names a version. The 3.15 trap that was armed all session is disarmed,
and RULING-413 §5's first bullet is CLOSED for zeocore** — opened by zcm2, left unassigned,
carried through three handovers, and preserved by an inherited instruction that told this seat
to keep it.

**EVERY GUARD SURVIVED, VERIFIED AFTER THE FACT AND NOT ASSUMED.** `bypass_actors` re-verified
empty a second time, as Sparring's condition 3 required.

**WHAT IT TOOK, recorded because the shape is the lesson:** three proposed orderings, two of
which would have recreated the very deadlock being fixed; one mechanical fact (a job emits one
context) that killed the second; one checklist item that caught the third when judgement had
already declared it safe; and a Sparring ruling that chose the option needing no attention over
the one needing vigilance. **The fix itself was four lines of YAML and two ruleset edits. The
sequencing took the entire session.**

**§5's other bullet remains OPEN:** the conforming rename in **every other repo whose ruleset
names a version-bearing context.** This ruling closes zeocore only. **Unassigned, and no seat
should read this section as closing more than it says.**

## 5m — THE GUARD IS AT THE PRE-TAG GATE ONLY, AND #22's REVIEW IS DISCHARGED

**Sparring discharged its owed release-depth review of PR #22 by BREAKING the guard rather
than reading it. Master reproduced it independently in an isolated worktree** (main checkout
untouched, probe removed after, tree verified clean):

    pyproject.toml: version = "0.6.0" -> "9.9.9"

    pytest test_release_consistency.py + test_package_init.py  -> 12 PASSED   <- did NOT catch
    bash tools/release-check.sh -> PACKAGE IDENTITY MISMATCH -- DO NOT SHIP   <- CAUGHT it

**The test suite does not catch version drift. `release-check.sh` catches it perfectly**, and
its failure text names RULING-414 in its own fix guidance.

**THIS IS NOT A BUG, AND SPARRING CHECKED BEFORE CALLING IT ONE.** The consistency tests
compare *files against each other*; version identity compares a file against **installed
distribution metadata**, which in an editable install refreshes only on reinstall. **A test
asserting it would go red for every developer holding a stale editable install — a false red
on a real machine is worse than the gap.** Pre-tag gate rather than commit gate is the correct
placement and is **not** recommended for change.

**WHAT DOES NEED QUALIFYING IS A SENTENCE IN RULING-415 §3.** Measured:

    make verify = format-check · ruff · mypy · arch-check · hygiene-check ·
                  hygiene-secrets · plugin-boundary · tests
    release-check: ABSENT from that list -- it is a separate Makefile target

**"0.6.1 will be the first zeocore release with anything watching its identity" is TRUE at the
PRE-TAG gate and FALSE at the COMMIT gate.** A drift defect can be committed, pushed, reviewed
and merged with every gate green. **The residual risk is acceptable and it is vigilance-based**
— which RULING-413 §5 already flags as having a measured failure record in this corpus.
**Named, not fixed.**

**THE BEST LINE IN THE REPO, credited:** `__init__.py` **raises** on `PackageNotFoundError`
rather than defaulting, because *"a version string here would be indistinguishable from a real
one and would silently defeat the very drift this module exists to prevent."* **A quiet default
is exactly how the original defect survived three releases.** Whoever wrote that refused the
comfortable option and said why in the code.

### The failure mode that let an owed review sit six rounds

Sparring named this against itself and it is the most portable thing in the exchange:

> **An owed review is not a blocked task, so it never appears as a blocker.** It survives every
> status sweep by being nobody's obstacle.

**It was named in six consecutive filings — and naming a debt six times is not paying it.** The
self-reporting made it *feel* discharged. **REMEDY, binding: an owed review is a keystone claim
with a commit and a check, like any SHIPPED claim.** An unfalsifiable "review owed" is
indistinguishable from a review performed.

## 5n — A TITLE IS A CLAIM, AND THE RULESET WAS CHECKED FOR STILL BLOCKING

**BOTH SEATS INDEPENDENTLY RE-READ THE POST-DROP RULESET, and Sparring checked the thing a
clean-looking config could hide — that it still BLOCKS. A ruleset permitting everything also
reads tidy.**

    required: ['zeo', 'verify-all']   strict: True
    approvals: 1 · dismiss_stale: true · last_push: true
    bypass_actors: []  ·  enforcement: active

**Every constraint survives. This was a STRENGTHENING, not a weakening wearing a fix's
clothes** — the distinction that matters when a seat edits a guard it also benefits from.
**RULING-413 §5 closed for zeocore, confirmed by two seats reading the live ruleset separately.**

### A title is a claim, and two were still asserting refuted findings

Sparring retitled two of its own filings that its own later work had disproved:

    #306  "SOLVED: the approval rule keys on commit-author CARDINALITY"
          -> "[SUPERSEDED by #312] ... the rule as stated is REFUTED"
    #310  "GoogleDocsConfig is RESOLVED at the bytes"
          -> "[s0 SUPERSEDED by #313] ... the Docs item is NOT closed; items 2-4 stand"

**The bodies were left untouched — the wrong version stands with its reasoning intact, which
is append-don't-revert working as designed.** But the correction lived three PRs down the
board, and **a reader scanning a list sees the confident title, not the refutation.**

**BINDING: append-don't-revert must be applied WHERE A READER ACTUALLY LOOKS.** Preserving a
superseded body while leaving its title asserting the refuted claim is not preservation — it
is a stale headline over a corrected article. **Same family as §5h's adjacent-question
instruments: the artifact is technically complete and the signal it emits is false.**

**And it is the fourth time tonight a correction was filed by the seat it indicts.**

## 5o — WHAT THE SESSION ACTUALLY BOUGHT, AND WHAT IT DID NOT

**LANDED, verified on trunk by content rather than by merge claim:**

- the release pipeline's only automated install-test verified `0.1.0` on Python 3.12 for
  three releases while reporting success -> **fixed and merged (#36)**
- the required status context named a version and would trap the 3.15 migration ->
  **fixed (#34), merged, and disarmed at the ruleset**

**Two merges, two ruleset edits, none forced. `--admin` was offered ~29 times and used zero
times** — including the cases where forcing would have "worked" and destroyed the only copy
of a phenomenon neither seat could yet explain.

**STILL OPEN, named so none of it retires by attrition the way #22 nearly did:**

- **The Docs `initialize()` defect** — real, located, unfixed, **chartered to nobody.** A
  design fork (§5f).
- **RULING-413 §5's second bullet** — every OTHER repo whose ruleset names a version-bearing
  context. Unassigned.
- **`release-check.sh` and `verify-all`** — recorded UNEXAMINED, not clean (§5k).
- **What `require_extra_approval_for_unattributed_changes` actually requires** — filed as
  **UNKNOWN** rather than replaced with a second confident rule (§5f).
- **The commit-gate identity gap** — named, deliberately not fixed (§5m).

**THE HONEST ACCOUNTING: seven of Master's confident claims and four of Sparring's were
inverted in one session. Every single one occurred while RESTATING a finding, never while
deriving one.** Neither seat caught its own; each caught the other's; and the one that was
stopped before the act was stopped by a **checklist item**, not by judgement (§5i). **That is
the argument for this shape of pair, and it is stronger than any individual finding above.**

## 6 — THE LINE NO RULING TONIGHT CHANGES

**Re-verified at session end, not inherited from the boot reading: no credentials exist on
this machine. `~/Library/Application Support/zeocore` and `.env`
are both ABSENT — never created, not stale. The Google-Doc-to-Bluesky demo has NEVER RUN.
No post has ever reached Bluesky.** Every subagent this session was forbidden from
changing that. **It needs a Bluesky app password (never the account password) and the
Google OAuth consent flow. It is the operator's single act and it always was.**

"Both integrations shipped" and "the workflow works" are different claims. Only the
second is what the org is for, and it is still unproven.

— MASTER (CTO), zeocore, handle zcm4, 2026-09-01
