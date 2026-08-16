---
sow: T-5
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: T-5-SOW-1-archaeology-recon.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 1f0cb0c
last_head_work_repo: 1f0cb0c
carry_forward:
  - "videoShape species cross-check in compiler cross-validate, named as a follow-up and then dropped from the later, more complete chain document (projects/ducktyper/sow/T-5/T5-COMPLETE.md:91-92)"
  - "a .placeholder marker for missing clips, named as a maybe-useful follow-up and then dropped, not to be confused with the shipped --allow-placeholders CLI flag which is a different mechanism (projects/ducktyper/sow/T-5/T5-COMPLETE.md:93)"
  - "four Amendment-A deferred audio seams (05.66 audio-postprocess, 05.9 transcript artifact, re-mux, long-form), named once and absent from every later follow-up list in this dir (projects/ducktyper/sow/T-5/T5-COMPLETE.md:94-95)"
  - "bubble text source for video characters: authored line wins over ASR transcript, operator called it 'correct' in prose but the decision was never formally confirmed or reversed (projects/ducktyper/sow/T-5/SOW-T5-phase-e1-video-overlay-CLOSEOUT.md:265-270)"
  - "reveal drift when authored text and spoken take diverge, flagged as a watch-item with no resolution in this chain (projects/ducktyper/sow/T-5/SOW-T5-phase-e1-video-overlay-CLOSEOUT.md:271-273)"
  - "RodVariant registry seed is only 'default'; intro/closing resolve by convention not registry, so the Seam-1 typecheck guard does not constrain real variants until intro/closing are added (projects/ducktyper/sow/T-5/SOW-T5-phase-e1-video-overlay-CLOSEOUT.md:274-277)"
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'videoShape species cross-check' projects/ducktyper/sow/T-5/T5-COMPLETE.md → hit at line 91; grep -n 'species cross-check' projects/ducktyper/sow/T-5/SOW-T5-phase-e1-video-overlay-CLOSEOUT.md → no match"
    gate: "none — recon citation re-grep, not a project verify gate"
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep -i T-5 → currently 'ducktyper T-5 UNKNOWN UNKNOWN -'; after this pair lands, expect a numeric LATEST and status CLOSEOUT"
    gate: "none — board-visibility check, not a project verify gate"
---

# STUB — T-5 (`phase-e1-video-overlay`)

The chain was two pre-schema-authored, later auto-migrated documents (true content order:
`T5-COMPLETE.md`, 2026-05-31, pre-videoShape → `SOW-T5-phase-e1-video-overlay-CLOSEOUT.md`,
2026-06-01, videoShape shipped — the reverse of their corpus-entry dates; see
`T-5-SOW-1-archaeology-recon.md` for why). Together they record T5 (`phase-e1-video-overlay`): a
recorded-human video character composited as a sticker-cutout into the illustrated comic, audio
extracted/transcribed/synced like any other speaker, ending with authored per-moment `videoShape`
driving the cutout render.

Status is **CLOSEOUT**, not HELD/BLOCKED, because the chain's own tail (`SOW-T5-phase-e1-video-
overlay-CLOSEOUT.md`) states the feature is functionally and cosmetically complete, green on
`make verify-full`/`lint:ci`, and explicitly frames its three remaining items (§6) as deferred
*product* decisions for the operator, "NOT T5 work" — not open engineering. No SOW in this dir
picks any of those three up, and no ruling ever touched this stream (`zeo --inbox T-5`: 0 open/
answered/resolved), so nothing here is BLOCKED or HELD in the doctrine sense — the chain simply
ends on its own stated completion.

Full findings, all citations, the birth-order correction, and the dropped-idea grep evidence:
`T-5-SOW-1-archaeology-recon.md`.
