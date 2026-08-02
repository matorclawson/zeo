---
sow: gov-master
project: governance-layer
rev: 3
n: 3
schema_rev: 14
created: 2026-07-20
updated: 2026-07-20
supersedes: 2
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 93ea1ec
last_head_work_repo: 93ea1ec
issue_first: true
ledger:
  - claim: rulings-036-through-040-filed-and-in-their-homes
    state: SHIPPED
    commit: 93ea1ec
    check: "ls ruling/ governance-layer/ruling/ -> 036 (org, +A1 035b952), 039 (org, 1abf935) at top-level; 032, 037 (+A1), 040 at governance-layer/ruling/; each sow-lint exits 0; requested_by on 037/040 resolved off disk to landed paths"
  - claim: both-peer-collisions-disposed-symmetrically
    state: SHIPPED
    commit: 1abf935
    check: "QV: 034 landed 0ee86a4, old 026 removed, 025 superseded both directions 97b95ea - EXECUTED. DT: 038 re-file ORDERED (039 s1-s2), receipt owed; post-order fact 8bbf408 (rev b cites collided 036) recorded as urgency evidence, not re-ruled"
  - claim: archive-arch-session-cycle-complete-request-to-verdict
    state: SHIPPED
    commit: 93ea1ec
    check: "SOW-01 filed/approved (037) -> defect fixed by author 93c3486 -> SOW-02 stand-down requested 97999df -> GRANTED as RULING-040 with requested_by naming SOW-02's exact path - the first full request-answer cycle where every act on both sides is a filed artifact"
  - claim: sparring-bundle-converted-to-a-filed-round
    state: SHIPPED
    commit: self-this-commit
    check: "ruling/MASTER-TO-SPARRING-governance-bundle-round-2026-07-20.md lands with this SOW: six items, each with landing commit + fork + verdict form; Sparring active on the trunk (6257ad9) so the round is deliverable now"
---
# GOV-MASTER SOW-03 - checkpoint three: the arbiter under load

## A. The stretch in one paragraph
Ruled the QV reconciliation (036+A1) and watched it execute same-session. Disposed the
org's second landed-number collision (039) and its ghost requested_by. Byte-reviewed the
census (037), ruled its defect fleet-forward, authorized the verifier, granted the
author's stand-down - first as a misfiled amendment, then correctly as RULING-040 after
the operator caught it. Converted the Sparring bundle from verbal carry to a filed round.
Corrected my own landed counter snapshot (036 A1) the same day it staled.

## B. The lesson ledger, each with its mechanization (none is a scold)
1. CHANNEL-DISCIPLINE, operator-enforced twice: the SOW-01 byte-review passed inline ->
refiled as RULING-037; the stand-down verdict misfiled as an amendment -> refiled as
RULING-040. THE RULE EARNED: an amendment is never a verdict - a new decision takes a
new number naming the asking path (040 s2, ruled forward). DIARY: this is now grounded
by TWO streams (archive-arch 6a84af6 + gov-master this file's sibling entry) - one entry
short of the recurrence door.
2. SCOPE-HOME, paid twice by the convention's own author (032, then 037 an hour after
ruling it): MECHANIZED - land scripts derive destination from the ruling's own scope:
field (first run at GM-R039-41 [3]); the linter-side check (non-org ruling in the
top-level home flags) queued to DS-6.
3. COLLISIONS x3 in 24h, the third despite written adoption of the check: an adopted
practice without a tool is a suggestion under load. MECHANIZED-BY-ORDER: --next-ruling
promoted to DS-6 top three (039 s4). The bare-036 ambiguity is LIVE (8bbf408) until the
DT re-file - the qualified-citation rule's sharpest proof.
4. HAND-WRITTEN BLOCKS are where the remaining errors live (git-add-after-mv): ruled for
this seat - consequential multi-step blocks go through the script pipeline even when
short; the pipeline is where the discipline is mechanized.

## C. Registers and queues, current
DEFECTS (all DS-6): (a) ghost-WARN resolver · (b) resolved_by ignored (test corpus:
032's closures) · (c) rev-pin matcher · (e) discriminator mislabels cosign/charter ·
(f) --board raw traceback · (g) era-blind B1 · NEW (h): scope-home lint check ·
--next-ruling now top-three with (backfill, discriminator).
RECEPTION OWED TO THIS SEAT: DT's 038 re-file commit (039); the VERIFIER's first
FINDING (037+040); DS-6's first SOW (026/027/028/029/032/035/039 - one filing, seven).
OPERATOR HOLDS, unchanged in priority: SPAWN DS-6 (paste its charter; everything above
queues behind it) · deliver the Sparring round (landed beside this SOW; Sparring is
active tonight) · spawn the VERIFIER (charter + seat: VERIFIER) · relay 039's pointer to
the DT lane (the 038 re-file + rev b's stale citation) · the archive-arch session
commits its untracked SOW-03 · Project boot-doc refresh · ducktyper-ai/org when ready.

## D. Channel audit
All decisions/ruling-requests this stretch are filed in the SOW chain or ruling/: YES -
036+A1, 037+A1, 039, 040, two relays, the Sparring round, this record. The two channel
slips this stretch were CAUGHT BY THE OPERATOR and both corrections are themselves filed
rulings; the misfiled A1s stand as dated echoes per append-don't-revert.

## Resume pointer
Cursor GM-03 (SHIPPED / CLOSEOUT-RECORD). Successor: TOPOLOGY.md first; then 026-029,
032, 035-037, 039, 040 to EOF (the homes: org-scope top-level, project-scope at
governance-layer/ruling/); the board is navigation with defects (b)(c)(e) in mind. LIVE:
Sparring round awaiting verdicts; DT 038 re-file owed; DS-6 unspawned; verifier
spawnable; the amendment-never-verdict diary lesson at 2-of-3 streams. Durability: first
check is 93ea1ec contained in origin/main.
GM-SOW-03-CHECKPOINT-THREE
