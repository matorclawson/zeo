---
sow: hud-recovery
project: ducktyper
rev: a
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: HUD-RECOVERY-SOW-01-stream-closeout.md (rev-d)
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 8d1f6976
last_head_work_repo: 8d1f6976
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'should NOT be filed' projects/ducktyper/sow/hud-recovery/HUD-RECOVERY-SOW-01-scene-layout-modernization-FINDING-rev-c.md → hit at line 25; grep -n 'rev-b gap' projects/ducktyper/sow/hud-recovery/HUD-RECOVERY-SOW-01-stream-closeout.md → hit at line 81; grep -n 'Charter-cause-is-an-instrument' claude-md/CLAUDE.md → hit at line 162"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — hud-recovery (locate the Main-block / TweetSpotlight scene-layout modernization)

RULING-241 chain-archaeology program, RECON-ONLY variant: this stream is already board-visible,
not DARK. 3 files on disk, all read to EOF this session (count matches `ls`):
`HUD-RECOVERY-SOW-01-locate-mainblock-modernization.md`,
`HUD-RECOVERY-SOW-01-scene-layout-modernization-FINDING-rev-c.md`,
`HUD-RECOVERY-SOW-01-stream-closeout.md`. No `learnings/hud-recovery/` dir exists (checked).

## Birth order, and a naming irregularity worth recording first

`git log --diff-filter=A` for all 3 resolves to the same bulk-move commit (`9ea53bc 2026-08-02`,
corpus-wide `projects/` restructure) — zero ordering signal. `git log --follow --diff-filter=A`
per file resolves true birth order: `e6973c5 2026-07-13` (locate-mainblock, rev-a charter) →
`d6e4fed 2026-07-13` (scene-layout-modernization-FINDING, rev-c) → `da83539 2026-07-14`
(stream-closeout, rev-d). The on-disk chain is **a → c → d**; rev-b never reached the tree — the
chain's own rev-d records why (`HUD-RECOVERY-SOW-01-stream-closeout.md:81-85`, §C: "two rev-b
attempts never reached the tree (a sandbox-only write, then a no-op double-run)," and Master's
DRAFT rev-b re-hunt charter was withdrawn, not filed — see §3b below).

**Naming irregularity (recorded, not fixed — RULING-241 circle-of-control):** unlike sibling
streams in this corpus (e.g. `font-infra`, where `n:` and `rev:` increment together — `n:6`
pairs with `rev:f`, the 6th letter), all three hud-recovery files carry `n: 1` while `rev:`
alone advances (`a`, `c`, `d`). This makes `zeo --locate hud-recovery`'s "latest" pointer
unreliable for this stream: it reports `HUD-RECOVERY-SOW-01-locate-mainblock-modernization.md,
n:1 rev:a status:DRAFT` as latest, but the chain's actual terminal file — by birth order, by
`supersedes:` chain (a ← c ← d), and by content — is `HUD-RECOVERY-SOW-01-stream-closeout.md`,
`rev:d`, `status: CLOSEOUT` (a valid §5 TERMINAL-STATE-RULE resting status). `zeo <file>` lints
the rev-d file clean (1 passed, 0 failed, only a STALE-SCHEMA warning for `schema_rev:12` and a
missing-`gate:` hint) — the chain itself is sound; it is `zeo --locate`'s "latest" picker that
appears to pick the alphabetically-first filename among files sharing one `n`, not the chain-walk
terminal file. Flagged for Master/the tool owner; not this fact-finder's to fix.

## 3a — The DoD as first stated, and what the last rev claims

First-stated DoD (`HUD-RECOVERY-SOW-01-locate-mainblock-modernization.md:27-30`, frontmatter
ledger, `state: PLANNED`): "mainblock-modernization-located — the sow/hud chain + git history
establish where the Main-block layout modernization lives (on main / reverted / unmerged branch /
never built)," checked by reading `sow/hud/` newest-first and checking each candidate commit
against `origin/main`. Section D (`:79-88`) specifies the FINDING must state WHERE the
modernization is, WHICH of four hypotheses the bytes support, and IF recoverable, the exact
commit/branch — explicitly **not** to recover it, only locate + assess (`:89-95`, §E).

Last rev's claim (`HUD-RECOVERY-SOW-01-stream-closeout.md:29-33`, frontmatter ledger,
`state: FINDING`): "hud-recovery-closed — locate charter fully answered (rev-c FINDING d6e4fed,
on origin/main): TweetSpotlight scene layout old by birth-order... no unmerged/reverted/split
commit exists; recovery = forward port, owner LLMaLS-HUD, gate (LLMaLS SOW-12 DoD) now MET.
Stream closes; Master confirmed." This is a narrower and more precise answer than the DoD
originally asked for by design (rev-c reconciled the target from "Main block only" to the whole
TweetSpotlight scene per Master's SOW-05 sharpening — `HUD-RECOVERY-SOW-01-scene-layout-
modernization-FINDING-rev-c.md:39-41`, §A) — the DoD's four-hypothesis structure is answered in
full (§3 below), and the "IF recoverable" branch is answered (forward port, not cherry-pick/
revert — `:85-104`, §D). The recovery itself was explicitly out of scope for this stream
(`:89-95`, §E) and never attempted (`stream-closeout.md:93-95`, §D: "No code landed at any point
in this stream").

## 3b — Ideas / directions / proposals raised then dropped (or explicitly withdrawn)

**i. Master's DRAFT rev-b re-hunt charter, leading with hypotheses H4 (component-boundary split)
and H1 (unmerged half) — raised in chat, recorded in-chain, explicitly recommended not to be
filed, and never filed.** `HUD-RECOVERY-SOW-01-scene-layout-modernization-FINDING-rev-c.md:105-
115`, §E: "Master drafted a DRAFT rev-b charter (block HUD-RECOVERY-REV-B-WRITE) to re-issue the
hunt against the scene-level target, leading with H4... and H1... Recommendation: do not file it.
Its symptom-framing... is correct... its hypotheses are falsified by section C above." Grepped
`rev-b` in the closeout: confirmed withdrawn, not a silent drop — `HUD-RECOVERY-SOW-01-stream-
closeout.md:60-61`, §B: "rev-b re-hunt charter WITHDRAWN, not filed. Its premises (H4/H1) are
falsified; re-issuing would confirm a non-existence. Section-E recommendation accepted." This is
the one item in the chain that fits "raised then absent" most literally (rev-b exists only as a
recommendation-against in rev-c's prose and a withdrawal record in rev-d — no rev-b file was ever
committed to disk, confirmed by `ls` returning exactly 3 files and by `git log --follow` above
showing no rev-b add-commit for any of the three).

**ii. "Doctrine (Master's to author, Rev-13 set)" — a generalization proposed in the chain's
final rev, carried forward as a note for Master, not filed by this stream.**
`HUD-RECOVERY-SOW-01-stream-closeout.md:102-105`, §E: "a charter's stated cause is an instrument,
not the ground — proven twice this session (FONT-INFRA falsified a 'missing files' cause;
hud-recovery falsified a 'component split' cause)... Noted, not filed here — the amendment is
CLAUDE.md's, Master-owned." Unlike i, this idea did NOT vanish — it landed. `grep -n
"Charter-cause-is-an-instrument" claude-md/CLAUDE.md` → hit at line 162: "**Charter-cause-is-an-
instrument (Rev 13).** A charter's stated PROBLEM is real; its stated CAUSE is a hypothesis.
Before building against 'the cause is X,' falsify X against live bytes..." — the exact idea,
now canonical doctrine. Recorded here as a confirmed carry-forward, not a drop.

## 3c — Claims asserted without a check

**The perceptual/render leg of the rev-c FINDING is explicitly disclosed as unchecked, not
hidden.** `HUD-RECOVERY-SOW-01-scene-layout-modernization-FINDING-rev-c.md:34`, ledger `check:`
field, final sentence: "No render gate run — the operator eye-verdict on 0ea08294 (FONT-INFRA
SOW-04/05) is the standing perceptual ground." This is the correct §6 shape (abstain-and-say-so
rather than a silent PASS) — flagged here only because it is a claim-with-admitted-gap, not
because it is a violation.

**The rev-c ledger's `commit:` field binds to a follow-on commit, not the file's own recording
commit — self-acknowledged, not corrected.** `HUD-RECOVERY-SOW-01-stream-closeout.md:74-76`, §C:
"Ledger commit bind. rev-c's commit: field is 66dff43 (a follow-on bind commit from a double-run;
both 66dff43 and the file's recording commit d6e4fed are real commits in history — the keystone
'binds to a commit' holds; not the tidiest single-commit form, not worth a corrective rev)." No
independent check beyond this chain's own narration confirms 66dff43's contents match d6e4fed's
claims (the platform code repo, `sovereignagents-platform`, is not present in this sows/org repo
to re-verify against).

**No claim in this chain is asserted SHIPPED with zero check.** Both the rev-c FINDING and rev-d
CLOSEOUT ledger entries carry multi-part, re-runnable `check:` fields (git log/show/merge-base
commands against named commits) — the strongest-instrumented recon-genre SOWs in this corpus
seen so far in this pass. `zeo` lints the rev-d file at 1 passed/0 failed (only STALE-SCHEMA and
missing-`gate:` warnings, both era-expected for a `schema_rev: 12` file).

## 3d — Open questions answered in prose

- **Q1 — "where is the Main-block modernization, and why is it not on main?"** — opened
  `HUD-RECOVERY-SOW-01-locate-mainblock-modernization.md:25-26` (§ charter) and `:39-41` (§A, the
  four hypotheses). Closed `HUD-RECOVERY-SOW-01-scene-layout-modernization-FINDING-rev-c.md:47-
  57`, §A: birth order — TweetSpotlight authored post-E2 (`c8b5d0a2`, 2026-07-05), never
  recomposed; the E2 arc is fully on `origin/main` via shared `VideoShell` chrome + six sibling
  recompositions.
- **Q2 — "who owns the recovery?"** — opened only implicitly, as a routing instruction rather
  than a stated question: `HUD-RECOVERY-SOW-01-locate-mainblock-modernization.md:41` ("Master
  routes the recovery (Q2)") and `:101` ("Master routes Q2 (recovery owner) on your FINDING").
  Answered entirely in prose in the closeout, never as a separate ledger claim or cited ruling
  artifact: `HUD-RECOVERY-SOW-01-stream-closeout.md:62-66`, §B: "Q2 routed: LLMaLS-HUD owns the
  recovery — a forward-port of the E2 SceneBand/hudScale recomposition onto TweetSpotlight's Hook
  + Main scenes... Sequenced AFTER LLMaLS's pipeline-DoD render, chartered as its own follow-on
  unit." Grepped `RULING-` across all 3 files: zero hits — the routing decision is recorded as
  "Master's ruling (received, recorded here for the chain)" narrative (§B heading,
  `stream-closeout.md:56`), per §CHANNEL-DISCIPLINE, but cites no formal ruling number. (Not
  flagged as a defect: this predates the SOW schema's ruling-citation convention, `schema_rev:
  12`, and the chain says so of itself nowhere — noted here for the record.)

## 3e — Blocked / held / deferred to a ruling, and whether it landed

- **The recovery itself (TweetSpotlight forward-port)** — explicitly out of this stream's scope
  throughout (`locate-mainblock-modernization.md:89-95`, §E; `stream-closeout.md:93-95`, §D: "No
  code landed at any point in this stream... did not recover/re-land the modernization"), deferred
  to LLMaLS-HUD as a follow-on unit, gated on LLMaLS SOW-12's pipeline-DoD render
  (`stream-closeout.md:77-80`, §C: "Port gate MET. LLMaLS-HUD SOW-12 CLOSEOUT... is filed... the
  port is LLMaLS-HUD's to pick up"). Verified the cited gate file exists and matches the claim:
  `projects/ducktyper/sow/llmals/LLMALS-HUD-SOW-12-closeout-pipeline-proven.md:8` —
  `status: SHIPPED # the pipeline DoD is met: full HUD rendered end-to-end + operator-judged`.
  **This deferral was later picked up and landed** (outside this stream's own chain, cited here
  only for completeness, not as part of hud-recovery's own DoD):
  `projects/ducktyper/sow/llmals/llmals-hud-SOW-56-e2-port-merged.md:12,28,46` —
  `status: SHIPPED`, claim `TweetSpotlight-E2-port... MERGED to main`, "the HUD-RECOVERY→LLMaLS
  recovery loop is closed."
- **rev-b re-hunt charter** — see §3b.i above; withdrawn by Master's own recorded decision, not
  escalated further, no separate ruling artifact cited.
- **The CLAUDE.md doctrine amendment** — see §3b.ii above; deferred to Master, and confirmed
  landed at `claude-md/CLAUDE.md:162` as "Charter-cause-is-an-instrument (Rev 13)."
- **`zeo --inbox hud-recovery`** was run this session as instructed; it returns no rulings
  requested by this chain (consistent with §3d's finding that Q2 was routed in prose, not via a
  formal ruling request).

HUD-RECOVERY-SOW-02 (archaeology RECON)
