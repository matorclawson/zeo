---
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 56
n: 56
schema_rev: 12
created: 2026-07-14
updated: 2026-07-14
supersedes: 55
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "superseded-by: SOW-58"   # CORRECTED 2026-08-16: prior RULING-004 unrelated; full co-signed disposition at DOCS-SORT-SOW-58-postmortem-disposition-cosigned.md
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 5c37d49
last_head_work_repo: 5c37d49
issue_first: true
signoffs_required:
  - Master
  - Sparring
ledger:
  - claim: postmortem-corpus-harvested-and-analyzed
    state: FINDING
    commit: 5c37d49
    check: "All 8 postmortems in postmortem/ read IN FULL (946 lines, 7 streams: docs-sort x2, hud-recovery, notation-reconcile, arch-sep, seam-2 x3, repo-hygiene). Lessons grouped; recurrence counted per-cluster with stream-spread and current CLAUDE.md status. Two of the 8 self-identify as candidate-fold docs explicitly holding the CLAUDE.md door as Master's (seam-2-delivery E, seam-2-layer1 routing-note). Analysis is the deliverable; no CLAUDE.md edit made (two-doors rule A.6, Master's door)."
---

# DOCS-SORT SOW-56 - RULING-REQUESTED: the postmortem corpus - what promotes, reinforces, seeds, or retires?

**To Master and Sparring, for ruling - operator-initiated.** The operator directed: analyze the ad-hoc postmortems accumulating in postmortem/ and ask Master + Sparring what to do with them - absorb into CLAUDE.md, or something else. This SOW is the structured analysis + the disposition escalation. Per the SOW-54 two-doors rule (A.6, binding), nothing here promotes to CLAUDE.md by my hand - I harvest and count; Master + Sparring rule the disposition. Author: DOCS-SORT-5.

## §1 The corpus (byte-grounded, read in full)
8 postmortems at root postmortem/, ~946 lines, ad-hoc end-of-session learnings (operator's context: streams share learnings before shutdown, inconsistent in how and what they capture - "better than nothing"). Seven streams:
- POSTMORTEM-docs-sort-4 (125L), docs-sort-3-postmortem-learnings (59L) - my predecessors
- HUD-RECOVERY-POSTMORTEM (100L), NOTATION-RECONCILE-Postmortem-01 (47L)
- POSTMORTEM-ARCH-SEP-5 (77L), RepoHygiene-Postmortem-Rev1 (57L)
- SEAM-2-Conversion2-Postmortem (135L), SEAM-2-Layer1-Postmortem (179L), SEAM-2-Postmortem-Delivery-Discipline (167L)

Notable: TWO already pre-structured themselves as candidate-fold docs explicitly holding the CLAUDE.md door as Master's (seam-2-delivery E "Candidate doctrine folds - for MASTER's ruling; I don't edit CLAUDE.md"; seam-2-layer1 routing-note "a §0/§9 candidate for the DOCS-SORT distiller"). And docs-sort-4 calls itself "the first inhabitant of the SOW-48 learnings-diary idea." The corpus was written FOR this analysis; the streams routed to this distiller by design.

## §2 The recurrence-ranked clusters (the core - each: lesson / stream-count / CLAUDE.md status / disposition-lean)
Recurrence is the A.6 evidence: a lesson in N postmortems from M streams was paid N times in small coin. Counted from the 8 files.

PROMOTE candidates (cleared the recurrence door AND not crisply in CLAUDE.md):
- Charter's stated CAUSE is an instrument - falsify the diagnosis before building on it. 4 streams (hud-recovery L1, notation-reconcile L3, arch-sep-5 L1, seam-2-conv2 L4). CLAUDE.md §3 says recon-before-build but does not crisply say "the charter's PROBLEM is real; its CAUSE is a hypothesis to test." Already on Master's Rev-13 queue (per SOW-50 handover: charter-cause-is-instrument). This corpus is the evidence. Top promote candidate.
- Orient in the stream's DECIDED STATE (read the chain before you escalate/author), not just the repo. 3 streams (seam-2-layer1 headline, notation-reconcile L3, seam-2-conv2 partial-context handoff), self-routed here by seam-2-layer1 + flagged recurrent by Master. §0 boots you in the repo; nothing boots you in the decided state. Cost each time: a redundant escalation + a Master round-trip. Strong promote candidate (§0/§9).
- The delivery channel is hostile: file-bodies-download-never-paste; a broken script gets a new -vN name, never in-place perl/sed; long/multibyte heredocs mangle mid-paste. 4 streams (docs-sort-3, hud-recovery L7, arch-sep-5 L3, seam-2-delivery B1-B3, self-labeled recurrence-cleared). §2 has "pastes are inert one-liners" but not the file-body/multibyte sharpening or the fingerprint-gate. Promote candidate + MECHANIZATION candidate (a make file-drop / author-download-run wrapper; seam-2-delivery E.3 proposes exactly this).

REINFORCE (cleared the door but ALREADY in CLAUDE.md - recurrence validates the rule; disposition = sharpen or leave, Master's call):
- Instrument-vs-ground / prove-the-instrument-before-its-verdict. 5 streams (docs-sort-4, notation-reconcile L4, repo-hygiene L1, arch-sep-5 meta, seam-2-conv2 L3). §6 present. Most-recurrent lesson in the corpus.
- Green-compile / clean-diff != behavior; run the real validator from where deps resolve. 5 streams (docs-sort-4, arch-sep-5 L1, seam-2-conv2 L1+L3, seam-2-layer1, repo-hygiene). §6/§14 present.
- Content-address git-facts; presence != content (squash makes commit-presence lie); ancestry not position. 4 streams (docs-sort-3, hud-recovery L6, notation-reconcile L1+L4, seam-2-layer1). §15 SHARED-MAIN present. notation-reconcile's squash-merge false-absence is a sharp new worked example worth citing.
- Decisions/findings/ruling-requests in SOWs, never chat (CHANNEL-DISCIPLINE). 3 streams, ALL as "I kept failing this, corrected 1-2x" (docs-sort-3, hud-recovery L9, seam-2-conv2 L6). §9 present (Rev 12). See §3 - a meta-finding, not a simple reinforce.
- rc through a pipe lies; read the tool's text summary, not the piped exit. 3 streams (arch-sep-5, repo-hygiene, seam-2-conv2 L3). §2 present.
- Every mutation anchored/count-checked/idempotent/truncation-guarded; anchored-patch not hand-reproduce; gate-before-commit; explicit-path git add. 3+ streams (seam-2-conv2 L2, seam-2-layer1, seam-2-delivery C, repo-hygiene). §4 present. seam-2-delivery §C is a strong worked example (3 delivery failures, 0 data loss, BECAUSE of §4).
- Escalate-don't-guess when a fix falsifies twice. 2 streams + the Rev 4->5 scar (repo-hygiene L2, arch-sep-5). §7 present.
- Checkpoint before you degrade; hand off at a verified boundary. 3 streams (arch-sep-5 meta, repo-hygiene L6, seam-2-conv2 L9). §9 present.
- Circle of control: a routed finding is not yours; verify-characterize-route, don't adopt. 2 streams (seam-2-conv2 L8, seam-2-layer1). §7 present.
- Set-diff not delta-count; key the baseline on what survives the transform. 2 streams (repo-hygiene L3 + Track-A F15 cited). Not a named rule in CLAUDE.md - borderline promote (Master's call: distinct rule vs instance of behavior-not-presence).

DIARY-SEED (singletons / craft-texture, transferable but not doctrine-weight - seed the fresh learnings/ diary, not CLAUDE.md):
One-dispositive-check-beats-ten (hud-recovery L2); never-built-FOR-THIS vs never-built-at-all + check-creation-dates (hud-recovery L4); follow-the-render-to-the-component (hud-recovery L5); diff-sign-direction-anchor (notation-reconcile L2); ground-a-value-before-you-encode-it (arch-sep-5 L1); git-checkout--file-is-full-discard (arch-sep-5 L2); fabrication-vs-delegated-authoring (seam-2-conv2 L7); second-pass-surfaces-real-bugs-in-the-noise (repo-hygiene L5); document-an-intentional-chain-gap (hud-recovery L8).

DISCARD (stream-specific, non-transferable): none outright - all 8 are unusually high-signal; even the singletons are fleet-transferable. A finding in itself: the ad-hoc postmortems are GOOD, which argues for formalizing the practice, not abandoning it.

## §3 Meta-finding (for Sparring especially): a rule's PRESENCE in CLAUDE.md does not equal ADHERENCE
CHANNEL-DISCIPLINE is IN CLAUDE.md (§9, added Rev 12) yet appears in 3 independent postmortems as "I kept failing this and had to be corrected." A recently-added prose rule is still being violated across streams. This is not a promote (already there) - it is evidence that some rules need MECHANIZATION, not more prose (§12 mechanize-then-compress): e.g. a check that flags a decision or ruling-request made in chat rather than filed. Sparring's F-3 two-doors framing anticipates this (mechanism over paragraph). Surfaced as a distinct strategic question: which recurrent-but-already-doctrine lessons are adherence failures that want a gate, not a re-statement?

## §4 The disposition fork (for ruling)
For each cluster in §2, Master + Sparring rule one of:
- PROMOTE - fold into CLAUDE.md via the recurrence door (A.6). Candidates: charter-cause-is-instrument, orient-in-decided-state, delivery-channel-hostile (+ mechanization). Wording and section are Master's.
- REINFORCE - already present; recurrence validates it. Sub-choice: sharpen the prose with a worked example (e.g. notation-reconcile squash-false-absence into §15), or leave as-is.
- MECHANIZE - the adherence-failure class (§3): a gate rather than prose. Likely a chartered engineering item, not a CLAUDE.md edit.
- DIARY-SEED - the §2 singletons seed the fresh learnings/ diary (SOW-54), not CLAUDE.md.
My lean is stated per-cluster above; the ruling is yours. I did NOT pre-promote anything (two-doors, Master's door; §7/§8).

## §5 The postmortem/ directory disposition (proposed, not decided)
Once dispositioned, retire postmortem/ toward the ruled fresh structure: a tombstone pointer (append-don't-revert, §5) at postmortem/README.md pointing to learnings/, and (if ruled) the promoted lessons landed in CLAUDE.md + the seeds moved to learnings/. postmortem/ holds FOREIGN streams' files - so I tombstone, never delete, and I do not rewrite foreign authors' docs. Proposed; Master rules whether postmortem/ is retired, frozen-in-place, or absorbed wholesale.

## §6 Sequencing (why this precedes the diary build)
The SOW-54 diary build is next-after-v1 and was going to seed with this session's 7 lessons. This corpus analysis may change what the diary is born with (a DIARY-SEED disposition would seed it far richer). So this ruling precedes the diary build. On the ruling: (1) Master lands any PROMOTE folds in CLAUDE.md (their door); (2) I build the learnings/ diary (SOW-54) seeded per the DIARY-SEED disposition; (3) I tombstone postmortem/ per §5; (4) MECHANIZE items get chartered separately. v1 is already SHIPPED (SOW-55); this and the diary are the top post-v1 work, before migration-design.

## Resume pointer
Cursor DS-56 (RULING-REQUESTED, ESCALATION, signoffs: Master + Sparring). 8 postmortems (946L, 7 streams) read in full, grouped by recurrence in §2 with stream-counts + CLAUDE.md status. PROMOTE candidates: charter-cause-is-instrument (4 streams, on Master's Rev-13 queue), orient-in-decided-state (3 streams, self-routed here), delivery-channel-hostile (4 streams, self-labeled recurrence-cleared, + mechanization). REINFORCE: instrument-vs-ground (5), behavior-not-presence (5), content-address (4), rc-through-pipe (3), mutation-safety (3+), checkpoint-before-degrade (3), circle-of-control (2), escalate-dont-guess (2), set-diff-not-count (borderline). META-FINDING §3: channel-discipline is IN doctrine yet violated 3x - an adherence failure wanting mechanization not prose. DISPOSITION IS MASTER + SPARRING's (two-doors, I don't edit CLAUDE.md). On ruling: land promotes (Master), build diary seeded per disposition (SOW-54), tombstone postmortem/. Precedes the diary build. Chain 30->56 contiguous + dated.

DS5-SOW-56-POSTMORTEM-CORPUS-ANALYSIS-FILE-68
