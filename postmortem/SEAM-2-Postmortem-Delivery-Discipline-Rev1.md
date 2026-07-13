---
sow: arch-sep
rev: a
created: 2026-07-12
updated: 2026-07-12
supersedes: none
schema_rev: 11
status: CLOSEOUT
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
branch: main
last_host: riverar
issue_first: true
ledger: []          # a learnings record; no code claims (the code shipped under SEAM-2-Comic-Adapter-Shipped-Rev1.md)
---

# SEAM-2 — Postmortem: the relay's delivery layer has its own doctrine (rev a)

> A learnings record from the comic-adapter session (unit shipped clean:
> `sovereignagents-platform@09d30210` code, `9d94078c` docs, sows `ee21455`).
> Written for the NEXT little Claude, in any stream. The point of this doc:
> **every failure this session was in DELIVERY, not in logic** — and delivery
> has its own failure modes the core doctrine only half-covers. Bank these so
> you pay them zero times, not three.

## A. The shape of the session (read this first — it's the whole lesson)
The recon, the design, the gate, the adapter, the scope-drawing — all landed
first-try. Six read-only recon blocks resolved six real forks; the adapter was
correct on the first author; the gate was green on the first run. **Not one
logic block failed.**

Every failure was in the *physical act of getting bytes from me onto the
operator's disk.* Three separate delivery failures, two of which killed the
operator's terminal outright. The core doctrine (§0–§15) is almost entirely about
getting the *logic* right — recon, verification, scope, mutation safety. It says
much less about the *transport*. This postmortem is the transport doctrine,
learned the expensive way.

**The one-line ethos of this doc:** *the mechanism that delivers a block is part
of the block, and it fails in its own ways. Treat the paste channel as hostile.*

## B. The paid failures (each: what happened → root cause → the rule)

### B1. Pasted heredocs kill the terminal — TWICE (recurrence-cleared)
I tried to write a ~180-line file by pasting a `cat > file <<'EOF' … EOF` block
(and later a nested-heredoc script) straight into the operator's iTerm. The
terminal hung / died both times.
- **Root cause:** a multi-line paste executes **line-by-line**, i.e. as if
  `;`-separated. A long paste truncates or mangles multibyte characters (the
  em-dash `—` in my comments) mid-heredoc, and the shell then sits forever
  waiting for a closing delimiter that never arrives intact. Nested heredocs
  (`<<'OUTER'` containing `<<'INNER'`) compound it — the parser loses the frame.
- **THE RULE — never paste a file body.** If a block must write a multi-line
  file, author the file on *your* side, present it for **download**, and have the
  operator run a **one-line** invocation (`bash ~/Downloads/x.sh`). Heredocs are
  perfectly safe *inside a downloaded script that bash executes* — they are lethal
  *in a paste*. The distinction is transit, not syntax: a heredoc that never
  touches the paste buffer never mangles.
- **Tell you're about to do it wrong:** your next block is more than ~30 lines,
  or contains a heredoc, or contains any multibyte character. Stop and switch to
  the download channel.

### B2. Hand-patching a downloaded script → dropped into the REPL
After B1, a small bug remained (see B3). Instead of re-downloading a fixed file,
a `perl -pi -e` one-liner was pasted to edit the script *in place*. It ran on top
of an already-fixed copy → **double-patch**: `node -e '…'` became `node "" -e '…'`.
`node ""` treats the empty string as a script filename, **ignores `-e`, and opens
the interactive REPL** — the `>` prompt that looked like a hang.
- **Root cause:** two independent "fixes" (mine in the re-download, the operator's
  `perl`) both edited the same line; neither knew about the other. And nobody
  could tell *which copy was on disk*.
- **THE RULE — never edit a downloaded script via paste.** If a script is wrong,
  ship a fresh **`-vN` with a new filename** and re-download. A new filename makes
  "which copy is on disk" un-ambiguous by construction. In-place `perl`/`sed`
  surgery on a script you're about to run is the same class as editing-by-line-
  number (§4): the ground moved and you patched a memory of it.

### B3. `node -e 'JS'` is a fragile splice mechanism
The original in-script boundary-doc splice used `node -e '…js…'` and read its
target path from `process.env.BND` — but `BND` was a shell variable, never
`export`ed, so `process.env.BND` was `undefined` and `readFileSync(undefined)`
threw. The later REPL trap (B2) was a *second* failure mode of the same tool.
- **Root cause:** `node -e` is a shell-quoted program (fragile to any paste/edit),
  it does **not** inherit un-exported shell vars, and it falls into a REPL on an
  empty first arg. Three footguns in one tool.
- **THE RULE — for in-script text edits, prefer Python reading an explicit
  argument.** `python3 - "$path" "$arg2" <<'PYEOF' … sys.argv[1] … PYEOF` has none
  of the three: the path is an explicit arg (no env inheritance), there is no
  REPL-on-empty failure, and the program body is heredoc'd (safe in a run script).
  If you must use node, pass paths as `argv` and never rely on `process.env`.

## C. What held — the doctrine that turned 3 failures into 0 damage
Every one of the above aborted **before any commit**, and state was verifiable-
clean after each. That was not luck; it was the core doctrine doing its job:
- **Fail-closed ordering (§4/§6).** The script ran `re-gate → splice → commit` in
  that order with `set -e`. Each failure hit *before* the commit stage, so
  "nothing committed" was structurally guaranteed, not hoped for.
- **Anchored, count-checked, idempotent edits (§4).** The splice asserted each
  anchor appeared *exactly once*, asserted the file *grew* (truncation guard), and
  **skipped cleanly if already applied**. Because of idempotency, re-running after
  each abort was safe — no partial corruption, no double-insert.
- **Explicit-path `git add` (§4).** Staging named paths (never `git add -A`) meant
  no surprise file could ride along across the churn.
- **A cheap state-check block after each abort.** `git log -2 && git status --short`
  proved HEAD unmoved and the tree unchanged before retrying. One paste, total
  confidence.

The meta-lesson: **the mutation-safety rules earn their keep precisely when the
delivery layer is thrashing.** They are the reason three broken attempts cost time
but not data.

## D. Process wins worth banking (not failures — repeat these)
- **Recon-before-build is not ceremony; it prevents the fork you'd otherwise glue
  over.** Six recon blocks each resolved a *specific* next decision (adapter's home
  package; shared-vs-colocated; no-`remotion.config.ts` → the gate shape; the exact
  `parseBrandDescriptor(raw, label)` signature). The design was right first-try
  *because* the reads were thorough. The ANALYSIS-PARALYSIS guard (§3) never fired
  because nothing was read "just in case."
- **A stray cross-stream paste is caught by the block-id, not by vibes.** An
  LLMALS-HUD diagnostic landed in this session mid-flow. The block-id prefix and
  the worktree in the prompt made it instantly legible as *not mine*; I left it
  alone (§7 circle of control). Prefix every block-id with your stream (§15) — it's
  what makes a mis-routed paste a non-event instead of a wrong-context failure.
- **Draw scope honestly and flag the rest up, don't fix it.** The unit was the
  adapter *contract*, not conversion #2 — so the 13 imports stayed unswapped and
  the ledger row stayed truthful. Two things I found (a SOW naming-convention drift;
  a stale §5 ledger prose) went **to Master in the SOW**, not into my commit
  (§7, §CHANNEL-DISCIPLINE). A clean atomic unit beats a sprawling "while I'm here."
- **Repo wins; report the drift.** The chain doesn't use the Rev-11 `SOW-<n>`
  naming. I matched the live convention and filed the migrate-vs-grandfather
  question rather than imposing the canonical scheme mid-chain.

## E. Candidate doctrine folds — for MASTER's ruling (§12; I don't edit CLAUDE.md)
B1 cleared the §12 recurrence bar in a single session (terminal death, twice). I
surface these as candidates; the ruling and the wording are Master's:
1. **§2 (block discipline): a file-body-over-paste prohibition + the download
   channel.** "Never paste a multi-line file body or a heredoc into the operator's
   terminal. Author the file, present for download, run a one-line invocation.
   Heredocs are legal inside a downloaded script, never in a paste." This is the
   §2 "pastes are inert one-liners; logic lives in downloaded scripts" rule,
   sharpened from *control flow* to *file bodies and multibyte content*.
2. **§5 (naming) or §2: re-download `-vN`, never hand-patch a downloaded script.**
3. **A mechanization candidate (§12 mechanize-then-compress):** a
   `make file-drop`/`present`-style helper, or a standard "author→download→run"
   wrapper, so the safe channel is the path of least resistance rather than a
   discipline a tired operator must remember at 00:30.

## F. The memorizable takeaways (steal these)
- The paste channel is hostile. **File bodies get downloaded, never pasted.**
- A broken script gets a **new `-vN` filename**, never an in-place `perl`/`sed`.
- For in-script edits: **Python + `sys.argv`**, not `node -e` + `process.env`.
- Order every mutation script **gate → edit → commit**; make edits **idempotent +
  count-checked + growth-guarded**; `git add` **explicit paths**. Then a failed
  delivery costs time, not data.
- When the transport thrashes, a **one-line `git log -2 && git status` state-check**
  buys total confidence before the retry.
- Recon that feeds a *specific next decision* is never waste; recon "just in case"
  is the paralysis §3 warns of. Know which you're doing.

## G. Changelog
- **rev a — 2026-07-12:** postmortem filed after the comic-adapter unit shipped.
  Names three delivery-layer paid failures (pasted-heredoc terminal death ×2;
  hand-patch → REPL; `node -e` env/REPL fragility), the mutation-safety doctrine
  that held them to zero data loss, the process wins worth repeating, and three
  candidate §12 folds routed to Master.
