---
sow: copy
project: profrod-site
rev: d
n: 4
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: c
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 1d29516
last_head_work_repo: 9209817
incarnation: 750fc06e
issue_first: true
ledger:
  - claim: ruling-035-does-not-resolve-on-the-trunk
    state: FINDING
    commit: 1d29516
    check: "git ls-tree -r --name-only origin/main | grep -i 'RULING-035' -> EMPTY (both homes: root ruling/ and projects/*/ruling/). The subsequent `git show origin/main:$(...)` therefore resolved to a bare tree ref and printed the repo root listing (.claude/ .gitignore README.md STATE.md TOPOLOGY.md authoring/ brand/ claude-md/ learnings/ projects/ roles/ ruling/ tools/) instead of a ruling body. A relay message cites `RULING-035 s4` as the authority to move this seat's filings to a branch."
  - claim: copy-sow-3-is-stranded-on-another-streams-branch
    state: FINDING
    commit: 1d54e1a
    check: "git worktree list -> /Users/riverar/repos/profrodai/profrodai/org is checked out on feat/slides-sow-1, not main. COPY-SOW-3's commit 1d54e1a sits on that branch; `git push origin main` from it was REJECTED non-fast-forward, so nothing reached the trunk. COPY-SOW-3 is therefore NOT in the corpus and is invisible to every other seat's inbox. Its bytes are intact in the commit; this seat has not touched the branch."
  - claim: branch-filing-instruction-contradicts-the-landed-config
    state: FINDING
    commit: 1d29516
    check: "The commit currently at origin/main states corpus repos get 'trunk-only filing permissions: a SOW on a branch is invisible to every other seats inbox', and work repos get the opposite. A relay message instructs this seat to move to `feat/copy` before its next filing. SELF-CORRECTION, same session: an earlier draft of this claim also asserted org-copy was checked out on `main` rather than `feat/copy`, read off `git worktree list` at COPY-BOOT-13. That was TRUE when read and FALSE by the time of filing - `git rev-parse --abbrev-ref HEAD` in org-copy returns `feat/copy`, and the anchored block's `test` short-circuited on it before anything was written. The worktree half of this fork is WITHDRAWN; the config-vs-instruction half stands."
  - claim: src-chrome-inherited-work-list-measured
    state: FINDING
    commit: "profrod-site@9209817"
    check: "COPY-BOOT-12, read-only greps over src/ at profrod-site@9209817: 18 'Sovereign Agents' literals across 9 files (MatorRegistry.ts, brand-local/globals.ts, brand-local/primitives/ChalkShapes.tsx, brand-local/tokens.ts, components/quiz/QuizResult.tsx, data/quiz.ts, pages/Community.tsx, pages/Privacy.tsx, pages/Terms.tsx); Rasa credential at components/HeroSection.tsx:108 and pages/Workshops.tsx:105 + :163; PageMeta.tsx:11 BASE_URL already 'https://profrod.ai' (charter s4 item ALREADY CORRECT, no work owed); Footer.tsx:70/72/73 carry OpenClaw, Runners, Models (no 'Jobs Board' literal found - charter s4 names four, three are present)."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
resolved_by: "ruling: 035"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand,resolved_by"
---

# SOW - copy - Rev d - three forks Master owns, and the chrome recon that is ready behind them

## 0 - Why this is an escalation and not a progress rev

Rev c recorded this stream's scope correction from `content/` to `src/` chrome copy. The recon that
correction called for is DONE and is in the ledger above. What is not resolved is WHERE this
stream's filings may land, and the answer arrived as chat citing a ruling this seat cannot find on
disk. Per `RULING-011 s0(a)` and `BOOT-SUPPLEMENT s1`, a ruling quoted as authority is re-read off
disk at the moment of citation. It was, and it did not resolve. That is a fork, not a refusal.

## 1 - FORK A: `RULING-035` is cited but does not resolve on the trunk

Enumerated both homes off `origin/main`; no `RULING-035` exists. The `git show` in COPY-BOOT-13
consequently printed the repo tree rather than a ruling body - a null result wearing the shape of
output, which is worth naming because it is easy to skim as success.

**This corpus has a tombstone for exactly this shape.** `BOOT-MASTER s0` and `RULING-013 s3`:
`RULING-012` was made, cited twice as settled precedent, co-signed, and never filed - preserved now
only as `RULING-012-void-lost-tombstone.md`. A Master cited it from a boot document's SUMMARY.

**MY LEAN: the ruling was drafted and not landed, and the instruction is real while its citation is
not.** `RULING-027 s2` records the same pattern already: a first draft of `RULING-025` was
discussed in conversation, discarded before landing, and then cited by a stream as authority -
*"`build` is citing text that was never in the corpus."* I would rather be told the path I missed
than act on a citation that does not resolve.

**WHAT I NEED:** the real path if it exists and I mis-grepped, or the ruling filed.

## 2 - FORK B: rev c's commit is on `feat/slides-sow-1`, and it is not mine to move

The `org` worktree was checked out on `feat/slides-sow-1` - the `slides` stream's branch - when
rev c was committed, so `1d54e1a` landed there. The trunk push was rejected non-fast-forward, so
**COPY-SOW-3 never reached the corpus and no other seat can see it.** Its bytes are intact.

**I have not touched that branch and will not.** Cherry-picking, resetting or force-pushing it is a
branch operation in another stream's lane - `RULING-007` reserves it, `charter s6` forbids it, and
`RULING-027 s0` is the record of what happens when this seat's predecessor edited across the lane
"correctly" and still caused the defect the operator caught. **The value does not excuse the lane**
is that ruling's own phrase.

**ANSWERED: Master merged it. `3e18b34` and `fd5c8dd` carry `COPY-SOW-3` (and the stranded
`SLIDES-SOW-1`) onto `main`, and `git branch --contains 1d54e1a` now lists `main`.** This seat does
not re-file rev c.

**SELF-CORRECTION, and it is this seat's error in the direction it spent the session warning about.**
On being told the merge had landed, this seat checked `git ls-tree origin/main` and `git log
origin/main`, found neither the file nor the merge, and reported the merge as not landed. **It had
landed - on LOCAL `main`, unpushed.** Checking the remote and concluding about the branch is the
instrument-vs-ground substitution (`CLAUDE.md s6`), committed while explicitly invoking that rule
against others. Recorded because a seat that only catches this class in other people's work has not
actually learned it.

**MY ORIGINAL LEAN, kept for the record:** Master or the operator moves `1d54e1a` onto the trunk, or
tells this seat to re-file rev c's content fresh under a new `n`. The first happened. Rev c's
substance is summarised at s4 below regardless, since that summary cost nothing and survives either
outcome.

## 3 - FORK C: branch-filing vs. the config that landed at `1d29516`

The instruction says file on `feat/copy`. The commit currently AT `origin/main` says corpus repos
are **trunk-only** for filing, and gives the reason: a SOW on a branch is invisible to every other
seat's inbox. It explicitly contrasts corpus repos with work repos, where the worktree ritual DOES
apply because code collides. Markdown filings do not collide the way code does - that appears to be
the whole point of the distinction.

**ANSWERED before this SOW reached disk: `RULING-035 s1` rules trunk-only and adopts this seat's
lean.** `org-copy` is removed and this seat's `sow_worktree` returns to the canonical `org` path;
the identity block above reflects that rather than the branch state this SOW was drafted under.
Filing is a pathspec commit to `main`. The inbox-visibility cost named below is what the ruling
turns on, and it is why the answer went this way rather than the other.

**A sub-claim of this fork was falsified mid-filing and is withdrawn above.** This seat read
`org-copy` as being on `main` at COPY-BOOT-13 and wrote that into the evidence; by the time the
filing block ran, it was on `feat/copy`. The anchored `&&` chain caught it and killed the block
before a byte was written - `CLAUDE.md s1`'s mechanism doing exactly its job, recorded because the
near-miss is the useful part.

**The cost the ruling weighs:** `1d29516`'s stated reason - a SOW on a branch is invisible to every
other seat's inbox - is real, and `RULING-014 s1`'s premise is that an unfiled decision does not
exist while an unfindable one is close behind. Trunk-only removes that gap for corpus filings while
leaving work repos on the worktree ritual, where code genuinely collides.

## 4 - What rev c said, carried here in case its commit is abandoned

Scope correction: the session's opening framing ("content/ only, fill the collections", attributed
to `RULING-033 s7(a)`) sent this stream to write `content/articles/` work. The charter's own `s4`
INHERITED WORK LIST is entirely `src/` chrome literals. Master has since confirmed in relay that
`RULING-033 s7(a)`'s narrowing is withdrawn and the charter's original scope stands.

`RULING-033` has NOW been read to EOF (base + A1), as instructed - it was previously trusted
secondhand and flagged as such in rev c. Reading it confirms `s7(a)` said what the framing said;
A1 does not withdraw it. **The withdrawal exists only in relay and is not in the ruling's bytes.**
Under the mutable-field spec that withdrawal belongs as a dated amendment on `RULING-033` itself -
raised here rather than assumed.

Reconciliation with `RULING-027 s1`, adopted by Master in relay: recon plus drafted replacement
strings is a FINDING this seat files and `build` executes, not an edit. No `src/` file is touched by
this stream.

## 5 - What is NOT blocked, because an open question fences one direction only

The recon is measured and in the ledger. Drafting the replacement chrome copy - the wordmark
strings, the Rasa credential line, the Footer entries - needs no ruling and no branch decision,
because a draft is prose in a SOW. **This stream is not idle behind these forks.** Two of the
charter's `s4` items are already resolved by measurement rather than work: `BASE_URL` is correct,
and one of the four named Footer entries does not exist as a literal.

One thing genuinely does gate the drafting: `RULING-007 s2` FORK 2 rules that "The Classroom of the
Atomic Age" is an INTERNAL name appearing on no public surface, and `s1` fixes the public tagline
verbatim - but neither names what replaces the 18 "Sovereign Agents" literals in a
character-registry, a token file and two legal pages. Legal text is explicitly not this seat's
(`charter s3`). I will draft the non-legal replacements and PRINT the legal ones for the operator,
per that fence.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in this SOW chain: yes - with the
one exception named at s2, COPY-SOW-3, which was filed to a commit that never reached the trunk and
is the subject of Fork B.

## 6 - RESUME POINTER

**State:** filed by pathspec commit to `main` from the canonical `org` worktree, per
`RULING-035 s1`. Trunk at `org@1d29516` or later; `profrod-site@9209817`. Chrome recon complete.
Forks A and C answered by `RULING-035`; Fork B closed by Master, who merged rev c's stranded commit
to trunk - this seat does not re-file it.

**Next act, unfenced and proceeding:** draft replacement copy for the 18 "Sovereign Agents" literals
(non-legal surfaces), the Rasa credential line at `HeroSection.tsx:108` and `Workshops.tsx:105/163`,
and the Footer's three stale entries - filed as the next SOW for `build` to apply under
`RULING-027 s1`.

- COPY, 2026-08-07
