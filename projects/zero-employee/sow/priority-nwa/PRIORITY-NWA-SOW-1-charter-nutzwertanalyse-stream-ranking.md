---
sow: priority-nwa
project: zero-employee
n: 1
rev: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
supersedes:
resolved_by: null
requested_by: "ruling: 279"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: e008707
done_when: |
  1. `anthropic_count_tokens` (cost.py:207) fails LOUDLY and ACTIONABLY when no
     credential is available -- names exactly what to set (ANTHROPIC_API_KEY,
     or install+auth the `ant` CLI) rather than a bare RuntimeError string.
     Additionally accepts credential via an explicit --api-key-env <VARNAME>
     flag (default ANTHROPIC_API_KEY) so a caller whose credential lives under
     a different env var name isn't stuck -- this does NOT attempt full `ant`
     CLI precedence-chain resolution (RULING-279 s5 explicitly excludes that).
  2. A regression test proves the exact RULING-279 s4 failure mode: unset
     ANTHROPIC_API_KEY, no ant on PATH, call anthropic_count_tokens -> assert
     the error message names BOTH remediation paths (set the env var; install
     and auth `ant`), not a bare "not set".
  3. `zeo --priority` (or equivalent verb name -- implementer's call, state it
     in the next rev) computes a Nutzwertanalyse score per RULING-279 s2's
     four-criterion table for every OPEN/PAUSED/BLOCKED stream, reusing
     --triage's existing age computation and --kosten's existing restaufwand-
     to-tokens conversion -- does NOT reimplement either.
  4. Output names the top-N funded streams AND the next-M near-miss streams
     with their Nutzwert delta (RULING-279 s3, opportunity cost made
     explicit) -- proven by a fixture with >N candidate streams where the
     near-miss set is non-empty and printed.
  5. When the token-denominated Restaufwand input is unavailable (count_tokens
     fails even after item 1's fix, e.g. genuinely no credential anywhere),
     the ranking falls back to the local chars/3.6 proxy WITH A VISIBLE FLAG
     on that stream's row (not a silent degrade) -- matching cost.py's own
     existing tokenizer_label discipline. Proven: a fixture stream with no
     credential path still ranks, and its row is visibly marked ESTIMATE-LOCAL
     vs the others' ESTIMATE-ANTHROPIC or CALIBRATED.
  6. `make verify` green; README documents the verb and the four-criterion
     table with its weights, explicitly marked as a first-cut subject to
     revision per RULING-279 s5.
restaufwand: |
  Sequenced: item 1 (the count_tokens fix) before item 3 (the scorer), since
  the scorer's Restaufwand input depends on it per RULING-279 s6. Items 2, 4,
  5 can build in parallel with 3 once 1 lands. Item 6 (docs) last.
  Two Impact/Risiko counts (RULING-279 s2's table, right two columns) are new
  corpus-wide scans not currently computed by any existing verb -- state
  clearly in the next rev whether these reuse existing frontmatter fields
  (requested_by/resolved_by citation graphs) or need new bookkeeping; per
  RULING-279 s2's own design intent, they should NOT need new per-stream
  fields if the citation-graph read is implemented correctly.
ledger:
  - claim: count-tokens-has-no-working-credential-path-in-a-live-session
    evidence: "Checked directly this session: ANTHROPIC_API_KEY unset, `ant`
      not on PATH. anthropic_count_tokens (cost.py:207-217) raises with no
      actionable remediation. This is the default state of a Claude Code
      session, the tool's most common execution context -- RULING-279 s4."
  - claim: no-existing-verb-ranks-streams-by-anything-but-age
    evidence: "grep -n 'def kosten|def.*priorit' core.py -- only kosten (cost
      measurement) exists; --triage sorts oldest-first per BOOT-MASTER s10,
      a single signal. Checked at ruling time, RULING-279 s0."
---

# PRIORITY-NWA-SOW-1 — charter: Nutzwertanalyse stream ranking, per RULING-279

## s0 — what this closes

The operator asked for a token-denominated (not currency) mechanism for Master
to prioritize which stream gets attention next, explicitly framed around
German controlling methodology, and specifically named Anthropic's
token-counting endpoint. `RULING-279` designed the mechanism (a Nutzwertanalyse
— weighted multi-criteria scoring, the standard German-management technique
for exactly this kind of ranking decision) and found, while grounding the
design, that the token-counting instrument it depends on
(`cost.py:anthropic_count_tokens`) has no working credential path in the
session type it's most likely to run in. This SOW charters both: the fix
(prerequisite) and the scorer (the actual ask).

Read `RULING-279` in full before building. In particular read s2's weight
table and s5's explicit list of what is NOT decided — the weights are a first
cut flagged for revision, not a spec to implement blindly.

## s1 — the count_tokens fix, concretely

`cost.py:215-217` today:

```python
key = api_key or os.environ.get("ANTHROPIC_API_KEY") or ""
if not key:
    raise RuntimeError("ANTHROPIC_API_KEY not set; cannot use --count-via anthropic")
```

Minimum fix: the error message names what to do, not just what's missing —
"ANTHROPIC_API_KEY not set and no fallback credential available. Set
ANTHROPIC_API_KEY, or install and authenticate the `ant` CLI (`ant auth
login`), or pass --api-key-env <VARNAME> if your credential lives under a
different variable name." Do NOT attempt to shell out to `ant auth
print-credentials --access-token` automatically as a silent fallback — per
RULING-279 s5, full credential-chain resolution is explicitly out of scope
for this charter; a loud, actionable failure is the correct-sized fix, not a
larger credential-resolution rewrite.

## s2 — the scorer: reuse, don't reimplement

RULING-279 s2's table is deliberately built so three of its four criteria
reuse existing computation:

- **Dringlichkeit**: `--triage`'s own age-sort already has this. Read it,
  don't recompute.
- **Restaufwand**: the stream's own `restaufwand:` frontmatter field, run
  through `--kosten`'s existing token-conversion path (once s1's fix lands).
- **Impact / Risiko**: genuinely new — corpus-wide citation-graph scans over
  `requested_by:`/`resolved_by:` fields. Before writing a new scanner, check
  whether `zeo --ruling-index` or `zeo --inbox` already compute anything
  close to "which streams cite this one" — if so, extend rather than
  duplicate (this org's own cross-reference-never-duplicate doctrine,
  CLAUDE.md's ruling-authoring skill).

## s3 — what NOT to build

- No currency anywhere in the ranking's own output. Tokens only, per the
  operator's explicit instruction and RULING-279 s2.
- No full `ant`-CLI-equivalent credential resolution (s1 above / RULING-279 s5).
- No change to `--triage`'s default sort order — this ships as a separate
  verb (RULING-279 s5 leans this way, not decided firmly, but don't
  preempt the open question by merging them).
- No silent fallback on a failed token count — every degraded number is
  visibly labeled, per done_when item 5.

## s4 — first three acts for the seat

1. Read `RULING-279` in full, then `cost.py` in full (small file, already
   well-structured — understand `make_estimator`'s three modes before
   touching it).
2. Fix `anthropic_count_tokens`'s failure message (s1) and its test first —
   small, independently landable, and everything else depends on it being
   honest about its own failure mode.
3. Grep for existing citation-graph logic (`--ruling-index`, `--inbox`,
   `answered_by` in core.py) before writing the Impact/Risiko scanner from
   scratch — this org has paid for "rebuilt a mechanism that already
   existed" more than once (RULING-216 §1's own finding), and this charter
   should not be the next instance.

— zero-employee Master (AGENT, RULING-206), chartered 2026-08-17
