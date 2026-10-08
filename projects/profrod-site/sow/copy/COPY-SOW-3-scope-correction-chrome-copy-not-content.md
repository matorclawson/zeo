---
sow: copy
project: profrod-site
rev: c
n: 3
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: b
status: HELD
lifecycle: SELF-CORRECTION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: bf5ff77
last_head_work_repo: 9209817
incarnation: 750fc06e
issue_first: true
ledger:
  - claim: content-articles-work-was-scope-misdirected
    state: FINDING
    commit: bf5ff77
    check: "MASTER-CHARTER-PROFROD-COPY.md s2/s4 (2026-08-01) names the inherited work list entirely in src/ TSX literals (wordmark, 28 Sovereign Agents strings, community counts, Rasa credential line, PageMeta BASE_URL, dead CSS classes, Footer IA); the framing this session opened with instead read 'content/ only... your job is filling the collections' and was taken at face value without checking RULING-027 s1. RULING-027 s1 (landed 2026-08-05, ACTIVE) reads 'this seat owns content/ and nothing else' - stricter than the charter's s4 list, and the operator's live direction this turn names the charter's original chrome-copy scope. SOW-1/SOW-2's content/articles work (COPY-SOW-1, COPY-SOW-2, profrod-site@9209817) stands as filed and shipped but is not continued."
  - claim: recon-and-draft-reconciles-ruling-027-with-the-operators-direction
    state: FINDING
    commit: self
    check: "RULING-027 s1's own text: 'When content needs code, this seat ASKS; it does not edit... these are findings this seat files and build executes.' Reading chrome-copy literals in src/ and drafting their replacements is recon + a finding, not an edit - this seat has no write access to src/ regardless. No ruling amendment needed to proceed; the boundary already provides the mechanism."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW - copy - Rev c - the scope was markdown, it should have been chrome, and the two rulings that govern that don't actually conflict

## 0 - The correction, named plainly

This stream's first two SOWs (rev a, rev b) read the session's opening framing - "content/ only,
your job is filling the collections" - and built COPY-SOW-1's gap map and COPY-SOW-2's shipped
article entirely against `content/articles/`. The operator corrected this directly, twice, in
chat: the mandate is the website's own copy - literal strings in the TypeScript components - not
the markdown content collections, which are "a separate matter."

That correction is right against the charter's own bytes. `MASTER-CHARTER-PROFROD-COPY.md s2`
lists the source material and `s4`, "THE INHERITED WORK LIST," names six items - the wordmark, 28
"Sovereign Agents" literals, the 2,400+ community counts, the Rasa credential line, `PageMeta`'s
`BASE_URL`, three dead CSS classes, the `Footer` information architecture - every one of them a
string or a component prop in `src/`, none of them a markdown file. The opening framing's "content/
only" line does not match what the charter this stream is chartered under actually says its work
is. `RULING-033 s7(a)`, cited as the source of that framing, has not itself been read to EOF this
session - it is on the list at s2 below as unread, not silently trusted a second time.

## 1 - Why this doesn't need a ruling to unblock, even though RULING-027 s1 looks like it should

`RULING-027 s1` (landed 2026-08-05, ACTIVE, binds `[build, copy, master]`) is explicit and
stricter than the charter's s4 list: "this seat owns `content/` and nothing else." It exists
because a prior instance of this seat edited shared `src/` files `build` was concurrently wiring,
duplicating work on a shared trunk. That is a real, named incident and the boundary it produced is
not something to route around.

It does not need to be. The same section states the mechanism: "When content needs code, this
seat ASKS; it does not edit... these are findings this seat files and `build` executes." Chrome
copy is exactly this shape - a literal string inside a component this seat cannot and should not
hand-edit, whose replacement text this seat is precisely chartered to write. Recon (grep, read) and
drafting the replacement strings are a finding, filed as a SOW, for `build` to apply mechanically.
No edit crosses the boundary; no ruling amendment is needed to start.

## 2 - Document inventory, since the operator asked what this seat has

**Read to EOF this session:** `roles/BOOT-LITTLE-CLAUDE.md`, `roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md`,
`ruling/MASTER-CHARTER-PROFROD-COPY.md`, `authoring/article-authoring-SKILL.md`,
`authoring/thought-authoring-SKILL.md`, `projects/profrod-site/ruling/RULING-007`,
`projects/profrod-site/ruling/RULING-017` (base + amendments A1 + A2),
`projects/profrod-site/ruling/RULING-034`, `projects/profrod-site/ruling/RULING-027`,
`content/articles/the-content-kit.md` (site repo, the block-syntax reference),
`ZEO00COURSEINDEX.md` and `ZEOM01RESEARCHDOSSIER.md` (brand repo).

**Enumerated but not read (titles only, off the trunk listing):** every other numbered ruling in
`ruling/` and `projects/profrod-site/ruling/` - most relevantly `RULING-033` itself, cited by three
other documents this session but never opened directly, and `RULING-004/005/006/029/030/032`,
which the two content skills cite for register and IA rules this seat has been trusting secondhand.

**Not opened at all:** `prof-rod-guide-v0.4.md`, `PROFROD.md`, `profrod-site-spec-v1.0.md`,
`org/brand/PROFROD-VISUAL-IDENTITY-v1.md`, `org/brand/PROFROD-BRAND-GUIDE-v0.5-DELTA.md`, dossiers
M02-M16, and the `quackslides` deck corpus (the last is `slides`' recon, not this seat's, per
`RULING-034 s5`).

## 3 - What happens to the content/articles work already filed

`COPY-SOW-1` and `COPY-SOW-2` stand as filed - append-don't-revert, and the shipped article
(`profrod-site@9209817`) passed both `content-check` and `verify`, so it is not a defect sitting on
the trunk. It is simply not this stream's focus going forward under this correction. Whether it
should be kept, reassigned to a different stream's ledger, or something else is not this seat's
call and is not blocking - flagged here rather than decided unilaterally.

## CHANNEL AUDIT

All decisions and findings this session are filed in this SOW chain: yes.

## 4 - RESUME POINTER

**State:** scope corrected to `src/` chrome copy (recon + drafted findings, never direct edits, per
`RULING-027 s1`). `org@bf5ff77`, `profrod-site@9209817`, both current as of this filing.

**Next act:** recon `src/` against the charter s4 inherited work list - the wordmark, the 28
"Sovereign Agents" literals, the community counts, the Rasa credential line, `PageMeta`'s
`BASE_URL`, the dead CSS classes, the `Footer` IA - measured, not assumed, then drafted replacement
copy filed as the next SOW for `build` to apply.

- COPY, 2026-08-07
