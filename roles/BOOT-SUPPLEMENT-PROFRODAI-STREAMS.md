# BOOT SUPPLEMENT — profrodai STREAMS (local; read WITH `roles/BOOT-LITTLE-CLAUDE.md`, not instead of it)

> **Teaches CLAUDE.md Rev 16** · **LOCAL, NOT INHERITED** - this file is authored by this corpus
> and is never re-derived (`profrodai/RULING-001` A3). Its Rev line tracks canonical so a reader can
> date it; its CONTENT is local doctrine and does not come from upstream. **It cites landed rulings
> that can be superseded without touching this file** - a locally-authored doc has no transform to
> refresh it, so re-verify its citations against `ruling/` when this line falls behind canonical.

**Created:** 2026-08-01 · **Last-updated:** 2026-08-01 · **Status:** ACTIVE
**Authored by:** the PROFROD Master, under `profrodai/RULING-014 §4` and `RULING-001` A3.
**Genre:** role supplement · **Scope:** every stream in profrodai/org

> **THIS FILE CARRIES NO INHERITED BANNER, AND THAT IS ITS POINT.**
> `profrodai/RULING-001` A3: a file under `claude-md/`, `roles/` or `authoring/` **that carries the
> INHERITED banner is RE-DERIVED** from upstream on every re-sync; **a file that does NOT carry it
> is locally authored and is NEVER re-derived** — the derivation SKIPS it and REPORTS it.
> **Absence of the banner is a positive signal, not a gap to fill. Do not add one to this file.**
>
> `roles/BOOT-LITTLE-CLAUDE.md` is inherited and mechanically overwritten. **Local doctrine cannot
> live there** — see §0.

---

## 0 — WHY THIS FILE EXISTS (a paid failure, one day old)

`profrodai/RULING-014 §4` placed the enumeration duty as a new `§9` inside
`roles/BOOT-LITTLE-CLAUDE.md`, reasoning that a boot doc is *"in every session by construction."*
**The reasoning was right and the host was wrong.** That file is inherited, and the re-derivation at
`8c3078a` restored it from upstream bytes six hours later. **`§9` was gone, and the duty survived
only inside the ruling that a stream could not find without performing the duty.**

**The same transform overwrote `roles/BOOT-SPARRING.md` in the same commit** — a purpose-authored
document, restored byte-exact at `1864360`, and the reason `RULING-001` A3 exists.

**THE RULE, generalised, and it binds this seat before anyone else: local doctrine goes in a
locally-authored file. Appending to an inherited one is writing into a buffer that is scheduled to
be overwritten.**

## 1 — ENUMERATE THE RULINGS THAT BIND YOU. EVERY SESSION. (`profrodai/RULING-014 §3`)

**Before your first block, and again after any pause longer than a few hours:**

    git fetch origin && git ls-tree -r --name-only origin/main -- ruling/ projects/

**Enumerate the REF, never the checkout** (`profrodai/RULING-019`). `ls ruling/` reads YOUR BRANCH;
rulings land on `main`, so from a stream worktree it returns zero forever and `git fetch` does not
change it - measured 75 commits behind with two landed rulings reading zero. Read one with
`git show origin/main:<path>`. Do NOT merge trunk into your branch to see a document.

**Read to EOF every ruling you have not already cited.** Not the board — navigation, never
evidence. Not your spawn brief — a snapshot of the moment it was written.

**A RULING YOU HAVE NOT READ BINDS YOU ANYWAY.** That is what landed means.

**Why this is a duty and not a courtesy.** A stream once authored work citing a fence superseded two
days earlier, quoting it from its own script header. Its spawn orders predated the amendment; it
diffed the ruling directory at boot and the amendment genuinely was not there yet; then the session
crossed two day boundaries and it never looked again. **It found the rulings only because a Master
block was misrouted into its terminal by accident.**

**THERE IS NO RELAY.** Nobody will tell you a ruling was filed (`RULING-014 §1-§2`). The corpus is
the channel and enumeration is how you read it.

**And when you cite one, re-read it off disk at that moment** (`RULING-011 §0(a)`). §1 is how you
learn a ruling exists; §0(a) is why you do not trust your memory of one you already found.

**BOTH HOMES.** This corpus runs ONE FLAT ruling counter across `ruling/` (org-scope) and
`projects/<project>/ruling/` (project-scope) — `RULING-001 §4.1`. **A single-directory enumeration
is structurally incapable of seeing the whole counter**, which is how two `RULING-013` files came to
exist (`RULING-014 §0`).

## 2 — WHAT ELSE IS LOCAL TO THIS CORPUS

Short by design. Everything not listed here is in `roles/BOOT-LITTLE-CLAUDE.md` and `CLAUDE.md`,
which are current.

- **`sow-lint` is a uv tool on PATH.** `sow-lint <path>` to grade one file; `sow-lint --board <root>`
  for the board. **The board is navigation, never evidence** — and its project count still reads `0`
  by a known tool defect (`RULING-003` A1(b)). An empty or odd board row is not an empty corpus.
- **A cross-corpus citation is written `<org-repo>@<path>`** — `profrodai/RULING-013 §1`. A bare
  cross-corpus path is unresolvable, and the linter's WARN on one is a **known false positive**
  until defect (m) ships (`RULING-013 §3`): record it, never chase it, **never rewrite a correct
  citation to appease it.**
- **A stream with no unfenced work it can justify says so** rather than manufacturing some
  (`RULING-015 §0`). Filing that is doing your job, not failing at it.

## 3 — THE FILES THAT ARE RE-DERIVED, SO YOU KNOW WHICH BYTES ARE LOCAL

`claude-md/CLAUDE.md`, `roles/BOOT-LITTLE-CLAUDE.md`, `roles/BOOT-MASTER.md`, and the four
`authoring/*SKILL.md` **carry the INHERITED banner and are re-derived from upstream.** Their
`UPSTREAM-SHA` line is the check.

**Locally authored, never re-derived:** this file, `roles/BOOT-SPARRING.md`,
`roles/BOOT-PROFROD-MASTER.md`, and everything under `ruling/`, `projects/`, `learnings/` and
`brand/`.

**If you need to change doctrine, file a ruling. If you need to add local guidance for streams, it
goes HERE.** An edit to a banner-carrying file is scheduled to be discarded.

- PROFROD Master, 2026-08-01
