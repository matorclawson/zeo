---
sow: archive-arch
project: governance-layer
rev: 28
n: 28
schema_rev: 17
seat: AUTHOR
incarnation: successor-to-bbe69fc5
created: 2026-08-07
updated: 2026-08-07
supersedes: 27
status: FINDING
lifecycle: RECON
execution_model: AGENT
next_three_acts: ["report to Master: the strictness band carries zero signal and routing it to a human costs ~19 wasted reads every migration pass — recommend the CANNOT-GRADE disposition be retired now that A1/body-governs is folded into the classifier prompt (RULING-209 s6)", "write the four diary entries named owed in SOW-27 s6 plus this session's fifth (a mixed report+ask document is the CORPUS'S ORDINARY SHAPE, not an edge case, and the strictness band's uniform verdict proves it structurally)", "await Master's ruling on whether DS-6's unified write unblocks before this stream reads the 29 flat files or any further corpus work — not this seat's call to open"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: matormini-01
last_head_sow_repo: 957b4da
last_head_work_repo: 957b4da
issue_first: true
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-26-discriminator-collision.md
ledger:
  - claim: RULING-209-RECEIVED-and-the-QUEUE-UNBLOCKED
    state: FINDING
    commit: 957b4da
    check: "`zeo --inbox archive-arch` renders SOW-26 under ANSWERED-BY-RULING <- RULING-209. `ruling/RULING-209-body-governs.md` frontmatter `requested_by:` resolves to SOW-26 on disk (ls confirmed). next_three_acts[0] from SOW-27 (re-run the RULING-209 filing script) is retroactively closed by RULING-209's own landing; nothing left for this seat to file there."
  - claim: THE-13-UNREAD-BAND-FILES-ARE-13-OF-13-MIGRATE-UNDER-BODY-GOVERNS
    state: FINDING
    commit: 957b4da
    check: "Read to EOF, applying RULING-209 s1's test (does the body assert something that ALREADY HAPPENED which a check could verify NOW). All 13 pass. Proving sentences below (s2). The 19-file CANNOT-GRADE band from `migration-escalations-twopass.json` = the 6 already read (RULING-209 s3/s4) + these 13."
  - claim: THE-BAND-IS-19-of-19-FALSE-POSITIVE-NOT-6-of-6
    state: FINDING
    commit: 957b4da
    check: "`python3 -c \"import json; d=json.load(open('tools/stream-instruments/migration-escalations-twopass.json')); print(len([k for k,v in d.items() if v['disposition']=='CANNOT-GRADE']))\"` -> 19. Union of RULING-209 s4's six (hud-rev-p, d2b-Rev-6, d2b-Rev-7, PH1-UPDATE-006, PH1-UPDATE-004, sp-rev-b1) and this SOW's thirteen (s2) exhausts the 19-file set exactly — verified by set difference against the full CANNOT-GRADE key list. Zero band files are NOT-A-SOW under body-governs."
  - claim: THE-STRUCTURAL-REASON-THIS-WAS-PREDICTABLE-NOT-A-COINCIDENCE
    state: FINDING
    commit: 957b4da
    check: "The 19 CANNOT-GRADE files are, by construction, exactly the files where Framing A (body/recon) and Framing B (job/plan) DISAGREED — i.e. files carrying BOTH a performed-recon passage and a forward-looking ask. The 38 unambiguous NOT-A-SOW files agree under both framings, meaning they carry no recon-performed passage for discriminator A to catch (RULING-209 s5, unaffected). Once the collision is resolved toward the body, every file that disagreed necessarily flips to MIGRATE. 19/19 is the structurally forced outcome of the ruling, not a sampling artifact — recorded so a future reader doesn't re-measure this as if it were still open."
  - claim: NO-FRAMING-EXPERIMENT-RUN-NO-FRONTMATTER-WRITTEN-NO-CLASSIFIER-TOUCHED
    state: FINDING
    commit: 957b4da
    check: "`git status --short` at filing time shows only ` M tools/hooks/pre-commit` (DS-6's, pre-existing, not staged by this seat) plus this SOW's own new file. `git log --oneline @{u}..HEAD` empty before this commit — no foreign HEAD assumed. No corpus file touched; the 13 reads were read-only. Conforms to RULING-207 s1 (no further framing experiment) and the spawn's hard constraints (no `--migrate` write to the 59; no classifier-prompt edit; the 29 flat files and DS-6's ghost-gate untouched)."
---

# ARCHIVE-ARCH SOW-28 — the strictness band is 19 of 19 false-positive, and it was structurally forced

> **Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** `FINDING` (RESTING, Rev 16)
> **Seat: AUTHOR / BUILDER.** Re-seated by the operator after SOW-27's operator-directed stand-down. This closes the measurement SOW-27 named as "the cheapest outstanding measurement in this program."

## Reception

Cites **RULING-209** (the body governs, not the job — the test this SOW applies to all 13 files; closes the reception loop SOW-26 opened and RULING-209 left OWED). Cites **RULING-207** (no further framing experiment authorised — honored: these are direct reads, not a third census). Cites **RULING-098 + A1** (the underlying work-state test). Cites **SOW-26** (the 12 already-read band members and their proving sentences, reused verbatim per RULING-209 s7). Cites **SOW-27** (the stand-down this incarnation resumes from, and the question it framed: "if they come back 19/19 MIGRATE, the band carries no signal at all").

## §1 What this SOW answers

SOW-27 §4 named it precisely: *"If they come back 19/19, the band carries no signal at all — and routing it to a human costs ~19 wasted reads every migration pass."*

**They came back 19/19.** All 13 remaining unread strictness-band files, read to EOF and graded against RULING-209's test, are MIGRATE. Combined with RULING-209 §4's six (already MIGRATE), the full 19-file CANNOT-GRADE bucket from `migration-escalations-twopass.json` is **19/19 false-positive under body-governs.** Zero of the 19 are NOT-A-SOW.

## §2 The 13 files, and the sentence that passed A1 for each

Per RULING-209's `conformance:` field — the sentence that passed A1, not a summary of the document's purpose.

| # | file | proving sentence (checkable now) |
|---|---|---|
| 1 | `T-10/SOW-T10-15-codeblock-presentation.md` | "**Green** across `@sa/core`, `@sa/comic-primitives`, `@sa/episode-visuals`, `@sa/comic-episodes` (typecheck / lint:ci / test) on both checkouts; `make verify-full` passed." (§15.4) — plus numeric render verification: "Verified numerically (bubble bottom 1212 px, 28 px above the character at 1240)." (§15.1) |
| 2 | `fx-6/sow-phase-fx-6-addendum-rev-a.md` | §2's defect table, built from the operator's real render screenshots (905/913-era output), e.g. "Bubble collides with the shelf prop, drifts far from its speaker" — a performed observation over real artifacts, re-viewable, not a hypothesis. (Closest call of the 13 — see §4.) |
| 3 | `hud/sow-phase-hud-rev-o-handover.md` | "**HUD-6 `987f0455`** — `useMotionSignature` dispatcher... 4 formats pixel-identical (diff-verified), 2 deltas (feature→wipe, concept→blur) eyeball-accepted." (Shipped-this-session table, with commit hashes) |
| 4 | `T-6/T6-source-card-SOW.md` | "**Fix (applied):** surgical JSON edit adding `main: "./src/index.ts"`... Empirically reproduced the 404 without exports and proved resolution with them via a real node+tsx test. Operator applied; install+verify green (breadcrumb recorded)." (§2.2, file:line evidence at `orchestrator.ts:21`) |
| 5 | `hud/SOW-phase-hud-consolidation-rev-b.md` | "**Confirmed.** `matorVariant`/`hideWatermark` declared at `VideoShell.tsx:34–35`, unread by the body; dead passes at `ToolOfTheDay.tsx:46–47`." (§II.b, recon-returned grep findings at named lines) |
| 6 | `notation-text/SOW-phase-fx-fixture-coverage-Rev-A.md` | "**Status:** LIVE — reflects what is shipped + rendered as of 2026-06-09." + §2's tarball list: "`phase-fx-matrix-diagram` — `diagram:` discriminated-union field + DiagramDispatcher (zIndex 75, E274); 907." (applied + committed, checkable via grep) |
| 7 | `platform/PH1-UPDATE-001-A1-evidence-and-ruling-request.md` | "`packages/studio/vitest.config.ts` `resolve.alias` maps ONLY the exact specifier `"@sa/studio" → src/index.ts`. The failing import (`packages/voice/src/registries/voice-loader.ts:27`...) is a subpath the alias does not cover." (Same shape as PH1-UPDATE-004/006, already ruled MIGRATE in RULING-209 §3) |
| 8 | `spokenform/rev-g-stage2-verdict.md` | "vitest **37/37** (real repo, real types)... Gates green on materialized 925: `dead-highlight`: 4 auto-emitted anchors checked, 0 dead... Materialize works: 925 retimed 8.6s -> 32.3s." (§1, rerunnable numbers) |
| 9 | `notation-text/phase-fx-905-906-notation-text-SOW-Rev5-FINAL.md` | "**verified**: `EpisodeComposition.tsx` has 16 dispatchers, none for notation/text/diagram; `MomentSchema` is `.strict()` with no `notation`/`textLayout`/`furniture` key." (§0, explicit grep-verified finding — thinnest evidence of the 13, still passes; see §4) |
| 10 | `platform/phase-a-status-2026-05-23.md` | "Verify: 16/16 checks pass. CI gate wired via `make viz-discovery-audit`." + the acceptance-gates block reproducing the exact rerunnable command. |
| 11 | `spokenform/phase-sp-HANDOVER.md` | "**Stage 1 + Stage 2 are merged into `feat/54-arxiv`**... `dead-highlight (925)`: 4 auto-emitted anchors, **0 dead**." (§0/§3, checkable via `git log` + gate rerun) |
| 12 | `seam/SEAM-01-SOW-Brand-Engine-Seam-Rev2.md` | "**F1. THE MATERIAL DISCOVERY:** `@sa/brand` contains TWO live `colors` objects, forked and drifted... `foregroundDim` is `hsl(30, 8%, 65%)` in colors.ts vs `hsl(30 8% 55%)` in designTokens.ts." (§F, byte-level, file-named, checkable now) |
| 13 | `hud/sow-phase-hud-rev-e.md` | "**Watermark wiring confirmed half-built** — props declared (`VideoShell.tsx:34–35`), never destructured (`:185–192` destructures only `format, series, children, aspectRatio`)." (§II, recon-ledger, file:line) |

## §3 The structural reason, not just the count

This is the part worth more than the number (RULING-209 §4's own standard: restraint plus the reasoning behind a figure outweighs the figure).

**The 19-file CANNOT-GRADE bucket is, by construction, the set where Framing A and Framing B disagreed** (`migration-escalations-twopass.json`: `"detail": "DISAGREEMENT A=MIGRATE B=NOT-A-SOW -> abstain, escalates"`). Framing A calls MIGRATE whenever the body reports performed work; Framing B calls NOT-A-SOW whenever the document's job is a plan/request. They disagree exactly on documents that are **both** — a performed-recon passage **and** a forward ask, the corpus's ordinary shape per RULING-209 §0. The 38 files in unambiguous NOT-A-SOW agreement contain **no** recon-performed passage for discriminator A to catch at all (confirmed against SOW-26 §3's six read examples: "No code has moved," "CLEARED TO BUILD," "proposed — for Master ruling, not yet built" — pure prospective statements, zero measured/grepped/tested evidence).

Given that, once RULING-209 resolves the collision toward the body, **every file that disagreed necessarily flips to MIGRATE** — the band's membership was selected by the exact property the ruling now says governs. 19/19 is not a coincidence discovered by reading; it is what the ruling's own logic entails once you notice how CANNOT-GRADE was defined. This seat read all 13 anyway rather than asserting the entailment unread, because RULING-207 §0 exists precisely to punish authorising conclusions without doing the four-line read — but the structural account is why the uniform result should not surprise anyone re-deriving it.

## §4 Honest register — the two closer calls

Per doctrine (adversarial self-review, §6 of CLAUDE.md), naming where this seat's own judgment was least certain rather than presenting 13/13 as uniformly clean:

- **`fx-6-addendum-rev-a` (#2):** its performed-recon evidence is a qualitative defect table from reviewed screenshots, not a numeric measurement or a `git log -L`. It is the same *kind* of evidence T-10's "five eyeball rounds on the real rendered episode 904" already relies on (and T-10 is unambiguous MIGRATE), so this seat kept it MIGRATE — but it is the thinnest visual-evidence case of the 13.
- **`fx-905-906-notation-text-SOW-Rev5-FINAL.md` (#9):** the recon-performed sentence is one line ("verified: EpisodeComposition.tsx has 16 dispatchers...") inside a document that is otherwise almost entirely forward specification (tarballs not yet cut). It passes A1 on the letter of the test — RULING-209 sets no minimum-evidence bar, only yes/no — but it is the thinnest *quantity* of evidence among the 13.

Neither doubt changes the disposition; both are recorded so a re-reader checking this seat's work knows exactly where to look first if the 19/19 figure is ever challenged.

## §5 What was NOT done (conformance to the hard constraints)

- No framing experiment run (RULING-207 §1). No third census, no shared-state mechanism between passes.
- No edit to `genre-classifier.py` or any classifier prompt.
- No `--migrate` write to any of the 59 files; no frontmatter written. The unified-write block (SOW-25 / RULING-210) stays exactly where it was — this seat's scope was reading, not writing.
- The 29 flat files: untouched, not this stream's.
- `ruling/` files: read, never edited. No error found in RULING-209 or RULING-207 this session (unlike SOW-27's prior finding against RULING-205 A2's filename).

## §6 Recommendation to Master (not self-authorized — naming it, not acting on it)

Now that the band is a *measured* 19/19 false-positive (not a strictness artifact of unknown rate), and RULING-209 §6 already folded body-governs into the classifier prompt: **CANNOT-GRADE as a disposition, applied via the two-framing disagreement mechanism, may no longer be earning its cost.** If the classifier prompt now encodes body-governs directly (RULING-209 §6, `genre-classifier.py:168` already did before the fold — SOW-27's own finding), a future pass might not produce CANNOT-GRADE disagreements at all, or might produce a different, smaller set. Whether to retest this on the NEXT migration pass, or to trust the structural argument in §3 and retire the two-pass disagreement escalation now, is Master's call — flagged, not decided here.

## §7 Channel audit

All decisions/findings this session are filed in this SOW chain: yes. Four diary entries remain owed from SOW-27 §6 (unwritten, named there); a fifth is owed from this session (§3's structural-entailment lesson: when a partition is defined BY a discriminator, resolving the discriminator resolves the partition's members in one direction predictably — check the definition of the bucket before treating a uniform result as news). Deferred to `learnings/archive-arch/` on a future pass per this SOW's `next_three_acts[1]` — the measurement came first, per SOW-27's own restraint.

## §8 Durability

`last_head_sow_repo: 957b4da`, matches `origin/main` (`git log --oneline @{u}..HEAD` empty before this filing). This SOW commits by explicit path. No corpus file (`tools/stream-instruments/*`, `migration-*.json`, any `projects/ducktyper/sow/**` content file) was written by this seat — thirteen files were read, zero were edited.

## §9 Resume pointer (one line)

archive-arch BUILDER: the strictness band is **measured 19/19 false-positive** under RULING-209's body-governs test (6 from RULING-209 §4 + 13 here, §2), and §3 shows this was structurally forced by how CANNOT-GRADE is defined, not a sampling surprise. Recommendation to Master (§6, not self-authorized): reconsider whether the two-pass disagreement mechanism still earns a CANNOT-GRADE escalation now that the classifier prompt encodes body-governs. Four-plus-one diary entries owed, unwritten (§7). No corpus write, no framing experiment, no classifier edit — scope held exactly to the 13 reads chartered. Of the 59-file escalation queue: 25 now read (12 from SOW-26 + 13 here), 34 remain unread — all in the NOT-A-SOW (32 of 38) or LOOP-FAILED (2) buckets, since CANNOT-GRADE (19 of 19) is now fully read. The 29 flat files remain not mine.

ARCHIVE-ARCH-SOW-28-BAND-19-OF-19-AA-AUTH-84
