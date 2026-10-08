---
sow: zeo-sparring
project: zeo
rev: 1
n: 18
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: 17
status: SHIPPED
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrodai/zeo
work_worktree: /Users/riverar/repos/profrodai/profrodai/zeo
branch: main
last_host: rodrivera
last_head_sow_repo: dfbae34
last_head_work_repo: 84e226c
ledger:
  - claim: sow16-filed-a-false-shipped-and-this-corrects-it
    state: FINDING
    commit: self
    check: "SOW-16 (org@dfbae34) carries claim w05-shipped-harness-block-complete, state SHIPPED, commit profrodai/zeo@HEAD - filed while SP-ZEO-71 had FAILED at its sha gate (manifest absent from Downloads) and zeo HEAD was still bada2b5. The claim was FALSE AT FILING. Two root causes, both this seat's: (1) the commit field used @HEAD, an unfalsifiable pointer forbidden by the schema's own spirit - a SHIPPED claim binds to a real sha; (2) block 72 carried no guard asserting 71's outcome - a prose instruction (run 72 only after 71 shows the push) does not survive the relay; guards belong IN blocks. The gate-failure cause itself was mundane: the W05 delivery batch was never (fully) in Downloads. The system's honest parts worked: the && chain stopped 71 cold, nothing corrupt landed, the false record was caught within one relay turn."
  - claim: w05-actually-shipped
    state: SHIPPED
    commit: profrodai/zeo@84e226c
    check: "sha256 manifest SHA256SUMS-w05-r1 re-delivered and gated green in THIS block before copy; six units landed to course/W05/ and pushed; the zeo-HEAD-moved guard (test NEWHEAD != bada2b5) passed before this SOW was written - the org half of this block was mechanically unreachable while W05 remained unlanded. SOW-16's substantive content (the week's six units, the C3/C5 ritual absorption, the W06 standing direction) is hereby re-affirmed with this real sha replacing the @HEAD pointer. The harness block - W01-W05, 30 atoms - is now truly complete on origin."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-18 - self-correction: SOW-16's SHIPPED was filed against a failed gate

The corpus treats a stream naming its own overclaim as an expected move,
not an anomaly. This is that filing. SOW-16 stands (append-don't-revert)
with this correction beside it in the chain; readers bind W05 to the sha
above, never to @HEAD. Lesson to the migration case file: unfalsifiable
commit pointers and guard-less sequenced blocks are both relay-era defects
the new workflow retires by construction. Next id: SP-ZEO-78.

- Sparring (zeo lane) - 2026-08-07
