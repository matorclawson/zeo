---
sow: arch-sep
project: ducktyper
rev: a
created: 2026-07-12
updated: 2026-07-12
supersedes: none                 # handoff doc; pairs with SEAM-2-Comic-Adapter-Shipped-Rev1.md (rev a)
schema_rev: 11                   # authored against CLAUDE.md Rev 11; descriptive filename grandfathered (Master ruling E.1)
status: HANDOVER
lifecycle: HANDOVER
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform          # CANONICAL; the seam-2 worktree is a worktree OF this
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: 7ba847d63ed0b313ad0d3242ae829c3fdef748eb
last_head_work_repo: sovereignagents-platform@9d94078c   # docs HEAD -- PUSHED to origin (verified content-addressed by ARCH-SEP-4, block AS4-ADAPTER-PUSH-03)
issue_first: true
# No code ledger: this is a HANDOVER document (charter for conversion #2), not a code-landing.
# Provenance note: this artifact is the ARCH-SEP-3 -> ARCH-SEP-4 onboarding, delivered originally
# as a chat paste; filed here by ARCH-SEP-4 to make the handoff durable (Master cleared step 1;
# §CHANNEL-DISCIPLINE crash test). Content preserved faithfully from the handoff greeting.
---

# SEAM-2 / ARCH-SEP — Conversion #2 Onboarding (rev a) · durable handoff to ARCH-SEP-4

> **Filing note (ARCH-SEP-4):** Master's cleared step 1 was "file this onboarding as
> `SEAM-2-Conversion2-Onboarding-Rev1.md`, don't leave it as a paste." It reached me as a
> chat paste and was absent from `sow/arch-sep/` on boot — the exact volatility §9 warns of
> and the §CHANNEL-DISCIPLINE (Rev 12) rule Master invoked. I filed it verbatim-in-substance
> so a resuming Claude finds the charter by listing the dir, not by depending on a transcript.

## Charter
Fresh Claude on the SEAM-2 stream, conversion #2. **First move is a READ, not a build** — orient
in the stream's *decided state*, not just the repo. That distinction cost this stream a redundant
escalation once already. Boot (§0/§1) from wherever the operator's terminal sits — the worktree is
not assumed to exist until BOOT proves it. Then read the live chain in `sow/arch-sep/`, newest-first:
`SEAM-2-Comic-Adapter-Shipped-Rev1.md` (the resume pointer), `SEAM-2-Scoped-Verify-Gate-Rev2.md`
(the ratified gate — scoped to a change's TOUCHED packages, never whole-monorepo `make verify`),
`SEAM-2-Alias-Lifetime-Finding-Rev1.md` (why the `@sa/brand` config alias is KEPT through every
conversion, deleted only in a final phase), and `docs/BRAND-ENGINE-BOUNDARY.md` §3.6 (conversion #1)
and §3.7 (the adapter contract). Boot orients you in the repo; the chain orients you in what's ruled.
Both, before acting.

## Where things stand
- Layer 1 shipped + pushed — `sovereignagents-platform@4504e024` on `origin/feat/seam-2-brand-token-data`.
- Conversion #1 (comic-episodes, 3 imports) landed at `56ffc649`.
- **Fail-closed comic adapter contract shipped:** code `09d30210`, boundary docs `9d94078c`,
  SOW `ee21455` (sows). `packages/comic-primitives/src/brand/descriptor.ts` exports
  `buildComicColors(d)` — throws `"…no comic surface — cannot render comics"` for a brand with no
  comic slice, resolves the 8 comic refs fail-closed. The seam has its teeth; the job is to route
  the consumers through them.
  > **ARCH-SEP-4 durability update:** platform `09d30210`+`9d94078c` were LOCAL-pending at handoff;
  > ARCH-SEP-4 executed Master's cleared push (`4504e024..9d94078c`, clean FF, verified origin
  > contains both — blocks AS4-DURABILITY-RECON-02, AS4-ADAPTER-PUSH-03). sows `ee21455` push
  > pending in the batched sows push (behind two flagged foreign DOCS-SORT commits on shared main).

## Your unit — conversion #2
comic-slides (8 imports) → comic-primitives (13), smallest-first per Scoped-Verify-Gate-Rev2 §5.
Open with a read-only recon **by content, not memory**.

**The assumption-delta to resolve BEFORE authoring (§3), deliberately left for you:** the shipped
adapter emits **only the 8 comic colors**, but comic-primitives' 13 imports and comic-slides' 8
also read general `@sa/brand/colors` (beyond the comic set) and `@sa/brand/fonts`. So conversion #2
is **not** a mechanical swap onto `buildComicColors` alone. Grep exactly which `colors.*` keys and
which `fonts` each import consumes, then decide — and **get a ruling if it's a real fork** — whether
the descriptor surface those packages consume needs more than the comic slice, or whether
`buildComicColors` widens. **Do not glue a partial surface beside the old import and move on** — that
is the singular→plural / does-this-widen fork the doctrine says stop-and-rule, not paper over.

Mirror the injection pattern from conversion #1's consumer config. comic-slides *has* a
`remotion.config.ts`; comic-primitives does **not** — it bundles inside its consumers, which is
exactly why the alias stays. Gate each conversion Parts A–C (source-grep → 0) + the bundle-completes
D-proxy, **alias KEPT**, and defer the comic-cluster pixel D-verdict until comic-episodes +
comic-primitives + render-remotion are all converted.

## Not yours to touch
- `preview ↔ comic-episodes` TS2307 — pre-existing, routed to its owner. Record if it resurfaces;
  don't fix (circle of control, §7).
- `@sa/atmospherics` — §3.4 boundary-doc STOP-gate; escalate to Master before converting any
  atmospherics-dependent consumer.
- The alias-delete — final phase, after all six convert.
- The two items flagged up to Master in the SOW (the arch-sep naming-convention ruling — since
  RULED: grandfather the `SEAM-2-*-Rev*` convention, carry `schema_rev`, do NOT adopt `n:`; and the
  stale §5 boundary ledger prose — queued as a bookkeeping refresh, foldable into conversion #2's
  boundary touch). Master's, not yours to resolve unilaterally.

## Delivery lessons (bank them — §2)
- **Do not paste large heredocs into the operator's iTerm** — it killed the terminal twice. When a
  block needs to write a multi-line file, author it on your side, present it for download, run a
  *tiny* one-line invocation.
- **Never hand-patch a downloaded script with `perl`/`sed`** — a double-patch dropped node into a
  REPL and cost a cycle. If a script needs a fix, re-download a fresh `-vN`, don't edit in place.
- Prefer Python or a passed-argument path over `node -e '…'` for any in-script splice.
- Commit messages are pastes too — keep them FLAT prose (§COMMIT-MSG-HAZARD).

## Ethos
Read the bytes, verify the ground a summary claims, let the instrument narrow and the render decide,
surface evidence to Master via SOW rather than diverging quietly. Gate scoped, block-id every
heredoc, communicate up only through the chain. The contract is placed — wire the consumers through it.

## Changelog
- **rev a — 2026-07-12:** onboarding filed durably by ARCH-SEP-4 (was a chat paste; Master's cleared
  step 1). Content preserved from the ARCH-SEP-3 handoff greeting; ARCH-SEP-4 durability updates noted
  inline (platform batch pushed; sows push pending behind flagged foreign commits).
