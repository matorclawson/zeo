---
ruling: "296"
title: "The sovereignagents -> zeroemployee.org rename, standing-blocked all session pending
  real-world domain/handle confirmation, is UNBLOCKED: operator has directly confirmed
  domain ownership (zeroemployee.org) and live social handles (@zeroemployeeorg). Charters
  the actual rename as real, careful, gated work -- not a blind repo-wide sed -- given 81
  real hits across brand descriptor, package defaults, tests, and at least one external
  API-facing string (Speechmatics appId) found during scoping"
authority: operator
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session (2026-08-18): 'operator here, we already own the
  domain names, we have zeroemployee.org and all our socials are @zeroemployeeorg, you must
  rename from sovereign agents!' -- this is the exact real-world confirmation this session's
  own standing constraint (rename blocked pending confirmed domain/handle/package facts)
  was waiting on."
created: 2026-08-18
updated: 2026-08-18
landing_commit: self
binds: [rename, brand]
binds-class: role
conformance: "the rename SOW ships: (a) a real, verified inventory of every hit (this
  ruling's own scoping found 81 files across ~19 areas -- content, code, tests, docs, brand
  descriptor -- re-verify fresh, do not trust this ruling's count as final); (b) each hit
  classified before touching it: a live identifier that must change (content/definitions/
  brand/sovereign-agents.brand.yaml's own id:/handle:/url: fields, packages/brand-descriptor/
  src/select.ts's DEFAULT_BRAND, the file's own name) vs. a historical/changelog reference
  that should NOT be silently rewritten (a doc describing what something used to be called);
  (c) RESOLVED (s4): packages/voice/src/adapters/asr-speechmatics.ts:97's appId:
  \"sovereign-agents\" is explicitly EXCLUDED from this rename -- operator confirmed leave
  as-is. Must be named in the SOW's own restaufwand as a deliberate skip, not silently swept
  by a later broad pass; (d) RESOLVED (s4): zeroemployee.org is the single confirmed
  canonical replacement for both sovereignagents.ai and any .co references; (e) real gates
  (make hygiene-check / npm run typecheck / make lint-ci / make test) green on the actual
  rename, not just a successful string search-and-replace; (f) this does NOT block or get
  blocked by RULING-291's covers-first sequencing hold -- the rename is a different class of
  work (identifier correctness, not a visual-design judgment call needing an operator
  eye-verdict) and may proceed independent of that gate unless a real dependency surfaces"
genre: ruling
---

# RULING-296 — sovereignagents to zeroemployee.org: unblocked, chartered carefully

## 0 — the block, and what lifted it

This session has carried a standing instruction, established early on: the rename from
"Sovereign Agents" (domain `sovereignagents.co`/`.ai`, handle `@sovereignagents`) to "Zero
Employee Organizations" (domain `zeroemployee.org`, handle `@zeroemployeeorg`) stays BLOCKED
pending the operator's own confirmation of real-world facts — whether the domain is actually
registered, whether the social handles are actually live, and whether a separate
`sovereign-agent` OSS package (if one exists) is published under a name this rename might
collide with. This session correctly refused to guess at any of these and refused direct
pressure to proceed without them.

The operator has now given that confirmation directly and unambiguously: **"we already own
the domain names, we have zeroemployee.org and all our socials are @zeroemployeeorg."**
This is exactly the class of fact this ruling's own standing block was waiting on. The
block is lifted for the rename's real-world-fact precondition.

**This does not mean "rename everything immediately by find-and-replace."** Scoping done
before this ruling was filed (§1) found real complexity — a load-bearing default identifier,
test assertions pinned to the old string, and one external-API-facing string — that make a
careless global replace genuinely risky. This ruling charters the rename as real, careful,
gated work.

## 1 — what scoping found (real, not assumed — re-verify before building)

`grep -rli "sovereignagents\|sovereign agents\|sovereign-agents"` across trackable file
types (excluding `node_modules`/`.git`) found **81 files** across roughly 19 areas of the
repo, concentrated in `packages/assets` (14), `packages/hud-sm-shorts` (12),
`content/daily-posts` (5), `packages/brand-descriptor` (4), plus real hits in
`content/episodes`, `docs/`, `apps/studio-web`, and others.

**Specific load-bearing hits found, not exhaustive:**
- `content/definitions/brand/sovereign-agents.brand.yaml` — the file's own name, `meta.id:
  sovereign-agents`, `links.socials[].handle: "@sovereignagents"` (instagram/tiktok/x), and
  `links.url: sovereignagents.ai`. **Note the domain here is `.ai`, not `.co`** — a real
  discrepancy against this session's own earlier working assumption of `.co`; resolve which
  (if either) is still correct before writing the new value, don't guess.
- `packages/brand-descriptor/src/select.ts:52` — `const DEFAULT_BRAND = "sovereign-agents"`,
  the actual default-brand-resolution fallback every render depends on when no brand is
  explicitly specified.
- `packages/brand-descriptor/tests/manifest.test.ts:100`,
  `packages/brand-descriptor/tests/loader.test.ts:67,144` — test assertions pinned to
  `"sovereign-agents"` as the expected `brandId`/`meta.id` — these are CORRECT tests of
  CURRENT behavior; they need updating in lockstep with the rename, not left to fail red.
- `packages/voice/src/adapters/asr-speechmatics.ts:97` —
  `new BatchClient({ apiKey, appId: "sovereign-agents" })`. **This is a string sent to an
  external API (Speechmatics), not just an internal label.** If Speechmatics' own account
  configuration keys anything off this exact string, a blind rename breaks a live
  integration. This is exactly the kind of real-world fact that must be confirmed with the
  operator (or checked against Speechmatics' own dashboard/docs), not guessed at the same
  way the domain/handle facts were correctly not guessed at earlier.

## 2 — what this charters

A real rename SOW, scoped as:

1. **Fresh, complete inventory** — re-run the scoping grep (broader file types than this
   ruling's own quick pass if warranted: check `.json`, `.css`, binary asset filenames, and
   any `SA_Media`-vaulted asset names too, not just source-code text) and classify every hit:
   live identifier (rename), historical reference (leave, or rephrase without silently
   rewriting history), external-API-facing (escalate, confirm before touching).
2. **The brand descriptor itself** — `sovereign-agents.brand.yaml` renamed (file + internal
   `id:`), handles updated to `@zeroemployeeorg`, url updated to `zeroemployee.org` (pending
   §1's `.ai`-vs-`.co` resolution — use whichever the operator confirms, or ask if genuinely
   ambiguous). Check every consumer of `meta.id: sovereign-agents` (the grep in §1 found
   `select.ts`'s `DEFAULT_BRAND` and at least 2 test files; there may be more) and update
   them together, in one coherent change, not piecemeal.
3. **The Speechmatics `appId` string** — escalated to the operator or checked against real
   account documentation before being touched at all. Do not rename this string as part of
   a bulk pass without that confirmation.
4. **Everywhere else** — the remaining ~75 files, swept carefully, batched sensibly, with
   real gates run after, not assumed clean from a successful sed.
5. **A real behavioral check, not just grep-clean** — after the rename, actually resolve the
   default brand and confirm a real render still selects the correct (renamed) brand
   correctly; this is a config-identifier change with real render-path consequences, the
   same "textual claim needs behavioral proof" discipline this whole session has held to
   for cover renders and motion tuning alike.

## 3 — what this does NOT do

Does not touch the profrodai brand or profrod-site's own repo (unaffected — this is
specifically the zeroemployeeorg/sovereignagents rename, not profrodai's). Does not
authorize renaming anything where the correct new string is still ambiguous (the `.ai`/`.co`
domain question) without asking first. Does not block on or get blocked by RULING-291's
covers-first sequencing hold — different class of work, may proceed in parallel. Does not
authorize touching the Speechmatics `appId` without the confirmation named in §1/§2.3.

## 4 — open questions from §1/§2, answered (2026-08-18, same session)

Asked the operator directly rather than guessing, per this ruling's own discipline:

- **Domain value**: confirmed `zeroemployee.org` is the single canonical replacement for
  BOTH `sovereignagents.ai` and any `sovereignagents.co` references found — no subdomain/
  path nuance, one value.
- **Speechmatics `appId`**: confirmed **leave `"sovereign-agents"` as-is, do NOT rename**.
  The rename SOW must explicitly SKIP `packages/voice/src/adapters/asr-speechmatics.ts:97`
  — name it in restaufwand as a deliberate exclusion, not an oversight, so a future sweep
  doesn't silently catch it.

## CHANNEL AUDIT

The operator's confirmation is quoted verbatim in `requested_by`. All scoping numbers (81
files, the specific file:line hits named in §1) come from real `grep` commands run this
session, re-runnable, not estimated. The `.ai`-vs-`.co` domain discrepancy and the
Speechmatics external-API risk are both real findings from direct file reads, flagged
honestly as open questions rather than resolved by guessing — matching this session's own
standing discipline against guessing at real-world facts, now applied to the SPECIFIC
strings being renamed, not just the top-level "is this domain real" question that's now
answered.
