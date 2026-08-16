---
sow: LS-00
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: LS-00-census-and-v0-staging-v3.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 1f0cb0c
last_head_work_repo: 1f0cb0c
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'Supersedes' projects/ducktyper/sow/LS-00/LS-00-census-and-v0-staging-v3.md → hit at line 24 ('Supersedes `…-v2.md`'); find . -iname '*LS-00*v2*' → no hits, the named predecessor does not exist in the corpus"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — LS-00 (Phase LS · Census, Idiom Map & v0 Staging Presets)

RULING-241 chain-archaeology program. This stream was DARK on the board (`zeo --board` renders
`ducktyper LS-00 UNKNOWN UNKNOWN -`; `zeo --locate LS-00` confirms `files 2`, `latest none carry
an integer n: - walk the chain by hand`). Both files read to EOF this session — 2 files, count
matches disk (`ls` on the dir: `LS-00-census-and-v0-staging.md`, `LS-00-census-and-v0-staging-v3.md`).
`zeo --inbox LS-00`: 2 documents, all readable, 0 open / 0 answered-by-ruling / 0 resolved / 0
by-supersession — no ruling-request machinery anywhere in this chain (confirmed also by
`grep -n RULING` on both files → zero hits). No `learnings/LS-00/` dir exists.

## Birth order (genre-first, RULING-098 — these ARE SOWs: both bodies record work-state, a design
census converging on frozen decisions)

`git log --diff-filter=A --format='%h %ad %s' --date=short` returns the **same** commit for both
files, `2995b5d 2026-06-16 "adding all the sows that were before there"` — a bulk historical
import, not true authoring order. Filenames and the shared birth-commit both fail to order this
chain; content is the only reliable order:
- `LS-00-census-and-v0-staging.md:17` opens "**Status:** 🟡 DRAFT v0 — seeded from the live corpus
  available today," and its §10 (`:205-225`) poses an unresolved recon ("To freeze (recon
  needed)").
- `LS-00-census-and-v0-staging-v3.md:17` opens "**Status:** 🟡 v3 — `register` AND `beat` now
  FROZEN (§2). Incorporates the §10 corpus-dump review," and its §10 (`:248-286`) states "Freeze
  recon — **COMPLETE** (dump landed, 8,089 lines)."

True order: `LS-00-census-and-v0-staging.md` (v0/draft) → `LS-00-census-and-v0-staging-v3.md` (v3,
the closing rev). **Both files carry `migrated_by: gemma4:latest · 2026-08-02 · sow-lint 0.26.0`**
frontmatter (auto-assigned by `--migrate`, not authored) — the base file's inferred `status: STALE`
and the v3 file's inferred `status: CLOSEOUT` are model-reconstructed fields; commit `7abb349`
(the migration commit for a sibling batch) documents the same tool as "RECONSTRUCTED-UNVERIFIED
per RULING-023 A1.3 awaiting the VERIFIER" — so those two `status:` values are not trusted here as
this chain's own claim; the status below is derived independently from the tail's prose (§4 below).

**Chain gap — a named `v2` revision does not exist anywhere in the corpus.**
`LS-00-census-and-v0-staging-v3.md:15` titles itself "(v2)" in its own H1 even though its filename
and its status line both say v3; `:24` states "**Supersedes** `…-v2.md`." `find . -iname
'*LS-00*v2*'` across the whole repo → **no hits**. Whatever intermediate revision closed the
register-freeze pending item (see 3b.ii below) and produced the "(v2)" title was never imported
into this corpus, or was imported under a name this search cannot find. The chain on disk skips
directly from v0/draft to the (mislabeled) v3 closer.

## 3a — The DoD as first stated, and what the last rev claims

First-stated DoD, `LS-00-census-and-v0-staging.md:24-30` (§ Scope/firewall): "This memo is the
machine-producible half of LS-00: the census, the idiom map, and the v0 staging presets (shipping
input for `@sa/narrative-author/src/staging-defaults.ts`). It is **not** the gold set." The go/no-go
bar is stated at `:168-176` (§7): idiom coverage ≥~80% of beats, plus inter-annotator agreement as
the "Decision-D ceiling" — "**Neither is decided by this memo.**"

Last rev's claim, `LS-00-census-and-v0-staging-v3.md:58` (§2.1) and `:73` (§2.2): `beat` FROZEN (6
values) and `register` FROZEN (13 values). `:217-221` (§8): "Frozen: `beat` (§2.1) and `register`
(§2.2). The staging table (§5) is not frozen — it's extensible, with no corpus to extend from until
new episodes." `:24-25`: "`beat` and `register` are frozen; **LS-01 is cut from this**." The
gold-set / inter-annotator bar from the first-stated DoD is still explicitly unmet at the tail
(`:212-213`, §7: "The human gold set + inter-annotator number remain the gate (§8); the count does
not soften that") — that half of the original DoD is carried forward as unmet, not claimed done.

## 3b — Ideas raised and dropped

**i. The original fixture-id range `905+` — raised in the draft, replaced with a reason in v3.**
`LS-00-census-and-v0-staging.md:186-201` (§9) proposes fixture ids `905`, `906`, `907` under a
`fixture-` prefix. Absent from `LS-00-census-and-v0-staging-v3.md`'s own §9 (`:225-244`) — grepped
(`grep -n '905' LS-00-census-and-v0-staging-v3.md` → only hits at `:228-229`, both describing why
905 is **rejected**, not proposing it). Reason stated at `:227-233`: the §10 corpus dump found the
"905–919 block is multiple programs... not FX alone," so v3 reserves **920–929** instead, with the
registry line "900–919: coverage fixtures (multiple programs) · 920–929: LS."

**ii. The register-freeze dependency on `/tmp/ls_register_freeze.txt` — raised in the draft,
absent from v3 with no explanation of how it was closed.** `LS-00-census-and-v0-staging.md:77-79`
(§2.2): "**Pending:** rod's `voice.yaml` registers + any past the earlier truncation
(`/tmp/ls_register_freeze.txt`)," repeated at `:224-225` as "the already-requested
`/tmp/ls_register_freeze.txt`... to close the register superset." `grep -n ls_register_freeze
LS-00-census-and-v0-staging-v3.md` → **zero hits**. v3 §2.2 (`:73-107`) does freeze `register` at
13 and does discuss rod's `voice.yaml` (`:103-107`, ruling it "advisory" and excluding rod's lines
from register-accuracy scoring), but never names or cites the truncation file the draft said gated
the freeze. Whether that specific artifact was ever read is not established by this chain — see the
`v2` chain-gap above, which is the likeliest place this got closed off-chain.

**iii. The "teacher"/"student" role-model naming — raised in the draft, explicitly retired and
renamed in v3, with a stated collision reason.** `LS-00-census-and-v0-staging.md:108-114` (§4) names
roles `focus`, `teacher`, `student`, `aside-speaker`, `panel-a`/`panel-b`. v3 §4
(`:137-154`) renames the model to "stage-slots" and states why at `:139-142`: "`role` is a
character-registry property (`CHARACTER_ROLE_VALUES`, incl. a value literally named `teacher`)...
Reusing 'role' for beat-local placement would reintroduce the collision we just removed." `teacher`
and `student` survive only as parenthetical "(was ...)" glosses at `:147-148` — the vocabulary
itself is `lead`/`shadow` from v3 forward.

**iv. The `intro`/`closing` register-homonym question — raised in v3, answered nowhere in this
chain.** `LS-00-census-and-v0-staging-v3.md:96-102` (§2.2 note 1): "`intro` is a homonym — also a
`beat`... the gold-set work should ask the designer whether register `intro`/`closing` are real
*deliveries* or beat-names that drifted into the register field. The freeze does **not** wait on
that answer." No later rev exists in this chain to answer it, and the successor this chain names to
carry the work — see 3c below — was never filed.

## 3c — Claims asserted without a check

- `LS-00-census-and-v0-staging-v3.md:248-286` (§10): "Freeze recon — **COMPLETE** (dump landed,
  8,089 lines)... The dump below was run and reviewed in full." The dump script writes to
  `/tmp/ls00-corpus.txt` (`:285`) — an ephemeral path outside this repo. No artifact anywhere in
  the corpus lets a later reader re-verify the 8,089-line claim; it is SHIPPED-shaped language
  ("proved," "confirmed," "banked") with no persisted, re-runnable check.
- `LS-00-census-and-v0-staging-v3.md:24-25`: "`beat` and `register` are frozen; **LS-01 is cut from
  this**." `find projects/ducktyper/sow -maxdepth 1 -iname 'LS-01*'` → no hits anywhere in the
  corpus (the only sibling `LS-*` dir is `ls-notation`, whose sole file does not mention `LS-00`,
  grepped). The stated handoff to a next-phase stream has no corresponding filed work in this
  corpus.
- Both files' `status:`/inferred fields (`STALE` on the draft, `CLOSEOUT` on v3) are themselves an
  unchecked claim by the migration tool — see the birth-order section above; not treated as ground
  truth here.

## 3d — Open questions answered in prose

- Draft §10 (`LS-00-census-and-v0-staging.md:205-225`), "To freeze (recon needed)" — a corpus-dump
  script proposed but not yet run — is answered by v3 §10 (`LS-00-census-and-v0-staging-v3.md:248-250`):
  "Freeze recon — COMPLETE... It closed the `beat` freeze (§2.1), proved `variant` has no global
  enum (§3), confirmed every §5 preset cell against live vocabulary... established the corpus
  reality (§1/§7), and banked the bibles' roles (§4)."
- Draft §1 (`:44-46`), "Still needed to be representative: the `format: legacy` protocols, any
  other moment protocols, and the character **bibles**" — answered by v3 §1 (`:42-53`, "Corpus
  reality (§10 finding)"): "There are **no legacy episode protocols** — the 'legacy-format' files
  are articles, courses, and workflows; the episode corpus is exactly `001`, `002`, and fixtures,"
  and bibles are resolved into the role bank at v3 §4.
- Draft §2.2 pending item on rod's `voice.yaml` registers (`:77-79`) is addressed (though not by
  name — see 3b.ii) at v3 `:103-107`: rod's channel is ruled "advisory" and excluded from
  register-accuracy scoring.

## 3e — Blocked / held / deferred to a ruling

Nothing in this chain was deferred to a `zeo` ruling — `grep -n RULING` on both files returns zero
hits, and `zeo --inbox LS-00` confirms 0 open / 0 answered-by-ruling / 0 resolved. The chain
resolves its own open items internally, draft → v3, with two explicit exceptions carried forward as
human/successor work rather than ruling requests:
- The gold set and inter-annotator agreement number are repeatedly named as a **human** deliverable
  outside this memo's firewall (v3 `:27-30`, `:212-213`, `:217-221`) — never closed in this chain,
  never routed through a ruling.
- The `intro`/`closing` homonym question (3b.iv) is explicitly deferred to "the gold-set work" — the
  same human deliverable, not a ruling — and, per 3c, the LS-01 stream it also names as the next
  owner was never filed.
