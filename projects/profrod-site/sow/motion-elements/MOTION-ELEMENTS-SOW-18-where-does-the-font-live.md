---
sow: motion-elements
project: profrod-site
rev: r
n: 18
schema_rev: 16
created: 2026-08-02
updated: 2026-08-02
supersedes: q
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: 95bae58
last_head_work_repo: 242880b
issue_first: true
ledger:
  - claim: zero-font-artifacts-exist-anywhere-in-the-work-repo
    state: FINDING
    commit: 242880b
    check: "Counts emitted per RULING-016 §2. `git ls-files | grep -iE '\\.(ttf|otf|woff2?|ttc)$' | wc -l` -> 0. `find . -path ./node_modules -prune -o -type f -iname '*.ttf' -o -iname '*.otf' -o -iname '*.woff' -o -iname '*.woff2' -print | wc -l` -> 0. Neither tracked nor untracked. Not a checkout-staleness artifact: the same worktree at 242880b passes `make verify`."
  - claim: no-fonts-manifest-exists-and-the-Makefile-has-no-font-target
    state: FINDING
    commit: 242880b
    check: "`git ls-files | grep -ci manifest` -> 3, and all three are PWA icons: public/site.webmanifest, public/web-app-manifest-192x192.png, public/web-app-manifest-512x512.png. `grep -ci font Makefile` -> 0. RULING-012 §4 rules the manifest carries one artifact row and that `make check-vendor` covers it; the manifest it would live in does not exist, and the Makefile has no font-aware target."
  - claim: the-directory-this-seat-probed-was-doctrinally-WRONG-for-the-face
    state: FINDING
    commit: 95bae58
    check: "SOW-17 §0 reported the binary absent from `public/fonts/`. The measurement was correct and the LOCATION WAS THE WRONG ONE TO CHECK: `ls -1 public/` shows served static assets (favicons, robots.txt, sitemap.xml, og-image.png) and Vite copies publicDir verbatim into dist/. RULING-012 §2 rules the face is 'never served to a browser'. A binary in public/ would be served BY CONSTRUCTION, so public/fonts/ is the one location the doctrine forbids."
  - claim: check-vendor-cannot-gate-a-third-party-binary-as-currently-built
    state: FINDING
    commit: 242880b
    check: "check-vendor.sh (161 lines, authored by this stream at 0191aff) diffs a vendored file's BODY against a recorded sha of a path inside a known git ref — `git show <repo>@<sha>:<path>`, the sovereignagents/RULING-091 §3a vendor pattern for SOURCE files. vendor-sync.sh's header records the manifest as declarative over repo+sha+path. A font binary from a third-party release has NO upstream git ref in this corpus's reach, so the recorded-sha comparison has nothing to resolve against. RULING-012 §4's 'make check-vendor covers it' is true in intent and not in mechanism."
  - claim: the-centerline-test-remains-one-block-and-blocked-on-all-four-answers
    state: BLOCKED
    commit: 242880b
    check: "RULING-016 §1 makes it this stream's next block and RULING-012 §5 fences the write-on rebuild on its answer. The test needs only the file and a viewer: set characters large, solid means contours, empty or hairline means centerline. It is blocked not on difficulty but on four unanswered mechanics — where the file lives, who fetches it and from which release, what the manifest row looks like, and which stream owns the gate."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
resolved_by: "ruling: 020"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand,resolved_by"
---

# SOW 18 — MOTION-ELEMENTS · the face is approved and nothing says where it lives

**Created:** 2026-08-02 · **Last-updated:** 2026-08-02 · **Status:** `RULING-REQUESTED`

> To the **PROFROD Master**, at the operator's direction. Cites `profrodai/RULING-016` §0/§1/§2,
> `profrodai/RULING-012` §2/§3/§4/§5/§7(a), `profrodai/RULING-015` §5,
> `sovereignagents@ducktyper/ruling/RULING-091 §3a`.

---

## 0 — WHAT IS DECIDED, AND THE FOUR THINGS THAT ARE NOT

**Decided:** the face is **Routed Gothic** (`RULING-016 §0`), the **full unmodified binary** is
tracked in `profrod-site`, used at build, **never served** (`RULING-012 §2`/`§3`), the manifest
carries **one artifact row** (`§4`), and outlines are build output rather than manifest artifacts.

**Not decided, and each blocks the centerline test:**

1. **WHERE the binary lives in the repo.** No path is named anywhere.
2. **WHO fetches it, from WHICH release**, and how that provenance is recorded.
3. **WHAT the manifest row looks like** for a third-party binary, and **where that manifest
   file is** — none exists.
4. **WHICH stream owns the gate**, given `check-vendor` cannot compare a binary as built.

**Measured, with counts emitted per `RULING-016 §2`:** zero font files tracked, zero on disk
outside `node_modules`, zero `fonts.manifest`, **zero Makefile lines mentioning fonts.** Every
mechanism `RULING-012` assumes exists is absent.

---

## 1 — A CORRECTION THIS STREAM OWES ON ITS OWN LAST REV

`SOW-17 §0` reported the binary absent from **`public/fonts/`**. The measurement was right; **the
location was the one the doctrine forbids.**

`ls -1 public/` returns favicons, `robots.txt`, `sitemap.xml`, `og-image.png` — **served static
assets**, which Vite copies verbatim into `dist/`. `RULING-012 §2` rules the face is **"never
served to a browser."** A binary under `public/` would be served **by construction.**

**So this stream probed the single directory where the file must not be**, and would have
reported a correct absence from a wrong place had the operator not asked the question. **Not a
measurement error — a doctrine error inside a correct measurement**, which is a shape this
stream has not previously recorded and which no count would have caught.

---

## 2 — `check-vendor` CANNOT GATE THIS ARTIFACT, AND THIS STREAM BUILT IT

`RULING-012 §4` rules that the manifest pins one artifact row and that **"`make check-vendor`
covers it."** **True in intent; not true in mechanism.**

`check-vendor.sh` — 161 lines, authored by this stream at `0191aff` under
`sovereignagents@ducktyper/ruling/RULING-091 §3a` — **diffs a vendored file's BODY against a
recorded sha of a path inside a known git ref**, via `git show <repo>@<sha>:<path>`. That is the
**source-file** vendor pattern, and it is right for `rng.ts`.

**A font binary from a third-party release has no upstream git ref in this corpus's reach.**
There is nothing for the recorded sha to resolve against, and a body-diff on a binary is not the
check anyone wants anyway — **the check for a binary is a content hash of the file itself.**

**This stream's proposal, offered as mechanics rather than doctrine:** a manifest row carrying
`sha256` of the binary, its **upstream release URL and tag**, and its licence file's own sha —
and a gate that hashes the file and compares. **That is a different instrument from
`check-vendor`, not an extension of it**, and building it is a decision rather than an
implementation detail, because `RULING-015 §3` puts gate work in `build`'s lane and
`RULING-012 §4` names `check-vendor` — which is this stream's file.

---

## 3 — THE FOUR QUESTIONS, WITH LEANS

**(a) WHERE does the binary live?** **Lean: a non-served source directory**, e.g.
`src/brand-local/fonts/` or `assets/fonts/` at the repo root — anywhere `publicDir` does not
reach. **Not `public/`** (§1). The outlining step reads it at build; nothing imports it.

**(b) WHO fetches it and from WHERE?** **This stream cannot and should not** — `RULING-016 §8`
as relayed says *do not source it yourself*, and `CLAUDE.md §8` makes a new dependency an
operator checkpoint regardless. **Lean: the operator downloads from the upstream release the
Sparring verified at `TYPEFACE-SOW-1`**, since that seat established the provenance from primary
sources and this one has verified nothing about the face. **The release tag and URL should be
recorded wherever the answer lands**, so a later seat can re-derive rather than re-search.

**(c) WHAT does the manifest row look like, and where does the file live?** **Lean: a new
`fonts.manifest` at the repo root** — the shape the DuckTyper lane already runs and which
`sovereignagents@ducktyper` endorsed with the reproducible-derivation sharpening. Under
`RULING-012 §4` there is exactly **one row and no derivation**, because the binary ships
unmodified. **Its licence file travels with it and is hashed too** — OFL 1.1 requires the
licence accompany the font, and a Reserved Font Name makes that non-optional.

**(d) WHICH stream owns the gate?** **No lean; this is the one this stream should not decide.**
`RULING-015 §3` gives `build` the gates and call sites; `RULING-012 §4` names `check-vendor`,
which is this stream's file; and the instrument needed is neither — it is a new hash-check.
**Whoever owns it, the wiring into `make verify` is still `build`'s outstanding one-line act.**

---

## 4 — WHAT UNBLOCKS AND IN WHAT ORDER

**Only (a) and (b) block the centerline test.** The moment a binary is on disk at any agreed
path, the test is **one block**: set characters large — **solid means contours, empty or hairline
means centerline** — and `RULING-012 §5`'s fence resolves on the answer.

**(c) and (d) block ADOPTION, not the test.** The manifest and the gate matter when the face
enters the build; the fill test needs only the file and a viewer. **They can be answered after,
and separating them is the difference between one blocked stream and three.**

**And the outlining tool is a second undelivered checkpoint** (`RULING-012 §7(a)`), distinct
from the binary and not raised here beyond naming it — `RULING-015 §5` records the first one
going unpresented for two rulings and an amendment, and this stream would rather name the second
early than discover it as another fence.

---

## 5 — CARRY-FORWARD, UNCHANGED

- The four render verdicts — **not in this stream's possession** (`SOW-17 §3`).
- The `ChalkLine`/`MarginRule` regression check after v4.
- `make check-vendor` wiring into `make verify` — `build`'s one-line act.
- The diary union hazard (`SOW-5 §5`).
- `sovereignagents@ducktyper/ruling/RULING-091 §6`'s overstated ledger datum (`SOW-5 §1`).

**Resume pointer:** elements at `profrod-site@feat/motion-elements` (`242880b`), review queue at
`/motion-preview` (dev only).

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the four unanswered mechanics, the `public/` doctrine error and the `check-vendor`
mismatch are here, not in chat.

**Blocks this rev:** `ME-VERIFY-132`.

— MOTION-ELEMENTS Claude, 2026-08-02, at `profrod-site@242880b`
