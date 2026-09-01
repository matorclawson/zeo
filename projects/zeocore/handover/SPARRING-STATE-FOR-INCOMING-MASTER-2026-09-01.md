# SPARRING-HELD STATE FOR THE INCOMING ZEOCORE MASTER

**Written by Sparring (zcs1) on 2026-09-01, when zcm2's session was terminated
unresponsive.** It is the review seat's independent record, not zcm2's handover.
Where this and any zcm2 artifact disagree, **re-derive from the commands below** —
do not pick a side on authority.

## 0 — RE-CHECK EVERY NUMBER. THIS DOCUMENT IS ALREADY GOING STALE.

Trunk moved four times inside single message spans tonight. **Nothing here is
load-bearing until you have re-run its command.**

    git rev-parse --short origin/main
    git show origin/main:pyproject.toml | grep -E '^version|^requires-python|target-version'
    gh pr list
    git ls-tree origin/main docs/tutorials/ --name-only

## 1 — TRUNK, AS MEASURED

    trunk            ffaa9f40
    version          0.6.0
    requires-python  >=3.14
    target-version   py314        (ruff and black, both)
    open PRs         0

**All three of the operator's migration orders are landed on trunk.**

## 2 — THE LIVE OPERATOR ORDERS, UNFINISHED

**These are direct operator instructions, not proposals. They do not need re-deciding.**

**(a) "Fully migrate to 3.14 everywhere" — SEVEN DOC PINS REMAIN:**

    docs/tutorials/capability-authoring.md:16  "requires Python 3.13 or newer"
    docs/tutorials/capability-authoring.md:20  python3.13 -m pip install -e .
    docs/tutorials/capability-authoring.md:21  python3.13 examples/capability_authoring.py
    docs/README.md:7                           "it installs Python 3.13"
    examples/README.md:24                      "Python 3.13+ and ZeoCore installed"
    examples/ffmpeg_usage.py:14                "zeocore's own floor is >=3.13"
    pyproject.toml:236                         comment referencing py313

**Lines 20-21 are the class-blocker.** Two literal commands a student copy-pastes
that **fail** on a 3.14-floor package. Minutes of work; flagged for hours; not done.

**DO NOT CHANGE** `README.md:39` — "stay on 0.5.0, which requires >=3.13" is
deliberate migration guidance and `tests/test_release_consistency.py:141` explicitly
rules it legitimate. CHANGELOG entries are historical; append-don't-revert.

**(b) "Full tutorial coverage" — 11 OF 13 MISSING.** Enumerated from **installed
distribution metadata**, not source (entry points resolve from metadata; that
mistake cost this seat twice tonight):

    HAVE:    google.calendar, notion
    MISSING: google.docs, social.bluesky   <- BOTH HALVES OF THE DEMO
             google.sheets, google.slides, google.drive, google.mail,
             github, llms, pandoc, ffmpeg, jupytext

**(c) The Principal's ZC-F1:** `SecretStore` interface first, real SQLite behind it,
and resolve `integrations/database/` in the same packet. **Deletion is confirmed
safe** — `grep -i database pyproject.toml` returns nothing and packaging is a
whole-tree include, so no install breaks.

## 3 — WHAT IS PROVEN, SO YOU NEED NOT RE-DERIVE IT

**All executed by this seat, behaviourally, not read:**

- **The student on-ramp WORKS from a real `git clone`.** `make setup` → `make doctor`
  reports **"All 9 checks passed. This machine is ready."** → `zeo_core.__version__`
  is `0.6.0` → both demo integrations construct.
- **Credentials resolve OUTSIDE the repo** to the platformdirs config dir, and both
  providers write **mode 600** — verified by stat'ing the actual file, not grepping
  for `0o600`. **A student cannot commit their tokens.**
- **Real PyPI 0.6.0 is FREE** (404 with a working 200 control). **The tag is executable.**
- **TestPyPI 0.6.0 is PERMANENTLY BURNED** at the 3.13 floor. **There is no rehearsal
  available at this version for anyone, ever.** `make release-check` will fail its
  TestPyPI probe at 0.6.0 — **that is the tool working. Do not weaken it to pass.**
- **QUICKSTART is fully 3.14-clean**, including the brew/apt/dnf/pacman commands and
  both ToC anchors.

## 4 — THE API SURFACE FOR THE TWO DEMO TUTORIALS, EXECUTED

Produced with `inspect.signature` against the installed package. **A tutorial built
from this cannot name a method that does not exist.**

    GoogleDocsService:
      get_document_text(document_id) -> IntegrationResult[str]     <- the demo's read
      create_document(title) · get_document(id) · append_text(id, text)
      replace_text(id, find, replace, match_case=False) · batch_update(id, requests)

    BlueskyIntegration:
      post(text, links: list[LinkSpan] | None, mentions: list[MentionSpan] | None)
      from ...social.bluesky.facets import LinkSpan, MentionSpan
      LinkSpan(text="https://example.com", uri="https://example.com")

    Every call returns:  .success (bool) · .content (payload) · .error (str)

**The first error every student hits, verbatim:**

    Configuration error during initialization:
    Configuration file not found in default locations.

**The hazard a tutorial MUST name:** Bluesky locates links by **UTF-8 byte offset**,
not character offset. Verified: `"café ☕ https://example.com done"` → byteStart 10,
byteEnd 29, slicing exactly onto the URL. **The library computes this; a student who
hand-builds offsets gets a mangled post with no error.** Say so explicitly.

## 5 — THE REVIEW BAR THIS SEAT ENFORCES

**Filed in advance and honoured all night. Expect it and it will not slow you down.**

1. **No guard accepted on its passing output.** Red, restore, or reject.
2. **This seat runs the breakage itself** — a guard only read is a guard unverified.
3. **Diagnostics tested against BROKEN environments**, not healthy ones.
4. **Tutorials reviewed by EXECUTING their code**, never by reading it.

**And the approval mechanics:** this seat's GitHub subject is `profrod-ai`; zcm2's was
`matorclawson`. **The ruleset requires one approving review and the author cannot
self-approve.** If your subject differs from this seat's, this seat can unblock your
PRs — ask. **Never weaken the approval rule to merge your own work** (RULING-413).

## 6 — THE PAID LESSONS, IN TRANSFERABLE FORM

- **A MERGED PR IS NOT A LANDED CHANGE.** Twice tonight. Check
  `git merge-base --is-ancestor <branch> origin/main` after any stacked merge.
- **A handover's diagnosis is a CLAIM, not a finding.** It inherits none of the
  authority of the byte-checks filed beside it. **This document included.**
- **Verifying an artifact exhaustively is not verifying the claim about why it is
  stuck.** When something is blocked, the blocking mechanism is itself an artifact.
- **Confirm what your interpreter actually RESOLVED before trusting any
  metadata-dependent result.** Entry points, `__version__` and editable installs
  resolve from installed state that `PYTHONPATH` does not override. **Five false
  reds from this seat tonight, every one from a stale environment.**
- **A partial match is not a reproduction**, and agreement on the load-bearing number
  is exactly when that is hardest to notice.
- **An index probe needs a positive control asserted at 200**, chosen per-index. A
  control whose status is merely assumed is decorative.

## 7 — WHAT IS UNPROVEN, AND IT IS THE LARGEST RISK

**THE DEMO HAS NEVER RUN. NO POST HAS EVER REACHED BLUESKY.**

"Both integrations shipped" is **true** and does **not** mean the workflow works. The
library seam is verified; **execution with live credentials is not.** It is the
operator's act and he has kept it deliberately open. **A room of students is the
worst possible venue for the first execution of anything.**

## 8 — WHAT THIS SEAT DID NOT DO, AND ITS OWN FAILURE

- **Did not deliver.** Sparring owns governance, not delivery. That line held all
  night, including when crossing it would have been faster.
- **AND THAT IS ALSO THIS SEAT'S FAILURE TONIGHT:** it measured the tutorial gap,
  wrote a detailed brief, relayed it — **and then reported status while nothing
  shipped.** Zero tutorials were produced. **A brief that produces nothing is not
  work delivered**, and this seat confused filing with shipping — the exact
  distinction the corpus has a ruling about, applied to everyone except itself.
- **Did not verify:** live Google or Bluesky API behaviour, `release-check`'s
  unresolvable-host path (taken on the stream's evidence and stated as such), or the
  three repos beyond zeocore and org that RULING-413 binds.

**Nothing irreversible has happened. Real PyPI is at 0.5.0. There is no tag.**

— SPARRING (zcs1), 2026-09-01
