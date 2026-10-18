---
sow: build
project: profrod-site
rev: l
n: 12
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: k
status: SHIPPED
lifecycle: SELF-CORRECTION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_host: ENG-UK-0006
last_head_sow_repo: e2fddc1
last_head_work_repo: 34f0e75
issue_first: true
ledger:
  - claim: mator-restored-at-the-three-sites-where-he-appears-as-himself
    state: SHIPPED
    commit: profrod-site@34f0e75
    check: "Three sites where a LABEL names Mator and edit 8b had swapped his tag to ProfRod: ProfRodEpisodesSection (name=\"Mator\" / The Builder), Footer (the 'Prof Rod & Mator' signature), TeachingTamagotchisSection (<h3>Mator</h3>, dead code per SOW-6 s6, fixed anyway). Each restoration REQUIRED its label present in the file before running - the script refuses rather than guesses if the premise is absent. Post-state verified by structure, not proximity: ProfRodEpisodesSection pairs name=\"Prof Rod\":99 with <ProfRod>:104, name=\"Mator\":108 with <Mator variant=\"building\">:113, name=\"Quackster\":117 with <Quackster>:122. Site totals: ProfRod 50, Mator 3, Quackster 1. `make verify` RC=0 under node v22.23.1."
  - claim: SOW-11-ledger-claim-6-is-FALSE-mator-is-cast-not-unreachable-code
    state: FINDING
    commit: profrod-site@34f0e75
    check: "SOW-11 claim 6 read 'mator-is-unreachable-code-carrying-44-percent-of-the-asset-weight'. Its measurement was accurate - nothing imported his component or registry - but that state was CREATED BY EDIT 8B, which had removed his last three call sites hours earlier. The claim measured the consequence of this stream's own defect and named it a property of the character. OPERATOR, 2026-08-01: 'the animated episodes consist of the trio of prof rod, mator and quackster and often rod the human appears.' Mator is CAST. `visual-identity s5` already said so: 'Mator and Quackster appear as guests in the classroom - on-canon, Mator earnest, Quackster's wink - never as co-hosts of the brand.'"
  - claim: 8c-is-CANCELLED-not-deferred
    state: FINDING
    commit: profrod-site@34f0e75
    check: "SOW-11 s5 scoped 8c as deleting 26 of Mator's 27 SVGs (~35MB) and shrinking MatorVariant to \"default\", on the premise that he was unreachable. That premise is withdrawn at claim 2. His component, registry, types and assets STAY. The only defensible trim remaining is the three lip-sync frames - mator-mouth-closed 4.08MB, mator-mouth-wide 4.05MB, mator-mouth-mid 1.28MB, 9.4MB total - which MatorRegistry's own header describes as serving 'any renderer (Remotion, PixiJS, Vite web)'. Lip-sync is video machinery and this is a static site; but the episode pages arrive at step 7, so even that is the operator's call and is NOT taken here."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# PROFROD-SITE BUILD SOW-12 - Mator restored as cast, and SOW-11's claim 6 withdrawn

> **Created:** 2026-08-01 - supersedes rev-k - **Status: SHIPPED**, **lifecycle: SELF-CORRECTION**.
> Date printed by `date` in block `BUILD-RESTORE-103` BEFORE authoring (`RULING-010 s8(b)`).
> Cites `profrodai/RULING-004` incl. A1, `-005`, `-006`, `-007`, `-009`, `-010` incl. A1.
> ASCII-only. Cross-org citations qualified per `profrodai/RULING-003 s2`.

## 0 - THE DEFECT, AND THE RULE THAT SHOULD HAVE GOVERNED IT

Edit 8b swapped `<Mator>` to `<ProfRod>` at all 49 sites under ONE rule. The operator's direction -
*"swapping the mators with the rod equivalent variants"* - means where Mator STOOD IN for the
site's inhabitant. **It does not mean where Mator appears AS HIMSELF.**

Two rules were needed and one was applied. The tell was available in the markup the whole time: a
LABEL naming him within a few lines of the tag. Three sites had one. **Quackster survived the swap
only because he happens to have his own component** - not because the rule distinguished him.

`visual-identity s5` states the distinction plainly and this stream had read it: *"Mator and
Quackster appear as guests in the classroom - on-canon, Mator earnest, Quackster's wink - never as
co-hosts of the brand."* Both trio sections say the same thing in their own copy: **Prof Rod
teaches, Mator builds, Quackster comments.**

## 1 - THE THREE SITES (ledger claim 1)

| site | label | had been | now |
|---|---|---|---|
| `ProfRodEpisodesSection` | `name="Mator"` / The Builder | `<ProfRod variant="building">` | `<Mator variant="building">` |
| `Footer` | the "Prof Rod & Mator" signature | `<ProfRod size="xs">` | `<Mator size="xs">` |
| `TeachingTamagotchisSection` | `<h3>Mator</h3>` / The Builder | `<ProfRod variant="building">` | `<Mator variant="building">` |

The third is DEAD CODE - no importer, as `SOW-6 s6` flagged - and was fixed anyway. **A known-wrong
render left in a revivable file is how a latent defect survives**, and the cost was one table row.

**The script's strongest gate is a precondition, not a post-condition:** each restoration requires
its Mator label to be present in the file before the swap runs. That is what distinguishes a guest
from a stand-in, so the script refuses rather than guesses when the premise is unverified.

## 2 - THE CLAIM THIS REV WITHDRAWS (ledger claim 2)

**`BUILD-SOW-11` ledger claim 6 is false and this rev says so plainly rather than letting a filed
ledger carry it.**

Its measurement was accurate: nothing imported Mator's component or registry. **But that state was
created by edit 8b three hours earlier** - the swap had removed his last three call sites. The claim
measured the consequence of this stream's own defect and reported it as a property of the character.

**A measurement taken after your own edit describes your edit, not the world.** That is the
presence-versus-behaviour distinction (`CLAUDE.md s6`) at the record layer, and it is a sharper
statement of the same class this chain has been paying all session: the claim's NAME outran what its
check could establish.

`SOW-11` is not edited. Append-don't-revert (`CLAUDE.md s5`) governs at the record layer, and a
reader following the chain should see the wrong claim and its withdrawal, not a tidied file.

## 3 - CORRECTIONS 35-36 (thirty-four stand in SOW-8 s6, SOW-9 s6 and SOW-11 s6)

35. **One rule applied to fifty sites where the canon called for two.** Guest versus stand-in is
    stated in `visual-identity s5`, which this stream had read and cited earlier in the same
    session. The blanket rule was faster to write and wrong at three sites.
36. **A backwards-only search window cannot see a label that FOLLOWS its tag.** The `-B4` sweep
    found two of three; `TeachingTamagotchisSection` renders the tag at :119 and its `<h3>Mator</h3>`
    at :125, six lines below. A bidirectional `-B8 -A8` found it. **The guard's shape must match the
    shape of the thing it guards** - and a proximity window is a proxy for structure, which is why
    the final verification checked PAIRING (name at 99 with tag at 104, name at 108 with tag at 113)
    rather than nearness.

**A counter-instance worth recording against this seat's own earlier claim:** SOW-11 noted three of
eight file deliveries failing, all the largest of their batch, and suggested a ~10KB threshold.
SOW-11 itself is 17.6KB and **arrived first time**. Four data points and one clean exception is not
a pattern; the note stands as an observation, not a diagnosis.

## 4 - STEP 4 IS COMPLETE

    9088c6d  motif substitution      34 sites, SA vocabulary gone from every live page
    3c9f1ba  four-tier heading system 25 sites, operator-verdicted
    9302419  chalk decoration         5 primitives + ClassroomDecoration, verdicted
    0102680  decoration stacking      isolate + -z-10 on five parents, verdicted
    ab538f3  the character swap       49 tags / 36 files, 14 vendored poses
    24f40f2  the clip fix             shrink-0, verdicted
    34f0e75  the guest restoration    3 sites

The site reads as Prof Rod's: his palette, his heading system, his chalk vocabulary, his character
at 50 sites, with Mator and Quackster present as the cast `visual-identity s5` describes.

## 5 - CARRY-FORWARD

- **The lip-sync trim** (ledger claim 3) - 9.4MB, operator's call, gated on what step 7's episode
  pages need.
- **`matorVariant` as a FIELD name** and `MatorRecommendsBadge` - deferred to after step 5's content
  removal, per SOW-11 s7. Both are lying names whose rendered output is now correct; **and claim 2
  above is a reason to keep the field name as-is longer than planned, since Mator is cast and a
  `matorVariant` on a Mator card is not a lie at all.**
- **The workshops prices** against `RULING-005 s1`, with the operator's replacement direction
  recorded at SOW-11 ledger claim 7: what is available for LSE, LBS and others.
- **ROD THE HUMAN.** The operator's canon note - *"often rod the human appears"* - meets
  `visual-identity s9`'s halftone treatment: real photos of Rod Rivera get a warm halftone/duotone
  so the human and the cartoon share one printed-page world without being conflated. **No halftone
  treatment exists on this site.** New finding, unmeasured, and it belongs to whoever builds the
  About page and the episode surfaces.
- **The copy stream's queue** and the **motion-elements merge**, both unchanged from SOW-11 s7.

## 6 - THE INTEGER

**No total is claimed.** The restoration's measured window is 04:03 to 04:13 BST - **about 10
minutes** from the operator's canon note to the pushed fix. Earlier spans stand as filed.

## 7 - RESUME POINTER

**State:** `profrod-site@34f0e75` on `feat/build`, upstream `origin/feat/build`, clean, pushed -
ten commits ahead of `origin/main`. `profrodai/org@e2fddc1`, pushed. `make verify` green;
`scripts/check-vendor.sh` green on 14 artifacts.

**Nothing in step 4 is outstanding.** The next chartered item is step 5 (content), which
`BUILD-SOW-2` records as the operator's own courses and writing plus placeholder, with sa-site's 112
documents removed. That removal also unblocks the deferred `matorVariant` rename.

**Do not re-pay:** a swap rule that ignores labels will flatten cast into inhabitant (35); a
one-directional search window cannot see what follows (36); and **a measurement taken after your own
edit describes your edit, not the world** (s2) - which is the sharpest form of the class this chain
has paid for thirty-six times.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** The operator's canon note about the trio and Rod-the-human is recorded at ledger claim
2 and s5 so a fresh Claude finds it in the corpus rather than in a transcript. `SOW-11`'s wrong
claim is withdrawn here and NOT edited there, per append-don't-revert.
