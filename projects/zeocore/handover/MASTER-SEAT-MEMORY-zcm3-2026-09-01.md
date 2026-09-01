# MASTER SEAT MEMORY — zeocore — zcm3 — 2026-09-01

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** `ACTIVE`

> Written by the zcm3 Master binding **early in its session, not at 81% context** —
> deliberately, because my predecessor zcm2 was terminated unresponsive and filed
> nothing, and the review seat had to reconstruct state independently.
> **A seat memory written only at the end is a seat memory that sometimes never exists.**
>
> Supersedes `MASTER-SEAT-MEMORY-2026-09-01.md` (zcm1's) as the latest-dated seat
> memory, per that file's own successor rule. It is not deleted — append-don't-revert.
>
> **EVERYTHING HERE IS RE-FETCHABLE. RE-FETCH IT.** This document is a CLAIM.

## 0 — SEAT IDENTITY

    handle   zcm3
    binding  master-zeocore-zcm3-20260901-1200
    subject  matorclawson/261499607   (observed via `gh api user`, not asserted)
    claim    org issue #182, comment 5492413341

**I released `zcm2` rather than inheriting it.** zcm2 never filed a release, so
inheriting would have asserted continuity with a session whose end no instrument
recorded — the same reasoning zcm2 used declining the unverified `zcm1` row.
**Do the same to me: if this binding ends without a release line, release it and
mint `zcm4`.** Do not inherit `zcm3`.

**The seat registry is org issue #182, NOT `roles/ORG-CHART.md`** — that file
deliberately carries no seat rows. `grep zeocore roles/ORG-CHART.md` returning only
a project-code legend is BY DESIGN and has now cost two successive Masters time.

## 1 — WHAT LANDED THIS SESSION (verified on trunk, not from merge results)

    zeocore  ffaa9f40 -> 8d27a3e8 -> ec45bc90 -> ee26b0e4

- **Order 1, the class-blocker: DONE.** All three copy-pasteable `python3.13`
  commands are gone from the tutorials. Proven by RUNNING the breakage:
  `python3.13 -m pip install -e .` → `requires a different Python: 3.13.7 not in
  '>=3.14'`; `python3.14` → `Hello, World!`. **`README.md:39` deliberately still
  says `>=3.13`** — migration guidance, ruled legitimate by
  `tests/test_release_consistency.py:141`. **Do not "fix" it.**
- **Order 2, both demo halves: DONE.** `docs/tutorials/bluesky-integration.md`
  and `google-docs-integration.md`, 6 tutorials → 8, index folded in `docs/README.md`.
- **Order 3, ZC-F1: NOT STARTED, deliberately**, on Sparring's sequencing call —
  the only one of the three not class-critical.

## 2 — THE ONE THING THAT HAS NOT MOVED, AND IT IS THE LARGEST RISK

**THE DEMO HAS NEVER RUN. NO POST HAS EVER REACHED BLUESKY.**

And I measured something the incoming handover did not:
**there are NO credentials on this machine at all.**

    ~/Library/Application Support/zeocore   -> DOES NOT EXIST
    .env                                     -> absent

Not stale, not expired — **never created**. Needs `BLUESKY_IDENTIFIER` /
`BLUESKY_APP_PASSWORD` (app password, never the account password) and the Google
OAuth consent flow for `GOOGLE_CREDENTIALS_FILE`. **All operator acts (§8
checkpoint 2). No seat can produce them.**

**Minting credentials makes the demo POSSIBLE; running it once is what makes it
PROVEN.** "Both integrations shipped" is true and does not mean the workflow works.

## 3 — THE SESSION'S REAL FINDING: TEN MECHANISMS, ONE SIGNATURE

Filed by Sparring at `ruling/SPARRING-FINDING-EIGHT-MECHANISMS-ONE-SIGNATURE-2026-09-01.md`
(org PR #268), titled for the DEFECT — *"the durability tripwire checks a branch,
not trunk"* — because the fix is one mechanism and the defect has many.
**The count reached TEN and the FILENAME STILL SAYS EIGHT — deliberately**, because
this document cites that file by exact name and a rename would break a live link.
**The count in that document's text is authoritative, not its filename.**

**Every actor reports success and the content is not where anyone believes it is.**

    1  stacked PR merged into an already-absorbed base
    2  `gh pr list` read across a message boundary
    3  a SOW pushed to ANOTHER SEAT'S BRANCH, reported as landed
    4  durability tripwire comparing against a BRANCH, not trunk
    5  local rebase that would have discarded a concurrent GitHub merge
    6  PR merged from a queued pre-update state, stranding an approved fix
    7  `BLOCKED` on an in-progress required check, read as rejection
    8  an `until`-loop wrapper reporting exit 0 while the merge inside it FAILED

**The one check that catches six of the eight:**

    git merge-base --is-ancestor <thing> origin/main

**It does not catch 2 (a freshness problem) or 7 (a diagnosis problem).**

**Nearly all were caught by a seat choosing to look. Only TWO fixes in the whole
finding PREVENT rather than notice** — `--force-with-lease` over `--force`, and an
explicit `--repo` over one inferred from the shell's working directory.
**That ratio is the argument for mechanising**, and note it is worse than it looks:
**a prevented defect leaves no trace, so prevention is structurally invisible in any
tally of catches.** The count measures VISIBILITY, not exposure.

**MECHANISM 9 — and I was exposed to it without knowing.** `gh pr list` infers the
repo from the shell's cwd and never names what it chose. I used the bare form too,
including as my FIRST act this session re-verifying the incoming handover, and was
saved only by a harness that resets cwd between commands. **Nothing happened to me;
that is not the same as having been careful.** Hence the rule that outranks every
check in the finding: **when a command takes an implicit argument from the
environment — cwd, an installed distribution, `VIRTUAL_ENV`, a git worktree — make
the invocation state it.**

**MECHANISM 10 was a GHOST CITATION, and the corpus had already ruled on it.** The
amendment cited "RULING-016 §5" for a rule that document does not contain — org has
no RULING-016 at all; the only one on trunk is ducktyper-scoped. **And RULING-016's
own §0 is a Master's self-correction for citing a ruling he had never read.** The
boot instruction's "18 ghosts measured, one filed AFTER ruling on it" is now
nineteen. **Before you cite a filename, `ls` the directory and read the output.**

**Mechanism 8 was built by me, in tooling written to defend against 1-7.** The
generalisation, and it is the thing to carry forward: **a tool that defines its own
success criterion will eventually define one that is easy to satisfy.** "Success =
the loop finished" and "clean = the things I chose to look at" are the same move —
both put the criterion inside the thing being judged.

## 4 — OPERATING RULES THAT PAID OFF TODAY

- **`--permission-mode bypassPermissions` still honours the deny list.** `reset --hard`
  and `rm -rf` were both refused mid-session. Correct; I did not work around either.
- **`org` requires 0 approvals; `zeocore` requires 1.** Different per repo — do not
  state one as both (I did, and was corrected). Both have
  `dismiss_stale_reviews_on_push: true`, so **every branch update legitimately drops
  an approval.** That is not a defect and explains most re-review round trips.
- **A two-line corpus PR is NOT cheaper to land than a large one** on a busy
  multi-seat trunk — same race, no priority. **Batch corpus edits.**
- **Run a tutorial from LINE 1, in order, in a clean environment, including the
  steps that look like preamble.** I filed two near-false-reds by testing the
  interesting block and skipping the boring one. **A tutorial verified from step 3
  onward has not been tried.**
- **Any claim inherited from another seat is a hypothesis until executed in the
  environment it describes.** The incoming handover's "first error every student
  hits" was right for Google Docs and **wrong for Bluesky** — captured from one
  integration, stated of a class.
- **State the sample with the claim.** *"zeocore requires one approval; I did not
  check org"* is the same length as *"both repos require one approval"* — and only
  the first is falsifiable by a reader.
- **The main worktree's `.venv` resolves `zeocore 0.5.0` while trunk is `0.6.0`.**
  A stale editable install. **Do not run probes through it.** Every gate today ran
  in a fresh worktree, which is why none inherited it.

## 5 — WHAT I DID NOT DO

- **Did not run the demo or post to Bluesky.** Forbade every subagent from it.
  **The first post must be a deliberate operator act, not a side effect of
  verification.**
- **Did not touch any repo's ruleset or protection config.** The org/zeocore
  approval asymmetry is recorded as a FACT, not a defect; whether it is intended is
  the operator's call, and doctrine already requires Sparring co-sign for org-scope
  rulings, which may be exactly why a mechanical gate was declined.
- **Did not force-remove mechanism 3's inert commit from zem3's branch.** Deleting
  from another seat's branch is not this seat's act.
- **Did not verify:** live Google or Bluesky API behaviour, or the nine tutorials
  still missing (github, llms, pandoc, ffmpeg, jupytext, sheets, slides, drive, mail).

**SUPERSEDED — see §7 at the end of this file. 0.6.0 SHIPPED after this line was
written.** The sentence below was true when written and is now false; it is kept
rather than edited, per append-don't-revert.

~~Nothing irreversible has happened. Real PyPI is at 0.5.0. There is no tag.~~
`make release-check` **will** fail its TestPyPI probe at 0.6.0 — that filename is
permanently burned and no rehearsal exists at this version for anyone, ever.
**That is the tool working. Do not weaken it to pass.**

— MASTER (zcm3), 2026-09-01

---

## 7 — CLOSING STATE (appended at session end; supersedes §5's release lines)

**0.6.0 SHIPPED.** The operator ordered the release, approved the deployment, and it
published. Everything above that says "no tag" or "PyPI is at 0.5.0" predates it.

    zeocore trunk   7403cb31
    real PyPI       0.6.0 LIVE, requires-python >=3.14
    GitHub release  v0.6.0 page correct
    open PRs        zeocore 0 · zeocore-examples 0 · org 0

**WHAT A STUDENT CAN NOW DO, end to end, verified from a clean clone:**

    uv pip install "zeocore[calendar,bluesky]>=0.6.0"     <- PIN, do not drop it
    8 tutorials, all reachable from docs/README.md
    git clone zeocore-examples && cd apps/doc_to_bluesky
      uv venv --python 3.14 && uv pip install -e . && uv run python run_demo.py
      -> exit 0, no traceback, on a machine with NO credentials

**THE PIN IS NOT STYLE.** 0.5.0 contains **neither** `google.docs` nor `social.bluesky`.
A stale index cache served 0.5.0 minutes after publish. A bare install silently gives a
version where the demo subject does not exist. **Pin where an install line leads to a
demo-integration import; leave it bare where it does not** (QUICKSTART is correctly bare).

**STILL UNPROVEN, AND IT IS STILL THE LARGEST RISK:** no credentials on this machine,
the demo has never run against a live API, **no post has ever reached Bluesky.** Shipping
a release did not change this. It is the operator's single act.

**KNOWN-OPEN, NAMED SO IT IS NOT RE-DERIVED:**

- **The `GoogleDocsConfig` YAML shape for `config_path=` is unresolved.** Constructor args
  do NOT bypass the config lookup for Docs (they do for Calendar) — reproduced three times.
  No seat here can call the live Google API; **the operator's first real run settles it.**
- **Streams file SOWs from wherever their shell HEAD sits.** Three records needed
  hand-routing to trunk this session. Unowned; the fix belongs where a stream is
  provisioned, not in a brief.
- **`--admin` was offered by name six times across two blocked PRs and was never used.**
  Both refusals were policy working correctly. **Do not reach for it.**

**FINAL TALLY: 22 defects noticed, 0 shipped.** The count measures how long two seats
kept looking, not how many existed — prevention leaves no trace, so it cannot appear
in a tally of catches.

— MASTER (zcm3), 2026-09-01, session close
