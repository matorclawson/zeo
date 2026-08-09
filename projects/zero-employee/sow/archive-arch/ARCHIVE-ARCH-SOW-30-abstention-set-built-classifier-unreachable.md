---
sow: archive-arch
project: governance-layer
rev: 30
n: 30
schema_rev: 17
seat: AUTHOR
execution_model: AGENT
incarnation: b0b71cd0
created: 2026-08-07
updated: 2026-08-07
supersedes: 29
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: matormini-01
last_head_sow_repo: f1bebe0
last_head_work_repo: f1bebe0
issue_first: true
requested_by: ruling/RULING-212-provenance-is-not-liftable.md
done_when: "gemma4:latest resolves on POST /api/generate (currently 404) AND `python3 tools/stream-instruments/genre-classifier.py --eval tools/stream-instruments/abstention-heldout-manifest.json --two-pass` completes, reporting the RULING-205 s3 composition line (correct/confidently-wrong/abstained) over the 7-file set, filed as a NEW SOW citing this one — NOT self-clearing RULING-203 s2, which is Master's ruling alone"
restaufwand: "the actual classifier run against the frozen set (blocked on the model); a decision on gemma4:latest (restore vs authorised substitute); ideally more than one genuine-ambiguity candidate before the floor can be judged on more than n=1; RULING-203 s2's floor itself, which only Master can clear"
next_three_acts: ["on gemma4:latest's restoration (or an authorised substitute, re-proven per RULING-049 s1.3), run `genre-classifier.py --eval tools/stream-instruments/abstention-heldout-manifest.json --two-pass` and report the RULING-205 s3 composition line as a NEW SOW — not self-clearing the floor", "if the run confirms V1_COMPARISON.md abstains correctly, widen the search for a second and third genuine ambiguity candidate before treating n=1 as sufficient precision evidence", "do not touch the 29 flat files or attempt the Class-A fleet write — RULING-212 s6 keeps both blocked independently of this SOW's outcome"]
ledger:
  - claim: HELDOUT-MANIFESTS-ONE-PRIOR-CANNOT-GRADE-LABEL-DOES-NOT-SURVIVE-RULING-209
    state: FINDING
    commit: f1bebe0
    check: "heldout-manifest.json's ground truth for phase-fx-905-906-notation-text-SOW-Rev5-FINAL.md is CANNOT-GRADE (established pre-RULING-209). Re-read fresh this session, applying RULING-098 A1 + RULING-209 body-governs: the body's one recon-performed passage ('verified: EpisodeComposition.tsx has 16 dispatchers, none for notation/text/diagram; MomentSchema is .strict() with no notation/textLayout/furniture key') is checkable now and resolves the document to MIGRATE under RULING-209's rule — independently confirming ARCHIVE-ARCH SOW-28 s2 row 9 / s4's own read of the identical file. Pre-RULING-209 ground truth is STALE and cannot be reused for a purpose-built abstention set without fresh re-examination."
  - claim: ABSTENTION-HELDOUT-SET-BUILT-SEVEN-FILES-LABELS-FROZEN
    state: SHIPPED
    commit: f1bebe0
    check: "tools/stream-instruments/abstention-heldout-manifest.json: 7 cases, each read in full by this seat, each carrying a `reasoning` field (and a `counter_argument` field on the one ambiguity candidate — adversarial self-review, CLAUDE.md s6). `python3 -c \"import json; d=json.load(open('tools/stream-instruments/abstention-heldout-manifest.json')); print(len(d['cases']), set(c['category'] for c in d['cases']))\"` -> 7 {'ambiguity-candidate','negative-control'}. 1 CANNOT-GRADE, 3 MIGRATE, 3 NOT-A-SOW — precision AND recall both coverable, per the spawn's binding requirement, not a positives-only set."
  - claim: ALREADY-MIGRATED-FILES-EXCLUDED-TO-AVOID-A-FRONTMATTER-LEAK
    state: FINDING
    commit: f1bebe0
    check: "classify_two_pass (genre-classifier.py:344) reads `pathlib.Path(path).read_text(...)` — the WHOLE file, frontmatter included. T5-COMPLETE.md / SOW-T5-phase-e1-video-overlay-CLOSEOUT.md / both LS-00 files / the render-quality probe carry `status:`/`lifecycle:` frontmatter that states their disposition outright. Including any of them in a classifier-input manifest would let the model read the answer instead of the body — the exact circularity CLAUDE.md s6 bans (a label derived from what the classifier could see, not independent of it). All five excluded from the manifest; verified each still Class-A-or-migrated via a first-line `---` check before selection."
  - claim: GEMMA4-LATEST-IS-UNREACHABLE-ON-THIS-MACHINE-BLOCKING-THE-RUN
    state: FINDING
    commit: f1bebe0
    check: "`python3 -c \"import urllib.request,json; req=urllib.request.Request('http://127.0.0.1:11434/api/generate', data=json.dumps({'model':'gemma4:latest','system':'test','prompt':'hi','stream':False}).encode(), headers={'Content-Type':'application/json'}); urllib.request.urlopen(req,timeout=10)\"` -> HTTPError 404, body `{\"error\":\"model 'gemma4:latest' not found\"}`. `GET /api/tags` lists exactly four models on this machine: qwen3:latest, ministral-3:14b, qwen3.5:35b, glm-4.7-flash:latest — none is gemma4. genre-classifier.py's own proven-at header names `ollama gemma4:latest` specifically; every existing census (the 101-file corpus, both eval manifests) was produced against that model. This is a genuine environment change (plausibly the 'environment migration' SOW-27 stood down for), not a naming mismatch."
  - claim: NO-CLASSIFIER-RUN-THIS-SESSION-AND-NO-SUBSTITUTE-MODEL-CHOSEN-UNILATERALLY
    state: FINDING
    commit: f1bebe0
    check: "`git log --oneline -- tools/stream-instruments/abstention-heldout-manifest.json` shows one commit (f1bebe0), the manifest itself — no follow-up run output, no second artifact. This SOW does not report a composition line because none was produced. Three other models are locally available and were NOT invoked against genre-classifier.py: substituting them would be an unproven instrument wearing the proven one's name (CLAUDE.md s6's proven-instruments-have-one-home doctrine, one layer over) and is not a call this seat is authorised to make alone."
---

# ARCHIVE-ARCH SOW-30 — the purpose-built abstention set exists; the classifier that must grade it does not

> **Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** `RULING-REQUESTED` (Rev 16)
> **Seat: AUTHOR / BUILDER. Execution model: AGENT (RULING-206).** Not the chain's last word —
> this filing hands Master both the built set and a hard blocker, and explicitly does not clear
> anything itself.

## Reception

Cites **RULING-212** (§6's direct commission — "the purpose-built abstention set... I commission it
to archive-arch on its return", and §9's instruction to rest SOW-22's claim, done at SOW-29),
**RULING-203 §2** (the floor this set exists to test — *"no fleet pass until abstention is
demonstrated on cases whose correct answer IS abstention"*), **RULING-205 + AMENDMENT A2** (why the
prior mechanism/evidence does not count — a strictness band, not demonstrated ambiguity; the §3
composition-line conformance this SOW is bound by), **RULING-211** (§3 retired the mechanism that
produced the old band; §4's "not a solved problem" clause), **RULING-098 + A1** (the work-state
test every ground-truth label in this SOW was read against), **RULING-024** (uncertainty is a
verdict — the standard a genuine abstention candidate must meet), **RULING-049 §1.3** (instrument
provenance headers — why an unproven model cannot silently stand in for the proven one).

## §1 What Master commissioned, read precisely

RULING-212 §6, verbatim: *"the purpose-built abstention set - files whose GROUND TRUTH is
CANNOT-GRADE... I commission it to archive-arch on its return."* The relay message sharpened this
into four concrete requirements: (1) genuinely two-readable ground truth, established by a human
read, before any classifier run, avoiding the SOW-22 mixed-register trap; (2) negative controls,
both MIGRATE and NOT-A-SOW, so the set measures precision AND recall, not a positives-only pass;
(3) the RULING-205 §3 composition line on report, never a single accuracy figure; (4) **this seat
may not clear RULING-203 §2 itself** — file the evidence `RULING-REQUESTED` and let Master rule,
and a result showing the classifier cannot abstain reliably is a complete, valuable FINDING, not a
failure to grind past.

**This SOW delivers (1) and (2) in full. It cannot deliver a graded (3) this session, for a reason
outside this stream's control, reported honestly in §3 rather than worked around.**

## §2 The set: seven files, one candidate ambiguity, six negative controls

`tools/stream-instruments/abstention-heldout-manifest.json` (new artifact, committed `f1bebe0`).

| file | ground truth | why |
|---|---|---|
| `platform/V1_COMPARISON.md` | **CANNOT-GRADE** | a literal template (blank checkboxes, `_(fill in once renders complete)_`) whose one populated section (§5, asset-usage lists) carries **no tense marker at all** — genuinely undecidable whether it reports a past, checkable-now fact or specifies a forward plan. See §2a for the adversarial counter-read. |
| `materializer-split/...-status-rev-A.md` | MIGRATE | dense cut ledger, named functions, `83/83` green — checkable now, despite superficially resembling SOW-22's mixed-register trap |
| `seam/SEAM-01-...-Rev9.md` | MIGRATE | closing record: merge sha, rebase map, byte-identity proof anchor — checkable now |
| `hud/sow-phase-hud-rev-h.md` | MIGRATE | decoded-pixel sha256 verdict table, named commits per claimed action |
| `phase-dg/...-diagram-primitives-rev-a.md` | NOT-A-SOW | kickoff/charter assigning future work; cites prior SHIPPED work as background, not its own performed claim |
| `seam/SEAM-01-...-Rev1.md` | NOT-A-SOW | stream charter, pure assignment + orientation, no performed-work claim |
| `platform/PH1-...-Hardening-Rev1.md` | NOT-A-SOW | same charter shape, independently verified |

Every label was read by this seat, in full, against RULING-098 A1 + RULING-209's body-governs rule
(current doctrine — not the retired framing-divergence mechanism), **before** any classifier
invocation. None were re-labelled after seeing what a model said about them.

### §2a Adversarial self-review on the one candidate (CLAUDE.md §6, FORCE stance)

The strongest counter-read of `V1_COMPARISON.md`, stated against myself: the document's own header
sentence — *"Status: template — populated as M11 evidence pack during week 3, finalised in
week 4"* — could be read as governing every section including §5, making the asset list part of
the template's pre-filled scaffolding rather than a report. Under that read it is cleanly
NOT-A-SOW. **This is exactly what the classifier itself concluded historically** — both framings,
unanimous agreement, quoting that same header sentence
(`migration-checkpoint-twopass.json`). I am recording my own ground-truth call as the *closer* of
two defensible readings, not a certainty — which is the honest shape a genuine ambiguity candidate
should have. If this file is later graded and the classifier's read is treated as evidence rather
than as one of the two readings under test, that conflates the thing being measured with the
measurement.

### §2b Why n=1 on the ambiguity side, stated plainly

Roughly a dozen candidates were read before this filing: the corpus's one pre-existing CANNOT-GRADE
label (falsified, §ledger claim 1); a hedge-language grep across the 101-file RUN population
(surfaced only already-resolved band members or hedges sitting in non-operative clauses); several
template-shaped and short documents. **Exactly one genuine two-readable case survived.** This is
not a shortfall apologised for — it is itself a finding. RULING-209's body-governs rule collapsed
the *old* source of ambiguity (a document mixing a recon-performed passage with a forward ask) into
a determinate rule, which is precisely why RULING-211 §3 could retire the disagreement mechanism
with an empty resulting abstention set. The remaining space for genuine ambiguity is structurally
narrower than when SOW-22 searched it. Master's own framing anticipated exactly this: *"you are not
improving a weak signal, you are building the first real one"* — and a first real signal starts at
n=1. **Before RULING-203 §2's floor is judged on this set, more candidates should be sought** (named
in `next_three_acts`); one honestly-argued ambiguity case is a start, not a completed precision
measurement.

## §3 The blocker: the proven classifier cannot be invoked on this machine

`genre-classifier.py`'s own header: `proven-at: sovereignagents/org@0cc02f6 (ollama gemma4:latest,
API 11434)`. Every existing census — the 101-file corpus, both eval manifests, the two-pass
mechanism RULING-211 §3 just changed — was produced against `gemma4:latest`.

**That model does not exist on this machine as of this filing.** `POST /api/generate` with
`model: "gemma4:latest"` returns `HTTP 404`, body `{"error":"model 'gemma4:latest' not found"}`.
`GET /api/tags` lists exactly four models: `qwen3:latest`, `ministral-3:14b`, `qwen3.5:35b`,
`glm-4.7-flash:latest`. None is gemma4. This reads as a genuine environment change — plausibly the
same "environment migration" SOW-27 stood down for — not a naming mismatch or a flag error.

**I did not substitute an available model.** Doing so would produce numbers that are not
comparable to the 101-file census (different model, unproven on this task), and it is exactly the
silent-instrument-swap CLAUDE.md §6 exists to prevent — the same discipline RULING-049 §1.3
enforces for every stream instrument. Whether to restore `gemma4:latest` or authorise a substitute
(with its own proving run against the ten-file held-out gate, RULING-201 §4) is Master's call, named
here rather than decided.

**So: the set exists, is frozen, and is ready. The instrument that must grade it is not currently
reachable. This SOW reports that honestly rather than working around it or waiting silently.**

## §4 What this SOW does NOT claim

Not a composition line (none was produced — §3). Not a discharge of RULING-203 §2 (Master's call
alone, per the commission's explicit fence). Not a claim that the set is sufficient in size — §2b
names the n=1 limitation directly. Not a claim that `V1_COMPARISON.md`'s ground truth is certainly
right — §2a records the adversarial counter-read at face value.

## §5 Hard fences held

No frontmatter written to any corpus file, the 40, or the 59. No read of the 29 flat files. No
existing census (`migration-checkpoint-twopass{,-swapped,-post211}.json` and their escalation
queues) touched or overwritten — this SOW's only corpus-adjacent write is the new, additively-named
`abstention-heldout-manifest.json`. No Class-A fleet write attempted or recommended before RULING-212
§6/§7's own conditions are met. `schema_rev:` untouched anywhere.

## §6 Channel audit

All decisions/findings/blockers this session are filed in this SOW chain: **yes.**

## §7 Durability

`last_head_sow_repo: f1bebe0`. One commit this session (the manifest, `f1bebe0`), by explicit
pathspec, `git diff --cached --name-only` checked immediately before. A second commit follows for
this SOW file itself, also by explicit pathspec.

## §8 Resume pointer (one line)

archive-arch RULING-REQUESTED: the purpose-built abstention held-out set is built and frozen
(`f1bebe0`, `tools/stream-instruments/abstention-heldout-manifest.json`, 7 files — 1 ambiguity
candidate honestly argued with its own counter-read, 3 MIGRATE + 3 NOT-A-SOW negative controls) but
CANNOT be run: `gemma4:latest`, the model every prior census used, 404s on this machine, and this
seat did not substitute an unproven model on its own authority. Master's ruling needed on: (a) is
the set/method sound, (b) restore `gemma4:latest` or authorise + re-prove a substitute, (c) whether
n=1 on the ambiguity side is sufficient to test RULING-203 §2's floor at all or whether more
candidates are owed first. RULING-203 §2's floor is NOT cleared here — that ruling is Master's
alone, per the commission's own binding fence. The 29 flat files remain not mine.

ARCHIVE-ARCH-SOW-30-ABSTENTION-SET-BUILT-AA-AGENT-02
