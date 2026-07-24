# SPARRING CHARTER — PROF ROD MOTION-ELEMENT RECON & GAP MAP
## Which animated elements the classroom needs, assessed from bytes

**Created:** 2026-07-23 · **Last-updated:** 2026-07-23 · **Status:** ACTIVE
**Genre:** charter (assigns work to one stream; binds nothing beyond the assignment) · **Authority:** sparring, operator-directed
**Home:** `profrodai/org` root `ruling/`, beside the flywheel directive. The PROFROD Master seats the stream and owns its SOW chain; the DuckTyper Master's lane is READ-ONLY recon ground.
**Companion:** `brand/PROFROD-VISUAL-IDENTITY-v1.md` (the classroom spec — the vocabulary this charter animates) and the brand guide v0.4 + v0.5 delta.

---

## 0 — THE MISSION, ONE SENTENCE

Enumerate the animated elements that exist in the engine for Sovereign Agents (the kidney, the atomic burst, and whatever else the bytes show), classify each against the Prof Rod classroom vocabulary, and file a GAP MAP naming which elements are shared-and-reskinnable, which are SA-exclusive and stay home, and which classroom elements must be created new — prioritized by what actually ships first.

## 1 — WHY A RECON STREAM AND NOT A LIST FROM MEMORY

The operator named two SA elements from memory ("the kidney, the atomic burst, etc."); the "etc." is the point. An element inventory built from anyone's memory — Sparring's included — is an unproven re-implementation of knowledge that exists as bytes in the engine repo. The stream reads the live element library, the motion-primitive palettes, and the SA brand descriptor's consumed slots, and every row of the gap map cites `file:line`. Unread is unknown, never guessed.

## 2 — RECON PROTOCOL (read-only; another Master's lane)

1. **Ground:** the DuckTyper engine monorepo (locate by recon under `/Users/riverar/repos/profrodai/sovereignagents/`; verify with `git rev-parse --show-toplevel`; never assume the path). The stream READS; it changes nothing there. Any source-side need is a filed cross-lane request to the DuckTyper Master.
2. **Enumerate:** (a) every animated/graphic element in the SA library — name, what it depicts, where it renders (comic scenes, HUD cards, transitions, site), which motion primitives it uses; (b) the closed motion-primitive palette itself (named entrances, exits, emphasis pulses, morphs — the doctrine says no one-off animations, no linear easing; the recon confirms the palette's actual names from bytes); (c) the SA brand descriptor's animation-relevant slots, so the Prof Rod descriptor's needed slots are known by construction.
3. **Classify every found element into exactly one bucket:**
   - **SHARED-RESKIN** — brand-agnostic mechanics that re-render under the Prof Rod descriptor with palette/props swapped (e.g., a generic pop-in, a caption sync mechanic, a panel wipe). Cheapest wins; find all of them.
   - **SA-EXCLUSIVE** — elements that ARE the workshop (orbital iconography, atomic-industry props). These stay home; the classroom does not borrow the workshop's badge. Name them so nobody re-skins one by accident.
   - **MECHANIC-PORTABLE, PROP-NEW** — the animation mechanic exists but the on-screen object must be redrawn as a classroom prop (an SA burst becomes a chalk-dust puff using the same emphasis primitive).
4. **File as `lifecycle: RECON`, `status: FINDING`** — verified observation, commit-bound, checks named — in the stream's SOW chain under the PROFROD Master. Board-blindness note applies (profrodai/RULING-003 §4): the SOW is graded by path, not by the board.

## 3 — THE CANDIDATE CLASSROOM CATALOG (Sparring's half of the work — the stream verifies feasibility against the palette, adds what the bytes suggest, and prices each)

Tiered by what ships first. Every element animates a prop from the visual-identity spec §4; none invents a new prop.

**TIER 1 — needed for EP-01 and the first Prof Rod HUD cards (assess these first):**
1. **Chalk line draw-on** — diagrams and underlines draw themselves in Chalk White on Chalkboard Green, slightly imperfect stroke; the signature reveal for concept beats (the five-beat structure wants exactly this for THE HIDDEN ASSUMPTION).
2. **Chalk dust puff** — the emphasis pulse in classroom clothing; punctuates a landed point; candidate reskin of an existing burst-class element.
3. **Eraser wipe** — THE Prof Rod transition: a board eraser wipes the frame to the next scene, leaving faint chalk ghosting. (Verify against the palette's existing wipe/exit primitives.)
4. **Chalk word write-on** — caption/keyword text written as chalk, ideally syncable to the word-level voice alignment the engine already has; the classroom's version of kinetic typography.
5. **Index card deal/flip** — cards slide or flip in for takeaways and module reveals; candidate reskin of an existing panel-entrance primitive.
6. **Gold star award** — a sticker-style star placed with a small earnest pop (never confetti, never hype); reserved for earned-mark moments per the ceremonial rule.
7. **Red margin-rule draw** — the vertical Sweater Red line draws down to open essay-derived cards; one second of brand signature.

**TIER 2 — needed for the site build and the episode archive:**
8. **Filmstrip advance** — sprocketed strip steps one frame with a subtle mechanical jump; the video-archive hover/transition chrome.
9. **Projector flicker & light cone** — a soft warm flicker and dust-in-beam for video-player surfaces (pairs with Projector Blue if the operator keeps it).
10. **Page turn** — composition-notebook page flip for sequential teaching content.
11. **Pointer-stick tap** — Prof Rod's pointer taps an element, which responds with the standard emphasis pulse; the character-adjacent interaction.
12. **Graph-paper draw-in** — the faint grid fades/draws in behind builder content.
13. **Pennant wave** — a small idle flutter for track headers; idle-class, budget-priced.
14. **Report-card stamp** — the integer block arrives with a muted stamp settle; the receipts beat's visual verdict. (Earnest; the anti-hype register governs — no slam, no shake.)
15. **Halftone dissolve** — photos and stills resolve from halftone dots; the human-photo treatment given motion.

**TIER 3 — charming, deferred until the ratchet earns them:**
16. **School-bell ring** (audio-paired scene open/close) · 17. **Slide-carousel clunk** (deck-style advance) · 18. **Chalk ghosting** (prior diagram faintly visible under a new one — continuity across beats) · 19. **Filmstrip countdown leader** (3-2-1 cold open for episodes) · 20. **Due-date card slot** (dated-entry motif for the Ledger archive).

**Character poses are a SEPARATE inventory** (visual spec §5 lists the needed vocabulary: at-the-board, chalk-in-hand, lectern, book-stack, seated-reading, thinking, presenting-toward, small-celebration). The stream records which poses exist vs needed in the same gap map but as its own section — poses ride the existing character pose-library backlog, not the element pipeline.

## 4 — THE DELIVERABLE: the gap map (one SOW, one table, every row cited)

Per element (found or candidate): **name · classroom prop it animates (spec §4 ref) · bucket (SHARED-RESKIN / SA-EXCLUSIVE / MECHANIC-PORTABLE / NEW) · primitive(s) it maps to, from the palette's real names at `file:line` · where it renders (comic / card / site / transition) · tier · rough cost class (reskin / redraw / new-mechanic) · descriptor slots it consumes.** Plus two closing sections: the SA-exclusive keep-out list, and the pose-inventory delta. The map ends with a RECOMMENDED BUILD ORDER: Tier 1 sorted by (needed-by-EP-01, then cheapest bucket first).

## 5 — CONSTRAINTS (the doctrine that governs, restated once)

- **The closed-palette law:** every element resolves to NAMED primitives from the existing palette or files a palette-extension request — never a one-off animation, never linear easing. An element that needs a new primitive says so explicitly; the primitive request routes to the DuckTyper Master.
- **The ratchet:** this charter authorizes ASSESSMENT. Element CREATION is engine work, earned by shipped issues, sequenced by the DuckTyper Master against paid demonstrated per-issue costs — the gap map's build order is input to that sequencing, never an override of it. Engine-tinkering-as-content-avoidance is the named failure mode; the gap map exists precisely so element work is pulled by content needs, not pushed by enthusiasm.
- **Micro-moment budgets stand:** 2–4 character moments per episode, ≤24 frames each, at most one wink. New elements don't inflate budgets; they spend them better.
- **Fail-closed descriptor:** every element's colors and props resolve from the Prof Rod descriptor (source of truth: the visual-identity spec §2); nothing inherits from the SA descriptor; a missing slot throws.
- **The register:** earnest, warm, precise. No confetti, no screen-shake, no hype physics. The most exuberant thing in the classroom is a gold star, and it is earned.
- **Render is the verdict:** the gap map is paper; each element that gets built ends at the operator's eyes on real frames.

## 6 — SEATING AND RECEIPTS

The PROFROD Master seats the stream (suggested id: `motion-elements`), its SOW citing this charter AND the visual-identity spec by name — that citation is the receipt for both. Cross-lane requests (palette extensions, element builds) go to the DuckTyper Master by filed relay, citing gap-map rows. The profrodai Sparring reviews the gap map against §5 before any build request leaves the lane.

*Assess from bytes, animate the props, let content pull the motion. The chalk should squeak only when a lesson needs it to.*

— Sparring · 2026-07-23
