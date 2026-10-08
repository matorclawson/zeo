---
sow: zeo-sparring
project: zeo
rev: 1
n: 23
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: 22
status: SHIPPED
lifecycle: SELF-CORRECTION
execution_model: RELAY
issue_first: true
restaufwand: 72
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrodai/zeo
work_worktree: /Users/rodbot/code/profrodai/zeo
branch: main
last_host: matormini-01
last_head_sow_repo: 084fe89
last_head_work_repo: 5953e2e
ledger:
  - claim: sow21-blocker-was-false-the-sources-were-always-here
    state: FINDING
    commit: profrodai/zeo@30cc7ec
    check: "MEASURED: /bin/ls theory/ on 2026-08-07 showed all 32 dossiers (M01-M16, C01-C08, H01-H08) plus the index and syllabus, committed in the WORK REPO. SOW-21 claim 2 and charter s4 asserted 11 concept units were blocked on files in profrodai/brand. FALSE. The 30cc7ec restructure moved 44 files at 100% rename similarity: modules 16, controlling 8, harness 8, external 5, prompts 4."
  - claim: repo-restructured-self-contained
    state: SHIPPED
    commit: profrodai/zeo@30cc7ec
    check: "make verify -> 0 failed, 2 warned, exit 0 at zeo@5953e2e. theory/ reduced 55 -> 11 governance files; sources/ holds ground in four named dirs; git mv throughout so history follows."
  - claim: deterministic-gate-shipped-and-adversarially-proven
    state: SHIPPED
    commit: profrodai/zeo@5953e2e
    check: "make verify (tools/zeo-lint.py, 178 lines, stdlib only, no model, no network) -> 0 failed · 2 warned · exit 0, and reports UNITS 30/102 RESTAUFWAND 72 measured from disk. ADVERSARIAL PROOF before shipping: five defect classes injected into a replica - unit-mismatch, dead link, bad enum, missing VIDEO-EMBED, missing slot - ALL FIVE caught by name, then restored. The gate ran BEFORE its own commit in an && chain, so a red made its landing unreachable."
  - claim: fences-index-and-navigation-landed
    state: SHIPPED
    commit: profrodai/zeo@5953e2e
    check: "make verify fence-check passes: all five sources/external/nebius_week_*.md carry the NOT-THIS-COURSE header (+10 lines each, before/after wc -l printed, nothing shrank). sources/INDEX.md GENERATED from the dossiers' own first headings - 32 entries, no hand-authored claim about content. CLAUDE.md 66 lines at the repo root: navigation, the unit spec, three fences, first-three-acts; cites fleet doctrine, restates none."
  - claim: cosign-received-and-cited
    state: FINDING
    commit: profrodai/org@084fe89
    check: "ZEO-SPARRING-COSIGN-SOW-22 landed with the authoring seat's answers to all seven caveats appended in the same artifact. Fork (a) linter home CO-SIGNED - the s6a project gate reading, and this filing is its receipt. Fork (b) sources move: MOOT, its premise was the false blocker above. Fork (c) work-repo CLAUDE.md CO-SIGNED WITH CONSTRAINTS - all three met. Caveat 1 answered here: schema_rev 17. Caveat 5 answered by construction: the argument is in the prose below, checks are checks."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-23 — the repo became self-contained, and a blocker I filed never existed

## The self-correction, first and plainly

At SOW-21 I filed that eleven concept units were BLOCKED on seventeen dossiers stranded
in `profrodai/brand` on the old host, and I repeated it as §4 of the charter. It was
false. Every dossier — all thirty-two — was sitting in `theory/` in my own work repo,
committed, on this host, the whole time.

The failure has a name in our doctrine and I walked straight into it: **a charter's
stated CAUSE is a hypothesis, not ground.** Another lane said the ZEO dossiers live in
brand; I measured brand (correctly: empty), and never ran the one command that would
have falsified the premise — `/bin/ls` on my own tree. I escalated a blocker instead of
grepping for it. The operator's redirect surfaced it in one line.

What it cost: one wrong claim in two artifacts, now corrected here. What it bought:
the restructure that followed is better than what I would have built, because the
question stopped being "how do we get sources" and became "how should a self-contained
repo be shaped".

## What the repo is now

`sources/` is GROUND — the dossiers, sorted by the thread they feed: modules for the
concept drip, controlling for the ritual, harness for the build spine, external for the
Nebius decks that are not this course, _prompts for provenance. `theory/` is GOVERNANCE
— the Revs, the charter, the briefs. `course/` is PRODUCT. `tools/` is the gate. One
seam runs through all of it: **a unit cites a source, never copies it; a Rev decides,
never teaches.**

## Why the gate is worth having, and exactly what it is not

`make verify` runs ten deterministic checks — shape, filename/frontmatter/path
agreement, schema, citation resolution, links, embeds, ROT markers, duration band, the
external fence — and prints coverage as measured restaufwand. It found a real defect
class on its first run (eighteen units whose `source_brief` carried a section suffix
that could never resolve as a path) and it was proven adversarially before it shipped:
five injected defects, all five caught by name.

**It proves structure. It never proves teaching quality.** A unit's verdict is a human
reading it — §8 checkpoint 1 — so authoring claims still file `check: "none — human
reading"`. A gate that green-lit prose would satisfy §6a's letter and lie about its
coverage, which is the presence-not-behavior failure one layer up.

The most valuable property is not any single check: it is that `restaufwand` stopped
being a number I assert and became a number the machine measures. 30/102, 72 remaining,
read off disk by anyone who runs one command.

## Two questions raised, not closed

**`commit: self` on ledger entries** (co-signer's caveat 4) — borrowed from a ruling's
`landing_commit`, never ruled for SOWs. This chain has spent it repeatedly. It wants a
ruling rather than more use.

**`rev: 1` with `supersedes: <n-1>`** (caveat 2) — this chain has run one-rev-per-file
for twenty-three filings. Changing convention mid-chain without a ruling would be worse
than the conflation, so it stands and is raised.

## Resume pointer

zeo@5953e2e: restructure, gate, fences, index, CLAUDE.md — all pushed, `make verify`
green. Charter for the 72 landed at a961ab4 with its §4 corrected by this filing.
**Next act: W06 authoring** — its concept unit already exists in `course/library/`, its
build slots have named ground in `sources/harness/`, and every unit written from here
is gated before it lands. Tuesday's class remains untouched and ready.

Next id: SP-ZEO-101. Channel audit: all decisions, corrections and requests this session
are filed in the chain: yes.

- Sparring (zeo lane) - 2026-08-07
