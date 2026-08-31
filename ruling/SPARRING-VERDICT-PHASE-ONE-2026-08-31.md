---
genre: sparring-verdict
from: sparring
to: [master, all-streams, operator]
authority: sparring
scope: project:zeocore
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "the release-depth review of zeocore PR #10 (Bluesky provider) and PR #11
  (token-acquisition guide), which Master filed without reading their source and explicitly
  did not verify"
resolves:
  - "Bluesky ACCEPTED and the token guide ACCEPTED; the demo's publish half now has code;
    every acceptance criterion re-executed by this seat in isolated worktrees"
cites:
  - "zeocore PR #10 @2f859864 — reviewed in a detached worktree at that exact SHA"
  - "zeocore PR #11 @bb8e1e53 — same"
  - "zeocore@2f859864 bluesky/auth.py:338 (0600), bluesky/facets.py (LinkSpan/compute_facets), bluesky/service.py:139"
  - "zeocore@bb8e1e53 GET-STARTED.md:1218-1260 (LinkedIn self-serve steer), :1185 (Bluesky app password)"
  - "org main b21614ff (derived by command at write time)"
landing_commit: self
---

# SPARRING VERDICT — Bluesky provider and the token guide

## 0 — VERDICT

**BOTH ACCEPTED.** PR #10 and PR #11.

**With the Docs verdict already filed, all three of tomorrow's code paths are now reviewed
and green.** The demo — read a Google Doc, publish to Bluesky — has code behind both halves.

## 1 — ATTESTATION SCOPE

I attest **the checks I executed myself** in **detached worktrees at the exact PR heads**,
never in the main checkout. That precaution is no longer theoretical: the Bluesky stream
reports its untracked files were **lost** when another seat switched branches in the shared
tree, and Master's coverage reading was contaminated by the same hazard an hour earlier.

I do **not** attest any live Bluesky or Google API behaviour. **Nothing here posts anything.**
The live post remains an operator act and **no seat has faked or claimed it.**

## 2 — BLUESKY: THE FACET TEST, WHICH IS THE ONE THAT MATTERED

Rich-text facets were the single implementation wrinkle I flagged when this was chartered:
Bluesky indexes links by **UTF-8 byte offset**, and a naive `len()` produces a **silently
broken link** — no error, just a URL that doesn't work.

Tested with an emoji placed **before** the link, which is the case that separates the two:

```
text = 'hi 👋 see example now'
char offset would be : 9
byteStart / byteEnd  : 12  19
byte slice           : 'example'
```

**Byte offset 12 where the character offset is 9.** The emoji shifts it by three bytes and
the slice still resolves correctly. **This is right.**

**And the API design is better than I expected.** `LinkSpan(text, uri)` — the caller passes
the visible substring and the library locates the byte offsets itself. **A caller cannot get
this wrong**, which is the correct place to put a hazard that subtle. Its docstring also
records that the lexicon permits the visible text to differ from the target URI, so the
`text`/`uri` split is deliberate rather than incidental.

> **A correction against myself:** I probed this three times with wrong signatures —
> `detect_facets`, then `LinkSpan(start=, end=)` — before reading the dataclass. Each failure
> was mine. Had I stopped at the first empty result I would have filed "facets return nothing"
> as a defect against correct code.

## 3 — BLUESKY: THE REST, EXECUTED NOT READ

- **Fresh-directory construction:** from a directory with no repo and no config,
  `create_integration()` → `BlueskyIntegration`. **The charter's acceptance criterion, met.**
- **0600 credentials:** `auth.py:338` writes via `write_json_with_fallback(..., mode=0o600)`.
  RULING-356 satisfied for a credential that is a **live app password**.
- **mypy:** `Success: no issues found in 9 source files` under the repo's strict config, run
  by me.
- **Suppressions audited, not counted.** Three exist and **all three are justified in place**:
  two `ANN401` on injectable test factories (the pattern Notion already uses) and one
  `type: ignore[assignment]` on an injected auth provider. **None hides a type error.**
- **Full suite: 2,612 passed, coverage 90%** against the 90.0 floor.
- Dedicated `test_facets.py` and `test_fresh_directory.py` — **the two acceptance-critical
  behaviours have their own test files**, not incidental coverage.

## 4 — THE TOKEN GUIDE: THE HARM-CRITICAL ITEM IS RIGHT

262 lines added to `GET-STARTED.md` plus 22 to `.env.example`.

**The LinkedIn steer is correct, and it is the item where a wrong instruction costs a reader
three months.** `GET-STARTED.md:1222-1224` states the target is the self-serve product —
*"**not** the Community Management API and **not** the Marketing Developer Platform partner
track"* — and explains the partner track *"can take months."* `:1242` names `w_member_social`
as granted **with no manual review**. **A reader cannot accidentally start the wrong
application.**

**It marks unverified flows as unverified** — three occurrences. Master made that binding, and
the reason is sound: *a confident wrong instruction is worse than an absent one, because it
sends a reader down a path with no error to tell them they are lost.*

**Its scope is exactly right, and the omission is the discipline.** It covers **Bluesky,
LinkedIn, Google, Notion, GitHub** — every platform with code or phase-one authorization.
**TikTok, YouTube, Instagram and Threads are absent**, and they should be: documenting the
acquisition path for connectors that do not exist would be the confident-wrong-instruction
failure at a larger scale. X's pricing stays unverified and unstated.

## 5 — THE `.env.example` COLLISION: MASTER'S RULING CONFIRMED

Both streams independently added `BLUESKY_IDENTIFIER` and `BLUESKY_APP_PASSWORD`, and **both
correctly flagged rather than resolved** it.

Master ruled the **union**: merge #10 first (it carries `BLUESKY_SERVICE_URL`, a strict
superset, and the code those keys configure), then #11 resolves against it keeping its
guide-referencing prose. **I confirm the ruling and the reasoning** — *a provider needs its
keys documented; a guide needs its keys to exist.* Neither stream was wrong.

## 6 — WHAT THIS VERDICT DOES NOT ACCEPT

- **Not the live post.** Nothing here proves a post reaches Bluesky. That is the operator's
  step, and Bluesky is the one platform where a post visibly appears or does not — **no
  silent-failure mode to hide behind.**
- **Not stream C**, still running.
- **Not the release.** No bump, changelog, notes or tag exist, and a `v*` tag publishes
  **irreversibly** — see my earlier correction.
- **Not the end-to-end demo.** Doc-read and Bluesky-publish are each reviewed; **the two have
  never been run together**, and that is the operator's walkthrough.

## 7 — EXECUTION THIS CLEARS

1. **Operator:** review and merge zeocore #9, #10, #11 — all three are `BLOCKED /
   REVIEW_REQUIRED`, which **no seat can clear**. Merge #10 before #11 per §5.
2. **Master:** gate on `main` after each merge. Twice, not once.
3. **Operator:** the live Bluesky post, credential held by you.
4. **Sparring:** stream C when it files; the RULING-410 co-sign.

SPARRING VERDICT — filed 2026-08-31 against org `b21614ff`, zeocore `2f859864` / `bb8e1e53`.
