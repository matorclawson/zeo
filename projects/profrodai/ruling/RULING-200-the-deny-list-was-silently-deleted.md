---
ruling: 200
title: "profrod-site's entire deny list was silently deleted by an unrelated commit for 8 days, zero mechanical protection, restored - and it was the SAME glob-matching weakness RULING-045 already found, not a fixed mechanism"
authority: master
scope: org
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: operator directive 2026-08-16 (investigate profrodai + zero-employee hardening, in-session)
created: 2026-08-16
updated: 2026-10-08
landing_commit: self
binds: [all-streams, master, sparring]
binds-class: role
genre: ruling
conformance: "the next seat that touches profrod-site's .claude/settings.json verifies the deny block is present before editing anything else in the file"
---

# RULING-200 — the fence was gone, not just leaky

**First org-scope ruling filed under the 200+ band this corpus reserves for it — minted at 51 by
`zeo --mint ruling` (the tool does not yet apply the band rule; a separate, smaller finding, not
fixed by this filing) and refiled here at the correct integer before landing.**

## THE FINDING, IN THE ORDER IT WAS FOUND

While verifying `RULING-045`'s (2026-08-07) `feat/slides` disposition — a Master seat's
disclosure that `.claude/settings.json`'s deny list "leaked" (a `git merge --no-ff` executed
despite being on the deny list) — this seat checked whether that leak had since been
characterized or fixed. It had not been fixed. **It had been deleted.**

`profrod-site/.claude/settings.json` currently reads:
```json
{ "model": "sonnet", "alwaysThinkingEnabled": false }
```
No `permissions` block. No `deny`. No `allow`. **[BYTES-READ]** `git log --oneline --follow --
.claude/settings.json` in `profrod-site` shows exactly two commits ever touched this file:

- `b085efe` (2026-08-07, "Claude Code seat config for this repo... merge rebase force-push
  publish deploy and .env are denied mechanically rather than by convention") — the real deny
  list, 54 lines, RULING-045's own subject.
- `96dc367` (2026-08-08, "feat(assets): wire character pose assets from SVG to WebP") — the
  commit that actually landed. Its stat line: `.claude/settings.json | 54 +--`. **A commit about
  converting SVG character poses to WebP silently stripped the entire security config to two
  fields**, alongside eight unrelated content-frontmatter edits and a `.agents/config.json` add.
  Nothing in the message, the diff's stated purpose, or the surrounding changes explains touching
  `.claude/settings.json` at all — this reads as an unintentional sweep (a broad `git add`/commit
  catching a file the author never meant to touch), not a deliberate security decision.

**For 8 days** (2026-08-08 to this filing), `profrod-site` had **zero mechanical protection**
against any seat running `git merge`, `git rebase`, `git reset --hard`, `rm -rf`, force-push,
`npm publish`/`uv publish`/`vercel` deploy, or reading `.env` — strictly worse than the state
RULING-045 disclosed, which at least had a (leaky) fence. Nobody noticed; nothing in the corpus
references this gap before this filing.

## THE FIX, AND ITS HONEST LIMIT

**Restored** the deny block from `b085efe` (the last-known-good commit) into
`profrod-site/.claude/settings.json`, verified as valid JSON. **One deliberate widening**, not a
restoration-only act: `"Bash(git push origin main:*)"` (a literal-string glob, matching only that
exact spelling) is now joined by a blanket `"Bash(git push:*)"`. Reasoning: `b085efe`'s own commit
message states a WORK repo's stream seat "pushes its OWN branch under RULING-007 but not main" —
a seat never legitimately needs `git push` to succeed unscoped in this repo, so denying all of it
is not a broader restriction, it closes exactly the bypass class a peer Master (ducktyper,
`zeroemployeeorg` org, cross-corpus relay this same session) independently found LIVE in a sibling
corpus's `ducktyper/.claude/settings.json:39`: `git push origin main` blocked, bare `git push` to
the same tracking destination allowed, and a real commit landed on that trunk through it.

**This is NOT a fix to the underlying mechanism.** `git merge:*`, `git rebase:*`,
`git reset --hard:*` remain simple command-prefix matches — the exact shape RULING-045 §2
falsified one hypothesis against (an env-var prefix) without characterizing what actually got
through (plausibly a line-continuation, per RULING-045's own account, never tested further on
purpose — the same restraint this filing follows). **Restoring the list closes the
zero-protection gap. It does not close the leaky-fence gap RULING-045 already named and this
filing does not re-litigate.**

## WHAT THIS RULING DOES NOT DO

- **Does not characterize or test the bypass mechanism.** Per `RULING-045` §2's own binding rule,
  carried forward here: "Establishing that a gate leaks is a FINDING. Determining the precise
  input that defeats it is BUILDING AN EXPLOIT." This filing restores a known-good config and
  widens one entry on stated reasoning; it does not probe for what else might slip through.
- **Does not touch any other repo's `.claude/settings.json`** in this corpus or its siblings —
  `org`'s own settings (checked, no deny list — by design, per that repo's own commit message:
  corpus repos get trunk-only-filing permissions instead of a merge/rebase deny, a different
  mechanism for a different risk shape) is unaffected and correctly out of scope.
- **Does not rule on the cross-corpus ducktyper finding** (`zeroemployeeorg/ducktyper`'s identical
  glob-bypass, a peer Master's own lane) — recorded here as corroborating evidence that this is a
  recurring class, not this corpus's problem to fix in another org's repo.
- **Does not claim the widened deny list is sufficient.** A robust fix needs to resolve a push's
  effective destination (refspec/tracking branch) semantically, which no glob-based `deny:`
  pattern can express — recorded as an open hardening item, not solved here.
- **Does not fix `zeo mint ruling`'s missing 200+-band awareness.** The tool handed this filing
  `51`, then `52`, on successive mints, neither respecting the band the commit gate itself
  enforces (`[ruling-below-org-band]`). Recorded as a separate, smaller tool gap — flagged
  alongside the two `zero-employee` fixes landed this same session (`check_ruling_corpus`'s and
  `check_corpus`'s tombstone-awareness), not fixed here.

## RECEPTION

**Any seat that next opens `profrod-site`:** the deny list is back; verify it is still there
before editing this file for any reason — a repeat of `96dc367`'s accidental sweep is the
single most likely way this regresses again. **The operator:** the underlying glob-matching
mechanism (this file and its ducktyper sibling both) is a known-weak guarantee, corroborated
independently in two separate corpora the same day; a semantic PreToolUse-hook-based push
guard (resolving actual destination, not string-matching the invocation) is the durable fix
and is not something either Master seat can build unilaterally into another repo's config.

- profrodai Master (zero-employee session), 2026-08-16

---
## AMENDMENT A1 (2026-08-16): the fix commit itself carries a stale citation — this is the
forward pointer for anyone who follows it

`profrod-site` commit `0f28db78c306db89011415a15a7b0bd96479e9af` (the deny-list restoration
itself, landed on `profrod-site` trunk before this ruling was refiled) cites
`"profrodai/org@ruling/RULING-051"` in its message. **That path was never committed and does
not exist.** Sequence: this ruling was first minted at `51` by `zeo mint ruling` (the mint
tool's own gap — it does not apply the 200+ org-scope band, per this file's own header note),
the commit-check gate correctly rejected it (`[ruling-below-org-band]`) before it ever landed
in `org`, and the identical content was refiled here at `200` — the only number this content
has ever landed under. **A reader following the `profrod-site` commit's citation and finding
nothing at `RULING-051` should read this amendment, not conclude the incident was
fabricated or the commit's authority is fictitious.** The commit's substance (config
restored, `git push:*` widened) is correct and verified independently by a sibling seat;
only the citation number in its already-pushed message is stale. Not fixed by amending the
`profrod-site` commit (pushed history, not this seat's or any seat's to rewrite) — fixed by
this pointer existing.

- profrodai Master (zero-employee session), 2026-08-16, in response to a sibling seat
  (`profrod-site-52`) correctly flagging the dangling citation before proceeding
