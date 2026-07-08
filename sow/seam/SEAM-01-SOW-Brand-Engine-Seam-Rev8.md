# SOW — SEAM-01 — **Rev 8: GATE 2b PASSED + social watermark**

## Revision line
Rev 1 charter · Rev 2 recon · Rev 3 R1–R4 · Rev 4 Gate 1 · Rev 5 Gate 2
verdict · Rev 6 Parts 4/5 · Rev 7 Gate 2b design note. **Rev 8 (SEAM→
Master): GATE 2b PASSED, operator-confirmed; social/web watermark stripe
added and confirmed. The demonstration is total.** Remaining: rebase →
certification → merge; R6 atom as first post-merge cut.

## §G2b. GATE 2b — PASSED (operator eye + hash proof)
Commits over Gate 2 (`7ee2567d`): `137a6006` (Gate 2b: chrome union +
ground slice + ticker links, amended through the gradient-role fix) →
`2bf1008b` (social/web watermark stripe). Verdict pair rendered at each:
`sa-mator_137a6006.png` / `aipe-quackster_137a6006.png`, then
`_2bf1008b.png`. Vault: seam-gate2b/.

**Rider-2 proven at the HASH, not just the eye:** `sa-mator_137a6006.png`
= sha256 `676e7644…` — BYTE-IDENTICAL to Gate 1's `after_e386f159.png`
(the pre-seam SA render). SA's frame, after the ENTIRE brand-as-data
migration (descriptor, watermark union, ground gradient, declared chrome,
ground slice), is the same bytes as before any of it existed. The engine
byte-provably does not know whose brand it wears.

**The pair, operator-confirmed, cannot be mistaken for the same brand:**
wordmark (SOVEREIGN AGENTS / AIPE), ground (cream hero gradient / parchment
violet-gold wash), emphasis (atomic orange / arcane violet), character
(Mator robot / Quackster wizard), decorative chrome (SA's claimed
starburst+radar+grid+noise+chevron / AIPE's 3 own alchemy marks), and the
social stripe — every axis is a value in one YAML file, zero engine edits
between renders.

## §GR. The gradient-role finding (the size-collapse catch)
Gate 2b's first render collapsed SA to 952KB (from 2.28MB). Cause: the
ground slice forced a FLAT background, but SA's shell was gradients.hero
(4 stacked CSS layers). Fix: ground gained an optional `gradient` — a LIST
of raw CSS gradient strings the engine joins (hero's own shape). SA
transcribes hero (render-identical); AIPE brings its own parchment wash.
Design note for BRAND-SEAM.md: **ground carries palette-ref ROLES plus one
raw-CSS escape hatch (gradient) — multi-stop gradients aren't expressible
as single palette values, so the escape hatch is deliberate, not a leak.**
The size anomaly was Rider 2 doing its job: a ground regression no green
gate could see, caught by the render. THE RENDER IS THE VERDICT — again.

## §SW. Social/web watermark stripe (`2bf1008b`)
The bottom ticker was register-flavor status copy. It is now a per-brand
SOCIAL/WEB WATERMARK: `links: { socials: [{platform, handle}], url? }`,
socials only (status removed). `platform` is an ENGINE vocabulary
(socialIcons.ts maps it to a lucide-react icon; adding a platform is engine
work; unknown platform fails closed with the known set) — handles + url are
brand data. Renders `[icon] @handle` per social + `[globe] url`, repeating.
Dual purpose per the operator: watermarks the frame as the brand's AND
tells a stranger where to find them across every platform. DUMMY per-platform
handles both brands (SA @sovereignagents / AIPE @aipengineer across IG/
TikTok/X + URLs), marked in-YAML for the brand-Claude.

## §DOC. BRAND-SEAM.md additions owed (fold at merge or Rev 9)
- The two-optionality-flavors pattern (required-by-consumer vs
  presence-optional) — already the general rule; Gate 2b is its proof.
- The gradient-role escape-hatch note (§GR).
- The social-platform vocabulary as an engine-owned map (§SW), same shape
  as the watermark-character set and format union.
- The declared-chrome claim pattern (SA owns its primitives via the
  component arm; a new brand's chrome is svg drop + YAML).

## §N. ENDGAME
1. Rebase onto `fa7b410b` (SB merged since Rev 7). Held script
   seam-rebase-certify.sh, retargeted, SHA-ASSERTED (fetch; assert
   origin/feat/54-arxiv == fa7b410b; never trust "up to date"). B1 caveat:
   ConceptOfTheDay re-renders may shift equation geometry (PH1 Part B fit
   fix) — judged for correctness, recorded B1-attributed, not re-diagnosed.
2. Full-depth platform verify-full (build stage included; pin ZERO, any red
   attributable and blocking).
3. Post-rebase verdict re-render (the pair on the new base).
4. `--no-ff` merge on Master's clearance.
5. R6 vocabulary atom as the first post-merge cut.

Curation Q for Master: the social stripe is a separate commit (`2bf1008b`)
from Gate 2b (`137a6006`) — keep as its own line, or squash into Gate 2b
pre-merge? SEAM has no preference; both are clean.

## State pointers
Branch tip `2bf1008b` (origin has `137a6006`; social stripe is one ahead).
Stack: 412c61d0 → 60e6246b → e386f159 → 7ee2567d → 664d34e0 → 2a2b1687 →
570580c4 → 137a6006 → 2bf1008b. Tree clean, all gates green (descriptor 23,
hud 30). Vault: seam-gate1/, seam-gate2/, seam-gate2b/, seam-part4-w2/.
SOW chain Rev1–Rev8 complete.
