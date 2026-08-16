---
sow: hud
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
predecessor: none
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01.local
last_head_sow_repo: 9de632942ff8ad9e02a988853972fce08dfeff8e
last_head_work_repo: 9de632942ff8ad9e02a988853972fce08dfeff8e
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'Unify the twin union' /Users/rodbot/code/zeroemployeeorg/org/projects/ducktyper/sow/hud/SOW-phase-hud-rev-c.md → hit (line 186)"
    gate: "none — recon recording check, not a code gate"
---

# RECON — `hud` chain archaeology (RULING-241)

Per RULING-241: worklist entry `ducktyper/hud`, DARK, 16 files, pre-schema (no frontmatter anywhere
in the chain). Genre-first (RULING-098): every file's body records work-state — tarball ledgers,
commits, render verdicts, master rulings — so every file IS a SOW and is cited exactly like a
schema-era file.

**Read: 16/16 files, to EOF, oldest-first.** `zeo --inbox hud`: 0 rulings (16 documents, all
pre-schema/invisible to the tool — never touched by this org's current ruling system). No
`learnings/hud/` diary exists yet.

## Birth order (git birth-commit order lies; corrected by `--follow` + internal dated
cross-references — every file confirms the letter sequence is true chronological order: each
rev's own "Rev X delta (recap)" line names its immediate predecessor, and `--follow` first-add
dates rise monotonically b(2026-06-16)→c(same commit)→d(same commit)→e(same commit)→
f(06-18)→g(06-20)→h(06-20)→i(06-21)→j(06-21)→k(06-21)→l(06-21)→m(06-22)→n(06-23)→o(06-23)→
p(06-25)→q(07-02))

1. `SOW-phase-hud-consolidation-rev-b.md` (Rev B) — genesis, bulk-imported at `2995b5d`
   "adding all the sows that were before there" alongside c/d/e (same commit; letter order is
   the only ordinal available and it is internally self-consistent with f onward)
2. `SOW-phase-hud-rev-c.md` (Rev C)
3. `sow-phase-hud-rev-d.md` (Rev D)
4. `sow-phase-hud-rev-e.md` (Rev E)
5. `sow-phase-hud-rev-f.md` (Rev F) — `06e9b47`
6. `sow-phase-hud-rev-g.md` (Rev G) — `3cf8544`
7. `sow-phase-hud-rev-h.md` (Rev H) — `05823c0`
8. `sow-phase-hud-rev-i.md` (Rev I) — `ee69548`
9. `sow-phase-hud-rev-j.md` (Rev J) — `1bce8e6`
10. `sow-phase-hud-rev-k.md` (Rev K) — `d031006`
11. `sow-phase-hud-rev-l.md` (Rev L) — `6e48171`
12. `sow-phase-hud-rev-m.md` (Rev M) — `d70595f`
13. `sow-phase-hud-rev-n.md` (Rev N) — `3b2b000`
14. `sow-phase-hud-rev-o-handover.md` (Rev O) — `5492ac7`
15. `sow-phase-hud-rev-p.md` (Rev P) — `bc45f98`
16. `sow-phase-hud-rev-q-handover.md` (Rev Q, HANDOVER) — `10b3292`

**Non-conformant naming, recorded not fixed:** file `SOW-phase-hud-consolidation-rev-b.md` and
`SOW-phase-hud-rev-c.md` use a capital-`SOW` prefix; all thirteen later files use lowercase
`sow-`. Both spellings coexist in the same dir; not renamed here (RULING-241 s6: rename is
Master's, never the seat's).

**What this chain is (not this org's current schema/tool):** the chain is written for a
different, older execution era than this org's `zeo`/ruling system — a "master ↔ operator"
paste-relay workflow (`Rev 22 §I–II` doctrine, cited verbatim in every file's header, is a
DOCTRINE DOCUMENT this chain references but that is not present in this repo), targeting repo
`sovereignagents-platform` / worktree `sovereignagents-hud`, SOW-repo `sovereignagents-sows`.
None of that infrastructure is this org's `org` repo. `zeo --inbox hud` correctly reports zero
rulings because no ruling in *this* repo's `ruling/` was ever addressed to this chain — every
"ruling" cited inside the chain (D-F1…D-F5, D-G1…D-G3, HUD-2-Q1/Q2, HUD-4-Q1/Q2, HUD-5-Q1/Q2) was
adjudicated by a "master"/"operator" pair internal to the chain's own paste-relay world, not by
this org's Master/Sparring.

---

## 3a. The DoD as first stated, and what the last rev claims

**First stated** (Rev B, `SOW-phase-hud-consolidation-rev-b.md:20-38,231-238`): a target
dependency picture where `@sa/hud-sm-shorts` is the exclusive DIRECTOR of the hud format concept,
`@sa/render-remotion` becomes a format-agnostic substrate (today it carries hud's format
vocabulary — `formatAccents`/`formatLabels`/`VideoFormat`/`VideoShell` — a "reverse coupling"),
and a six-tarball ledger (HUD-1…HUD-6) delivers it. Global acceptance (`:231-238`): render-remotion
greps for hud vocabulary == 0; hud's `templates/shared/` holds no shims; every template imports
motion/primitives from `@sa/episode-visuals` and substrate from `@sa/render-remotion`; `make
verify-full` green; a boundary-lint (HUD-6, later HUD-10) freezes the separation.

The DoD then **grew** at Rev C (`SOW-phase-hud-rev-c.md:1,222-230`) from "consolidate" to
"consolidate, finish, elevate": nine formats (six existing + `announcement`/`job-spotlight`/
`shoutout`), the half-built watermark and motion-signature intentions finished, living
backgrounds and audio adopted. This three-word subtitle ("Consolidate, Finish, Elevate") is the
DoD from Rev C through Rev N; Revs O/P/Q drop the subtitle from the title line but not the scope.

**What the last rev claims** (`sow-phase-hud-rev-q-handover.md:3`): "HUD-8a COMPLETE... Remaining
cuts (strict order): 8b (job-spotlight) → 8c (shoutout) → 9 (audio) → 10 (guards)." The chain
ends **mid-flight, not at the DoD**: three of nine formats shipped (six legacy + announcement),
HUD-9 (audio) and HUD-10 (boundary guards) unbuilt, and Rev Q's own text records the session
ending on an **unresolved external hazard** — a multi-stream merge in flight whose outcome for
HUD's own deletions was never verified within this chain (`:83-89`, cited fully in 3e below).
Rev Q is explicitly a HANDOVER to "a fresh Claude in a NEW worktree" (`:1`) — the chain's last
word is a resume-pointer, not a closeout.

---

## 3b. Ideas / directions / proposals raised then dropped from later revs

**b.1 — HUD-3's original five-item hygiene scope narrowed to one item; two of the five are never
confirmed executed anywhere in the chain.** Rev B/C/D/E all pin HUD-3 (`phase-hud-hygiene`) as
FIVE items: delete `tokens.dead/`, drop the `katex` dependency, fix stale header comments, sweep
`.bak` files, remove stale `@sa/hud-sm-shorts/schemas` tsconfig mappings, **and** "unify the twin
`VideoFormat` union" (`SOW-phase-hud-rev-e.md:237,241`, restated identically at Rev C `:182-186`
and Rev D `:211-215`). By the time HUD-3 actually lands (Rev I `:71-79`, Rev J `:8,47`, commit
`494045f5`), its scope has silently narrowed to a single, differently-discovered violation (a
render-cache directory misplaced under `packages/*/`) — the tokens.dead/katex/twin-union items
are absent from Rev I §6's cut description. Grep for `tokens.dead` across every file dated after
Rev E (`sow-phase-hud-rev-f.md` through `sow-phase-hud-rev-q-handover.md`) returns **zero** hits
except one incidental Rev P mention of the *directory* as the site of an unrelated dead constant
(`sow-phase-hud-rev-p.md:21`) — not a removal record. `Unify the twin union` similarly returns
zero hits in F through Q. **Confirmation the union was never unified:** Rev O's own recon states
it as a live finding, presented as new: *"The `VideoFormat` union has TWO independent sources of
truth (the SOW §241 said HUD-3 unified them; live bytes show it did NOT)"*
(`sow-phase-hud-rev-o-handover.md:36-39`) — i.e., eleven revisions later, the chain rediscovers
its own dropped item as if new, and HUD-8a has to add the new `announcement` format to **both**
unions by hand (`:37-39`) rather than to one. **Where it vanishes:** last full statement Rev E
`:237,241` (2026-06-2x); silently absent from Rev F `sow-phase-hud-rev-f.md` onward; rediscovered
as a "finding" at Rev O `:36-39`.

**b.2 — Phase HUD-M ("templates compile to moments," the C2 convergence path) — sketched, then
never mentioned again.** Introduced Rev D as a full architectural option with four named open
problems (`sow-phase-hud-rev-d.md:50,272-274`), carried into Rev E's decision ledger as item 13
(`sow-phase-hud-rev-e.md:322`) and its deferred-futures section (`:298-301`), explicitly slated to
"prototype with `announcement` (simplest format) after this SOW closes" (`rev-d.md:50`).
`announcement` shipped at HUD-8a (Rev P, `sow-phase-hud-rev-p.md:17`) — the exact trigger
condition HUD-M's own text names — but HUD-M is **never mentioned in Revs F through Q**: grep for
`HUD-M` across all sixteen files returns hits only in Rev D and Rev E. No file records a decision
to drop it; it simply stops appearing once the trigger condition (announcement shipping) arrives.
**Where it last appears:** Rev E `:298-301` (2026-06-2x). **Where it vanishes:** absent from Rev F
(`06e9b47`, 2026-06-18) onward through Rev Q (2026-07-02); no stated reason.

**b.3 — Phase HUD-LS's "seam sign-off" decision item (14) fades from the numbered decision ledger
after Rev L, though the adjacent operational "LS-fork trigger" survives.** Decision 14 ("confirm
the principle that hud's future LS plug-in is LLM→frozen-frontmatter... sign it now") is
introduced Rev E (`sow-phase-hud-rev-e.md:323`) and is carried, by number, in every rev's
"Carry-forward" list through Rev L (`sow-phase-hud-rev-l.md:109`: "...convergence (13), HUD-LS
seam (14)"). Revs M/N/O/P/Q abandon the numbered-decision-ledger format entirely (replaced by
"Action items"/"banked lessons" prose) and **decision 14 itself is never again named or marked
resolved** — grep for `HUD-LS seam` across M/N/O/P/Q returns zero hits. The related but distinct
idea — "signal LS when HUD-8 freezes `DailyVideoSchema`" — does survive and is tracked to the end
(`sow-phase-hud-rev-q-handover.md:94`: "STILL OPEN... if not yet done, this is overdue") but the
formal "sign the doctrine now" ask (item 14) itself is dropped without a resolution line.
**Where it last appears, numbered:** Rev L `:109` (2026-06-22). **Where it vanishes:** absent
from Rev M (`sow-phase-hud-rev-m.md`, 2026-06-22 same day, different section) onward.

**b.4 — HUD-9's original design (hand-rolled `@sa/voice` wiring) — not dropped but fully replaced;
recorded for completeness since Rev C/D's own framing calls it out as a live redirection, not a
silent one.** Rev C names HUD-9 `phase-hud-voiceover`, "recon-gated," to "connect `@sa/voice` VO
output... via SafeAudio" (`SOW-phase-hud-rev-c.md:78,232-234`). Rev D redefines it wholesale to
`phase-hud-audio`, "C1: adopt the materializer" (`sow-phase-hud-rev-d.md:106,261-270`), explicitly
citing the pipeline-convergence analysis as the reason. This is an example of the chain **doing
the "extended, not dropped" thing correctly** — Rev D states outright why the earlier design is
superseded — included here as a negative case (contrast with b.1–b.3, where no such explanation
was ever filed).

---

## 3c. Claims asserted without a check (SHIPPED/done with no runnable proof at the time stated)

**c.1 — commit `abf6af85`'s message asserts "(render byte-identical)" with the verdict unrun.**
Recorded as an open gap by the chain itself: *"the render verdict has not been run... This was
flagged at commit time"* (`sow-phase-hud-rev-f.md:9,56-57`). Not resolved until `sow-phase-hud-rev-h.md:9,26,49`
(RH-4, three revisions and an unspecified number of days later) reports it GREEN. Between Rev F
and Rev H the claim sat asserted-but-unverified in a pushed, doctrine-immutable commit message
(Rev F/G both explicitly decline to rewrite it — `sow-phase-hud-rev-g.md:30`).

**c.2 — Rev F's two named root-cause claims for the render-harness break were both wrong.**
`sow-phase-hud-rev-f.md:30,77` asserts the render-cli "swallows" stderr (`render-loop.mjs:76`
runs `execSync` with no piped stderr) and names a leading suspect (missing media-vault link /
unset `SA_MEDIA_ROOT`) for the underlying failure. Both are asserted as diagnosis, not verified
against live bytes at the time of writing. `sow-phase-hud-rev-g.md:10,72,74` disproves both:
`render-loop.mjs:76` already used `stdio: "inherit"` (the SOW's own prior claim was wrong), and
the real break was a C2PA namespace tag in a Canva-exported SVG, unrelated to media-vault/env.

**c.3 — Rev O's accent-color pin, `colors.accentLight`, was asserted without checking it exists.**
`sow-phase-hud-rev-o-handover.md:33` states as an "operator decision, baked in": "ACCENT COLOR for
announcement = `colors.accentLight` (`hsl(45,70%,65%)`...)". `sow-phase-hud-rev-p.md:21` reports
the token "exists ONLY in the dead path `render-remotion/src/tokens.dead/colors.ts`, zero live
refs — writing it fails tsc," and additionally that accents must be 6-digit hex (an `hsl()`
string breaks a `${accent}1a` alpha-append convention the codebase relies on elsewhere) —
corrected to raw hex `#E4C567`.

**c.4 — Rev O's 8a-retire POST-condition ("`DailyPost` grep across packages+apps == 0") was
asserted as an achievable gate without checking a legitimate surviving consumer.**
`sow-phase-hud-rev-o-handover.md:60` states the gate as a bare count. `sow-phase-hud-rev-p.md:25`
reports it "unachievable" because `generateVideoCover`'s own `loadDailyPost` reading the cc
`allDailyPosts` legitimately contains the substring "DailyPost" and correctly survives —
corrected to a narrower, identifier-scoped post-condition.

**c.5 — the six authored fixtures were asserted (implicitly, by being authored specifically to
cover all six formats) as sufficient for the HUD-1 render-verdict "the two fixtures present at
both endpoints" scope was not.** `sow-phase-hud-rev-f.md:85-94` authors four fixtures explicitly
to fill gaps so "per-format coverage now shows a committed file on all six format lines" — framed
as completing the verification surface. `sow-phase-hud-rev-h.md:10,103` reports the actual RH-4
verdict covers only **two** of the six (the four authored fixtures postdate the baseline commit
`aaffb5cd` and structurally cannot form a before/after pair), banking the lesson "author
verification fixtures at or before the baseline they verify against" as a self-correction of the
Rev F plan.

---

## 3d. Open questions answered in prose (question line → answering line)

**d.1** Question: `sow-phase-hud-rev-f.md:22-34` (§0.F, D-F1 through D-F5 — sequencing, HUD-RH
scope, swallowed-stderr fix, commit hygiene, the pushed claim). Answer: `sow-phase-hud-rev-g.md:22-34`
(§0.G, "Master ruled all five this session; recorded here as binding").

**d.2** Question: `sow-phase-hud-rev-g.md:146-150` (§8, D-G1 comparator architecture, D-G2
Mator/sprite naming — plus D-G3 raised and answered same-rev). Answer: `sow-phase-hud-rev-h.md:22-32`
(§0.H, "All are now closed").

**d.3** Question: `sow-phase-hud-rev-i.md:24-28` (§0.I, HUD-2-Q1 dead-schema disposition,
HUD-2-Q2 whether to run the render gate on a pure re-export). Answer: same file, same section
(`:24-28`) — asked and answered within one rev, both marked "RULED" inline.

**d.4** Question: `sow-phase-hud-rev-j.md:21-28` (§0.J, HUD-4-Q1 mount-target scope fork,
HUD-4-Q2 watermark on/off default). Answer: `sow-phase-hud-rev-k.md:20-25` (§0.K, "both resolved +
executed").

**d.5** Question: `sow-phase-hud-rev-l.md:21-26` (§0.L, HUD-5-Q1 palette+seed mechanism, HUD-5-Q2
opt-in granularity). Answer: same file (`:21-26`, ruled same-rev) — **then bytes-corrected**
one rev later at `sow-phase-hud-rev-m.md:15,29` (Q1's "accent-derived palette" premise corrected
against the live `AtmosphericPalette` enum shape).

**d.6** Question: `sow-phase-hud-rev-m.md:31` (§0.M, HUD-5.1-Q — "is chrome/body text color
brand-fixed, or can a scrim own it? ... no build until [a specific comparison render] is seen").
Answer: `sow-phase-hud-rev-n.md:9` ("Render-decided across two palettes: light scrim + dark text
beat dark-scrim+light-text").

---

## 3e. Blocked / held / deferred items, and whether a ruling landed

**e.1 — extract-post zod-validation gate. BLOCKED, no ruling landed within this chain.** Planned
as part of `8a-retire` (`sow-phase-hud-rev-o-handover.md:52-53`), split back out during execution
because `still.mjs` runs under plain `node`, not `tsx`, so the `.ts` schema isn't importable on
that path (`sow-phase-hud-rev-p.md:30`). A hand-rolled `.mjs` validator was explicitly rejected as
"a second drifting source of truth" (same line, citing the HUD-7 lying-abstraction finding). The
stated unblock ("unify `still→tsx` first, its own scoped cut") is never subsequently scheduled or
executed anywhere in the chain. Still open at the chain's last word:
`sow-phase-hud-rev-q-handover.md:103` ("STILL OPEN, STILL RELEVANT").

**e.2 — HUD-5.1b (secondary-text contrast over the living-background scrim). Deferred as its own
cut, never built within this chain.** First named `sow-phase-hud-rev-m.md:9,37,45,68`, carried
`sow-phase-hud-rev-n.md:9,37`, `sow-phase-hud-rev-o-handover.md:18`,
`sow-phase-hud-rev-p.md:28`, still open at `sow-phase-hud-rev-q-handover.md:101` ("STILL OPEN,
STILL RELEVANT"). No ruling ever closes or re-scopes it; it is simply reordered behind the
new-format cuts each time ("operator deprioritized vs HUD-8" — `rev-m.md:68`).

**e.3 — HUD-positioning-engine (a proposed spatial-distribution/measure-and-fit primitive for
variable text volume). Raised, explicitly NOT bolted onto the existing scene-director engine
(weak-abstraction risk named at the point of proposal), deferred.** Raised
`sow-phase-hud-rev-p.md:29` ("operator flagged on the 8a render; deferred, tracked"), still open
`sow-phase-hud-rev-q-handover.md:102` ("STILL OPEN; affects every format incl. the ones 8b/8c
add... operator deprioritized vs shipping formats"). No ruling; never built in this chain.

**e.4 — `.sa-backup` tracked-shadow files. Routed to another stream (WP), never confirmed
resolved within this chain (expected — it is outside HUD's own scope).** Flagged with explicit
urgency `sow-phase-hud-rev-l.md:10,118` ("WP's to remove... routed with that urgency"). No later
rev in this chain records WP's disposition — the chain's own worklist doesn't own this item, and
the visibility gap is structural (a cross-stream flag), not a dropped HUD commitment.

**e.5 — the multi-stream merge hazard at the chain's own end, unresolved when the chain stops.**
`sow-phase-hud-rev-q-handover.md:83-89` records HUD reported "READY" to merge into
`feat/54-arxiv`, and names one live hazard explicitly: "integ `feat/54-arxiv` still carries the
three files 8a-retire deleted... clean if no other stream modified them since `e2388da0`;
**delete/modify conflict** if a stream edited them." The rev's own §"FIRST ACTIONS for the new
Claude" (`:87-90`) assigns verifying this to whichever session picks the handover up next — no
verification of the merge's actual resolution appears anywhere in this chain, because Rev Q is
the chain's last file.

**e.6 — LS-fork confirmation. Fired, never confirmed landed.** The trigger fires at the HUD-8a
commit (`sow-phase-hud-rev-o-handover.md:66-67`, `sow-phase-hud-rev-p.md:3`: "LS-fork trigger
fired at the 8a commit (operator to confirm `feat/hud-ls` forked...)"). Still unconfirmed at the
chain's end: `sow-phase-hud-rev-q-handover.md:94` ("STILL OPEN... If not yet done, this is
overdue"). No ruling; a cross-stream dependency HUD cannot close unilaterally.

**e.7 — Repo-wide `.bak` cleanup chore. Recommended to the operator as separate, non-HUD work;
partially addressed, never confirmed complete.** First recommended `SOW-phase-hud-rev-c.md:251`
(decision 12, "operator to schedule `make clean-baks` outside Phase HUD, 67 files across 14
packages"). Carried as an open decision through `sow-phase-hud-rev-l.md:109`, which notes it is
"partially addressed: hud `.bak` cleaned; the installer-self-clean refinement banked" — the
repo-wide chore itself (the other packages) is never reported done anywhere later in the chain.

---

## Genre and status determination

Every one of the 16 files carries a body that records work-state (tarball ledgers, commits,
render verdicts, master/operator rulings) — genre-first (RULING-098), this IS a SOW chain, read
and cited identically to a schema-era one.

**Status derived from the tail (Rev Q):** the chain does not close. It is explicitly filed as
`# SOW ... — Rev Q (HANDOVER: fresh Claude, new worktree, post-merge)` — a live, ownerless
mid-flight handover with an unresolved cross-stream merge hazard (3e.5), an unconfirmed
cross-stream dependency (3e.6), three deferred-but-never-built cuts (3e.1–3e.3), and an unpushed
branch (`sow-phase-hud-rev-q-handover.md:96`: "branch was ~6 ahead of origin, unpushed at
handover"). This is the textbook HELD case per RULING-241 s4 (a live chain, ownerless at the
point this archaeology runs) — not CLOSEOUT (no relieving ruling, no DoD-met claim), not BLOCKED
(no single external obstruction stated as the reason work stopped — it stopped because the
session/context ended), not STALE (the chain's own internal dating is coherent and recent,
2026-06-16 through 2026-07-02, and its content is clearly still relevant/actionable, not a
fossil).
