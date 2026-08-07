<!-- ═══ INHERITED DOCTRINE - READ THIS FIRST ═══
This document is RE-DERIVED, not authored and not hand-copied, from the UPSTREAM corpus
sovereignagents/org: upstream bytes + a fixed transform list (pr-resync). Re-running the
derivation yields the same bytes, so this copy cannot drift by hand.
THREE READING RULES, binding on every Claude in this repo:
 1. A bare RULING-NNN citation inside this inherited text means the UPSTREAM ruling -
    read it as sovereignagents/RULING-NNN. THIS repo's own counter starts at 001, and a
    cross-corpus citation is written `<org-repo>@<path>` (profrodai/RULING-013).
 2. Named projects/streams in inherited text (ducktyper, quackverse, docs-sort, ...) are
    UPSTREAM records. They do not exist here.
 3. Local worktree paths, the sow_repo/corpus example values, and the layout references
    are rewritten by the transform. Everything else is verbatim upstream.
DIVERGENCE (profrodai/RULING-002): project trees live under `projects/<project>/` - NOT at
the repo root as the upstream corpus still does.
RE-SYNC DUTY (profrodai/RULING-001 §6): when upstream doctrine moves, re-run the derivation
in ONE commit. UPSTREAM-SHA below is the check - hash the upstream file; a mismatch means
the re-sync is due.
UPSTREAM: sovereignagents/org · INHERITED-AT: CLAUDE.md Rev 16 · SYNCED: 2026-08-01
UPSTREAM-SHA: 476fdaf44a39d07e83642098b2afd233c519f902f204e2e50c1b427efe3c4b24
═══ END INHERITED BANNER ═══ -->

# CLAUDE.md — REVISION HISTORY (Rev 1–17)

> Moved out of CLAUDE.md on 2026-08-02 per §12's shrink loop and RULING-202 §6.
> MEASURED: ~5,265 estimated tokens, 26% of CLAUDE.md, paid by every session of every
> stream and read only by a reviser. **Rev 18 appends HERE** and bumps the pointer in
> CLAUDE.md's header. Nothing is deleted: append-don't-revert (§5) governs this file.

<!--
REVISION HISTORY (this fixed-name index doc is the §5 exception: it lives at
CLAUDE.md permanently; history rides here, not in the filename. Per §12, every
revision states its DATE, net token delta, and the trigger that caused it.
Per §13, every revision is DATED and the doc carries a LAST-REVIEWED line so a
future reader can tell live doctrine from a fossil.)

DOC-DATE: 2026-08-02  ·  LAST-REVIEWED: 2026-08-02  ·  (Rev 17, 2026-08-02)  ·  REVIEW-CADENCE: per-sprint
(a reader past the cadence with no newer review line treats undated claims as
SUSPECT and re-verifies against the live repo — §13).

Rev 1  (2026-07-09) — initial doctrine fold (epoch lessons + GSD techniques +
  naming rule).
Rev 2  (2026-07-09, gemma-folded, +~net growth) — TRIGGER: peer proposal (Gemma)
  review. Added: Level-4 data-flow tracing, assumption-delta / boundary-value /
  must-NOT probes, the 401 pause-resume mechanic, untrusted-data fencing pointer,
  the §5 fixed-name-index exception. REJECTED with reasons inline: PRUNE/silent-skip
  (re-licenses forbidden autonomy), GSD document-tier precedence + autonomous
  dependency-aware undo (not our workflow), autonomous-agent infra rules —
  heartbeats, tool-schema tax, chunked-mode, async-compute (not our execution
  model; belong to the Wave-1 server executor's charter, not the little-Claude
  doc).
Rev 3  (2026-07-09, Sparring deltas, ~token-neutral: adds §12 + handshake, but §12 exists to
  drive future SHRINKAGE) — TRIGGER: Sparring review catching a factual bug.
  FIXED: §1's shell-semantics parenthetical was BACKWARDS (&& short-circuits;
  the hazard is ;/newline blocks) — corrected, and Boot Block 1 rebuilt as
  ;-separated read-only probes so worktree-list prints in the not-in-repo case.
  Added: §2 separator discipline; §1 Message-1 identity handshake; never-blind-
  retry-auth; the standing voiceId rule in §10; and §12 THE SHRINK LOOP —
  mechanize-then-compress, net-token-delta headers, and the rule that the NEXT
  revision must be triggered by a new paid failure, not by more folding.
-->
<!-- Rev 3 self-note: net token delta ~neutral. §12 is the mechanism that keeps
the next delta negative-or-neutral. If Rev 4 grows without a named failure in
its trigger line, that IS the failure §12 warns of. -->
<!-- Rev 4 (2026-07-09, ~small growth, §12-compliant: has a named paid failure) — TRIGGER:
D1 Rev 3, a paid failure. A fresh worktree failed `make verify` with 298 typed-
lint errors (`no-unsafe-*`, all resolving to `any`) in packages D1 never touched
(db, episode-visuals) with ZERO real TS errors — root-caused to unbuilt
generated types (Prisma client + upstream .d.ts), not code. FIXED: the worktree
ritual gains an explicit mandatory type-producer step (§10 step 5:
`make prisma-generate content-gen build-brand` before the first `make verify`)
and a type-starvation tell so the next stream recognizes it in one line instead
of four attempts. This is the §12 loop working: a real failure named a missing
rule; the rule is now in the ritual, not re-derived per stream. -->
<!-- Rev 5 (2026-07-09, correction, §12-compliant: named paid failure that FALSIFIED Rev 4)
— TRIGGER: D1 Rev 4. Rev 4's producer-step fix was written against the
"unbuilt generated types" cause; D1 ran the producers (green) and `make verify`
stayed BYTE-IDENTICALLY red (298 errors, same histogram) — falsifying that cause.
The real cause is a SECOND condition: `typescript-eslint` projectService losing
type info under the bulk `eslint .` run (files green individually, red in the
whole-package run). CORRECTED: step 5 now says producers are necessary-not-
sufficient and names the lint-infra condition + its escalation path; the
type-starvation tell now distinguishes the TWO causes. This is the §12 loop
self-correcting: a rule shipped against a cause that a later paid failure
disproved, and the doc must not carry the dead cause. Lesson banked: a doctrine
edit written against an UNVERIFIED root cause is itself a proxy failure — Rev 4
should have waited for E-a's result before generalizing. Future doctrine edits
that fix a gate wait for the fix to be PROVEN before they enter the ritual. -->
<!-- Rev 6 (2026-07-09, +small, §12-compliant: has a trigger AND adds a
staleness mechanism that pays for its own tokens) — TRIGGER: operator raised
that undated artifacts rot silently — a reader can't tell live doctrine from a
fossil, and "is this SOW still relevant or drafted 4 months ago?" is
unanswerable without archaeology (dozens of SOWs, no dates). ADDED: §13 the
timestamp/staleness discipline — this doc's DOC-DATE + LAST-REVIEWED + cadence
line (top of this block); the MANDATORY SOW timestamp+status header rule binding
on every stream; and the temporal-validity rule (a superseded doctrine line gets
a dated `valid_to`, per §5's append-don't-revert). This is the GSD temporal-
validity lesson applied to our own paper trail. -->
<!-- Rev 6 self-note: net token delta small-positive; justified because §13's
LAST-REVIEWED line is what lets a FUTURE reader trust or distrust the whole doc —
it pays for itself the first time someone reads this past its cadence. -->
<!-- Rev 7 (2026-07-10, +32 lines, §12-compliant: names a paid failure AND ships a mechanism that makes it structurally impossible to repeat) — TRIGGER: SEAM shipped a total brand/engine-separation claim that was HUD-only; no check caught it because SOW completion claims were unstructured prose. worldprops Rev R independently self-caught the same overclaim class — proving recurrence, not incident. ALSO: this landing promotes Rev 6's content into the canonical CLAUDE.md, which had gone stale at §11 — the promotion the Rev 2-6 snapshots recorded but never applied to the canonical name (the §13 staleness disease, found in §13's own home file). ADDED: §14 the canonical SOW schema — a completion claim becomes a structured, commit-tagged, check-bearing ledger entry (frontmatter), so the claim is falsifiable by construction; the SOW-authoring skill (docs/authoring/sow-authoring-SKILL.md) carries the full how-to so §14 stays short (§12). -->
<!-- Rev 7 self-note: net token delta small-positive; justified because §14's ledger keystone makes the SEAM failure — a SHIPPED claim no check could catch — unwritable in a conformant SOW. It pays for itself the first time it stops an unverifiable DONE from shipping. -->
<!-- Rev 8 (2026-07-10, +38 lines, §12-compliant: five holes surfaced by streams USING the schema across two projects and three desktops, before the linter exists to enforce it) — TRIGGER: F1 cross-repo ledger refs unrunnable without repo qualification (Python/QuackVerse CTO's empty skill-hunt: bare 6614cb9f didn't name the platform repo). F2 cat=bat breaks &&-chains. F3 SOWs had no location/host identity — proven by the SOW-13 record LOSS, where last_head would have flagged the unpushed work. F4 blocks assumed their cwd — every wrong-repo failure this session was an unanchored block. F5 blocks were unaddressable — no id scheme to reference them. ADDED: §15 the stream orientation & anchoring protocol (identity block with sow_repo/work_repo — self-evident names, ONE work_repo hard rule, last_head_* durability tripwires; anchor-every-block; block-id scheme); §14 repo-qualified refs + §15 pointer; §2 cat=bat + §15 pointer. The linter (B) will require §15 conformance. Names sow_repo/work_repo (operator's correction) supersede the repo/code_repo naming of the first Rev-8 draft — explicit over implicit, so a little Claude cannot trip over which repo is which. -->
<!-- Rev 8 self-note: net delta justified — §15's identity block turns the silent lost-commit (SOW-13, the SEAM failure at the record layer) into a visible drift flag, and clustering all five orientation rules in ONE section means a booting Claude reads the whole protocol in one pass instead of reconstructing it from five scattered clauses. Holes found by USE, hardened before the enforcing tool exists. -->
<!-- Rev 9 (2026-07-10, +10 lines, §12-compliant: two schema holes + one contract, found in use across two projects, that make "done" mean done) — TRIGGER: (a) QuackVerse Stream-B filed a SHIPPED CLOSEOUT whose checks ("it installs", "it imports") PASSED and would have passed the linter — proving PRESENCE while claiming BEHAVIOR; the keystone required a check to EXIST, not to prove behavior. (b) EDITORIAL-RECON had no honest state for a recon: a verified observation is not a landed change, but only SHIPPED carried the keystone — so findings had to mislabel themselves. ADDED: §14 the check must prove behavior not presence (banned: the narrow runnable check; kept: explicit "none — <reason>" for perceptual verdicts) + the `gate:` field; the `FINDING` state (scoped to lifecycle: RECON); §6a the project gate contract (every project has a Makefile mandated gate, `make verify` = the DoD constant — formalizing the lean the doctrine already had). SPLIT OFF (not this revision): the concrete Makefile/hooks engineering program, and pydantic-for-the-linter — both separate charters. -->
<!-- Rev 9 self-note: net delta justified — the behavior-vs-presence tightening closes the deepest SEAM variant (a real check that proves the wrong thing, which the letter of §14 permitted), and §6a makes the fix MECHANICAL rather than heuristic: because the gate is a doctrine-mandated constant, a check either runs it or it doesn't — no guessing each repo's definition of done. The operator's insight: we control the process, so the DoD is uniform by fiat. -->
<!-- Rev 10 (2026-07-11, +1 lines, §12-compliant: sharpens THE ONE LAW itself — the governing metric refined from raw count to sustainability) — TRIGGER: the operator's deeper reframe, ruled by Master for all streams: the north star is no longer "issues shipped" as a raw count but "sustainable cadence — can the operator publish daily for 365 days without the manual-work cost that killed every prior attempt?" Issue #1 remains the end-to-end proof; the metric that GOVERNS is sustainability. CONSEQUENCE: anything reducing the operator's per-issue manual time is ON the critical path, not adjacent — this inverts the reflexive "real but not issue #1" caveat that mislabeled per-issue-cost-reducing tooling (schema, linter, behavior-gated done, the coordination board, and above all pipeline completion like LLMaLS) as adjacent when it is central. ADDED: the sustainability sharpening folded into "the one law". -->
<!-- Rev 10 self-note: net delta minimal (one paragraph sharpened + changelog); justified because it corrects the FRAME every stream reasons under — a stream applying the old raw-count law would deprioritize the exact manual-time-reducing work that the sustainability law puts on the critical path. The smallest edit with the largest reframe: the law was right that the org ships content; it was underspecified on what "shipping" must be measured by (sustainably, not once). -->
<!-- Rev 11 (2026-07-11, +~9 lines, §12-compliant: Master's ruling on SOW-26's schema questions + a two-actor §SHARED-MAIN) — TRIGGER: (a) DOCS-SORT SOW-26 posed three schema-evolution questions; Master ruled — n: counter with disk-filename enforcement, schema_rev: bound to the CLAUDE.md Rev, and a dated skill version header. (b) §SHARED-MAIN paid a SECOND first-party time this session (DOCS-SORT hardcoded last_head 56c3006 from memory in SOW-25; then a push-verdict line named STALE foreign commits over the live enumeration printed beside it) — two independent actors (Track-A, DOCS-SORT), the §12 recurrence bar cleared. ADDED (schema): §14 n: (identity counter — linter reads the real filename off disk, asserts <sow>-SOW-<n>-<slug>.md + fresh-increment + no -RevN; folds into planned v1 filename check) and schema_rev: (CLAUDE.md Rev a SOW was authored against — era-aware linting + mechanical STALE-SCHEMA flag); §5 fixed-name docs incl. the SOW-authoring skill carry a dated doctrine-Rev header. ADDED (drift, adopted-in-use): §15 §SHARED-MAIN (find your commit by path not position on a shared trunk; state git-facts only after a content-addressed read — §6's instrument/ground at the record layer); §4 §SOW-COMMIT (commit your own SOWs immediately — APPLY≠COMMIT governs code, not reports; SOW-13 generalized); §2 §COMMIT-MSG-HAZARD (flat commit messages — parens/arrows/! trip zsh continuation). -->
<!-- Rev 11 self-note: growth rev, justified — three additions were Master-ruled schema (not foldable elsewhere) and §SHARED-MAIN cleared the recurrence bar on two independent actors (Track-A + DOCS-SORT, the latter paying it twice this session). Compression QUEUED not realized: schema_rev mechanizes §13's manual backfill (that prose shrinks to a pointer once the linter flags STALE-SCHEMA), §SHARED-MAIN mechanizes into a content-address/linter check, n: folds into the v1 filename check — each pays its tokens back when its gate ships (§12). -->

<!-- Rev 12 (2026-07-11, +~6 lines net, §12-compliant: three governance-self-conformance folds ruled from SOW-29, each with a named paid failure, each enabling later compression) — TRIGGER: Master's ruling on DOCS-SORT SOW-29. (a) The SOW-authoring skill went STALE and only a human resume caught it — the §13 currency disease in §13's own author's output (2nd instance: Rev 7 caught it in §11, this session in the skill), clearing the §12 recurrence bar. (b) Channel-discipline slipped in DOCS-SORT (SOW-27 correction), then EDITORIAL-DESIGN and LLMaLS-HUD pre-caught it and filed SOWs. ADDED: §13 governance-docs-FIRST (schema_rev staleness's first corpus is the skill + DOCS-SORT chain); §5 SELF-LINT-BEFORE-YOU-FILE (filing gate, governance NOT exempt); §9 §CHANNEL-DISCIPLINE (decision/ruling/finding -> SOW, never chat). -->
<!-- Rev 12 self-note: net +~6 lines, justified — all three make the governance stream mechanically subject to its own governance (the gap the operator named). Compression QUEUED: Fold 1 mechanizes §13's manual backfill (shrinks to a pointer once the linter targets governance-docs-first — seed shipped in Impl-B v0.2, sow-lint@9529b0f); Fold 2 turns self-lint from habit to gate; Fold 3 closes the chat-leak that made rulings un-findable. Each pays its tokens when its gate ships (§12). -->

<!-- Rev 13 (2026-07-14, +~15 lines incl. changelog, §12-compliant: three PROMOTE folds,
each with named paid failures across 3+ streams, wording co-signed Master + Sparring and
recorded verbatim in DOCS-SORT SOW-58 §1 BEFORE landing) — TRIGGER: the postmortem-corpus
disposition (SOW-56 analysis by recurrence → SOW-57 Sparring disposition → SOW-58 co-sign).
ADDED: §3 charter-cause-is-an-instrument (4 streams + Master 3x this session — the Rev 4→5
scar one layer up); §0 orient-in-the-decided-state (3 streams re-litigated settled rulings);
§2 §DELIVERY-CHANNEL interim pointer with valid_to (4 streams; mechanization chartered
separately: make file-drop + fingerprint gate). REINFORCE ruled zero-growth: 8 validated
rules stay as-is, validation recorded as diary counts not prose. META-FINDING (standing
principle, zero new prose): an adherence failure gets a GATE or a FRICTION-FIX, never a
re-statement — for channel-discipline: closeout self-audit line (lands in the closeout
template/skill, chartered) + diary friction-parity design requirement. -->
<!-- Rev 13 self-note: growth is three pointers-to-paid-failures, all pre-co-signed at the
record layer first (SOW-58) — the first revision landed AFTER its wording was durable, per
its own channel-discipline. Fold 3 carries its own valid_to: it shrinks to a pointer when
the wrapper ships (§12 mechanize-then-compress, scheduled at birth). -->

<!-- Rev 14 (2026-07-18, net +15 lines incl. this changelog block; body +5 (identity +2, §5a +5 post-trim, compressions ±0 in lines) meeting the co-sign's ≤+5; first landing misstated +4 and body ran +7 — corrected same hour, the §12 number is measured, never estimated) — TRIGGER: the 2026-07-17 Master boot
(SOW-71's named failure: identity unstated, roles/ undiscovered, routing reconstructed — two
blocks burned). RULED: RULING-020 §1 (Master), zero-growth co-signed with the ≤+5 condition
(SPARRING-COSIGN-SOW-71-72-74 §1), operator-ratified in-session. ADDED: §1 the identity line
(you are <TASK> Claude; little-Claude is the tier); §5a the roles pointer + routing table
(role→boot doc, genre→authoring skill, all sow-lint-graded). COMPRESSED same rev: the two
body mentions of the skill's RETIRED platform path (docs/authoring/…, moved to sows
authoring/ per RULING-016 §3) shrink to §5a references — the debt named at co-sign, paid at
landing, and a stale-pointer repair in the same stroke. -->

<!-- Rev 15 (2026-07-21, +~9 lines incl. changelog, s12-compliant: named paid failure = the row-shift-keyed-diff defect recurring 3x in ONE repo-hygiene session, root-caused to proof-instruments living in /tmp and rebuilt from memory each session; ruled at the stream-instruments-home ruling, Sparring pre-mint cosigned, operator-directed fold) - ADDED: s6 the proven-instrument home (tools/stream-instruments/, copy-never-rebuild, three-line provenance header incl. proven-at <repo>@<sha>, NEVER in a public work repo, reference-at-use); s5a pointer to authoring/stream-instruments-SKILL.md. The six governance-doc currency headers re-synced in the same commit. -->

<!-- Rev 16 (2026-07-22, +~8 lines incl. changelog, s12-compliant: named paid failure = the GS-VERIFY-07 table - 30 stream tails, ~20 unreadable as live-or-done, plus a successor-confusion class the operator named; rule legislated by operator directive on evidence a stream gathered by correctly REFUSING to accept the rule from memory - see the terminal-state ruling s0) - ADDED: s5 the TERMINAL-STATE rule (RESTING vs WORKING statuses; a chain's last SOW at a committed pause is RESTING; a relieved stream closes with CLOSEOUT citing its relieving ruling); mechanization = sow-lint OPEN-TAIL (DS-6). Seven governance headers re-synced same commit. -->

<!-- Rev 17 (2026-08-02, +2 lines: one s5a routing pointer + this entry; the runbook itself
lives in roles/ and costs the fleet NOTHING per turn) — TRIGGER: two named paid failures. (a) The
projects/ restructure (GM-RS-186) left nine path references teaching a layout that no longer
existed; a booting stream would have looked for ducktyper/sow/ and found nothing — RULING-096's
currency blind spot in structural form, and the folds_into remedy went unused BY THE SEAT THAT
RULED IT. (b) MEASURED: of six shipped sow-lint verbs, four were named in ZERO governance
documents — a capability nobody is told about is a capability the fleet does not have. ADDED: the
s5a routing line to roles/TOOL-RUNBOOK.md; RULING-099's conformance that a LAYOUT ruling carries
folds_into naming every doc that teaches a path. NOT added: any tool prose here. s12's per-turn
tax is real and a runbook belongs in the doc a role reads ONCE, not in the file prepended to
every session of every stream. -->
